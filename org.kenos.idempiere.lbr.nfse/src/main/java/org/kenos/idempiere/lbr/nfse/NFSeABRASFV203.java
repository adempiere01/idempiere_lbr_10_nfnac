package org.kenos.idempiere.lbr.nfse;

import java.io.ByteArrayInputStream;
import java.io.File;
import java.io.IOException;
import java.io.InputStream;
import java.io.UnsupportedEncodingException;
import java.math.BigDecimal;
import java.math.RoundingMode;
import java.sql.Timestamp;
import java.util.Arrays;
import java.util.Calendar;
import java.util.HashMap;
import java.util.List;
import java.util.Map;
import java.util.Optional;
import java.util.Properties;
import java.util.UUID;

import org.adempiere.base.Service;
import org.adempiere.exceptions.AdempiereException;
import org.adempiere.model.POWrapper;
import org.adempiere.report.jasper.JRViewerProvider;
import org.adempierelbr.model.MLBRDigitalCertificate;
import org.adempierelbr.model.MLBRNFConfig;
import org.adempierelbr.model.MLBRNotaFiscal;
import org.adempierelbr.nfse.INFSe;
import org.adempierelbr.nfse.NFSeUtil;
import org.adempierelbr.process.ProcEMailNFe;
import org.adempierelbr.util.NFeUtil;
import org.adempierelbr.util.SignatureUtil;
import org.adempierelbr.util.TextUtil;
import org.adempierelbr.wrapper.I_W_AD_OrgInfo;
import org.apache.xmlbeans.XmlCalendar;
import org.apache.xmlbeans.XmlOptions;
import org.compiere.model.MAttachment;
import org.compiere.model.MAttachmentEntry;
import org.compiere.model.MImage;
import org.compiere.model.MOrgInfo;
import org.compiere.util.CLogger;
import org.compiere.util.Env;
import org.compiere.util.Util;
import org.kenos.idempiere.lbr.base.model.MCity;
import org.kenos.idempiere.lbr.base.model.MNFSeProviderURL;
import org.kenos.idempiere.lbr.base.model.MRegion;
import org.kenos.idempiere.lbr.nfse.api.NfseWSServiceClient;

import br.org.abrasf.nfse.CabecalhoDocument;
import br.org.abrasf.nfse.CabecalhoDocument.Cabecalho;
import br.org.abrasf.nfse.CancelarNfseEnvioDocument;
import br.org.abrasf.nfse.CancelarNfseEnvioDocument.CancelarNfseEnvio;
import br.org.abrasf.nfse.CancelarNfseRespostaDocument;
import br.org.abrasf.nfse.CancelarNfseRespostaDocument.CancelarNfseResposta;
import br.org.abrasf.nfse.CompNfseDocument;
import br.org.abrasf.nfse.ConsultarNfseRpsEnvioDocument;
import br.org.abrasf.nfse.ConsultarNfseRpsEnvioDocument.ConsultarNfseRpsEnvio;
import br.org.abrasf.nfse.ConsultarNfseRpsRespostaDocument;
import br.org.abrasf.nfse.ConsultarNfseRpsRespostaDocument.ConsultarNfseRpsResposta;
import br.org.abrasf.nfse.EnviarLoteRpsSincronoEnvioDocument;
import br.org.abrasf.nfse.EnviarLoteRpsSincronoEnvioDocument.EnviarLoteRpsSincronoEnvio;
import br.org.abrasf.nfse.EnviarLoteRpsSincronoRespostaDocument;
import br.org.abrasf.nfse.EnviarLoteRpsSincronoRespostaDocument.EnviarLoteRpsSincronoResposta;
import br.org.abrasf.nfse.GerarNfseEnvioDocument;
import br.org.abrasf.nfse.GerarNfseEnvioDocument.GerarNfseEnvio;
import br.org.abrasf.nfse.GerarNfseRespostaDocument;
import br.org.abrasf.nfse.GerarNfseRespostaDocument.GerarNfseResposta;
import br.org.abrasf.nfse.ListaMensagemRetornoDocument.ListaMensagemRetorno;
import br.org.abrasf.nfse.ListaMensagemRetornoLoteDocument.ListaMensagemRetornoLote;
import br.org.abrasf.nfse.SubstituirNfseEnvioDocument;
import br.org.abrasf.nfse.SubstituirNfseEnvioDocument.SubstituirNfseEnvio;
import br.org.abrasf.nfse.SubstituirNfseEnvioDocument.SubstituirNfseEnvio.SubstituicaoNfse;
import br.org.abrasf.nfse.SubstituirNfseRespostaDocument;
import br.org.abrasf.nfse.SubstituirNfseRespostaDocument.SubstituirNfseResposta;
import br.org.abrasf.nfse.TcCancelamentoNfse;
import br.org.abrasf.nfse.TcCompNfse;
import br.org.abrasf.nfse.TcContato;
import br.org.abrasf.nfse.TcCpfCnpj;
import br.org.abrasf.nfse.TcDadosServico;
import br.org.abrasf.nfse.TcDadosTomador;
import br.org.abrasf.nfse.TcDeclaracaoPrestacaoServico;
import br.org.abrasf.nfse.TcEndereco;
import br.org.abrasf.nfse.TcIdentificacaoNfse;
import br.org.abrasf.nfse.TcIdentificacaoPrestador;
import br.org.abrasf.nfse.TcIdentificacaoRps;
import br.org.abrasf.nfse.TcIdentificacaoTomador;
import br.org.abrasf.nfse.TcInfDeclaracaoPrestacaoServico;
import br.org.abrasf.nfse.TcInfPedidoCancelamento;
import br.org.abrasf.nfse.TcInfRps;
import br.org.abrasf.nfse.TcLoteRps;
import br.org.abrasf.nfse.TcPedidoCancelamento;
import br.org.abrasf.nfse.TcValoresDeclaracaoServico;
import br.org.abrasf.nfse.TsItemListaServico;
import br.org.abrasf.nfse.TsUf;
import net.sf.jasperreports.engine.JasperExportManager;
import net.sf.jasperreports.engine.JasperFillManager;
import net.sf.jasperreports.engine.JasperPrint;
import net.sf.jasperreports.engine.JasperReport;
import net.sf.jasperreports.engine.data.JRXmlDataSource;
import net.sf.jasperreports.engine.util.JRLoader;

/**
 * NFS-e implementation for cities using the ABRASF standard, version 2.03.
 *
 * <p>Both single ({@link #transmit(MLBRNotaFiscal)}) and lot
 * ({@link #transmit(java.util.Properties, int, String, java.util.List)}) transmissions
 * are synchronous — the final NFS-e data is returned immediately in the web-service
 * response, so {@link #consult(MLBRNotaFiscal)} is never needed after a successful transmit.
 *
 * <p>All web-service request and response payloads are persisted to disk via
 * {@link NFeUtil#saveXML} for troubleshooting.
 *
 * @author Ricardo Santana (Kenos, www.kenos.com.br)
 * @contributor Rogério Feitosa (Kenos, www.kenos.com.br)
 */
public class NFSeABRASFV203 implements INFSe
{
	/** Log				*/
	private static CLogger log = CLogger.getCLogger(NFSeABRASFV203.class);

	/** RPS Type		*/
	public static final Byte TIPO_RPS 			= Byte.valueOf ("1");
	public static final Byte TIPO_NF_CONJUGADA 	= Byte.valueOf ("2");
	public static final Byte TIPO_CUPOM 		= Byte.valueOf ("3");

	/**	Version			*/
	public static final String VERSION 			= "2.03";

	/** Header			*/
	private final Cabecalho header;

	/**	XML Options		*/
	XmlOptions xmlOpt = new XmlOptions();

	/**
	 * Initialises the ABRASF 2.03 header and XML serialisation options.
	 */
	public NFSeABRASFV203()
	{
		//	Header
		CabecalhoDocument cabecalhoDocument = CabecalhoDocument.Factory.newInstance();
		header = cabecalhoDocument.addNewCabecalho();
		header.setVersao(VERSION);
		header.setVersaoDados("");

		//	Use prefix "nfse" for the wrapper namespace so the root becomes <nfse:GerarNfse xmlns:nfse="http://nfse.abrasf.org.br">
		Map<String, String> prefixMap = new HashMap<>();
		prefixMap.put("http://nfse.abrasf.org.br", "nfse");
		xmlOpt.setSaveSuggestedPrefixes(prefixMap);
		xmlOpt.setCharacterEncoding(NFeUtil.NFE_ENCODING);
		xmlOpt.setUseDefaultNamespace();
	}	//	NFSeAbrasfV203

	/**
	 * @deprecated Use {@link #isSingleSynchronous()} and {@link #isLotSynchronous()} instead.
	 */
	@Deprecated
	@Override
	public String getType()
	{
		return TYPE_SYNCHRONOUS;
	}	//	getType

	/**
	 * Always returns {@code true}: ABRASF 2.03 uses {@code gerarNfse} / {@code substituirNfse},
	 * which return the NFS-e immediately — no polling via {@link #consult(MLBRNotaFiscal)} needed.
	 */
	@Override
	public boolean isSingleSynchronous()
	{
		return true;
	}	//	isSingleSynchronous

	/**
	 * Always returns {@code true}: ABRASF 2.03 uses {@code recepcionarLoteRpsSincrono},
	 * which returns all NFS-e data immediately — no polling via
	 * {@link #consult(java.util.Properties, int, String, java.util.List)} needed.
	 */
	@Override
	public boolean isLotSynchronous()
	{
		return true;
	}	//	isLotSynchronous

	/**
	 * Always returns {@code true}: ABRASF 2.03 supports batch transmission via
	 * {@code recepcionarLoteRpsSincrono}.
	 */
	@Override
	public boolean isSupportsLotTransmit()
	{
		return true;
	}	//	isSupportsLotTransmit

	/**
	 * Builds, validates, and signs the {@code GerarNfseEnvio} XML for a single NFS-e.
	 * Tax data is loaded and validated via {@link ServiceTaxWrapper}.
	 * The serialised XML is saved to disk via {@link NFeUtil#saveXML} before being returned.
	 *
	 * @param nf the Nota Fiscal to serialise
	 * @return signed XML bytes encoded as {@link NFeUtil#NFE_ENCODING}, or {@code null} when
	 *         the service description is blank
	 * @throws AdempiereException on tax validation failure or signature error
	 */
	@Override
	public byte[] getXML(MLBRNotaFiscal nf)
	{
		int p_AD_Org_ID = nf.getAD_Org_ID();

		MOrgInfo orgInf = MOrgInfo.get (nf.getCtx(), p_AD_Org_ID, null);
		I_W_AD_OrgInfo woi = POWrapper.create(orgInf, I_W_AD_OrgInfo.class);

		Calendar cal = Calendar.getInstance();
		cal.setTimeInMillis (nf.getDateDoc().getTime());

		Calendar xmlCal = new XmlCalendar ();
		xmlCal.set(Calendar.YEAR, 			cal.get (Calendar.YEAR));
		xmlCal.set(Calendar.MONTH, 			cal.get (Calendar.MONTH));
		xmlCal.set(Calendar.DAY_OF_MONTH, 	cal.get (Calendar.DAY_OF_MONTH));

		//	Load and validate taxes via the shared wrapper
		ServiceTaxWrapper taxData = new ServiceTaxWrapper(nf);
		if (!taxData.isValid())
		{
			nf.setErrorMsg(taxData.getValidationErrorMessage());
			throw new AdempiereException(taxData.getValidationErrorMessage());
		}

		GerarNfseEnvioDocument nfseDoc = GerarNfseEnvioDocument.Factory.newInstance();
		GerarNfseEnvio envio = nfseDoc.addNewGerarNfseEnvio();
		TcDeclaracaoPrestacaoServico rps = envio.addNewRps();
		TcInfDeclaracaoPrestacaoServico infDPS = rps.addNewInfDeclaracaoPrestacaoServico();
		infDPS.setId("1");

		TcInfRps infRPS = infDPS.addNewRps();
		TcIdentificacaoRps indRPS = infRPS.addNewIdentificacaoRps();
		indRPS.setNumero(new BigDecimal(nf.getDocumentNo()).longValue());
		indRPS.setSerie(nf.getlbr_NFSerie());
		indRPS.setTipo((byte)1);
		infRPS.setDataEmissao(xmlCal);
		infRPS.setStatus((byte)1);
		infRPS.setId("2");

		infDPS.setCompetencia(xmlCal);

		//	Prestador
		TcIdentificacaoPrestador prestador = infDPS.addNewPrestador();
		TcCpfCnpj cpfcnpjPrestador = prestador.addNewCpfCnpj();
		cpfcnpjPrestador.setCnpj(TextUtil.toNumeric(nf.getlbr_CNPJ()));

		if (nf.getlbr_OrgCCM() != null && !nf.getlbr_OrgCCM().isEmpty())
			prestador.setInscricaoMunicipal(TextUtil.toNumeric(nf.getlbr_OrgCCM()));

		//	Tomador
		TcDadosTomador dadosTomador = infDPS.addNewTomador();
		TcIdentificacaoTomador tomador = dadosTomador.addNewIdentificacaoTomador();
		TcCpfCnpj cpfcnpjTomador = tomador.addNewCpfCnpj();

		if (MLBRNotaFiscal.LBR_BPTYPEBR_PJ_LegalEntity.equals(nf.getlbr_BPTypeBR()))
			cpfcnpjTomador.setCnpj(TextUtil.toNumeric(nf.getlbr_BPCNPJ()));
		else
			cpfcnpjTomador.setCpf(TextUtil.toNumeric(nf.getlbr_BPCNPJ()));

		if (nf.getlbr_BPCity() != null && nf.getlbr_BPCity().equals(nf.getlbr_OrgCity())
				&& nf.getBPartner().get_ValueAsString("LBR_CCM") != null
				&& !nf.getBPartner().get_ValueAsString("LBR_CCM").isEmpty())
			tomador.setInscricaoMunicipal(TextUtil.toNumeric(nf.getBPartner().get_ValueAsString("LBR_CCM")));

		dadosTomador.setRazaoSocial(Util.deleteAccents(nf.getBPName()));
		TcEndereco endTomador = dadosTomador.addNewEndereco();
		endTomador.setEndereco(Util.deleteAccents(nf.getlbr_BPAddress1()));
		String numEndereco = TextUtil.toNumeric(nf.getlbr_BPAddress2());
		endTomador.setNumero(numEndereco != null && !numEndereco.isEmpty() ? numEndereco : "S/N");
		endTomador.setBairro(Util.deleteAccents(nf.getlbr_BPAddress3()));
		endTomador.setCodigoMunicipio(nf.getlbr_BPCityCode());
		endTomador.setCep(TextUtil.toNumeric (nf.getlbr_BPPostal()));
		endTomador.setUf(TsUf.Enum.forString(nf.getlbr_BPRegion()));
		if (nf.getlbr_CountryCode() != null)
			endTomador.setCodigoPais(nf.getlbr_CountryCode().substring(1));

		TcContato contatoTomador = dadosTomador.addNewContato();
		if (nf.getlbr_BPPhone() != null && !nf.getlbr_BPPhone().isEmpty())
			contatoTomador.setTelefone(TextUtil.toNumeric(nf.getlbr_BPPhone()));
		String eMailNFe = nf.getBPartner().get_ValueAsString("LBR_EMailNFe");
		if (eMailNFe != null && !eMailNFe.isEmpty() && eMailNFe.length() <= 80)
			contatoTomador.setEmail(eMailNFe);

		//	Service description: prefer nf.getDescription(); otherwise concatenate line product names
		String descricaoServico = nf.getDescription();
		if (descricaoServico == null || descricaoServico.isBlank())
		{
			StringBuilder sb = new StringBuilder();
			for (org.adempierelbr.model.MLBRNotaFiscalLine nfl : nf.getLines())
			{
				if (!nfl.islbr_IsService() || nfl.getProductName() == null || nfl.getProductName().isEmpty())
					continue;
				if (sb.length() > 0 && sb.indexOf(nfl.getProductName()) == -1)
					sb.append(". ").append(nfl.getProductName());
				else if (sb.length() == 0)
					sb.append(nfl.getProductName());
			}
			descricaoServico = sb.toString();
		}

		if (descricaoServico == null || descricaoServico.length() < 5)
		{
			nf.setErrorMsg("Impossível gerar XML NFS-e. Discriminação dos serviços muito curta ou em branco.");
			return null;
		}

		TcDadosServico dadosServico = infDPS.addNewServico();
		dadosServico.setDiscriminacao(descricaoServico.replace("\n", ". ").replaceAll("\\s+", " ").replaceAll("\\.+", ".").trim());
		dadosServico.setItemListaServico(TsItemListaServico.Enum.forString(taxData.getServiceCode()));
		dadosServico.setIssRetido(taxData.isRetainedISS() ? (byte) 1 : (byte) 2);

		//	Check CNAE
		String cnae = TextUtil.toNumeric(nf.getlbr_CNAE());
		if (cnae != null && !cnae.isBlank())
			dadosServico.setCodigoCnae(Integer.parseInt (TextUtil.rPad (cnae, '0', 9)));

		//	Service city — prefer wrapper's consolidated city code; fallback to org city
		int serviceCityCode = parseCityCode(taxData.getCityCode());
		if (serviceCityCode <= 0)
			serviceCityCode = new MCity(Env.getCtx(), nf.getOrg_Location().getC_City_ID(), null).getlbr_CityCode();
		dadosServico.setCodigoMunicipio(serviceCityCode);
		dadosServico.setMunicipioIncidencia(serviceCityCode);

		//	ExigibilidadeISS: use ISS CST (1=Exigível, 2=Não Incidência, 3=Isenção, 4=Exportação,
		//	5=Imunidade, 6=Suspensa p/ Decisão Judicial, 7=Suspensa p/ Processo Administrativo)
		byte exigibilidade = 1;
		String issCst = taxData.getISSIndicator();
		if (issCst != null && !issCst.isBlank())
		{
			try
			{
				byte cst = Byte.parseByte(issCst.trim());
				if (cst >= 1 && cst <= 7)
					exigibilidade = cst;
			}
			catch (NumberFormatException ignored) {}
		}
		dadosServico.setExigibilidadeISS(exigibilidade);

		//	Valores
		TcValoresDeclaracaoServico valores = dadosServico.addNewValores();
		valores.setValorServicos(nf.getlbr_ServiceTotalAmt());
		valores.setValorDeducoes(BigDecimal.ZERO);

		valores.setValorPis(absBD(taxData.getPISAmt()));
		valores.setValorCofins(absBD(taxData.getCOFINSAmt()));
		valores.setValorInss(absBD(taxData.getINSSAmt()));
		valores.setValorIr(absBD(taxData.getIRAmt()));
		valores.setValorCsll(absBD(taxData.getCSLLAmt()));
		valores.setOutrasRetencoes(BigDecimal.ZERO);
		valores.setValTotTributos(absBD(nf.getlbr_vTotTrib()));
		valores.setDescontoIncondicionado(BigDecimal.ZERO);
		valores.setDescontoCondicionado(nf.getDiscountAmt());

		//	Optante do Simples Nacional
		boolean isSimplesNacional = "S".equals(woi.getLBR_TaxRegime());
		infDPS.setOptanteSimplesNacional(isSimplesNacional ? (byte)1 : (byte)2);

		//	Aliquota — only informed when ISS has a non-zero rate and is not a retained-SN scenario
		BigDecimal issRate = taxData.getISSRate();
		if (issRate != null && issRate.signum() > 0 && !(isSimplesNacional && taxData.isRetainedISS()))
			valores.setAliquota(issRate);

		infDPS.setIncentivoFiscal((byte)2);

		try
		{
			NFeUtil.validate(nfseDoc);
			//
			MLBRDigitalCertificate.setCertificate(nf.getCtx(), p_AD_Org_ID);
			SignatureUtil su = new SignatureUtil(orgInf, SignatureUtil.OUTROS, "InfDeclaracaoPrestacaoServico");
			su.sign(nfseDoc, nfseDoc.getGerarNfseEnvio().getRps().newCursor());
			String xmlText = NFSeUtil.toXml(nfseDoc, NFSeUtil.MODE_CLEAN_NAMESPACE);
			NFeUtil.saveXML(String.valueOf(p_AD_Org_ID), NFeUtil.KIND_NFSE, NFeUtil.MESSAGE_XML, nf.getDocumentNo(), xmlText);
			return xmlText.getBytes(NFeUtil.NFE_ENCODING);
		}
		catch (Exception e)
		{
			nf.setErrorMsg(e.toString());
			nf.saveEx();
			throw new AdempiereException(e.getMessage());
		}
	}	//	getXML

	/**
	 * Not used by this implementation — ABRASF 2.03 transmits directly via web service.
	 *
	 * @return always {@code null}
	 */
	@Override
	public StringBuilder getRPS(List<MLBRNotaFiscal> nfs) throws Exception
	{
		return null;
	}	//	getRPS

	/**
	 * Resolves the ABRASF 2.03 SOAP endpoint URL from {@link MNFSeProviderURL}.
	 * Requires a valid {@link MLBRNFConfig} for the NF's organisation and model.
	 *
	 * @param nf the Nota Fiscal whose org/model/env determine the URL
	 * @return trimmed endpoint URL
	 * @throws AdempiereException when no config or URL is found
	 */
	private String getEndpointURL(MLBRNotaFiscal nf) throws Exception
	{
		MLBRNFConfig config = MLBRNFConfig.get(nf.getAD_Org_ID(), nf.getlbr_NFModel());
		if (config == null)
			throw new AdempiereException("Configuração de NFS-e não encontrada para a organização");

		String env = Optional.ofNullable(nf.getlbr_NFeEnv()).orElse(config.getlbr_NFeEnv());
		Timestamp date = nf.getDateDoc();

		MNFSeProviderURL providerURL = config.getProvider(env, date)
				.orElseThrow(() -> new AdempiereException("URL do provedor de NFS-e não encontrada para o ambiente: " + env));

		String url = providerURL.getURL();
		if (url == null || url.isBlank())
			throw new AdempiereException("URL do provedor de NFS-e está vazia");
		return url.trim();
	}	//	getEndpointURL

	/**
	 * Transmits a single NFS-e synchronously.
	 *
	 * <p>When the NF references a prior NFS-e ({@code getRef_NotaFiscal_ID() > 0} and the
	 * prior NFS-e number is set), calls {@code substituirNfse}; otherwise calls {@code gerarNfse}.
	 * On success the NFS-e number, verification code and issuing date are persisted via
	 * {@link #setProtocol(MLBRNotaFiscal, TcCompNfse)} and an e-mail is queued.
	 * Both the request and the raw response are saved via {@link NFeUtil#saveXML}.
	 *
	 * @param nf the Nota Fiscal to transmit
	 * @return {@code true} on success
	 * @throws Exception on web-service or protocol error
	 */
	@Override
	public boolean transmit (MLBRNotaFiscal nf) throws Exception
	{
		log.info ("NFSETransmit Process");

		byte[] xmlData = nf.getAttachmentData("xml");
		if (xmlData == null || xmlData.length == 0)
			xmlData = getXML (nf);

		String xml = new String (xmlData, NFeUtil.NFE_ENCODING);

		MLBRDigitalCertificate.setCertificate (Env.getCtx(), nf.getAD_Org_ID());

		String url = getEndpointURL(nf);

		ListaMensagemRetorno listaMensagemRetorno = null;
		TcCompNfse compNfse = null;

		MOrgInfo orgInf = MOrgInfo.get (nf.getCtx(), nf.getAD_Org_ID(), null);

		if (nf.getRef_NotaFiscal_ID() > 0 && nf.getRef_NotaFiscal().getlbr_NFENo() != null)
		{
			SubstituirNfseEnvioDocument document = SubstituirNfseEnvioDocument.Factory.newInstance();
			SubstituirNfseEnvio substituirNfseEnvio = document.addNewSubstituirNfseEnvio();
			SubstituicaoNfse substituicaoNfse = substituirNfseEnvio.addNewSubstituicaoNfse();

			TcPedidoCancelamento pedido = substituicaoNfse.addNewPedido();
			TcInfPedidoCancelamento infCancelOrder = pedido.addNewInfPedidoCancelamento();
			infCancelOrder.setCodigoCancelamento((byte) 1);
			infCancelOrder.setId(UUID.randomUUID().toString());

			TcIdentificacaoNfse identNfse = infCancelOrder.addNewIdentificacaoNfse();
			identNfse.setNumero(new BigDecimal(nf.getRef_NotaFiscal().getlbr_NFENo()).longValue());

			MRegion cityRegion = MRegion.getBrazilRegion(nf.getCtx(), nf.getlbr_OrgRegion());
			MCity city = MCity.getCity (nf.getCtx(), cityRegion.getC_Region_ID(), nf.getlbr_OrgCity());

			identNfse.setCodigoMunicipio(city.getlbr_CityCode());
			identNfse.setInscricaoMunicipal(TextUtil.toNumeric(nf.getlbr_OrgCCM()));

			TcCpfCnpj cpfcnpjPrestador = identNfse.addNewCpfCnpj();
			cpfcnpjPrestador.setCnpj(TextUtil.toNumeric(nf.getlbr_CNPJ()));

			substituicaoNfse.setRps(GerarNfseEnvioDocument.Factory.parse(xml).getGerarNfseEnvio().getRps());

			SignatureUtil signUtil = new SignatureUtil (orgInf, SignatureUtil.OUTROS, "InfPedidoCancelamento");
			signUtil.sign (document, pedido.newCursor());

			NfseWSServiceClient client = new NfseWSServiceClient(url);
			String substXml = NFSeUtil.toXml(document, NFSeUtil.MODE_CLEAN_NAMESPACE);
			NFeUtil.saveXML(String.valueOf(nf.getAD_Org_ID()), NFeUtil.KIND_NFSE, NFeUtil.MESSAGE_REQ_AUTORIZE, nf.getDocumentNo(), substXml);
			String rawSubstResult = client.substituirNfse(substXml);
			log.info(rawSubstResult);
			NFeUtil.saveXML(String.valueOf(nf.getAD_Org_ID()), NFeUtil.KIND_NFSE, NFeUtil.MESSAGE_RET_AUTORIZE, nf.getDocumentNo(), rawSubstResult);

			String substResult = toAbrasfXml(rawSubstResult, "SubstituirNfseResposta");
			SubstituirNfseResposta resposta = SubstituirNfseRespostaDocument.Factory.parse(substResult).getSubstituirNfseResposta();
			listaMensagemRetorno = resposta.getListaMensagemRetorno();
			if (resposta.getRetSubstituicao() != null)
				compNfse = resposta.getRetSubstituicao().getNfseSubstituidora().getCompNfse();

			if (nf.getRef_NotaFiscal_ID() > 0 && compNfse != null)
			{
				MLBRNotaFiscal nfc = new MLBRNotaFiscal (nf.getCtx(), nf.getRef_NotaFiscal_ID(), nf.get_TrxName());
				setCancel(nfc, null, "NF Substituída pelo RPS: " + nf.getDocumentNo() + ", NFS-e: " + compNfse.getNfse().getInfNfse().getNumero());
			}
		}
		else
		{
			NfseWSServiceClient client = new NfseWSServiceClient(url);
			NFeUtil.saveXML(String.valueOf(nf.getAD_Org_ID()), NFeUtil.KIND_NFSE, NFeUtil.MESSAGE_REQ_AUTORIZE, nf.getDocumentNo(), xml);
			String rawResult = client.gerarNfse(xml);
			log.info(rawResult);
			NFeUtil.saveXML(String.valueOf(nf.getAD_Org_ID()), NFeUtil.KIND_NFSE, NFeUtil.MESSAGE_RET_AUTORIZE, nf.getDocumentNo(), rawResult);

			//	Server returns <nfse:GerarNfseResponse>...<GerarNfseResposta>...</GerarNfseResposta>...</nfse:GerarNfseResponse>
			//	XmlBeans needs <GerarNfseResposta xmlns="http://www.abrasf.org.br/nfse.xsd">
			String result = toAbrasfXml(rawResult, "GerarNfseResposta");

			GerarNfseResposta resposta = GerarNfseRespostaDocument.Factory.parse(result).getGerarNfseResposta();
			listaMensagemRetorno = resposta.getListaMensagemRetorno();
			if (resposta.getListaNfse() != null)
				compNfse = resposta.getListaNfse().getCompNfse();
		}

		StringBuilder msgRetorno = new StringBuilder ();
		if (listaMensagemRetorno != null)
		{
			Arrays.asList(listaMensagemRetorno.getMensagemRetornoArray())
				.forEach(msg -> {
					msgRetorno
						.append("Cod=").append(msg.getCodigo())
						.append(", Correção=").append(msg.getCorrecao())
						.append(", Msg=").append(msg.getMensagem())
						.append("\n");
				});
			log.warning("NFS-e " + nf.toString() + " - " + msgRetorno.toString());
			nf.setErrorMsg(msgRetorno.toString());
			nf.save();
		}

		if (compNfse != null
				&& !compNfse.getNfse().getInfNfse().getCodigoVerificacao().isEmpty())
		{
			setProtocol (nf, compNfse);
			ProcEMailNFe.sendEmailNFeThread (nf, false);
		}
		else
			throw new Exception (msgRetorno.toString());

		return true;
	}	//	transmit

	/**
	 * Stores the issued NFS-e data on the NF record and saves the {@code CompNfse} XML as
	 * an attachment. When the NFS-e has already been cancelled, sets the NF to voided.
	 *
	 * @param nf      the Nota Fiscal to update
	 * @param infNfse the issued NFS-e component returned by the municipality
	 */
	private void setProtocol (MLBRNotaFiscal nf, TcCompNfse infNfse)
	{
		nf.setlbr_NFeProt(infNfse.getNfse().getInfNfse().getCodigoVerificacao());
		nf.setDateTrx(new Timestamp (infNfse.getNfse().getInfNfse().getDataEmissao().getTimeInMillis()));
		nf.setlbr_NFENo(String.valueOf(infNfse.getNfse().getInfNfse().getNumero()));

		if (infNfse.getNfseCancelamento() != null)
		{
			nf.setIsCancelled(true);
			nf.setDocStatus(MLBRNotaFiscal.DOCSTATUS_Voided);
			nf.setDocAction(MLBRNotaFiscal.ACTION_None);
		}
		nf.save();

		if (nf.getAttachment (true) != null)
			nf.getAttachment ().delete (true);

		nf.getAttachment(true);
		MAttachment attachNFe = nf.createAttachment();
		try
		{
			CompNfseDocument document = CompNfseDocument.Factory.newInstance();
			document.setCompNfse(infNfse);
			attachNFe.addEntry("NFSe_" + nf.getlbr_NFENo() + "_RPS_" + nf.getDocumentNo() + "-dst.xml", document.xmlText().getBytes(NFeUtil.NFE_ENCODING));
			attachNFe.save();
		}
		catch (UnsupportedEncodingException e)
		{
			e.printStackTrace();
		}
	}	//	setProtocol

	/**
	 * Transmits a batch of NFS-e synchronously via {@code recepcionarLoteRpsSincrono}.
	 *
	 * <p>Builds and signs a {@code EnviarLoteRpsSincronoEnvio} lot with all RPS, submits it
	 * and reconciles the response back to each NF via {@link #setProtocol(MLBRNotaFiscal, TcCompNfse)}.
	 * Because the operation is synchronous, calling
	 * {@link #consult(java.util.Properties, int, String, java.util.List)} after this method is
	 * not necessary. Both the lot request and raw response are saved via {@link NFeUtil#saveXML}.
	 *
	 * @param ctx       execution context
	 * @param AD_Org_ID transmitting organisation
	 * @param trxName   active transaction name
	 * @param nfs       list of Notas Fiscais to include in the lot
	 * @return {@code true} when every NF in the lot received an NFS-e number
	 * @throws Exception on web-service or signature error
	 */
	@Override
	public boolean transmit (Properties ctx, int AD_Org_ID, String trxName, List<MLBRNotaFiscal> nfs) throws Exception
	{
		log.info ("NFSETransmit Batch Process");

		if (nfs == null || nfs.isEmpty())
			return false;

		MLBRNotaFiscal first = nfs.get(0);
		MOrgInfo orgInf = MOrgInfo.get (ctx, AD_Org_ID, trxName);

		//	Index RPS-number → NF to reconcile the sync batch response
		Map<Long, MLBRNotaFiscal> nfByRps = new HashMap<>();

		EnviarLoteRpsSincronoEnvioDocument document = EnviarLoteRpsSincronoEnvioDocument.Factory.newInstance();
		EnviarLoteRpsSincronoEnvio envio = document.addNewEnviarLoteRpsSincronoEnvio();
		TcLoteRps lote = envio.addNewLoteRps();

		String loteId = "lote" + System.currentTimeMillis();
		lote.setId(loteId);
		lote.setVersao("2.03");
		lote.setNumeroLote(System.currentTimeMillis() % 1_000_000_000_000L);

		TcCpfCnpj cpfcnpjPrestador = lote.addNewCpfCnpj();
		cpfcnpjPrestador.setCnpj(TextUtil.toNumeric(first.getlbr_CNPJ()));

		if (first.getlbr_OrgCCM() != null && !first.getlbr_OrgCCM().isEmpty())
			lote.setInscricaoMunicipal(TextUtil.toNumeric(first.getlbr_OrgCCM()));

		lote.setQuantidadeRps(nfs.size());
		TcLoteRps.ListaRps listaRps = lote.addNewListaRps();

		//	Each RPS is already signed individually by getXML; parse and attach
		TcDeclaracaoPrestacaoServico[] rpsArray = new TcDeclaracaoPrestacaoServico[nfs.size()];
		for (int i = 0; i < nfs.size(); i++)
		{
			MLBRNotaFiscal nf = nfs.get(i);
			byte[] xmlData = nf.getAttachmentData("xml");
			if (xmlData == null || xmlData.length == 0)
				xmlData = getXML (nf);

			//	Fix namespace, the namespace is omitted from XML so CG can validate the signature
			String xmlStr = new String(xmlData, NFeUtil.NFE_ENCODING)
					.replaceFirst("<GerarNfseEnvio(?:\\s+xmlns=\"[^\"]*\")?",
							"<GerarNfseEnvio xmlns=\"http://www.abrasf.org.br/nfse.xsd\"");
			GerarNfseEnvioDocument nfseDoc = GerarNfseEnvioDocument.Factory.parse(xmlStr);
			rpsArray[i] = nfseDoc.getGerarNfseEnvio().getRps();
			nfByRps.put(new BigDecimal(nf.getDocumentNo()).longValue(), nf);
		}
		listaRps.setRpsArray(rpsArray);

		MLBRDigitalCertificate.setCertificate (ctx, AD_Org_ID);
		SignatureUtil signUtil = new SignatureUtil (orgInf, SignatureUtil.OUTROS, "LoteRps");
		signUtil.sign (document, envio.newCursor());
//		NFeUtil.validate (document, signUtil);

		String url = getEndpointURL(first);
		NfseWSServiceClient client = new NfseWSServiceClient(url);
		String xml = NFSeUtil.toXml(document, NFSeUtil.MODE_CLEAN_NAMESPACE);
		System.out.println(xml);
		NFeUtil.saveXML(String.valueOf(AD_Org_ID), NFeUtil.KIND_NFSE, NFeUtil.MESSAGE_REQ_AUTORIZE, loteId, xml);
		String rawLoteResult = client.recepcionarLoteRpsSincrono(xml);
		log.info(rawLoteResult);
		NFeUtil.saveXML(String.valueOf(AD_Org_ID), NFeUtil.KIND_NFSE, NFeUtil.MESSAGE_RET_AUTORIZE, loteId, rawLoteResult);

		String loteResult = toAbrasfXml(rawLoteResult, "EnviarLoteRpsSincronoResposta");
		EnviarLoteRpsSincronoResposta resposta = EnviarLoteRpsSincronoRespostaDocument.Factory.parse(loteResult).getEnviarLoteRpsSincronoResposta();

		//	Lot-level errors apply to every NF in the batch
		StringBuilder lotMsg = new StringBuilder();
		ListaMensagemRetorno lotaMsgs = resposta.getListaMensagemRetorno();
		if (lotaMsgs != null)
		{
			Arrays.asList(lotaMsgs.getMensagemRetornoArray())
				.forEach(msg -> lotMsg
						.append("Cod=").append(msg.getCodigo())
						.append(", Correção=").append(msg.getCorrecao())
						.append(", Msg=").append(msg.getMensagem())
						.append("\n"));
		}
		ListaMensagemRetornoLote lotaMsgsLote = resposta.getListaMensagemRetornoLote();
		if (lotaMsgsLote != null)
		{
			Arrays.asList(lotaMsgsLote.getMensagemRetornoArray())
				.forEach(msg -> lotMsg
						.append("Cod=").append(msg.getCodigo())
						.append(", IdRps=").append(msg.getIdentificacaoRps() != null ? msg.getIdentificacaoRps().getNumero() : "")
						.append(", Msg=").append(msg.getMensagem())
						.append("\n"));
		}
		if (lotMsg.length() > 0)
		{
			log.warning("NFS-e Lote " + loteId + " - " + lotMsg);
			for (MLBRNotaFiscal nf : nfs)
			{
				nf.setErrorMsg(lotMsg.toString());
				nf.save();
			}
		}

		boolean allSuccess = true;
		if (resposta.getListaNfse() != null)
		{
			for (TcCompNfse compNfse : resposta.getListaNfse().getCompNfseArray())
			{
				if (compNfse == null
						|| compNfse.getNfse() == null
						|| compNfse.getNfse().getInfNfse() == null
						|| compNfse.getNfse().getInfNfse().getCodigoVerificacao() == null
						|| compNfse.getNfse().getInfNfse().getCodigoVerificacao().isEmpty())
					continue;

				Long rpsNo = null;
				try
				{
					rpsNo = compNfse.getNfse().getInfNfse()
							.getDeclaracaoPrestacaoServico()
							.getInfDeclaracaoPrestacaoServico()
							.getRps().getIdentificacaoRps().getNumero();
				}
				catch (Exception e)
				{
					log.warning("Could not extract RPS number from NFS-e response: " + e.getMessage());
				}

				MLBRNotaFiscal match = rpsNo != null ? nfByRps.remove(rpsNo) : null;
				if (match == null)
				{
					log.warning("NFS-e retornada sem RPS correspondente no lote: " + rpsNo);
					continue;
				}

				setProtocol (match, compNfse);
				ProcEMailNFe.sendEmailNFeThread (match, false);
			}
		}

		if (!nfByRps.isEmpty())
		{
			allSuccess = false;
			for (MLBRNotaFiscal pending : nfByRps.values())
				log.warning("NFS-e não retornada no lote para RPS " + pending.getDocumentNo());
		}

		return allSuccess;
	}	//	transmit

	/**
	 * Consults an NFS-e by RPS number via {@code consultarNfsePorRps}.
	 *
	 * <p>Provided for completeness; under normal ABRASF 2.03 operation this method is not
	 * called because {@link #transmit(MLBRNotaFiscal)} is synchronous and already stores the
	 * protocol. Both the request and raw response are saved via {@link NFeUtil#saveXML}.
	 *
	 * @param nf the Nota Fiscal whose RPS number is used to query
	 * @return {@code true} when the NFS-e is found and the protocol is updated
	 * @throws AdempiereException when the municipality returns no valid NFS-e
	 */
	@Override
	public boolean consult (MLBRNotaFiscal nf) throws Exception
	{
		log.info ("NFSE Consult Process");

		ConsultarNfseRpsEnvioDocument document = ConsultarNfseRpsEnvioDocument.Factory.newInstance();
		ConsultarNfseRpsEnvio rpsEnvio = document.addNewConsultarNfseRpsEnvio();
		TcIdentificacaoRps identificacaoRps = rpsEnvio.addNewIdentificacaoRps();
		identificacaoRps.setNumero(Long.valueOf(nf.getDocumentNo()));
		identificacaoRps.setSerie(nf.getlbr_NFSerie());
		identificacaoRps.setTipo(TIPO_RPS);

		TcIdentificacaoPrestador prestador = rpsEnvio.addNewPrestador();
		TcCpfCnpj cpfcnpjPrestador = prestador.addNewCpfCnpj();
		cpfcnpjPrestador.setCnpj(TextUtil.toNumeric(nf.getlbr_CNPJ()));

		if (nf.getlbr_OrgCCM() != null && !nf.getlbr_OrgCCM().isEmpty())
			prestador.setInscricaoMunicipal(TextUtil.toNumeric(nf.getlbr_OrgCCM()));

		MLBRDigitalCertificate.setCertificate (Env.getCtx(), nf.getAD_Org_ID());

		String url = getEndpointURL(nf);
		NfseWSServiceClient client = new NfseWSServiceClient(url);
		String consultXml = NFSeUtil.toXml(document, NFSeUtil.MODE_CLEAN_NAMESPACE);
		NFeUtil.saveXML(String.valueOf(nf.getAD_Org_ID()), NFeUtil.KIND_NFSE, NFeUtil.MESSAGE_REQ_CONSULT, nf.getDocumentNo(), consultXml);
		String rawResult = client.consultarNfsePorRps(consultXml);
		log.info(rawResult);
		NFeUtil.saveXML(String.valueOf(nf.getAD_Org_ID()), NFeUtil.KIND_NFSE, NFeUtil.MESSAGE_RET_CONSULT, nf.getDocumentNo(), rawResult);

		String result = toAbrasfXml(rawResult, "ConsultarNfseRpsResposta");
		ConsultarNfseRpsResposta resposta = ConsultarNfseRpsRespostaDocument.Factory.parse(result).getConsultarNfseRpsResposta();

		ListaMensagemRetorno listaMensagemRetorno = resposta.getListaMensagemRetorno();
		if (listaMensagemRetorno != null)
		{
			StringBuilder msgRetorno = new StringBuilder ();
			Arrays.asList(listaMensagemRetorno.getMensagemRetornoArray())
				.forEach(msg -> {
					msgRetorno
						.append("Cod=").append(msg.getCodigo())
						.append(", Correção=").append(msg.getCorrecao())
						.append(", Msg=").append(msg.getMensagem())
						.append("\n");
				});
			log.warning("NFS-e " + nf.toString() + " - " + msgRetorno.toString());
			nf.setErrorMsg(msgRetorno.toString());
			nf.save();
		}

		if (resposta.getCompNfse() != null
				&& !resposta.getCompNfse().getNfse().getInfNfse().getCodigoVerificacao().isEmpty())
		{
			setProtocol (nf, resposta.getCompNfse());
		}
		else
			throw new AdempiereException("Erro ao Consultar NFS-e");

		return true;
	}	//	consult

	/**
	 * Not implemented — replacement is handled inside {@link #transmit(MLBRNotaFiscal)}
	 * when the NF references a prior NFS-e.
	 *
	 * @return always {@code false}
	 */
	@Override
	public boolean replace (MLBRNotaFiscal nf) throws Exception
	{
		return false;
	}	//	replace

	/**
	 * Not needed — ABRASF 2.03 lot transmissions are synchronous.
	 *
	 * @return always {@code false}
	 */
	@Override
	public boolean consult(Properties ctx, int AD_Org_ID, String trxName, List<MLBRNotaFiscal> nfs)throws Exception
	{
		return false;
	}	//	consult

	/**
	 * Opens an on-screen preview of the NFS-e Jasper report.
	 *
	 * @param nf the Nota Fiscal to print
	 * @return {@code "@Success@"} on success, or {@code "@Error@ <message>"} on failure
	 */
	@Override
	public String printNFSe(MLBRNotaFiscal nf)
	{
		log.fine("start printNFSe");

		try
		{
			JasperPrint jasperPrint = getReport (nf);
			JRViewerProvider viewerLauncher = Service.locator().locate(JRViewerProvider.class).getService();
			viewerLauncher.openViewer (jasperPrint, "Impressão de NFS-e para a Cidade de " + nf.getlbr_OrgCity());
		}
		catch (Exception e)
		{
			return "@Error@ " + e.getMessage();
		}

		return "@Success@";
	}	//	printNFSe

	/**
	 * Exports the NFS-e Jasper report as a temporary PDF file.
	 *
	 * @param nf the Nota Fiscal to export
	 * @return PDF file, or {@code null} on error
	 */
	@Override
	public File getPDF(MLBRNotaFiscal nf)
	{
		log.fine("start getPDF");

		File PDF = null;
		try
		{
			JasperPrint jasperPrint = getReport (nf);
			PDF = File.createTempFile("NFSe" + nf.getlbr_NFENo() + "-", ".pdf");
    		JasperExportManager.exportReportToPdfFile(jasperPrint, PDF.getAbsolutePath());
		}
		catch (Exception e)
		{
			e.printStackTrace();
		}
		return PDF;
	}	//	getPDF

	/**
	 * Fills the {@code ImpressaoNFSEABRASF203} Jasper report with data from the
	 * {@code *-dst.xml} attachment of the NF.
	 *
	 * @param nf the Nota Fiscal whose attachment contains the issued CompNfse XML
	 * @return filled {@link JasperPrint} ready for preview or export
	 * @throws Exception when the attachment or report resource is missing
	 */
	private JasperPrint getReport (MLBRNotaFiscal nf) throws Exception
	{
		log.fine("start getReport");

		InputStream is = null;
		MImage img = MImage.get(Env.getCtx(), MOrgInfo.get(Env.getCtx(), nf.getAD_Org_ID(), nf.get_TrxName()).getLogo_ID());
		InputStream xml = null;
		MAttachment att = null;

		try
		{
			Map<String, Object> map = new HashMap<String, Object>();

			att = nf.getAttachment (true);

			if (att == null || att.getEntryCount() == 0)
				throw new Exception ("Arquivo XML não encontrado para impressão");

			MAttachmentEntry[] entries = att.getEntries();

			for (MAttachmentEntry entry : entries)
			{
				if (entry.getName().endsWith("dst.xml"))
				{
					xml = entry.getInputStream();
					break;
				}
			}

			if (xml == null)
				throw new Exception ("Arquivo XML não foi encontrado");

			if (img.getBinaryData() != null)
			{
				is = new ByteArrayInputStream (img.getBinaryData());
				map.put("logotipo", is);
			}

			if (nf.getlbr_OrgCity() != null && !nf.getlbr_OrgCity().isEmpty())
			{
				map.put("municipioprestador", nf.getlbr_OrgCity());
				map.put("orgaogerador", nf.getlbr_OrgCity());
			}

			if (nf.getlbr_BPCity() != null && !nf.getlbr_BPCity().isEmpty())
				map.put("municipiotomador", nf.getlbr_BPCity());

			map.put("docstatus", nf.getDocStatus());

			ClassLoader cl = getClass().getClassLoader();
			InputStream report = cl.getResourceAsStream("reports/ImpressaoNFSEABRASF203.jasper");

			JasperReport jasperReport = (JasperReport) JRLoader.loadObject (report);
			JRXmlDataSource dataSource = new JRXmlDataSource ( xml , jasperReport.getQuery().getText() );

			return JasperFillManager.fillReport (jasperReport, map, dataSource);
		}
		catch (Exception e)
		{
			e.printStackTrace();
			throw new Exception (e.getMessage());
		}
		finally
		{
			try
			{
				if (is != null)
					is.close();
			}
			catch (IOException ioe)
			{
				throw new Exception ("Erro na Impressão da Nota Fiscal de Serviço. Imprima a partir do Site da Prefeitura");
			}
		}
	}	//	getReport

	/**
	 * Cancels a transmitted NFS-e via {@code cancelarNfse}.
	 * Requires {@link MLBRNotaFiscal#getlbr_NFENo()} to be set (i.e. the NFS-e must have been issued).
	 * The request and raw response are saved via {@link NFeUtil#saveXML}.
	 *
	 * @param nf the Nota Fiscal to cancel
	 * @return {@code true} when the municipality confirms cancellation
	 * @throws AdempiereException on web-service error
	 */
	@Override
	public boolean cancel (MLBRNotaFiscal nf)
	{
		if (nf.getlbr_NFENo() == null)
			return false;

		CancelarNfseEnvioDocument cancelDoc = CancelarNfseEnvioDocument.Factory.newInstance();
		CancelarNfseEnvio cancelNf = cancelDoc.addNewCancelarNfseEnvio();

		TcPedidoCancelamento cancelOrder = cancelNf.addNewPedido();
		TcInfPedidoCancelamento infCancelOrder = cancelOrder.addNewInfPedidoCancelamento();
		infCancelOrder.setCodigoCancelamento((byte) 2);
		infCancelOrder.setId(UUID.randomUUID().toString());

		TcIdentificacaoNfse identNfse = infCancelOrder.addNewIdentificacaoNfse();
		identNfse.setNumero(new BigDecimal(nf.getlbr_NFENo()).longValue());

		MRegion cityRegion = MRegion.getBrazilRegion(nf.getCtx(), nf.getlbr_OrgRegion());
		MCity city = MCity.getCity (nf.getCtx(), cityRegion.getC_Region_ID(), nf.getlbr_OrgCity());

		identNfse.setCodigoMunicipio(city.getlbr_CityCode());
		identNfse.setInscricaoMunicipal(TextUtil.toNumeric(nf.getlbr_OrgCCM()));

		TcCpfCnpj cpfcnpjPrestador = identNfse.addNewCpfCnpj();
		cpfcnpjPrestador.setCnpj(TextUtil.toNumeric(nf.getlbr_CNPJ()));

		try
		{
			MOrgInfo orgInf = MOrgInfo.get (nf.getCtx(), nf.getAD_Org_ID(), null);
			SignatureUtil signUtil = new SignatureUtil (orgInf, SignatureUtil.OUTROS, "InfPedidoCancelamento");
			signUtil.sign (cancelDoc, cancelNf.getPedido().newCursor());

			MLBRDigitalCertificate.setCertificate (Env.getCtx(), nf.getAD_Org_ID());
			String url = getEndpointURL(nf);

			NfseWSServiceClient client = new NfseWSServiceClient(url);
			String cancelXml = NFSeUtil.toXml(cancelDoc, NFSeUtil.MODE_CLEAN_NAMESPACE);
			NFeUtil.saveXML(String.valueOf(nf.getAD_Org_ID()), NFeUtil.KIND_NFSE, NFeUtil.MESSAGE_REQ_CANCEL, nf.getlbr_NFENo(), cancelXml);
			String rawResult = client.cancelarNfse(cancelXml);
			NFeUtil.saveXML(String.valueOf(nf.getAD_Org_ID()), NFeUtil.KIND_NFSE, NFeUtil.MESSAGE_RET_CANCEL, nf.getlbr_NFENo(), rawResult);

			String result = toAbrasfXml(rawResult, "CancelarNfseResposta");
			CancelarNfseResposta cancelResposta = CancelarNfseRespostaDocument.Factory.parse(result).getCancelarNfseResposta();

			ListaMensagemRetorno listaMensagemRetorno = cancelResposta.getListaMensagemRetorno();
			if (listaMensagemRetorno != null)
			{
				StringBuilder msgRetorno = new StringBuilder ();
				Arrays.asList(listaMensagemRetorno.getMensagemRetornoArray())
					.forEach(msg -> {
						msgRetorno
							.append("Cod=").append(msg.getCodigo())
							.append(", Correção=").append(msg.getCorrecao())
							.append(", Msg=").append(msg.getMensagem())
							.append("\n");
					});
				log.warning("NFS-e " + nf.toString() + " - " + msgRetorno.toString());
				nf.setErrorMsg(msgRetorno.toString());
				nf.save();
			}

			if (cancelResposta.getRetCancelamento() != null
					&& cancelResposta.getRetCancelamento().getNfseCancelamento() != null)
			{
				setCancel (nf, cancelResposta.getRetCancelamento().getNfseCancelamento());
			}
			else
				return false;
		}
		catch (Exception e)
		{
			throw new AdempiereException(e.getMessage());
		}

		return true;
	}	//	cancel

	/**
	 * Delegates to {@link #setCancel(MLBRNotaFiscal, TcCancelamentoNfse, String)} with no override message.
	 */
	private void setCancel(MLBRNotaFiscal nf, TcCancelamentoNfse retCancelamento)
	{
		setCancel (nf, retCancelamento, null);
	}	//	setCancel

	/**
	 * Marks the NF as voided using the cancellation confirmation from the municipality.
	 * When {@code msg} is provided and the NF is not already cancelled, it is used as the
	 * cancellation reason instead of the confirmation timestamp.
	 *
	 * @param nf               the Nota Fiscal to void
	 * @param retCancelamento  cancellation confirmation returned by the municipality, or {@code null}
	 * @param msg              override cancellation reason, or {@code null} to use the confirmation timestamp
	 */
	private void setCancel(MLBRNotaFiscal nf, TcCancelamentoNfse retCancelamento, String msg)
	{
		if (!nf.isCancelled())
		{
			if (retCancelamento != null)
				nf.setlbr_MotivoCancel("" + retCancelamento.getConfirmacao().getDataHora());
			else if (msg != null)
				nf.setlbr_MotivoCancel(msg);
		}

		nf.setDocStatus(MLBRNotaFiscal.DOCSTATUS_Voided);
		nf.setDocAction(MLBRNotaFiscal.DOCACTION_None);
		nf.setIsCancelled(Boolean.TRUE);
		nf.save();
	}	//	setCancel

	/**
	 * Returns the absolute value of {@code value} rounded to scale 2 (HALF_UP),
	 * or {@link Env#ZERO} when {@code value} is {@code null}.
	 */
	private static BigDecimal absBD (BigDecimal value)
	{
		if (value == null)
			return Env.ZERO;
		return value.abs().setScale(2, RoundingMode.HALF_UP).stripTrailingZeros();
	}	//	absBD

	/**
	 * Parses a city-code string to {@code int}.
	 *
	 * @return the parsed city code, or {@code -1} when {@code cityCode} is blank or not a number
	 */
	private static int parseCityCode (String cityCode)
	{
		if (cityCode == null || cityCode.isBlank())
			return -1;
		try { return Integer.parseInt(cityCode.trim()); }
		catch (NumberFormatException e) { return -1; }
	}	//	parseCityCode

	/**
	 * Extracts the first {@code <elementName>...</elementName>} substring from {@code xmlStr}.
	 * Returns {@code xmlStr} unchanged when the element is not found.
	 */
	private static String extractElement(String xmlStr, String elementName)
	{
		int start = xmlStr.indexOf("<" + elementName);
		int end   = xmlStr.lastIndexOf("</" + elementName + ">") + elementName.length() + 3;
		if (start < 0 || end <= start)
			return xmlStr;
		return xmlStr.substring(start, end);
	}	//	extractElement

	/**
	 * Extracts {@code <elementName>} from inside an ABRASF SOAP operation wrapper and
	 * adds {@code xmlns="http://www.abrasf.org.br/nfse.xsd"} so XmlBeans can parse it.
	 * Returns {@code operationResponse} unchanged when the element is not found.
	 */
	private static String toAbrasfXml(String operationResponse, String elementName)
	{
		String inner = extractElement(operationResponse, elementName);
		if (!inner.startsWith("<" + elementName))
			return operationResponse;
		if (!inner.contains("xmlns="))
			inner = inner.replace("<" + elementName,
				"<" + elementName + " xmlns=\"http://www.abrasf.org.br/nfse.xsd\"");
		//	Strip nsN: prefixes left over when the outer wrapper (which declared them) was removed
		inner = inner.replaceAll("<(ns\\d+:)", "<").replaceAll("</(ns\\d+:)", "</");
		return inner;
	}	//	toAbrasfXml
}	//	NFSeAbrasfV203
