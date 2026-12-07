package org.kenos.idempiere.lbr.nfse.processor;

import java.math.BigDecimal;
import java.nio.charset.StandardCharsets;
import java.nio.file.DirectoryStream;
import java.nio.file.Files;
import java.nio.file.Path;
import java.nio.file.Paths;
import java.nio.file.StandardCopyOption;
import java.sql.Timestamp;
import java.util.Properties;
import java.util.concurrent.ConcurrentHashMap;
import java.util.logging.Level;

import org.adempiere.model.POWrapper;
import org.adempierelbr.util.NFeUtil;
import org.adempierelbr.util.TextUtil;
import org.adempierelbr.wrapper.I_W_AD_OrgInfo;
import org.compiere.model.MAttachment;
import org.compiere.model.MOrgInfo;
import org.compiere.model.MSysConfig;
import org.compiere.util.CLogger;
import org.compiere.util.Env;
import org.compiere.util.Ini;
import org.compiere.util.Trx;
import org.kenos.idempiere.lbr.nfse.model.MLBRNFSeDFe;
import org.kenos.idempiere.lbr.nfse.model.MLBRNFSeDFeEvtType;
import org.kenos.idempiere.lbr.nfse.model.MLBRNFSeDFeType;
import org.kenos.v101.br.gov.fazenda.sped.nfse.NFSeDocument;

/**
 * 		NFSe DFe Processor - Flat per-NSU filesystem queue processor
 *
 * 		Each NSU gets its own XML file with independent lifecycle:
 * 		pending/ → processing/ → processed/ (or error/)
 *
 * 	@author Ricardo Santana (Kenos, www.kenos.com.br)
 */
public class NFSeDFeProcessor
{
	/** Log */
	private static CLogger log = CLogger.getCLogger(NFSeDFeProcessor.class);

	/** Singleton per org */
	private static final ConcurrentHashMap<Integer, NFSeDFeProcessor> instances = new ConcurrentHashMap<>();

	/** SysConfig key for base folder */
	private static final String SYSCONFIG_NFSE_DFE_XML_FOLDER = "NFSE_DFE_XML_FOLDER";

	/** Context */
	private final Properties ctx;

	/** Organization ID */
	private final int AD_Org_ID;

	/** Base path for this org's DFe files */
	private final Path basePath;

	/** Counters for reporting */
	private int filesProcessed = 0;
	private int errors = 0;

	/**
	 * 	Get or create singleton instance for the organization
	 */
	public static NFSeDFeProcessor getInstance (Properties ctx, int AD_Org_ID)
	{
		return instances.computeIfAbsent(AD_Org_ID, k -> new NFSeDFeProcessor(ctx, AD_Org_ID));
	}

	/**
	 * 	Private constructor
	 */
	private NFSeDFeProcessor (Properties ctx, int AD_Org_ID)
	{
		this.ctx = ctx;
		this.AD_Org_ID = AD_Org_ID;

		// Resolve base path
		String configPath = MSysConfig.getValue(SYSCONFIG_NFSE_DFE_XML_FOLDER,
				Ini.findAdempiereHome() + "/data/nfse",
				Env.getAD_Client_ID(ctx), AD_Org_ID);
		this.basePath = Paths.get(configPath,
				String.valueOf(Env.getAD_Client_ID(ctx)),
				String.valueOf(AD_Org_ID));

		// Ensure directories exist
		try
		{
			Files.createDirectories(basePath.resolve("pending"));
			Files.createDirectories(basePath.resolve("processing"));
			Files.createDirectories(basePath.resolve("processed"));
			Files.createDirectories(basePath.resolve("error"));
		}
		catch (Exception e)
		{
			log.log(Level.SEVERE, "Error creating NFSe DFe directories at " + basePath, e);
		}
	}

	/**
	 * 	Reset counters
	 */
	public void resetCounters ()
	{
		filesProcessed = 0;
		errors = 0;
	}

	public int getFilesProcessed () { return filesProcessed; }
	public int getErrors () { return errors; }

	// -----------------------------------------------------------------------
	// Save decoded XML per NSU
	// -----------------------------------------------------------------------

	/**
	 * 	Save decoded XML to pending/NSU{nsu}_{docType}.xml
	 * 	@param nsu NSU number
	 * 	@param docType document type (NFSE, EVENTO, etc.)
	 * 	@param xml decoded XML content
	 * 	@return path of saved file
	 */
	public Path saveXML (long nsu, String docType, String xml) throws Exception
	{
		if (docType == null || docType.isBlank())
			docType = "UNKNOWN";

		String fileName = "NSU" + nsu + "_" + docType + ".xml";
		Path target = basePath.resolve("pending/" + fileName);
		Files.writeString(target, xml, StandardCharsets.UTF_8);
		log.info("NFSe DFe XML saved: " + fileName);
		return target;
	}

	// -----------------------------------------------------------------------
	// Process pending XML files → DB records
	// -----------------------------------------------------------------------

	/**
	 * 	Process all pending XML files (pending/ → processing/ → processed/|error/)
	 */
	public void processFiles ()
	{
		Path pending = basePath.resolve("pending");
		Path processing = basePath.resolve("processing");

		try (DirectoryStream<Path> stream = Files.newDirectoryStream(pending, "*.xml"))
		{
			for (Path file : stream)
			{
				Path target = processing.resolve(file.getFileName());
				try
				{
					Files.move(file, target, StandardCopyOption.ATOMIC_MOVE);
				}
				catch (Exception e)
				{
					log.log(Level.SEVERE, "Error moving file to processing: " + file.getFileName(), e);
					errors++;
					continue;
				}

				String trxName = Trx.createTrxName("NFSeDFe");
				Trx trx = Trx.get(trxName, true);
				try
				{
					processFile(target, trxName);
					trx.commit();
					Files.move(target, basePath.resolve("processed/" + file.getFileName()),
							StandardCopyOption.ATOMIC_MOVE);
					filesProcessed++;
				}
				catch (Exception e)
				{
					log.log(Level.SEVERE, "Error processing file: " + file.getFileName(), e);
					trx.rollback();
					try { Files.move(target, basePath.resolve("error/" + file.getFileName()),
							StandardCopyOption.ATOMIC_MOVE); } catch (Exception ex) {}
					errors++;
				}
				finally
				{
					trx.close();
				}
			}
		}
		catch (Exception e)
		{
			log.log(Level.SEVERE, "Error scanning pending directory", e);
		}
	}

	/**
	 * 	Process a single XML file
	 * 	Dispatches by document type extracted from filename: NSU{nsu}_{docType}.xml
	 */
	private void processFile (Path xmlFile, String trxName) throws Exception
	{
		String fileName = xmlFile.getFileName().toString();
		String xml = Files.readString(xmlFile, StandardCharsets.UTF_8);

		// Extract NSU and docType from filename: NSU{nsu}_{tipoDocumento}.xml
		String baseName = fileName.replace(".xml", "");
		int underscoreIdx = baseName.indexOf('_');
		String nsuStr = baseName.substring(3, underscoreIdx); // Skip "NSU"
		String docType = baseName.substring(underscoreIdx + 1);

		Long nsu = Long.valueOf(nsuStr);

		// Check if already processed
		MLBRNFSeDFe existing = MLBRNFSeDFe.getByNSU(nsu, AD_Org_ID, trxName);
		if (existing != null)
		{
			log.info("NSU " + nsu + " already processed for org " + AD_Org_ID + ", skipping");
			return;
		}

		if ("NFSE".equals(docType))
			processNFSe(xml, nsu, docType, trxName);
		else if ("EVENTO".equals(docType))
			processEvento(xml, nsu, docType, trxName);
		else
			processGeneric(xml, nsu, docType, trxName);
	}

	/**
	 * 	Process NFSe document XML
	 */
	private void processNFSe (String xml, Long nsu, String docType, String trxName) throws Exception
	{
		MLBRNFSeDFe dfe = new MLBRNFSeDFe(ctx, 0, trxName);
		dfe.setAD_Org_ID(AD_Org_ID);
		dfe.setLBR_NSU(nsu.intValue());
		dfe.setLBR_NFSeDFeType_ID(MLBRNFSeDFeType.getOrCreate(docType, trxName));
		
		MOrgInfo oi = MOrgInfo.get(ctx, AD_Org_ID, trxName);
		I_W_AD_OrgInfo oiW = POWrapper.create(oi, I_W_AD_OrgInfo.class);
		String orgCnpj = TextUtil.toNumeric(oiW.getlbr_CNPJ());
		
		String prestCNPJ = null;
		String tomaCNPJ = null;

		try
		{
			// Parse NFSe XML using XMLBeans for structured fields
			NFSeDocument nfseDoc = NFSeDocument.Factory.parse(xml);
			var infNFSe = nfseDoc.getNFSe().getInfNFSe();

			String prestXNome = null;
			String tomaXNome = null;

			// Access key
			String chaveAcesso = TextUtil.toNumeric(infNFSe.getId());
			dfe.setLBR_NFSeKey(chaveAcesso);

			// Document number
			dfe.setDocumentNo(infNFSe.getNNFSe());

			// Processing date
			if (infNFSe.getDhProc() != null)
				dfe.setDateTrx(NFeUtil.stringToTime(infNFSe.getDhProc()));

			// DPS info
			if (infNFSe.getDPS() != null && infNFSe.getDPS().getInfDPS() != null)
			{
				var infDPS = infNFSe.getDPS().getInfDPS();

				//	DPS No
				if (infDPS.getNDPS() != null)
					dfe.setLBR_DPSNo(infDPS.getNDPS());
				
				// DPS Key (strip 3-char prefix, e.g. "DPS")
				if (infDPS.getId() != null)
					dfe.setLBR_DPSKey(TextUtil.toNumeric(infDPS.getId()));

				// Emission date
				if (infDPS.getDhEmi() != null)
					dfe.setDateDoc(NFeUtil.stringToTime(infDPS.getDhEmi()));

				// Emitter (prestador) info - TCInfoPrestador has CNPJ, CPF, IM
				if (infDPS.getPrest() != null)
				{
					var prest = infDPS.getPrest();
					dfe.setlbr_CPF(prest.getCPF());
					dfe.setlbr_CCM(prest.getIM());
					//
					prestXNome = prest.getXNome();
					prestCNPJ = prest.getCNPJ();
				}

				// Emitter (emitente) info - TCInfoPrestador has CNPJ, CPF, IM
				// in case not filled on DPS
				if (infNFSe.getEmit() != null)
				{
					var emit = infNFSe.getEmit();
					//
					if (prestXNome == null || prestXNome.isBlank())
						prestXNome = emit.getXNome();
					if (prestCNPJ == null || prestCNPJ.isBlank())
						prestCNPJ = emit.getCNPJ();
				}

				// Tomador (toma) info - TCInfoPrestador has CNPJ, CPF, IM
				if (infDPS.getToma() != null)
				{
					var toma = infDPS.getToma();
					//
					tomaXNome = toma.getXNome();
					tomaCNPJ = toma.getCNPJ();
				}

				// Service info
				if (infDPS.getServ() != null)
				{
					var serv = infDPS.getServ();

					// Service code
					if (serv.getCServ() != null)
					{
						dfe.setlbr_ServiceCode(serv.getCServ().getCTribNac());
						dfe.setLBR_CityServiceCode(serv.getCServ().getCTribMun());
					}

					// Service description
					if (serv.getInfoCompl() != null)
						dfe.setDescription(serv.getInfoCompl().getXInfComp());

					// Service location
					if (serv.getLocPrest() != null)
						dfe.setLBR_CityCodeExecuted(serv.getLocPrest().getCLocPrestacao());
				}

				// Values
				if (infDPS.getValores() != null && infDPS.getValores().getVServPrest() != null)
				{
					String vServ = infDPS.getValores().getVServPrest().getVServ();
					if (vServ != null)
						dfe.setGrandTotal(new BigDecimal(vServ));
				}
			}

			// nDFSe (DFSe sequential number)
			String nDFSe = infNFSe.getNDFSe();
			if (nDFSe != null)
				dfe.setLBR_nDFSe(nDFSe);

			// City code tax due
			String cLocIncid = infNFSe.getCLocIncid();
			if (cLocIncid != null)
				dfe.setLBR_CityCodeTaxDue(cLocIncid);
			
			// Determine SOTrx (are we the provider?)
			if (prestCNPJ != null)
			{
				String emitCnpjNum = TextUtil.toNumeric(prestCNPJ);
				dfe.setIsSOTrx(orgCnpj != null && orgCnpj.equals(emitCnpjNum));
			}

			// BPName: when we are the provider (isSOTrx=Y) the partner is the customer; otherwise the provider
			String bpName = dfe.isSOTrx() ? tomaXNome : prestXNome;
			if (bpName != null && !bpName.isBlank())
				dfe.setBPName(bpName);

			// CNPJ: when we are the provider (isSOTrx=Y) the partner is the customer; otherwise the provider
			String cnpj = dfe.isSOTrx() ? tomaCNPJ : prestCNPJ;
			if (cnpj != null && !cnpj.isBlank())
				dfe.setlbr_CNPJ(cnpj);
		}
		catch (Exception e)
		{
			log.log(Level.WARNING, "Error parsing NFSe XML for NSU " + nsu + ", saving with minimal info", e);
		}

		// Validate that this NFSe belongs to the processing org
		if (orgCnpj != null && !orgCnpj.isBlank())
		{
			boolean isPrest = orgCnpj.equals(TextUtil.toNumeric(prestCNPJ));
			boolean isToma  = orgCnpj.equals(TextUtil.toNumeric(tomaCNPJ));
			if (!isPrest && !isToma)
				throw new Exception("NFSe NSU " + nsu + " does not belong to org " + AD_Org_ID
						+ " (orgCNPJ=" + orgCnpj + ", prestCNPJ=" + prestCNPJ + ", tomaCNPJ=" + tomaCNPJ + ")");
		}

		// Set defaults
		if (dfe.getDateDoc() == null)
			dfe.setDateDoc(new Timestamp(System.currentTimeMillis()));
		if (dfe.getDateTrx() == null)
			dfe.setDateTrx(new Timestamp(System.currentTimeMillis()));

		dfe.setProcessed(true);
		dfe.saveEx();

		// Attach XML
		attachXML(dfe, xml, (dfe.getLBR_NFSeKey() != null ? dfe.getLBR_NFSeKey() : "NSU" + nsu) + "-nfse.xml");
	}

	/**
	 * 	Process Evento XML
	 */
	private void processEvento (String xml, Long nsu, String docType, String trxName) throws Exception
	{
		MLBRNFSeDFe dfe = new MLBRNFSeDFe(ctx, 0, trxName);
		dfe.setAD_Org_ID(AD_Org_ID);
		dfe.setLBR_NSU(nsu.intValue());
		dfe.setLBR_NFSeDFeType_ID(MLBRNFSeDFeType.getOrCreate(docType, trxName));

		try
		{
			// Parse event XML - try to extract key info
			// Event XML structure varies, use generic XML parsing
			javax.xml.parsers.DocumentBuilderFactory factory = javax.xml.parsers.DocumentBuilderFactory.newInstance();
			factory.setNamespaceAware(true);
			javax.xml.parsers.DocumentBuilder builder = factory.newDocumentBuilder();
			org.w3c.dom.Document doc = builder.parse(new java.io.ByteArrayInputStream(xml.getBytes(StandardCharsets.UTF_8)));

			// Try to find chNFSe (access key for the related NFSe)
			String chNFSe = getElementText(doc, "chNFSe");
			if (chNFSe != null)
				dfe.setLBR_NFSeKey(chNFSe);

			// Processing date
			String dhProc = getElementText(doc, "dhProc");
			if (dhProc != null)
				dfe.setDateTrx(NFeUtil.stringToTime(dhProc));

			// Sequence number
			String nSeqEvento = getElementText(doc, "nSeqEvento");
			if (nSeqEvento != null)
				dfe.setSeqNo(Integer.parseInt(nSeqEvento));

			// Event description
			String xDesc = getElementText(doc, "xDesc");
			if (xDesc != null)
				dfe.setDocumentNote(xDesc);

			// Determine event type from element names
			String eventType = detectEventType(doc);
			if (eventType != null)
			{
				int evtTypeId = MLBRNFSeDFeEvtType.getOrCreate(eventType, trxName);
				if (evtTypeId > 0)
					dfe.setLBR_NFSeDFeEvtType_ID(evtTypeId);
			}
		}
		catch (Exception e)
		{
			log.log(Level.WARNING, "Error parsing Evento XML for NSU " + nsu + ", saving with minimal info", e);
		}

		// Set defaults
		if (dfe.getDateDoc() == null)
			dfe.setDateDoc(new Timestamp(System.currentTimeMillis()));
		if (dfe.getDateTrx() == null)
			dfe.setDateTrx(new Timestamp(System.currentTimeMillis()));

		dfe.setProcessed(true);
		dfe.saveEx();

		// Attach XML
		attachXML(dfe, xml, "NSU" + nsu + "_evento.xml");
	}

	/**
	 * 	Process generic document (DPS, PEDIDO_REGISTRO_EVENTO, etc.)
	 */
	private void processGeneric (String xml, Long nsu, String docType, String trxName) throws Exception
	{
		MLBRNFSeDFe dfe = new MLBRNFSeDFe(ctx, 0, trxName);
		dfe.setAD_Org_ID(AD_Org_ID);
		dfe.setLBR_NSU(nsu.intValue());
		dfe.setLBR_NFSeDFeType_ID(MLBRNFSeDFeType.getOrCreate(docType, trxName));
		dfe.setDateDoc(new Timestamp(System.currentTimeMillis()));
		dfe.setDateTrx(new Timestamp(System.currentTimeMillis()));
		dfe.setProcessed(true);
		dfe.saveEx();

		// Attach XML
		attachXML(dfe, xml, "NSU" + nsu + "_" + docType.toLowerCase() + ".xml");
	}

	// -----------------------------------------------------------------------
	// Utility methods
	// -----------------------------------------------------------------------

	/**
	 * 	Attach XML content to a DFe record
	 */
	private void attachXML (MLBRNFSeDFe dfe, String xml, String fileName) throws Exception
	{
		MAttachment attachment = dfe.createAttachment();
		String xmlContent = xml.stripLeading().startsWith("<?xml") ? xml : NFeUtil.XML_HEADER + xml;
		attachment.addEntry(fileName, xmlContent.getBytes(StandardCharsets.UTF_8));
		if (attachment.save())
		{
			dfe.setLBR_IsXMLValid(true);
			dfe.saveEx();
		}
	}

	/**
	 * 	Get text content of first matching element
	 */
	private String getElementText (org.w3c.dom.Document doc, String tagName)
	{
		org.w3c.dom.NodeList nodes = doc.getElementsByTagNameNS("*", tagName);
		if (nodes.getLength() > 0)
		{
			String text = nodes.item(0).getTextContent();
			return (text != null && !text.isBlank()) ? text.trim() : null;
		}
		return null;
	}

	/**
	 * 	Detect event type from XML element names
	 * 	NFSe events use elements like e101101, e105102, etc.
	 */
	private String detectEventType (org.w3c.dom.Document doc)
	{
		// Map of event type codes to descriptive names
		String[][] eventMappings = {
			{"e101101", "CANCELAMENTO"},
			{"e105102", "CANCELAMENTO_POR_SUBSTITUICAO"},
			{"e101103", "CANCELAMENTO_POR_OFICIO"},
			{"e202201", "CONFIRMACAO_PRESTADOR"},
			{"e202202", "REJEICAO_PRESTADOR"},
			{"e203201", "CONFIRMACAO_TOMADOR"},
			{"e203202", "REJEICAO_TOMADOR"},
			{"e204201", "CONFIRMACAO_INTERMEDIARIO"},
			{"e204202", "REJEICAO_INTERMEDIARIO"},
			{"e205101", "CONFIRMACAO_TACITA"},
			{"e205201", "ANULACAO_REJEICAO"},
			{"e305101", "BLOQUEIO_POR_OFICIO"},
			{"e305102", "DESBLOQUEIO_POR_OFICIO"},
		};

		for (String[] mapping : eventMappings)
		{
			org.w3c.dom.NodeList nodes = doc.getElementsByTagNameNS("*", mapping[0]);
			if (nodes.getLength() > 0)
				return mapping[1];
		}

		// Fallback: try to read tpEvento element
		String tpEvento = getElementText(doc, "tpEvento");
		return tpEvento;
	}
}
