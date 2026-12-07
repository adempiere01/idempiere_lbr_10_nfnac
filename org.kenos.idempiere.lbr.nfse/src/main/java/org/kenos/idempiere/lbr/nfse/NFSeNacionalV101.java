package org.kenos.idempiere.lbr.nfse;

import java.io.ByteArrayOutputStream;
import java.io.File;
import java.io.InputStream;
import java.io.UnsupportedEncodingException;
import java.math.BigDecimal;
import java.math.RoundingMode;
import java.security.KeyStore;
import java.security.SecureRandom;
import java.security.cert.X509Certificate;
import java.sql.Timestamp;
import java.text.SimpleDateFormat;
import java.util.Base64;
import java.util.Enumeration;
import java.util.List;
import java.util.Optional;
import java.util.Properties;
import java.util.TimeZone;
import java.util.logging.Level;
import java.util.zip.GZIPOutputStream;

import javax.net.ssl.KeyManagerFactory;
import javax.net.ssl.SSLContext;
import javax.net.ssl.TrustManagerFactory;

import org.adempierelbr.model.MLBRDigitalCertificate;
import org.adempierelbr.model.MLBRIBPTax;
import org.adempierelbr.model.MLBRNBS;
import org.adempierelbr.model.MLBRNFConfig;
import org.adempierelbr.model.MLBRNotaFiscal;
import org.adempierelbr.nfse.INFSe;
import org.adempierelbr.process.ProcEMailNFe;
import org.adempierelbr.util.BPartnerUtil;
import org.adempierelbr.util.NFeUtil;
import org.adempierelbr.util.SignatureUtil;
import org.adempierelbr.util.TextUtil;
import org.compiere.model.MAttachment;
import org.compiere.model.MBPartnerLocation;
import org.compiere.model.MLocation;
import org.compiere.model.MOrgInfo;
import org.compiere.model.MSequence;
import org.compiere.model.MSysConfig;
import org.compiere.model.X_C_City;
import org.compiere.util.CLogger;
import org.compiere.util.Env;
import org.kenos.idempiere.lbr.base.model.MNFSeProviderURL;
import org.kenos.idempiere.lbr.base.model.SysConfig;
import org.kenos.v101.br.gov.fazenda.sped.nfse.DPSDocument;
import org.kenos.v101.br.gov.fazenda.sped.nfse.NFSeDocument;
import org.kenos.v101.br.gov.fazenda.sped.nfse.PedRegEventoDocument;
import org.kenos.v101.br.gov.fazenda.sped.nfse.TCCServ;
import org.kenos.v101.br.gov.fazenda.sped.nfse.TCDPS;
import org.kenos.v101.br.gov.fazenda.sped.nfse.TCEnderNac;
import org.kenos.v101.br.gov.fazenda.sped.nfse.TCEndereco;
import org.kenos.v101.br.gov.fazenda.sped.nfse.TCInfPedReg;
import org.kenos.v101.br.gov.fazenda.sped.nfse.TCInfoCompl;
import org.kenos.v101.br.gov.fazenda.sped.nfse.TCInfoPessoa;
import org.kenos.v101.br.gov.fazenda.sped.nfse.TCInfoTributacao;
import org.kenos.v101.br.gov.fazenda.sped.nfse.TCInfoValores;
import org.kenos.v101.br.gov.fazenda.sped.nfse.TCLocPrest;
import org.kenos.v101.br.gov.fazenda.sped.nfse.TCPedRegEvt;
import org.kenos.v101.br.gov.fazenda.sped.nfse.TCRegTrib;
import org.kenos.v101.br.gov.fazenda.sped.nfse.TCServ;
import org.kenos.v101.br.gov.fazenda.sped.nfse.TCTribFederal;
import org.kenos.v101.br.gov.fazenda.sped.nfse.TCTribMunicipal;
import org.kenos.v101.br.gov.fazenda.sped.nfse.TCTribOutrosPisCofins;
import org.kenos.v101.br.gov.fazenda.sped.nfse.TCTribTotal;
import org.kenos.v101.br.gov.fazenda.sped.nfse.TCTribTotalMonet;
import org.kenos.v101.br.gov.fazenda.sped.nfse.TCVServPrest;
import org.kenos.v101.br.gov.fazenda.sped.nfse.TE101101;
import org.kenos.v101.br.gov.fazenda.sped.nfse.TSCodJustCanc;
import org.kenos.v101.br.gov.fazenda.sped.nfse.TSData;
import org.kenos.v101.br.gov.fazenda.sped.nfse.TSDateTimeUTC;

import com.fasterxml.jackson.databind.JsonNode;
import com.fasterxml.jackson.databind.ObjectMapper;

import br.gov.nfse.sefin.api.EventosApi;
import br.gov.nfse.sefin.api.NfsEApi;
import br.gov.nfse.sefin.client.ApiClient;
import br.gov.nfse.sefin.client.ApiException;
import br.gov.nfse.sefin.model.EventosPostRequest;
import br.gov.nfse.sefin.model.EventosPostResponseSucesso;
import br.gov.nfse.sefin.model.MensagemProcessamento;
import br.gov.nfse.sefin.model.NFSePostRequest;
import br.gov.nfse.sefin.model.NFSePostResponseSucesso;

/**
 * 		NFS-e modelo Nacional
 *
 * 	@author Ricardo Santana (Kenos, www.kenos.com.br)
 *	@version $Id: NFSeNacionalv101.java, v2.0 2025/12/12, ralexsander Exp $
 */
public class NFSeNacionalV101 implements INFSe
{
	/** Log */
	private static CLogger log = CLogger.getCLogger(NFSeNacionalV101.class);

	private static final int MAX_RETRIES = 10;

	@Override
	public String getType() {
		return TYPE_SYNCHRONOUS;
	}

	@Override
	public byte[] getXML(MLBRNotaFiscal nf) throws Exception {
		Properties ctx = Env.getCtx();
		String trxName = nf.get_TrxName();

		// Get Business Partner information
//		I_W_C_BPartner bp = POWrapper.create(new MBPartner(ctx, nf.getC_BPartner_ID(), trxName), I_W_C_BPartner.class);
		MBPartnerLocation bpartLoc = new MBPartnerLocation(ctx, nf.getC_BPartner_Location_ID(), trxName);
		MLocation bpLoc = bpartLoc.getLocation(false);
		MLocation location = new MLocation(ctx, bpLoc.getC_Location_ID(), trxName);
		X_C_City city = BPartnerUtil.getX_C_City(ctx, location, null);
		String cityCode = "";

		//	City Code from NF
		if (nf.getlbr_BPCityCode() < 0)
			cityCode = String.valueOf(nf.getlbr_BPCityCode());

		//	Fallback to BP location
		else if (city != null && city.get_ValueAsString("lbr_CityCode") != null)
			cityCode = city.get_ValueAsString("lbr_CityCode");

		// Get Organization information
		MOrgInfo orgInfo = MOrgInfo.get(ctx, nf.getAD_Org_ID(), trxName);
		MLocation orgLoc = new MLocation(ctx, orgInfo.getC_Location_ID(), trxName);
		X_C_City orgCity = BPartnerUtil.getX_C_City(ctx, orgLoc, null);
		String orgCityCode = "";

		if (orgCity != null && orgCity.get_ValueAsString("lbr_CityCode") != null)
			orgCityCode = orgCity.get_ValueAsString("lbr_CityCode");

		// Generate RPS sequence at this moment if needed
		if (!MSysConfig.getBooleanValue(SysConfig.LBR_REALTIME_RPS_NUMBER, true, nf.getAD_Client_ID())
				&& MLBRNotaFiscal.RPS_TEMP.equals(nf.getDocumentNo()))
		{
			nf.setDocumentNo(MSequence.getDocumentNo(nf.getC_DocTypeTarget_ID(), trxName, false));
			nf.save();
		}

		// Create DPS Document
		DPSDocument dpsDocument = DPSDocument.Factory.newInstance();
		TCDPS dps = dpsDocument.addNewDPS();
		dps.setVersao("1.01");

		// Create infDPS
		org.kenos.v101.br.gov.fazenda.sped.nfse.TCInfDPS infDPS = dps.addNewInfDPS();

		// Set ID attribute: DPS + cLocEmi (7) + Tipo de Inscrição Federal (1) + CNPJ/CPF (14) + serie (5) + nDPS (15)
		// Tipo de Inscrição Federal: 1=CNPJ, 2=CPF
		String tipoInscricao = (nf.getlbr_CNPJ() != null && nf.getlbr_CNPJ().length() > 11) ? "2" : "1";
		String dpsId = String.format("DPS%s%s%s%s%s",
				TextUtil.lPad(TextUtil.toNumeric(orgCityCode), 7),
				TextUtil.lPad(TextUtil.toNumeric(tipoInscricao), 1),
				TextUtil.lPad(TextUtil.toNumeric(nf.getlbr_CNPJ()), 14),
				TextUtil.lPad(nf.getlbr_NFSerie() != null ? nf.getlbr_NFSerie() : "1", 5),
				TextUtil.lPad(nf.getDocumentNo(), 15));
		infDPS.setId(dpsId);

		// Environment: 1=Production, 2=Homologation
		infDPS.setTpAmb(MLBRNotaFiscal.LBR_NFEENV_Production.equals(nf.getlbr_NFeEnv()) ?
					org.kenos.v101.br.gov.fazenda.sped.nfse.TSTipoAmbiente.X_1 :	//	Production
					org.kenos.v101.br.gov.fazenda.sped.nfse.TSTipoAmbiente.X_2);	//	Test

		// Emission date/time in UTC format
		infDPS.xsetDhEmi(parseDateTime(nf.getDateDoc()));

		// Application version
		infDPS.setVerAplic("1.00");

		// Series
		infDPS.setSerie(nf.getlbr_NFSerie() != null ? nf.getlbr_NFSerie() : "1");

		// DPS number
		infDPS.setNDPS(nf.getDocumentNo());

		// Competence date (service date)
		infDPS.xsetDCompet(parseDate(nf.getDateDoc()));

		// Emitter type: 1=Provider
		infDPS.setTpEmit(org.kenos.v101.br.gov.fazenda.sped.nfse.TSEmitenteDPS.X_1);

		// Emission location (municipality code)
		infDPS.setCLocEmi(orgCityCode);

		// Provider information (prest)
		org.kenos.v101.br.gov.fazenda.sped.nfse.TCInfoPrestador prest = infDPS.addNewPrest();

		// Provider CNPJ or CPF
		if (nf.getlbr_CNPJ() != null && nf.getlbr_CNPJ().length() > 11)
			prest.setCNPJ(TextUtil.toNumeric(nf.getlbr_CNPJ()));
		else
			prest.setCPF(TextUtil.toNumeric(nf.getlbr_CNPJ()));

		// Provider IM (Municipal Registration)
		if (nf.getlbr_OrgCCM() != null && !nf.getlbr_OrgCCM().trim().isEmpty())
			prest.setIM(nf.getlbr_OrgCCM());

		// Provider tax regime
		TCRegTrib regTrib = prest.addNewRegTrib();
		regTrib.setOpSimpNac(org.kenos.v101.br.gov.fazenda.sped.nfse.TSOpSimpNac.X_1); // 1=Not in SN, 2=MEI, 3=ME/EPP - TODO: get from config
		regTrib.setRegEspTrib(org.kenos.v101.br.gov.fazenda.sped.nfse.TSRegEspTrib.X_0); // 0=None - TODO: get from config

		// Taker information (toma)
		TCInfoPessoa toma = infDPS.addNewToma();

		// Taker CNPJ or CPF
		if (MLBRNotaFiscal.LBR_BPTYPEBR_PF_Individual.equals(nf.getlbr_BPTypeBR()))
			toma.setCPF(TextUtil.toNumeric(nf.getlbr_BPCNPJ()));
		else if (MLBRNotaFiscal.LBR_BPTYPEBR_PJ_LegalEntity.equals(nf.getlbr_BPTypeBR()))
			toma.setCNPJ(TextUtil.toNumeric(nf.getlbr_BPCNPJ()));

		// Taker name
		toma.setXNome(nf.getBPName());

		// Taker address
		if (!MLBRNotaFiscal.LBR_BPTYPEBR_XX_Foreigner.equals(nf.getlbr_BPTypeBR()))
		{
			TCEndereco end = toma.addNewEnd();

			// National address
			TCEnderNac endNac = end.addNewEndNac();
			endNac.setCMun(cityCode);
			endNac.setCEP(TextUtil.toNumeric(nf.getlbr_BPPostal()));

			// Street
			end.setXLgr(nf.getlbr_BPAddress1());

			// Number
			end.setNro(nf.getlbr_BPAddress2());

			// Neighborhood
			end.setXBairro(nf.getlbr_BPAddress3());

			// Complement
			if (nf.getlbr_BPAddress4() != null && !nf.getlbr_BPAddress4().trim().isEmpty())
				end.setXCpl(nf.getlbr_BPAddress4());
		}

		// Taker phone
//		if (bp.get_ValueAsString("Phone") != null && !bp.get_ValueAsString("Phone").trim().isEmpty())
//			toma.setFone(TextUtil.toNumeric(bp.get_ValueAsString("Phone")));

		// Taker email
		String eMailNFe = nf.getLBR_EMailNFe();
		if (eMailNFe != null && !eMailNFe.isBlank())
		{
			eMailNFe = eMailNFe.trim().replace(" ", "").replace(",", ";");
			if (!eMailNFe.isEmpty())
				toma.setEmail(eMailNFe.split(";")[0]); // Get first email
		}

		// Load and validate all tax data using wrapper
		ServiceTaxWrapper taxData = new ServiceTaxWrapper(nf);

		// Check for validation errors
		if (!taxData.isValid())
		{
			for (String error : taxData.getValidationErrors())
			{
				System.err.println("Tax validation: " + error);
			}

			if (taxData.getServiceCode().isEmpty())
			{
				throw new UnsupportedEncodingException(
					"Cannot generate NFSe XML: " + taxData.getValidationErrorMessage());
			}
		}

		// Service information (serv)
		TCServ serv = infDPS.addNewServ();

		// Service location - Get from tax wrapper (validated for consistency across lines)
		String serviceCityCode = taxData.getCityCode();
		if (serviceCityCode == null || serviceCityCode.isEmpty())
			serviceCityCode = cityCode; // Fallback to customer city

		TCLocPrest locPrest = serv.addNewLocPrest();
		locPrest.setCLocPrestacao(serviceCityCode);

		// Service code - consider only numeric digits
		TCCServ cServ = serv.addNewCServ();
		String serviceCodeNumeric = TextUtil.toNumeric(taxData.getServiceCode());
		if (serviceCodeNumeric != null && serviceCodeNumeric.length() == 9)
		{
			cServ.setCTribNac(serviceCodeNumeric.substring(0, 6));
			cServ.setCTribMun(serviceCodeNumeric.substring(6));
		}
		else
			cServ.setCTribNac(serviceCodeNumeric);
		
		// Service description
		String discriminacao = nf.getDescription();
		if (discriminacao == null || discriminacao.trim().isEmpty())
			discriminacao = "Prestação de Serviços";
		else
			discriminacao = discriminacao.replace("\n", "|").replace("  ", "").trim();
		cServ.setXDescServ(discriminacao);
		cServ.setCNBS(taxData.getNBSCode());

		// Internal contributor code
//		cServ.setCIntContrib("1");

		// Additional information
		if (nf.getDescription() != null && !nf.getDescription().trim().isEmpty())
		{
			TCInfoCompl infoCompl = serv.addNewInfoCompl();
			infoCompl.setXInfComp(discriminacao);
		}

		// Values (valores)
		TCInfoValores valores = infDPS.addNewValores();

		// Service value
		TCVServPrest vServPrest = valores.addNewVServPrest();
		vServPrest.setVServ(toString(nf.getlbr_ServiceTotalAmt()));

		// Taxes
		TCInfoTributacao trib = valores.addNewTrib();

		// Municipal taxes
		TCTribMunicipal tribMun = trib.addNewTribMun();
		tribMun.setTribISSQN(org.kenos.v101.br.gov.fazenda.sped.nfse.TSTribISSQN.X_1); // 1=Taxable
		tribMun.setTpRetISSQN(taxData.isRetainedISS() ?
				org.kenos.v101.br.gov.fazenda.sped.nfse.TSTipoRetISSQN.X_2 :	//	2-Retido pelo Tomador
				org.kenos.v101.br.gov.fazenda.sped.nfse.TSTipoRetISSQN.X_1);	//	1-Não Retido

		// pAliq validation - following NFSe Nacional rules
		BigDecimal issRate = taxData.getISSRate();

		// Get values already set in the document
		org.kenos.v101.br.gov.fazenda.sped.nfse.TSOpSimpNac.Enum opSimpNac = regTrib.getOpSimpNac();
		org.kenos.v101.br.gov.fazenda.sped.nfse.TSRegEspTrib.Enum regEspTrib = regTrib.getRegEspTrib();
		org.kenos.v101.br.gov.fazenda.sped.nfse.TSTribISSQN.Enum tribISSQN = tribMun.getTribISSQN();

		// TODO: Get these from configuration/municipality master data
		// boolean municipioConvenioAtivo = checkMunicipioConvenio(serviceCityCode, nf.getDateDoc());
		// String beneficioMunicipal = ""; // Empty, "Isenção", "Alíquota Diferenciada"
		// int regApTribSN = 0; // 1=SN calculation, 2=Municipality rate, 3=Other (for opSimpNac=3 only)

		boolean shouldSetPAliq = true;

		if (issRate != null && issRate.signum() == 1) {
			// Condition 1: Maximum rate validation
			if (issRate.compareTo(new BigDecimal("5.00")) > 0) {
				throw new UnsupportedEncodingException("Não é permitido informar alíquota superior a 5%");
			}

			// Condition 2: Not allowed for MEI
			if (opSimpNac == org.kenos.v101.br.gov.fazenda.sped.nfse.TSOpSimpNac.X_2) {
				shouldSetPAliq = false;
			}

			// Condition 3: Not allowed for immunity, export, or non-incidence
			if (tribISSQN == org.kenos.v101.br.gov.fazenda.sped.nfse.TSTribISSQN.X_2 ||
				tribISSQN == org.kenos.v101.br.gov.fazenda.sped.nfse.TSTribISSQN.X_3 ||
				tribISSQN == org.kenos.v101.br.gov.fazenda.sped.nfse.TSTribISSQN.X_4) {
				shouldSetPAliq = false;
			}

			// Condition 4: Not allowed for special tax regime
			if (regEspTrib != org.kenos.v101.br.gov.fazenda.sped.nfse.TSRegEspTrib.X_0) {
				shouldSetPAliq = false;
			}

			// Condition 5: Municipal benefit check
			// TODO: Implement when beneficioMunicipal is available
			// if ("Isenção".equals(beneficioMunicipal) || "Alíquota Diferenciada".equals(beneficioMunicipal)) {
			//     shouldSetPAliq = false;
			// }

			// Condition 6: Not allowed when not in SN and municipality agreement is active
			// TODO: Implement when municipioConvenioAtivo is available
			// if (opSimpNac == org.kenos.v101.br.gov.fazenda.sped.nfse.TSOpSimpNac.X_1 && municipioConvenioAtivo) {
			//     shouldSetPAliq = false;
			// }

			// Conditions 8-13: Complex Simples Nacional ME/EPP scenarios
			// TODO: Implement when regApTribSN is available
			// These conditions involve:
			// - opSimpNac = 3 (ME/EPP)
			// - regApTribSN (1, 2, or 3)
			// - municipioConvenioAtivo
			// - beneficioMunicipal
			// - retention type (tpRetISSQN)
			// - minimum rate validation (1.8% for specific scenarios)

			if (!taxData.isInternalService() && shouldSetPAliq) {
				tribMun.setPAliq(toString(issRate));
			}
		}

		// Condition 7: Mandatory when not in SN, no municipal agreement, no special regime
		// TODO: Implement when municipioConvenioAtivo is available
		// if (opSimpNac == org.kenos.v101.br.gov.fazenda.sped.nfse.TSOpSimpNac.X_1 &&
		//     !municipioConvenioAtivo &&
		//     regEspTrib == org.kenos.v101.br.gov.fazenda.sped.nfse.TSRegEspTrib.X_0 &&
		//     (issRate == null || issRate.signum() == 0)) {
		//     throw new UnsupportedEncodingException("Campo pAliq é obrigatório neste cenário");
		// }

		// Federal taxes
		TCTribFederal tribFed = trib.addNewTribFed();

		// PIS/COFINS
		TCTribOutrosPisCofins pisCofins = tribFed.addNewPiscofins();
		pisCofins.setCST(org.kenos.v101.br.gov.fazenda.sped.nfse.TSTipoCST.X_00); // 00=Taxable
		pisCofins.setVPis(toString(taxData.getPISAmt()));
		pisCofins.setVCofins(toString(taxData.getCOFINSAmt()));
		BigDecimal pisAmt = taxData.getPISAmt() != null ? taxData.getPISAmt().abs() : BigDecimal.ZERO;
		BigDecimal cofinsAmt = taxData.getCOFINSAmt() != null ? taxData.getCOFINSAmt().abs() : BigDecimal.ZERO;
		BigDecimal csllAmt = taxData.getCSLLAmt() != null ? taxData.getCSLLAmt().abs() : BigDecimal.ZERO;
		BigDecimal irAmt = taxData.getIRAmt() != null ? taxData.getIRAmt().abs() : BigDecimal.ZERO;
		BigDecimal inssAmt = taxData.getINSSAmt() != null ? taxData.getINSSAmt().abs() : BigDecimal.ZERO;
		BigDecimal vRetCSLL = csllAmt.add(pisAmt).add(cofinsAmt);

		// tpRetPisCofins must reflect retained social contributions only.
		pisCofins.setTpRetPisCofins(taxData.isRetainedPCC()
			? (csllAmt.signum() > 0
				? org.kenos.v101.br.gov.fazenda.sped.nfse.TSTipoRetPISCofins.X_3	// 3=PIS/COFINS/CSLL Retidos
				: org.kenos.v101.br.gov.fazenda.sped.nfse.TSTipoRetPISCofins.X_4)	// 4=PIS/COFINS Retidos, CSLL Não Retido
			: org.kenos.v101.br.gov.fazenda.sped.nfse.TSTipoRetPISCofins.X_0);		// 0=PIS/COFINS/CSLL Não Retidos

		// TCTribFederal has no vRetPisCofins field; retained PIS/COFINS/CSLL are aggregated in vRetCSLL.
		if (taxData.isRetainedPCC())
			tribFed.setVRetCSLL(toString(vRetCSLL));
		if (taxData.isRetainedIR() && irAmt.signum() > 0)
			tribFed.setVRetIRRF(toString(irAmt));
		if (inssAmt.signum() > 0)
			tribFed.setVRetCP(toString(inssAmt));
		
		// Total taxes - Lei 12.741/2012 (IBPT - Approximate tax transparency)
		TCTribTotal totTrib = trib.addNewTotTrib();
		
		// Get IBPT configuration mode from NF Config
		MLBRNFConfig nfConfig = MLBRNFConfig.get(nf.getAD_Org_ID(), nf.getlbr_NFModel());
		String ibptConfiguration = nfConfig != null ? nfConfig.getLBR_IBPTConfiguration() : MLBRNFConfig.LBR_IBPTCONFIGURATION_RealTaxValue;

		BigDecimal vTotTribFed;
		BigDecimal vTotTribMun;

		if (MLBRNFConfig.LBR_IBPTCONFIGURATION_OfflineIBPTTable.equals(ibptConfiguration))
		{
			// C = Offline IBPT Table: calculate from LBR_IBPTax based on NBS code
			BigDecimal ibptFedRate = BigDecimal.ZERO;
			BigDecimal ibptMunRate = BigDecimal.ZERO;

			String nbsCode = taxData.getNBSCode();
			if (nbsCode != null && !nbsCode.isEmpty())
			{
				MLBRNBS nbs = MLBRNBS.get(ctx, nbsCode, trxName);
				if (nbs != null)
				{
					MLBRIBPTax ibpt = MLBRIBPTax.getByNBS(ctx, orgLoc.getC_Region_ID(),
							nbs.getLBR_NBS_ID(), nf.getDateDoc(), trxName);
					if (ibpt != null)
					{
						BigDecimal fedRate = ibpt.getlbr_TaxRate(false); // national = federal
						BigDecimal munRate = ibpt.getLBR_TaxRateCity();  // city = municipal
						if (fedRate != null && fedRate.signum() > 0)
							ibptFedRate = fedRate;
						if (munRate != null && munRate.signum() > 0)
							ibptMunRate = munRate;
					}
					else
					{
						log.warning("No IBPT Tax found for NBS: " + nbsCode);
					}
				}
				else
				{
					log.warning("NBS not found for IBPT lookup: " + nbsCode);
				}
			}

			BigDecimal serviceAmt = nf.getlbr_ServiceTotalAmt();
			vTotTribFed = serviceAmt.multiply(ibptFedRate.divide(BigDecimal.valueOf(100), 17, RoundingMode.HALF_UP)).setScale(2, RoundingMode.HALF_UP);
			vTotTribMun = serviceAmt.multiply(ibptMunRate.divide(BigDecimal.valueOf(100), 17, RoundingMode.HALF_UP)).setScale(2, RoundingMode.HALF_UP);
		}
		else
		{
			// R = Real Tax Value: use actual tax amounts
			// Federal: PIS + COFINS + IR + CSLL + INSS
			vTotTribFed = taxData.getPISAmt()
					.add(taxData.getCOFINSAmt())
					.add(taxData.getIRAmt())
					.add(taxData.getCSLLAmt())
					.add(taxData.getINSSAmt());
			// Municipal: ISS
			vTotTribMun = taxData.getISSAmt() != null ? taxData.getISSAmt().abs() : BigDecimal.ZERO;
		}

		if (vTotTribFed.signum() > 0 || vTotTribMun.signum() > 0)
		{
			TCTribTotalMonet vTotTrib = totTrib.addNewVTotTrib();
			vTotTrib.setVTotTribFed(toString(vTotTribFed));
			vTotTrib.setVTotTribEst(toString(BigDecimal.ZERO));
			vTotTrib.setVTotTribMun(toString(vTotTribMun));
		}
		else
		{
			totTrib.setIndTotTrib(org.kenos.v101.br.gov.fazenda.sped.nfse.TSTipoIndTotTrib.X_0); // 0=Not informed
		}

		SignatureUtil signatureUtil = new SignatureUtil (MOrgInfo.get(nf.getCtx(), nf.getAD_Org_ID(), null), SignatureUtil.OUTROS, "infDPS");
		signatureUtil.sign (dpsDocument, dps.newCursor());

		//	Validate the document before saving XML
		NFeUtil.validate(dpsDocument);

		String xmlText = dpsDocument.xmlText(NFeUtil.getXmlOpt());
		NFeUtil.saveXML(String.valueOf(nf.getAD_Org_ID()), NFeUtil.KIND_NFSE, NFeUtil.MESSAGE_XML, nf.getDocumentNo(), xmlText);

		return xmlText.getBytes(NFeUtil.NFE_ENCODING);
	}

	@Override
	public StringBuilder getRPS(List<MLBRNotaFiscal> nfs) throws Exception {
		return null;
	}

	@Override
	public boolean transmit(MLBRNotaFiscal nf) throws Exception {
		log.info("NFSe Nacional Transmit Process");

		// Force IPv4 to fix DNS resolution issues
		System.setProperty("java.net.preferIPv4Stack", "true");
		System.setProperty("java.net.preferIPv4Addresses", "true");

		Properties ctx = nf.getCtx();
		int AD_Org_ID = nf.getAD_Org_ID();

		// Get DPS XML from attachment or generate new one
		byte[] xmlData = nf.getAttachmentData("xml");
		if (xmlData == null || xmlData.length == 0)
			xmlData = getXML(nf);

		// Parse DPS document
		DPSDocument dpsDoc = DPSDocument.Factory.parse(new String(xmlData, NFeUtil.NFE_ENCODING));
		String xmlText = "<?xml version=\"1.0\" encoding=\"UTF-8\"?>" + dpsDoc.xmlText(NFeUtil.getXmlOpt());

		// Save request XML
		NFeUtil.saveXML(String.valueOf(AD_Org_ID), NFeUtil.KIND_NFSE, NFeUtil.MESSAGE_REQ_AUTORIZE,
				nf.getDocumentNo(), xmlText);

		// Compress and encode DPS XML
		String dpsXmlGZipB64 = compressAndEncode(xmlText);

		// Get certificate for this organization
		MLBRDigitalCertificate certificate = MLBRDigitalCertificate.getCertificate(ctx, AD_Org_ID);
		if (certificate == null)
			throw new Exception("@Error@ Certificado Inválido");

		// Log certificate info for debugging multi-tenant issues
		log.fine("Using certificate for Org ID: " + AD_Org_ID + ", Cert ID: " + certificate.get_ID());

		// Get configuration - try Nacional config ("SN") first; fallback to NF's own model
		MLBRNFConfig config = MLBRNFConfig.get(AD_Org_ID, MLBRNFConfig.LBR_NFMODEL_NFSeNacional);
		if (config == null)
			config = MLBRNFConfig.get(AD_Org_ID, nf.getlbr_NFModel());
		if (config == null)
			throw new Exception("@Error@ Configuração de NFS-e não encontrada");

		// Initialize certificate
		certificate.initialize();

		// Get base URL from configuration
		String lbr_NFeEnv = Optional.ofNullable(nf.getlbr_NFeEnv())
				.orElse(config.getlbr_NFeEnv());
		Timestamp date = nf.getDateDoc();
		String baseUrl = getNFSeURL(config, lbr_NFeEnv, date);

		// Configure SSL Context for mutual TLS authentication
		// IMPORTANT: Create a fresh SSLContext for each request to avoid certificate caching issues
		SSLContext sslContext = createSSLContext(certificate);

		log.info("NFSe API Base URL: " + baseUrl);

		// Configure API client - must create NEW instance for each request to avoid certificate reuse
		ApiClient apiClient = new ApiClient();

		// Create a fresh HttpClient.Builder for this specific request
		// The builder will be used by ApiClient to create the HttpClient
		java.net.http.HttpClient.Builder httpClientBuilder = java.net.http.HttpClient.newBuilder()
			.sslContext(sslContext)
			.version(java.net.http.HttpClient.Version.HTTP_1_1)  // Force HTTP/1.1
			.connectTimeout(java.time.Duration.ofSeconds(30));

		apiClient.setHttpClientBuilder(httpClientBuilder);
		apiClient.setScheme("https");
		apiClient.setHost(baseUrl);

		// Create API instance
		NfsEApi nfseApi = new NfsEApi(apiClient);

		// Create request
		NFSePostRequest request = new NFSePostRequest();
		request.setDpsXmlGZipB64(dpsXmlGZipB64);

		try {
			// Transmit DPS
			NFSePostResponseSucesso response = nfseApi.nFSePost(request);

			// Save response XML (if needed, decompress the response)
			String responseXml = decompressAndDecode(response.getNfseXmlGZipB64());
			NFeUtil.saveXML(String.valueOf(AD_Org_ID), NFeUtil.KIND_NFSE, NFeUtil.MESSAGE_RET_AUTORIZE, nf.getDocumentNo(), responseXml);

			// Log alerts
			if (response.getAlertas() != null) {
				for (MensagemProcessamento alerta : response.getAlertas()) {
					log.warning("Alerta - Codigo=" + alerta.getCodigo() + ", Msg=" + alerta.getMensagem());
				}
			}

			// Extract chave de acesso (NFSe number is part of the key)
			String chaveAcesso = response.getChaveAcesso();
			String nfseNo = null;
			Timestamp dateTrx = null;

			try {
				NFSeDocument nfse = NFSeDocument.Factory.parse(responseXml);
				nfseNo = nfse.getNFSe().getInfNFSe().getNNFSe();

				dateTrx = NFeUtil.stringToTime(nfse.getNFSe().getInfNFSe().getDhProc());

			} catch (Exception e) {}

			// Process NFSe - extract the NFSe number from chaveAcesso
			// The chaveAcesso format follows the standard: 50 characters
			// For now, we'll use the idDps as reference
			nf.setProcessed(true);
			nf.setlbr_NFENo(nfseNo);
			nf.setDateTrx(dateTrx);
			nf.setlbr_NFeID(chaveAcesso);
			nf.setDocAction(MLBRNotaFiscal.DOCACTION_None);
			nf.setDocStatus(MLBRNotaFiscal.DOCSTATUS_Completed);
			nf.save();

			// Attach NFSe XML to the document (remove old DPS/RPS attachments first)
			try {
				// Remove old attachments (DPS or RPS)
				MAttachment oldAttachment = nf.getAttachment(true);
				if (oldAttachment != null) {
					// Delete entries matching DPS or RPS patterns
					oldAttachment.delete(true);
				}

				// Create new attachment with NFSe XML
				nf.getAttachment(true); // FIX
				MAttachment attachment = nf.createAttachment();
				String fileName = chaveAcesso + "-nfse.xml";
				attachment.addEntry(fileName, responseXml.getBytes(NFeUtil.NFE_ENCODING));
				if (attachment.save()) {
					log.info("NFSe XML attached successfully: " + fileName);
				}
			} catch (Exception e) {
				log.log(Level.WARNING, "Error attaching NFSe XML to document", e);
				// Don't fail the transmission if attachment fails
			}

			// Send email accordingly with configuration
			ProcEMailNFe.sendEmailNFeThread(nf, false);

			return true;

		} catch (ApiException e) {
			log.log(Level.SEVERE, "Error transmitting DPS: " + e.getMessage(), e);

			// Save error response
			if (e.getResponseBody() != null) {
				NFeUtil.saveXML(String.valueOf(AD_Org_ID), NFeUtil.KIND_NFSE, NFeUtil.MESSAGE_RET_AUTORIZE,
						nf.getDocumentNo(), e.getResponseBody());
			}

			throw new Exception("Erro na transmissão da NFS-e: " + e.getMessage(), e);
		}
	}

	@Override
	public boolean transmit(Properties ctx, int AD_Org_ID, String trxName, List<MLBRNotaFiscal> nfs) throws Exception {
		log.info("NFSe Nacional Batch Transmit Process");

		boolean allSuccess = true;

		// Process each NFSe individually (Nacional standard processes synchronously one by one)
		for (MLBRNotaFiscal nf : nfs) {
			try {
				boolean success = transmit(nf);
				if (!success)
					allSuccess = false;
			} catch (Exception e) {
				log.log(Level.SEVERE, "Error processing NFSe " + nf.getDocumentNo(), e);
				allSuccess = false;
			}
		}

		return allSuccess;
	}

	@Override
	public boolean consult(MLBRNotaFiscal nf) throws Exception {
		// TODO Auto-generated method stub
		return false;
	}

	@Override
	public boolean consult(Properties ctx, int AD_Org_ID, String trxName, List<MLBRNotaFiscal> nfs) throws Exception {
		// TODO Auto-generated method stub
		return false;
	}

	@Override
	public String printNFSe(MLBRNotaFiscal nf) {
		try {
			// Get PDF file
			File pdfFile = getPDF(nf);

			if (pdfFile == null || !pdfFile.exists()) {
				return "@Error@ Não foi possível baixar o DANFSe. Verifique se a NFS-e foi transmitida com sucesso.";
			}

			org.adempiere.webui.apps.AEnv.executeAsyncDesktopTask(new Runnable() {
				@Override
				public void run() {
					try {
						org.adempiere.webui.component.Window win =
								new org.adempiere.webui.window.SimplePDFViewer("DANFSe", new java.io.FileInputStream(pdfFile));
						org.adempiere.webui.desktop.IDesktop appDesktop =
								org.adempiere.webui.session.SessionManager.getAppDesktop();
						appDesktop.showWindow(win, "center");
					} catch (Exception e) {
						log.log(Level.SEVERE, "Error displaying DANFSe PDF", e);
					}
				}
			});

			return "@Success@";

		} catch (Exception e) {
			log.log(Level.SEVERE, "Error printing DANFSe: " + e.getMessage(), e);
			return "@Error@ " + e.getMessage();
		}
	}

	@Override
	public File getPDF(MLBRNotaFiscal nf) {
		File PDF = null;
		try {
			Properties ctx = nf.getCtx();
			int AD_Org_ID = nf.getAD_Org_ID();

			// Get access key from NFSe
			String chaveAcesso = nf.getlbr_NFeID(); // Access key stored in lbr_NFeID

			if (chaveAcesso == null || chaveAcesso.trim().isEmpty()) {
				log.warning("NFSe access key not found. NFSe may not have been transmitted yet.");
				throw new Exception("Chave de acesso da NFS-e não encontrada. A NFS-e pode não ter sido transmitida ainda.");
			}

			if (chaveAcesso.length() != 50) {
				log.warning("NFSe access key has invalid length: " + chaveAcesso.length() + " (expected 50)");
				throw new Exception("Chave de acesso da NFS-e inválida (esperado 50 caracteres, encontrado " + chaveAcesso.length() + ")");
			}

			// Get certificate for this organization
			MLBRDigitalCertificate certificate = MLBRDigitalCertificate.getCertificate(ctx, AD_Org_ID);
			if (certificate == null) {
				throw new Exception("Certificado digital não encontrado");
			}

			// Log certificate info for debugging multi-tenant issues
			log.fine("getPDF - Using certificate for Org ID: " + AD_Org_ID + ", Cert ID: " + certificate.get_ID());

			// Initialize certificate
			certificate.initialize();

			// Get configuration - try Nacional config ("SN") first; fallback to NF's own model
			MLBRNFConfig config = MLBRNFConfig.get(AD_Org_ID, MLBRNFConfig.LBR_NFMODEL_NFSeNacional);
			if (config == null)
				config = MLBRNFConfig.get(AD_Org_ID, nf.getlbr_NFModel());
			if (config == null) {
				throw new Exception("Configuração de NFS-e não encontrada");
			}

			// Get environment and date
			String lbr_NFeEnv = Optional.ofNullable(nf.getlbr_NFeEnv())
					.orElse(config.getlbr_NFeEnv());
			Timestamp date = nf.getDateDoc(); // Use document date for provider configuration

			// Download PDF from API
			PDF = downloadDANFSe(config, lbr_NFeEnv, date, chaveAcesso, certificate);

		} catch (Exception e) {
			log.log(Level.SEVERE, "Error downloading DANFSe PDF: " + e.getMessage(), e);
		}
		return PDF;
	}

	/**
	 * Convert BigDecimal to non-null, string value with exactly 2 decimal places
	 */
	private static String toString(BigDecimal value)
	{
		if (value == null)
			return "0.00";
		return value.setScale(2, RoundingMode.HALF_UP).toPlainString();
	}	//	toString

	/**
	 * Convert Calendar to TSData for XML
	 */
	private static TSData parseDate(Timestamp date)
	{
		SimpleDateFormat sdf = new SimpleDateFormat("yyyy-MM-dd");
		sdf.setTimeZone(TimeZone.getTimeZone("UTC"));
		TSData tsDate = TSData.Factory.newInstance();
		tsDate.setStringValue(sdf.format(date.getTime()));
		return tsDate;
	}	//	toTSDateTimeUTC

	/**
	 * Convert Calendar to TSDateTimeUTC for XML
	 */
	private static TSDateTimeUTC parseDateTime(Timestamp dateTime)
	{
		SimpleDateFormat sdf = new SimpleDateFormat("yyyy-MM-dd'T'HH:mm:ssXXX");
		// Use system default timezone to get local offset (e.g., -03:00 for BRT)
		// sdf.setTimeZone(TimeZone.getTimeZone("UTC"));
		TSDateTimeUTC tsDateTime = TSDateTimeUTC.Factory.newInstance();
		tsDateTime.setStringValue(sdf.format(dateTime.getTime()));
		return tsDateTime;
	}	//	toTSDateTimeUTC

	/**
	 * Compress XML with GZip and encode in Base64
	 *
	 * @param xmlText XML string to compress
	 * @return Base64 encoded GZip compressed string
	 * @throws Exception
	 */
	public static String compressAndEncode(String xmlText) throws Exception {
		try (ByteArrayOutputStream baos = new ByteArrayOutputStream();
			 GZIPOutputStream gzipOut = new GZIPOutputStream(baos)) {

			byte[] xmlBytes = xmlText.getBytes(NFeUtil.NFE_ENCODING);
			gzipOut.write(xmlBytes);
			gzipOut.finish();

			byte[] compressedBytes = baos.toByteArray();
			return Base64.getEncoder().encodeToString(compressedBytes);

		} catch (Exception e) {
			log.log(Level.SEVERE, "Error compressing XML", e);
			throw new Exception("Erro ao comprimir XML: " + e.getMessage(), e);
		}
	}	//	compressAndEncode

	/**
	 * Decompress and decode Base64 GZip compressed XML
	 *
	 * @param base64GZip Base64 encoded GZip compressed string
	 * @return Decompressed XML string
	 * @throws Exception
	 */
	public static String decompressAndDecode(String base64GZip) throws Exception {
		try {
			byte[] compressedBytes = Base64.getDecoder().decode(base64GZip);

			try (java.io.ByteArrayInputStream bais = new java.io.ByteArrayInputStream(compressedBytes);
				 java.util.zip.GZIPInputStream gzipIn = new java.util.zip.GZIPInputStream(bais);
				 ByteArrayOutputStream baos = new ByteArrayOutputStream()) {

				byte[] buffer = new byte[1024];
				int len;
				while ((len = gzipIn.read(buffer)) != -1) {
					baos.write(buffer, 0, len);
				}

				return new String(baos.toByteArray(), NFeUtil.NFE_ENCODING);
			}

		} catch (Exception e) {
			log.log(Level.SEVERE, "Error decompressing XML", e);
			throw new Exception("Erro ao descomprimir XML: " + e.getMessage(), e);
		}
	}	//	decompressAndDecode

	/**
	 * Create SSLContext for mutual TLS authentication
	 *
	 * IMPORTANT: This method creates a fresh SSLContext for each request to ensure
	 * proper certificate isolation in multi-tenant environments. Each organization
	 * has its own certificate and must have its own SSLContext to avoid certificate
	 * caching or connection pooling issues.
	 *
	 * @param certificate Digital certificate
	 * @return Configured SSLContext
	 * @throws Exception
	 */
	public static SSLContext createSSLContext(MLBRDigitalCertificate certificate) throws Exception {
		InputStream certFileOrg = null;
		InputStream certFileWS = null;

		try {
			// Get ICP TrustStore (certificate authority)
			MLBRDigitalCertificate dcICP = MLBRDigitalCertificate.getICPTrustStore();
			if (dcICP == null)
				throw new Exception("TrustStore not found");

			String orgPassword = certificate.getPassword();
			String certType = null;

			// PKCS12 - A1 (File)
			if (MLBRDigitalCertificate.LBR_CERTTYPE_PKCS12.equals(certificate.getlbr_CertType())) {
				certType = "PKCS12";
				certFileOrg = certificate.getAttachment(true).getEntry(0).getInputStream();
				if (certFileOrg == null)
					throw new Exception("Unable to find private key attachment");
			}
			else {
				throw new Exception("Unsupported certificate type: " + certificate.getlbr_CertType());
			}

			// Load client certificate KeyStore - create new instance for isolation
			KeyStore clientKeyStore = KeyStore.getInstance(certType);
			clientKeyStore.load(certFileOrg, orgPassword.toCharArray());

			// Find valid alias
			String alias = certificate.getAlias();
			if (alias != null && clientKeyStore.containsAlias(alias) && clientKeyStore.isKeyEntry(alias)) {
				// Alias is valid
			} else {
				// Find a valid key entry
				Enumeration<String> aliasesEnum = clientKeyStore.aliases();
				while (aliasesEnum.hasMoreElements()) {
					alias = aliasesEnum.nextElement();
					if (clientKeyStore.isKeyEntry(alias)) {
						X509Certificate cert = (X509Certificate) clientKeyStore.getCertificate(alias);
						if (cert.getNotAfter().after(new java.util.Date())) {
							break;
						}
					}
				}
			}

			// Initialize KeyManagerFactory with client certificate - new instance for isolation
			KeyManagerFactory kmf = KeyManagerFactory.getInstance(KeyManagerFactory.getDefaultAlgorithm());
			kmf.init(clientKeyStore, orgPassword.toCharArray());

			// Load TrustStore (ICP certificates)
			certFileWS = dcICP.getAttachment(true).getEntry(0).getInputStream();
			if (certFileWS == null)
				throw new Exception("Unable to find webservices keystore attachment");

			KeyStore trustStore = KeyStore.getInstance("JKS");
			trustStore.load(certFileWS, dcICP.getPassword().toCharArray());

			// Initialize TrustManagerFactory - new instance for isolation
			TrustManagerFactory tmf = TrustManagerFactory.getInstance(TrustManagerFactory.getDefaultAlgorithm());
			tmf.init(trustStore);

			// Create SSLContext - new instance with new SecureRandom for complete isolation
			SSLContext sslContext = SSLContext.getInstance("TLS");
			sslContext.init(kmf.getKeyManagers(), tmf.getTrustManagers(), new SecureRandom());

			// CRITICAL: Prevent SSL session caching between different certificates
			// Each certificate must have its own SSL session to avoid reuse issues
			// Disable session cache completely to ensure no session reuse across different certs
			sslContext.getClientSessionContext().setSessionCacheSize(0);  // Disable session cache
			sslContext.getClientSessionContext().setSessionTimeout(0);     // Disable session timeout

			return sslContext;

		} catch (Exception e) {
			log.log(Level.SEVERE, "Error creating SSL context", e);
			throw new Exception("Failed to configure SSL/TLS: " + e.getMessage(), e);
		} finally {
			// Clean up input streams
			if (certFileOrg != null) {
				try { certFileOrg.close(); } catch (Exception e) { /* ignore */ }
			}
			if (certFileWS != null) {
				try { certFileWS.close(); } catch (Exception e) { /* ignore */ }
			}
		}
	}

	/**
	 * Get DANFSe URL from NFSeProvider configuration
	 *
	 * @param config NF Configuration
	 * @param lbr_NFeEnv Environment (Production/Homologation)
	 * @param date Date to determine which provider configuration to use (based on ValidFrom)
	 * @return DANFSe base URL (hostname only, without protocol)
	 * @throws Exception if configuration not found
	 */
	private String getDANFSeURL(MLBRNFConfig config, String lbr_NFeEnv, Timestamp date) throws Exception {
		if (config == null) {
			throw new Exception("Configuração de NFS-e não encontrada para a organização");
		}

		// Get NFSe Provider URL using config's getProvider method
		MNFSeProviderURL providerURL = config.getProvider(lbr_NFeEnv, date)
			.orElseThrow(() -> new Exception("URL do provedor de NFS-e não encontrada para o ambiente: " + lbr_NFeEnv));

		try {
			// Get DANFSe URL as URL object and extract hostname
			java.net.URL url = providerURL.getLBR_DANFSe_URLAsURL();
			String hostname = url.getHost();

			log.fine("DANFSe URL from config: " + hostname + " (from " + url.toString() + ")");
			return hostname;

		} catch (java.net.MalformedURLException e) {
			log.log(Level.SEVERE, "Invalid DANFSe URL format", e);
			throw new Exception("Formato de URL do DANFSe inválido: " + e.getMessage());
		}
	}	//	getDANFSeURL

	/**
	 * Get NFSe Transmission URL from NFSeProvider configuration
	 *
	 * @param config NF Configuration
	 * @param lbr_NFeEnv Environment (Production/Homologation)
	 * @param date Date to determine which provider configuration to use (based on ValidFrom)
	 * @return NFSe transmission base URL (hostname only, without protocol)
	 * @throws Exception if configuration not found
	 */
	private String getNFSeURL(MLBRNFConfig config, String lbr_NFeEnv, Timestamp date) throws Exception {
		if (config == null) {
			throw new Exception("Configuração de NFS-e não encontrada para a organização");
		}

		// Get NFSe Provider URL using config's getProvider method
		MNFSeProviderURL providerURL = config.getProvider(lbr_NFeEnv, date)
			.orElseThrow(() -> new Exception("URL do provedor de NFS-e não encontrada para o ambiente: " + lbr_NFeEnv));

		try {
			// Get base URL as URL object and extract hostname
			java.net.URL url = providerURL.getURLAsURL();
			String hostname = url.getHost();

			log.fine("NFSe Transmission URL from config: " + hostname + " (from " + url.toString() + ")");
			return hostname;

		} catch (java.net.MalformedURLException e) {
			log.log(Level.SEVERE, "Invalid NFSe transmission URL format", e);
			throw new Exception("Formato de URL de transmissão da NFS-e inválido: " + e.getMessage());
		}
	}	//	getNFSeURL

	/**
	 * Download DANFSe PDF from government API
	 *
	 * @param config NF Configuration
	 * @param lbr_NFeEnv Environment (Production/Homologation)
	 * @param date Date to determine provider configuration
	 * @param chaveAcesso 50-character NFSe access key
	 * @param certificate Digital certificate
	 * @return PDF file
	 * @throws Exception if download fails
	 */
	private File downloadDANFSe(MLBRNFConfig config, String lbr_NFeEnv, Timestamp date,
			String chaveAcesso, MLBRDigitalCertificate certificate) throws Exception {
		log.info("Downloading DANFSe PDF for access key: " + chaveAcesso +
				", Certificate ID: " + certificate.get_ID());

		// Get base URL from configuration
		String baseUrl = getDANFSeURL(config, lbr_NFeEnv, date);

		// Configure SSL Context for mutual TLS authentication
		SSLContext sslContext = createSSLContext(certificate);

		// Build request URL
		String url = "https://" + baseUrl + "/danfse/" + chaveAcesso;
		log.info("Requesting DANFSe from: " + url);

		Exception lastException = null;

		for (int attempt = 1; attempt <= MAX_RETRIES; attempt++) {
			javax.net.ssl.HttpsURLConnection conn = null;
			try {
				java.net.URL requestUrl = new java.net.URL(url);
				conn = (javax.net.ssl.HttpsURLConnection) requestUrl.openConnection();
				conn.setSSLSocketFactory(sslContext.getSocketFactory());
				conn.setRequestMethod("GET");
				conn.setRequestProperty("Accept", "application/pdf, application/json;q=0.9, */*;q=0.8");
				conn.setRequestProperty("User-Agent", "NfseClient/1.0 (Java)");
				conn.setConnectTimeout(30000);
				conn.setReadTimeout(60000);
				conn.setInstanceFollowRedirects(true);

				int statusCode = conn.getResponseCode();

				// Retry on transient/Cloudflare errors
				if (statusCode == 502 || statusCode == 503 || statusCode == 504
						|| statusCode == 520 || statusCode == 521 || statusCode == 522) {
					log.warning("DANFSe API returned " + statusCode + " on attempt " + attempt + "/" + MAX_RETRIES);
					lastException = new Exception("DANFSe API returned status " + statusCode);
					Thread.sleep(500L * attempt);
					continue;
				}

				if (statusCode != 200) {
					InputStream errorStream = conn.getErrorStream();
					String errorBody = errorStream != null ? new String(errorStream.readAllBytes()) : "";
					throw new Exception("DANFSe API returned status " + statusCode + ": " + errorBody);
				}

				// Create temporary file
				String nfseNumber = chaveAcesso.length() >= 23 ? chaveAcesso.substring(8, 23) : chaveAcesso;
				File pdfFile = File.createTempFile("DANFSe_" + nfseNumber + "_", ".pdf");
				pdfFile.deleteOnExit();

				// Write response to file
				try (InputStream in = conn.getInputStream()) {
					java.nio.file.Files.copy(in, pdfFile.toPath(), java.nio.file.StandardCopyOption.REPLACE_EXISTING);
				}

				log.info("DANFSe PDF downloaded successfully to: " + pdfFile.getAbsolutePath());
				return pdfFile;

			} catch (java.net.SocketTimeoutException | java.net.ConnectException e) {
				log.warning("Connection issue on attempt " + attempt + "/" + MAX_RETRIES + ": " + e.getMessage());
				lastException = e;
				if (attempt < MAX_RETRIES) {
					Thread.sleep(500L * attempt);
				}
			} finally {
				if (conn != null) {
					conn.disconnect();
				}
			}
		}

		throw new Exception("Falha ao baixar DANFSe após " + MAX_RETRIES + " tentativas: "
				+ (lastException != null ? lastException.getMessage() : "erro desconhecido"), lastException);
	}	//	downloadDANFSe


	@Override
	public boolean cancel(MLBRNotaFiscal nf) throws Exception {
		log.info("NFSe Nacional Cancel Process - NFSe: " + nf.getlbr_NFENo());

		// Force IPv4 to fix DNS resolution issues
		System.setProperty("java.net.preferIPv4Stack", "true");
		System.setProperty("java.net.preferIPv4Addresses", "true");

		Properties ctx = nf.getCtx();
		int AD_Org_ID = nf.getAD_Org_ID();
		String chaveAcesso = nf.getlbr_NFeID();

		// Validate NFSe was transmitted
		if (chaveAcesso == null || chaveAcesso.trim().isEmpty()) {
			throw new Exception("NFS-e não foi transmitida. Não é possível cancelar.");
		}

		// Create cancellation event document
		PedRegEventoDocument document = PedRegEventoDocument.Factory.newInstance();
		TCPedRegEvt pedRegEvento = document.addNewPedRegEvento();
		pedRegEvento.setVersao("1.01");

		// Create infPedReg
		TCInfPedReg infPedReg = pedRegEvento.addNewInfPedReg();

		// Set ID attribute: "PRE" + chNFSe (50) + tpEvento (6)
		// tpEvento for cancellation = 101101
		MOrgInfo orgInfo = MOrgInfo.get(ctx, AD_Org_ID, nf.get_TrxName());
		String tpEvento = "101101";
		String eventId = String.format("PRE%s%s", chaveAcesso, tpEvento);
		infPedReg.setId(eventId);

		// Environment
		infPedReg.setTpAmb(MLBRNotaFiscal.LBR_NFEENV_Production.equals(nf.getlbr_NFeEnv()) ?
				org.kenos.v101.br.gov.fazenda.sped.nfse.TSTipoAmbiente.X_1 :
				org.kenos.v101.br.gov.fazenda.sped.nfse.TSTipoAmbiente.X_2);

		// Application version
		infPedReg.setVerAplic("1.00");

		// Event date/time
		infPedReg.xsetDhEvento(parseDateTime(new Timestamp(System.currentTimeMillis())));

		// NFSe access key
		infPedReg.setChNFSe(chaveAcesso);

		// Provider CNPJ or CPF
		String cnpjf = TextUtil.toNumeric(nf.getlbr_CNPJ());
		if (cnpjf != null && cnpjf.length() > 11)
			infPedReg.setCNPJAutor(cnpjf);
		else
			infPedReg.setCPFAutor(cnpjf);

		// Cancellation event details
		TE101101 evCancelamento = infPedReg.addNewE101101();
		evCancelamento.setCMotivo(TSCodJustCanc.X_1); // Erro na Emissão

		// Build cancellation reason text
		String motivo = "Erro na emissão da NFS-e";
		if (nf.getlbr_MotivoCancel() != null && !nf.getlbr_MotivoCancel().trim().isEmpty()) {
			if (nf.getlbr_MotivoCancel().length() < 15)
				motivo = nf.getlbr_MotivoCancel() + " - Erro na emissão da NFS-e";
			else
				motivo = nf.getlbr_MotivoCancel();
		}
		evCancelamento.setXMotivo(motivo);
		evCancelamento.setXDesc(TE101101.XDesc.CANCELAMENTO_DE_NFS_E);

		// Sign the document
		SignatureUtil signatureUtil = new SignatureUtil(orgInfo, SignatureUtil.OUTROS, "infPedReg");
		signatureUtil.sign(document, pedRegEvento.newCursor());

		// Validate the document
//		NFeUtil.validate(document);

		String xmlText = "<?xml version=\"1.0\" encoding=\"UTF-8\"?>" + document.xmlText(NFeUtil.getXmlOpt());

		// Save cancellation request XML
		NFeUtil.saveXML(String.valueOf(AD_Org_ID), NFeUtil.KIND_NFSE, "cancel-req",
				nf.getDocumentNo(), xmlText);

		// Compress and encode event XML
		String eventXmlGZipB64 = compressAndEncode(xmlText);

		// Get certificate
		MLBRDigitalCertificate certificate = MLBRDigitalCertificate.getCertificate(ctx, AD_Org_ID);
		if (certificate == null)
			throw new Exception("@Error@ Certificado Inválido");

		log.fine("Using certificate for Org ID: " + AD_Org_ID + ", Cert ID: " + certificate.get_ID());

		// Get configuration - try Nacional config ("SN") first; fallback to NF's own model
		MLBRNFConfig config = MLBRNFConfig.get(AD_Org_ID, MLBRNFConfig.LBR_NFMODEL_NFSeNacional);
		if (config == null)
			config = MLBRNFConfig.get(AD_Org_ID, nf.getlbr_NFModel());
		if (config == null)
			throw new Exception("@Error@ Configuração de NFS-e não encontrada");

		// Initialize certificate
		certificate.initialize();

		// Get base URL from configuration
		String lbr_NFeEnv = Optional.ofNullable(nf.getlbr_NFeEnv())
				.orElse(config.getlbr_NFeEnv());
		Timestamp date = nf.getDateDoc();
		String baseUrl = getNFSeURL(config, lbr_NFeEnv, date);

		// Configure SSL Context for mutual TLS authentication
		// IMPORTANT: Create a fresh SSLContext for each request to avoid certificate caching issues
		SSLContext sslContext = createSSLContext(certificate);

		log.info("NFSe Event API Base URL: " + baseUrl);

		// Configure API client - must create NEW instance for each request to avoid certificate reuse
		ApiClient apiClient = new ApiClient();

		// Create a fresh HttpClient.Builder for this specific request
		// The builder will be used by ApiClient to create the HttpClient
		java.net.http.HttpClient.Builder httpClientBuilder = java.net.http.HttpClient.newBuilder()
			.sslContext(sslContext)
			.version(java.net.http.HttpClient.Version.HTTP_1_1)  // Force HTTP/1.1
			.connectTimeout(java.time.Duration.ofSeconds(30));

		apiClient.setHttpClientBuilder(httpClientBuilder);
		apiClient.setScheme("https");
		apiClient.setHost(baseUrl);

		// Create API instance
		EventosApi eventosApi = new EventosApi(apiClient);

		try {
			// Create event request
			EventosPostRequest request = new EventosPostRequest();
			request.setPedidoRegistroEventoXmlGZipB64(eventXmlGZipB64);

			// Transmit cancellation event
			EventosPostResponseSucesso response = eventosApi.eventosPost(chaveAcesso, request);

			// Save response XML
			String cancelResponseXml = null;
			if (response.getEventoXmlGZipB64() != null) {
				cancelResponseXml = decompressAndDecode(response.getEventoXmlGZipB64());
				NFeUtil.saveXML(String.valueOf(AD_Org_ID), NFeUtil.KIND_NFSE, "cancel-ret",
						nf.getDocumentNo(), cancelResponseXml);
			}

			log.info("Event processed successfully - Ambiente: " + response.getTipoAmbiente() +
					", Versao: " + response.getVersaoAplicativo());

			// Update NFSe status
			nf.setDocAction(MLBRNotaFiscal.DOCACTION_None);
			nf.setDocStatus(MLBRNotaFiscal.DOCSTATUS_Voided);
			nf.save();

			// Attach cancellation event XML to the document
			if (cancelResponseXml != null) {
				try {
					// Create new attachment with cancellation event XML
					nf.getAttachment(true); // FIX
					MAttachment attachment = nf.createAttachment();
					String fileName = chaveAcesso + "-cancel.xml";
					attachment.addEntry(fileName, cancelResponseXml.getBytes(NFeUtil.NFE_ENCODING));
					if (attachment.save()) {
						log.info("Cancellation event XML attached successfully: " + fileName);
					}
				} catch (Exception e) {
					log.log(Level.WARNING, "Error attaching cancellation event XML to document", e);
					// Don't fail the cancellation if attachment fails
				}
			}

			log.info("NFSe cancelled successfully: " + nf.getlbr_NFENo());
			return true;

		} catch (ApiException e) {
			log.log(Level.SEVERE, "Error cancelling NFSe: " + e.getMessage(), e);

			// Save error response
			if (e.getResponseBody() != null) {
				NFeUtil.saveXML(String.valueOf(AD_Org_ID), NFeUtil.KIND_NFSE, "cancel-ret",
						nf.getDocumentNo(), e.getResponseBody());

				// Check if error is E0840
				try {
					ObjectMapper mapper = new ObjectMapper();
					JsonNode root = mapper.readTree(e.getResponseBody());
					JsonNode erros = root.get("erro");

					if (erros != null && erros.isArray()) {
						for (JsonNode erro : erros) {
							if ("E0840".equals(erro.get("codigo").asText())) {
								// NF already cancelled in SEFIN
								nf.setDocAction(MLBRNotaFiscal.DOCACTION_None);
								nf.setDocStatus(MLBRNotaFiscal.DOCSTATUS_Voided);
								nf.save();

								log.info("NFSe already cancelled in SEFIN, updated ERP status: " + nf.getlbr_NFENo());
								return true;
							}
						}
					}
				} catch (Exception jsonEx) {
					log.log(Level.WARNING, "Could not parse error response as JSON", jsonEx);
					// Fall through to throw original exception
				}
			}

			throw new Exception("Erro no cancelamento da NFS-e: " + e.getMessage(), e);
		}
	}
}	//	NFSeNacionalv101
