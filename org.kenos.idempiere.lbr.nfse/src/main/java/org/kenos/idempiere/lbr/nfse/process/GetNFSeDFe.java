package org.kenos.idempiere.lbr.nfse.process;

import java.io.ByteArrayOutputStream;
import java.io.InputStream;
import java.net.URL;
import java.sql.Timestamp;
import java.util.Calendar;
import java.util.Date;
import java.util.GregorianCalendar;
import java.util.logging.Level;

import javax.net.ssl.HttpsURLConnection;
import javax.net.ssl.SSLContext;

import org.adempiere.model.POWrapper;
import org.adempierelbr.model.MLBRDigitalCertificate;
import org.adempierelbr.model.MLBRNFConfig;
import org.adempierelbr.util.TextUtil;
import org.adempierelbr.wrapper.I_W_AD_OrgInfo;
import org.compiere.model.MOrg;
import org.compiere.model.MOrgInfo;
import org.compiere.process.ProcessInfoParameter;
import org.compiere.process.SvrProcess;
import org.compiere.util.AdempiereUserError;
import org.compiere.util.CLogger;
import org.compiere.util.DB;
import org.compiere.util.Env;
import org.kenos.idempiere.lbr.base.model.MNFSeProvider;
import org.kenos.idempiere.lbr.base.model.MNFSeProviderURL;
import org.kenos.idempiere.lbr.nfse.NFSeNacionalV101;
import org.kenos.idempiere.lbr.nfse.processor.NFSeDFeProcessor;

import com.fasterxml.jackson.databind.DeserializationFeature;
import com.fasterxml.jackson.databind.JsonNode;
import com.fasterxml.jackson.databind.ObjectMapper;

/**
 * 		Get NFSe DFe - Retrieve distributed NFSe documents from nfse.gov.br
 *
 * 		Calls the ADN Contribuinte API via vanilla HttpClient to retrieve
 * 		NFSe documents issued against the organization, decodes each NSU
 * 		inline, and saves individual XML files for processing.
 *
 * 	@author Ricardo Santana (Kenos, www.kenos.com.br)
 */
public class GetNFSeDFe extends SvrProcess
{
	/** Log */
	private static CLogger log = CLogger.getCLogger(GetNFSeDFe.class);

	/** Organization */
	private int p_AD_Org_ID = -1;

	/** Specific NSU to query */
	private String p_LBR_NSU = "";

	/** Environment Type override */
	private String p_tpEnv = null;

	/** Force execution (bypass cooldown) */
	private boolean p_ForceExec = false;

	/** Reprocess stuck files only */
	private boolean p_PreProcessing = false;

	/**
	 *  Prepare - get Parameters
	 */
	@Override
	protected void prepare ()
	{
		ProcessInfoParameter[] para = getParameter();
		for (int i = 0; i < para.length; i++)
		{
			String name = para[i].getParameterName();
			if (para[i].getParameter() == null)
				;
			else if (MOrg.COLUMNNAME_AD_Org_ID.equals(name))
				p_AD_Org_ID = para[i].getParameterAsInt();
			else if ("LBR_NSU".equals(name))
				p_LBR_NSU = para[i].getParameterAsString();
			else if ("LBR_ForceExec".equals(name))
				p_ForceExec = para[i].getParameterAsBoolean();
			else if ("lbr_NFeEnv".equals(name))
				p_tpEnv = para[i].getParameterAsString();
			else if ("PreProcessing".equals(name))
				p_PreProcessing = para[i].getParameterAsBoolean();
			else
				log.log(Level.SEVERE, "Unknown Parameter: " + name);
		}
	}

	/**
	 *  Perform process
	 */
	@Override
	protected String doIt () throws Exception
	{
		if (p_AD_Org_ID <= 0)
			throw new AdempiereUserError("@FillMandatory@  @AD_Org_ID@");

		// Get processor instance
		NFSeDFeProcessor processor = NFSeDFeProcessor.getInstance(getCtx(), p_AD_Org_ID);
		processor.resetCounters();

		// Pre-processing mode: only reprocess stuck files
		if (p_PreProcessing)
		{
			addLog("Reprocessing pending files...");
			processor.processFiles();
			return "@Success@ Reprocessamento concluído - " +
					processor.getFilesProcessed() + " arquivos processados, " +
					processor.getErrors() + " erros";
		}

		// Check 1-hour cooldown
		if (!p_ForceExec && p_LBR_NSU.isEmpty())
		{
			Calendar cal = new GregorianCalendar();
			cal.setTime(new Date());
			cal.add(Calendar.HOUR, -1);

			String sql = "SELECT MAX(i.Created) "
					+ " FROM AD_PInstance i, AD_PInstance_Para p "
					+ " WHERE i.AD_Process_ID=" + getProcessInfo().getAD_Process_ID()
					+ " AND i.AD_PInstance_ID=p.AD_PInstance_ID "
					+ " AND p.ParameterName='AD_Org_ID' "
					+ " AND p.P_Number=" + p_AD_Org_ID
					+ " AND i.Result=1 "
					+ " AND i.Created >= " + DB.TO_DATE(new Timestamp(cal.getTimeInMillis()), false);

			Timestamp lastCreated = DB.getSQLValueTS(null, sql);
			if (lastCreated != null)
			{
				cal.setTime(lastCreated);
				cal.add(Calendar.HOUR, 1);
				addLog("Somente permitido uma consulta por hora.");
				return "@Error@ Somente permitido uma consulta por hora. A próxima consulta poderá ser feita em " +
						TextUtil.timeToString(cal.getTime(), "dd/MM/yyyy' às 'HH'h 'mm'm e 'ss's'");
			}
		}

		// Get configuration
		MLBRNFConfig config = MLBRNFConfig.get(p_AD_Org_ID, MLBRNFConfig.LBR_NFMODEL_NotaFiscalDeServiçosEletrônicaRPS);
		if (config == null)
			config = MLBRNFConfig.get(p_AD_Org_ID);
		if (config == null)
			throw new AdempiereUserError("@Error@ Configuração de NF não encontrada para a organização");

		String tpEnv = p_tpEnv != null ? p_tpEnv : config.getlbr_NFeEnv();
		if (tpEnv == null)
			throw new AdempiereUserError("@Error@ Ambiente inválido para consulta de DF-e");

		// Get organization CNPJ
		MOrgInfo oi = MOrgInfo.get(getCtx(), p_AD_Org_ID, null);
		I_W_AD_OrgInfo oiW = POWrapper.create(oi, I_W_AD_OrgInfo.class);
		String cnpj = TextUtil.toNumeric(oiW.getlbr_CNPJ());
		if (cnpj == null || cnpj.isBlank())
			throw new AdempiereUserError("@Error@ CNPJ da organização não configurado");

		// Get certificate for mTLS
		MLBRDigitalCertificate certificate = MLBRDigitalCertificate.getCertificate(getCtx(), p_AD_Org_ID);
		if (certificate == null)
			return "@Error@ Certificado Inválido";
		try {
			certificate.initialize();
		} catch (Exception e) {
			return "@Error@ " + e.getMessage();
		}

		// Create mTLS SSL context
		SSLContext sslContext = NFSeNacionalV101.createSSLContext(certificate);

		// Get ADN URL from provider configuration
		String adnHost = getADNHost(tpEnv);

		// ObjectMapper for reading status/NSU from raw JSON (lenient, no model binding)
		ObjectMapper mapper = new ObjectMapper();
		mapper.configure(DeserializationFeature.FAIL_ON_UNKNOWN_PROPERTIES, false);

		// Determine starting NSU
		Long currentNSU;
		boolean consultSingleNSU = false;

		if (!p_LBR_NSU.isEmpty())
		{
			currentNSU = Long.valueOf(p_LBR_NSU);
			consultSingleNSU = true;
		}
		else
		{
			currentNSU = getMaxNSU(p_AD_Org_ID);
		}

		addLog("Starting NFSe DFe retrieval from NSU " + currentNSU + " (env=" + tpEnv + ")");

		int totalDocs = 0;
		int loops = 0;
		int retries429 = 0;

		// Main retrieval loop
		while (true)
		{
			if (loops > 500)
			{
				addLog("Maximum iterations reached (500)");
				break;
			}

			// Throttle between requests to avoid 429
			if (loops > 0)
				Thread.sleep(2000);

			HttpsURLConnection conn = null;
			try
			{
				// Build request URL: GET /contribuintes/DFe/{NSU}
				URL url = new URL("https://" + adnHost + "/contribuintes/DFe/" + currentNSU);

				conn = (HttpsURLConnection) url.openConnection();
				conn.setSSLSocketFactory(sslContext.getSocketFactory());
				conn.setRequestMethod("GET");
				conn.setRequestProperty("Accept", "application/json");
				conn.setConnectTimeout(30000);
				conn.setReadTimeout(60000);

				int statusCode = conn.getResponseCode();

				// Rate limited - wait and retry
				if (statusCode == 429)
				{
					retries429++;
					if (retries429 > 5)
					{
						addLog("Rate limit exceeded, stopping after 5 retries at NSU " + currentNSU);
						break;
					}
					long wait = 5000L * retries429;
					log.warning("HTTP 429 at NSU " + currentNSU + ", waiting " + (wait/1000) + "s (retry " + retries429 + "/5)");
					conn.disconnect();
					conn = null;
					Thread.sleep(wait);
					continue;  // retry same NSU, don't increment loops
				}
				retries429 = 0;

				// 404 = NSU not found / no more documents — expected terminal condition
				if (statusCode == 404)
				{
					addLog("Nenhum documento localizado a partir do NSU " + currentNSU + ".");
					break;
				}

				if (statusCode / 100 != 2)
				{
					addLog("@Error@ HTTP " + statusCode + " at NSU " + currentNSU);
					log.severe("HTTP " + statusCode + " at NSU " + currentNSU);
					break;
				}

				// Read response body
				String body;
				try (InputStream is = conn.getInputStream();
					 ByteArrayOutputStream baos = new ByteArrayOutputStream())
				{
					byte[] buf = new byte[8192];
					int len;
					while ((len = is.read(buf)) != -1)
						baos.write(buf, 0, len);
					body = baos.toString("UTF-8");
				}

				if (body == null || body.isBlank())
				{
					addLog("Empty response from API at NSU " + currentNSU);
					break;
				}

				// Parse JSON tree to extract status and NSU values
				JsonNode root = mapper.readTree(body);

				String statusStr = getJsonText(root, "StatusProcessamento");
				if (statusStr == null)
				{
					addLog("Missing statusProcessamento at NSU " + currentNSU);
					break;
				}

				// No documents found
				if ("NENHUM_DOCUMENTO_LOCALIZADO".equals(statusStr))
				{
					addLog("Nenhum documento localizado a partir do NSU " + currentNSU);
					break;
				}

				// Rejection
				if ("REJEICAO".equals(statusStr))
				{
					StringBuilder errMsg = new StringBuilder("Rejeição na consulta NFSe DFe");
					JsonNode erros = root.get("Erros");
					if (erros != null && erros.isArray())
					{
						for (JsonNode erro : erros)
						{
							errMsg.append("\n  - ").append(getJsonText(erro, "Codigo"))
								.append(": ").append(getJsonText(erro, "Descricao"));
						}
					}
					addLog(errMsg.toString());
					break;
				}

				// Documents found - decode each NSU and save XML directly
				if ("DOCUMENTOS_LOCALIZADOS".equals(statusStr))
				{
					JsonNode loteDFe = root.get("LoteDFe");
					if (loteDFe != null && loteDFe.isArray())
					{
						totalDocs += loteDFe.size();

						for (JsonNode dfe : loteDFe)
						{
							try
							{
								JsonNode nsuNode = dfe.get("NSU");
								long nsu = nsuNode != null ? nsuNode.asLong() : 0L;

								String tipoDoc = getJsonText(dfe, "TipoDocumento");
								if (tipoDoc == null)
									tipoDoc = "UNKNOWN";

								String arquivoXml = getJsonText(dfe, "ArquivoXml");
								if (arquivoXml == null || arquivoXml.isBlank())
								{
									log.warning("Empty XML for NSU " + nsu + " type " + tipoDoc);
									continue;
								}

								String xml = NFSeNacionalV101.decompressAndDecode(arquivoXml);
								processor.saveXML(nsu, tipoDoc, xml);

								if (nsu > currentNSU)
									currentNSU = nsu;
							}
							catch (Exception e)
							{
								log.log(Level.SEVERE, "Error decoding DFe entry", e);
							}
						}
					}

					// Log alerts
					JsonNode alertas = root.get("Alertas");
					if (alertas != null && alertas.isArray())
					{
						for (JsonNode alerta : alertas)
						{
							log.warning("Alerta DFe - " + getJsonText(alerta, "Codigo")
								+ ": " + getJsonText(alerta, "Descricao"));
						}
					}
				}

				// Single NSU query - break after one call
				if (consultSingleNSU)
					break;

				loops++;
			}
			catch (Exception e)
			{
				log.log(Level.SEVERE, "Error at NSU " + currentNSU, e);
				addLog("Erro na consulta NSU " + currentNSU + ": " + e.getMessage());
				break;
			}
			finally
			{
				if (conn != null)
					conn.disconnect();
			}
		}

		// Process saved XML files
		addLog("Processing pending XML files...");
		processor.processFiles();

		int filesOk = processor.getFilesProcessed();
		int filesErr = processor.getErrors();
		StringBuilder result = new StringBuilder();
		result.append(filesErr > 0 ? "@Error@" : "@Success@");
		result.append(" NFSe DFe - ");
		result.append(totalDocs).append(" documentos obtidos em ").append(loops + 1).append(" consulta(s), ");
		result.append(filesOk).append(" processados");
		if (filesErr > 0)
			result.append(", ").append(filesErr).append(" com erro");
		return result.toString();
	}

	/**
	 * 	Get text value from a JSON node, or null
	 */
	private static String getJsonText (JsonNode node, String field)
	{
		if (node == null)
			return null;
		JsonNode child = node.get(field);
		return (child != null && !child.isNull()) ? child.asText() : null;
	}

	/**
	 * 	Get max NSU from existing NFSe DFe records for this org
	 */
	private Long getMaxNSU (int AD_Org_ID)
	{
		String result = DB.getSQLValueString(get_TrxName(),
				"SELECT MAX(LBR_NSU) FROM LBR_NFSeDFe WHERE AD_Org_ID=? AND LBR_NSU IS NOT NULL",
				AD_Org_ID);
		if (result == null || result.isBlank())
			result = "0";
		return Long.valueOf(result);
	}

	/**
	 * 	Get ADN (Ambiente de Distribuição Nacional) host from provider configuration
	 * 	@param tpEnv Environment type
	 * 	@return Hostname for the ADN API (e.g., "adn.nfse.gov.br")
	 */
	private String getADNHost (String tpEnv) throws Exception
	{
		MNFSeProvider provider = new MNFSeProvider (Env.getCtx(), 1120000, null);
		MNFSeProviderURL providerURL = provider.getProvider(tpEnv, null)
				.orElseThrow(() -> new Exception("URL do provedor de NFS-e não encontrada para o ambiente: " + tpEnv));

		URL url = providerURL.getLBR_ADN_URLAsURL();
		if (url == null)
			throw new Exception("URL do ADN (Distribuição Nacional) não configurada no provedor de NFS-e");

		return url.getHost();
	}
}
