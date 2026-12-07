package org.kenos.idempiere.lbr.nfse;

import java.awt.image.BufferedImage;
import java.io.File;
import java.io.IOException;
import java.io.InputStream;
import java.io.UnsupportedEncodingException;
import java.math.BigDecimal;
import java.math.RoundingMode;
import java.net.MalformedURLException;
import java.sql.Timestamp;
import java.text.MessageFormat;
import java.util.ArrayList;
import java.util.Arrays;
import java.util.Calendar;
import java.util.HashMap;
import java.util.List;
import java.util.Map;
import java.util.Properties;
import java.util.logging.Level;
import java.util.stream.Collectors;

import javax.imageio.ImageIO;

import org.adempiere.base.Service;
import org.adempiere.model.POWrapper;
import org.adempiere.report.jasper.JRViewerProvider;
import org.adempierelbr.model.MLBRDigitalCertificate;
import org.adempierelbr.model.MLBRNFConfig;
import org.adempierelbr.model.MLBRNotaFiscal;
import org.adempierelbr.model.MLBRTaxStatus;
import org.adempierelbr.model.X_LBR_NFTax;
import org.adempierelbr.model.X_LBR_TaxGroup;
import org.adempierelbr.nfse.INFSe;
import org.adempierelbr.process.ProcEMailNFe;
import org.adempierelbr.process.ProcReturnRPS;
import org.adempierelbr.util.BPartnerUtil;
import org.adempierelbr.util.NFeUtil;
import org.adempierelbr.util.SignatureUtil;
import org.adempierelbr.util.TextUtil;
import org.adempierelbr.validator.ValidatorBPartner;
import org.adempierelbr.wrapper.I_W_C_BPartner;
import org.apache.commons.httpclient.HttpClient;
import org.apache.commons.httpclient.methods.GetMethod;
import org.apache.xmlbeans.XmlCalendar;
import org.compiere.model.MBPartner;
import org.compiere.model.MBPartnerLocation;
import org.compiere.model.MLocation;
import org.compiere.model.MOrgInfo;
import org.compiere.model.MSequence;
import org.compiere.model.MSysConfig;
import org.compiere.model.X_C_City;
import org.compiere.util.CLogger;
import org.compiere.util.DB;
import org.compiere.util.Env;
import org.kenos.idempiere.lbr.base.model.SysConfig;
import org.kenos.v02.br.gov.sp.prefeitura.nfe.PedidoCancelamentoNFeDocument;
import org.kenos.v02.br.gov.sp.prefeitura.nfe.PedidoCancelamentoNFeDocument.PedidoCancelamentoNFe;
import org.kenos.v02.br.gov.sp.prefeitura.nfe.PedidoCancelamentoNFeDocument.PedidoCancelamentoNFe.Detalhe;
import org.kenos.v02.br.gov.sp.prefeitura.nfe.PedidoEnvioLoteRPSDocument;
import org.kenos.v02.br.gov.sp.prefeitura.nfe.PedidoEnvioLoteRPSDocument.PedidoEnvioLoteRPS;
import org.kenos.v02.br.gov.sp.prefeitura.nfe.PedidoEnvioLoteRPSDocument.PedidoEnvioLoteRPS.Cabecalho;
import org.kenos.v02.br.gov.sp.prefeitura.nfe.RetornoCancelamentoNFeDocument;
import org.kenos.v02.br.gov.sp.prefeitura.nfe.RetornoCancelamentoNFeDocument.RetornoCancelamentoNFe;
import org.kenos.v02.br.gov.sp.prefeitura.nfe.RetornoEnvioLoteRPSDocument;
import org.kenos.v02.br.gov.sp.prefeitura.nfe.RetornoEnvioLoteRPSDocument.RetornoEnvioLoteRPS;
import org.kenos.v02.br.gov.sp.prefeitura.nfe.TpAssinatura;
import org.kenos.v02.br.gov.sp.prefeitura.nfe.TpAssinaturaCancelamento;
import org.kenos.v02.br.gov.sp.prefeitura.nfe.TpCPFCNPJ;
import org.kenos.v02.br.gov.sp.prefeitura.nfe.TpCPFCNPJNIF;
import org.kenos.v02.br.gov.sp.prefeitura.nfe.TpChaveNFe;
import org.kenos.v02.br.gov.sp.prefeitura.nfe.TpChaveNFeRPS;
import org.kenos.v02.br.gov.sp.prefeitura.nfe.TpChaveRPS;
import org.kenos.v02.br.gov.sp.prefeitura.nfe.TpEndereco;
import org.kenos.v02.br.gov.sp.prefeitura.nfe.TpEvento;
import org.kenos.v02.br.gov.sp.prefeitura.nfe.TpRPS;
import org.kenos.v02.br.gov.sp.prefeitura.nfe.TpStatusNFe;
import org.kenos.v02.br.gov.sp.prefeitura.nfe.TpTipoRPS;

import br.gov.sp.prefeitura.www.nfe.v02.LoteNFeStub;
import net.sf.jasperreports.engine.JREmptyDataSource;
import net.sf.jasperreports.engine.JasperExportManager;
import net.sf.jasperreports.engine.JasperFillManager;
import net.sf.jasperreports.engine.JasperPrint;
import net.sf.jasperreports.engine.JasperReport;
import net.sf.jasperreports.engine.util.JRLoader;

/**
 * 		NFS-e para a cidade de São Paulo - Versão 2 (Reforma Tributária)
 *
 * 	@author Ricardo Santana (Kenos, www.kenos.com.br)
 *	@version $Id: NFSeSaoPauloV02.java, v2.0 2025/12/11, ralexsander Exp $
 */
public class NFSeSaoPauloV02 implements INFSe
{
	/** Log			*/
	private static CLogger log = CLogger.getCLogger(NFSeSaoPauloV02.class);

	/** Versão RPS		*/
	private static final String VERSAO_RPS = "002";

	/**
	 *  Tipo de integração, via Webservice ou via arquivo de RPS
	 */
	@Override
	public String getType()
	{
		return TYPE_SYNCHRONOUS;
	}	//	getType

	@Override
	public byte[] getXML(MLBRNotaFiscal nf) throws UnsupportedEncodingException
	{
		Properties ctx = Env.getCtx();
		String trxName = nf.get_TrxName();
		//
		I_W_C_BPartner bp = POWrapper.create(new MBPartner (Env.getCtx(), nf.getC_BPartner_ID(), trxName), I_W_C_BPartner.class);
		//
		MBPartnerLocation bpartLoc = new MBPartnerLocation(ctx, nf.getC_BPartner_Location_ID(), trxName);
		MLocation bpLoc = bpartLoc.getLocation(false);
		MLocation location = new MLocation(ctx, bpLoc.getC_Location_ID(), trxName);
		X_C_City c = BPartnerUtil.getX_C_City(ctx, location, null);
		String cityCode = "";
		//
		if (c != null && c.get_ValueAsString("lbr_CityCode") != null)
			cityCode = c.get_ValueAsString("lbr_CityCode");

		//	Gera a sequência de RPS neste momento
		if (!MSysConfig.getBooleanValue(SysConfig.LBR_REALTIME_RPS_NUMBER, true, nf.getAD_Client_ID())
				&& MLBRNotaFiscal.RPS_TEMP.equals(nf.getDocumentNo()))
		{
			nf.setDocumentNo(MSequence.getDocumentNo(nf.getC_DocTypeTarget_ID(), trxName, false));
			nf.save();
		}

		//
		TpChaveRPS tpChaveRPS 		= TpChaveRPS.Factory.newInstance();
		TpRPS tpRPS					= TpRPS.Factory.newInstance();

		tpChaveRPS.setInscricaoPrestador(toLong (nf.getlbr_OrgCCM()));
		tpChaveRPS.setNumeroRPS(toLong (nf.getDocumentNo()));
		tpChaveRPS.setSerieRPS(nf.getlbr_NFSerie());

		//	Date ZULU
		Calendar cal = Calendar.getInstance();
		cal.setTimeInMillis (nf.getDateDoc().getTime());

		//	Set date this way to avoid time zone incompatibilities
		Calendar xmlCal = new XmlCalendar ();
		xmlCal.set(Calendar.YEAR, 			cal.get (Calendar.YEAR));
		xmlCal.set(Calendar.MONTH, 			cal.get (Calendar.MONTH));
		xmlCal.set(Calendar.DAY_OF_MONTH, 	cal.get (Calendar.DAY_OF_MONTH));

		tpRPS.setChaveRPS(tpChaveRPS);
		tpRPS.setTipoRPS(TpTipoRPS.RPS);
		tpRPS.setDataEmissao(xmlCal);
		tpRPS.setStatusRPS(TpStatusNFe.N);

		//	v2 - Reforma Tributária: ValorInicialCobrado ao invés de ValorServicos
		tpRPS.setValorFinalCobrado(toBD (nf.getlbr_ServiceTotalAmt()));
		tpRPS.setValorDeducoes(Env.ZERO.stripTrailingZeros());

		//	Load and validate all tax data using wrapper
		ServiceTaxWrapper taxData = new ServiceTaxWrapper(nf);

		//	Check for validation errors
		if (!taxData.isValid())
		{
			//	Log all validation errors
			for (String error : taxData.getValidationErrors())
			{
				log.log(Level.WARNING, "Tax validation: " + error);
			}

			//	For critical errors (no service code), throw exception
			if (taxData.getServiceCode().isEmpty())
			{
				throw new UnsupportedEncodingException(
					"Cannot generate NFSe XML: " + taxData.getValidationErrorMessage());
			}
		}

		tpRPS.setValorPIS(taxData.getPISAmt());
		tpRPS.setValorCOFINS(taxData.getCOFINSAmt());
		tpRPS.setValorINSS(taxData.getINSSAmt());
		tpRPS.setValorIPI(taxData.getIPIAmt());
		tpRPS.setValorIR(taxData.getIRAmt());
		tpRPS.setValorCSLL(taxData.getCSLLAmt());
		tpRPS.setExigibilidadeSuspensa(0);
		tpRPS.setPagamentoParceladoAntecipado(0);
		tpRPS.setNBS(taxData.getNBSCode());
		tpRPS.setCLocPrestacao(3550308);	//	FIXME
		
		//
		TpCPFCNPJNIF tpCPFCNPJ = tpRPS.addNewCPFCNPJTomador();
		//
		if (MLBRNotaFiscal.LBR_BPTYPEBR_PF_Individual.equals(nf.getlbr_BPTypeBR()))
			tpCPFCNPJ.setCPF(TextUtil.toNumeric (nf.getlbr_BPCNPJ()));
		else if (MLBRNotaFiscal.LBR_BPTYPEBR_PJ_LegalEntity.equals(nf.getlbr_BPTypeBR()))
			tpCPFCNPJ.setCNPJ(TextUtil.toNumeric (nf.getlbr_BPCNPJ()));
		else
			tpCPFCNPJ.setCNPJ(TextUtil.lPad("", 14)); // Referente a Notas de Exportação com CNPJ zeros

		//
		String ccm = bp.getlbr_CCM();
		if (bp != null && ccm != null && !ccm.trim().isEmpty() && "3550308".equals(cityCode)) // São Paulo
			tpRPS.setInscricaoMunicipalTomador (toLong (ccm));
		//
		tpRPS.setInscricaoEstadualTomador(toLong (nf.getlbr_BPIE()));
		tpRPS.setRazaoSocialTomador(nf.getBPName());
		//
		if (!MLBRNotaFiscal.LBR_BPTYPEBR_XX_Foreigner.equals(nf.getlbr_BPTypeBR()))
		{
			TpEndereco end = tpRPS.addNewEnderecoTomador();
			end.setLogradouro(nf.getlbr_BPAddress1());
			end.setNumeroEndereco(nf.getlbr_BPAddress2());
			end.setBairro(nf.getlbr_BPAddress3());
			if (nf.getlbr_BPAddress4() != null)
				end.setComplementoEndereco(nf.getlbr_BPAddress4());

			end.setCEP(TextUtil.toNumeric (nf.getlbr_BPPostal()));

			end.setCidade(toInt (cityCode));	//	Cod. da Cidade

			end.setUF(nf.getlbr_BPRegion());
		}
		//
		//	Use line-level data from wrapper
		BigDecimal issRate = taxData.getISSRate();
		String serviceCode = taxData.getServiceCode();
		String issIndicator = taxData.getISSIndicator();
		String discriminacao = nf.getDescription();
//		BigDecimal issAmt = taxData.getISSAmt();

		//
		tpRPS.setAliquotaServicos(issRate);
		tpRPS.setCodigoServico(TextUtil.toNumeric (serviceCode));
		tpRPS.setTributacaoRPS(getTributacao(issIndicator, true));
		
		if (discriminacao == null)
			discriminacao = "Prestação de Serviços";
		else
			discriminacao = discriminacao.replace("\n", "|").replace("  ", "").trim();
		tpRPS.setDiscriminacao(discriminacao);
		//
		String eMailNFe = nf.getLBR_EMailNFe();
		if (eMailNFe != null && !eMailNFe.isBlank())
		{
			//	Use ; as separator
			eMailNFe = eMailNFe.trim().replace(" ", "").replace(",", ";");

			//	Check individual emails
			eMailNFe = Arrays.asList(eMailNFe.split(";")).stream()
				.filter(s -> s.matches(ValidatorBPartner.REGEX_EMAIL))
				.collect(Collectors.joining(";"));
			//
			int mailLenght = 75;
			if (eMailNFe.length() > mailLenght)
			{
				int count=0;
				while (eMailNFe.length() > mailLenght && eMailNFe.indexOf(";") > 0)
				{
					if (count++ > 10)
						break;
					eMailNFe = eMailNFe.substring(0, eMailNFe.lastIndexOf(";"));
				}
			}

			if (eMailNFe.length() <= mailLenght)
				tpRPS.setEmailTomador(eMailNFe);
		}

		tpRPS.setISSRetido(taxData.isRetainedISS());

		//	Criar elemento IBSCBS
		org.kenos.v02.br.gov.sp.prefeitura.nfe.TpIBSCBS ibscbs = tpRPS.addNewIBSCBS();

		//	finNFSe - Finalidade da emissão (0 = NFS-e regular)
		ibscbs.setFinNFSe(0);

		//	indFinal - Indicador de uso/consumo pessoal (0-Não ou 1-Sim)
		//	Baseado no tipo de transação: 1 para End Customer, 0 para outros
		ibscbs.setIndFinal(nf.isEndCustomer() ? 1 : 0);

		//	cIndOp - Código indicador da operação (usar "01" como padrão - Operação Normal)
		//	TODO: Este código deve ser configurável no sistema para suportar diferentes tipos de operações
		ibscbs.setCIndOp("030101");	//	FIXME

		//	indDest - Indicador do destinatário (1 = Tomador do Serviço)
		ibscbs.setIndDest(1);

		//	valores - Grupo de valores (obrigatório)
		org.kenos.v02.br.gov.sp.prefeitura.nfe.TpValores valores = ibscbs.addNewValores();

		//	trib - Grupo de tributos (obrigatório)
		org.kenos.v02.br.gov.sp.prefeitura.nfe.TpTrib trib = valores.addNewTrib();

		//	gIBSCBS - Grupo IBS/CBS (obrigatório)
		org.kenos.v02.br.gov.sp.prefeitura.nfe.TpGIBSCBS gibscbs = trib.addNewGIBSCBS();

		//	cClassTrib - Código de classificação tributária
		//	Use actual tax class value from CBS tax instead of service code
		gibscbs.setCClassTrib(taxData.getCBSTaxClass());

		try
		{
			sign (nf.getAD_Org_ID(), tpRPS);
		}

		//	Colocar o erro no log
		catch (Exception e)
		{
			log.log (Level.SEVERE, tpRPS.xmlText(), e);
		}

		String xmlText = tpRPS.xmlText(NFeUtil.getXmlOpt());
		NFeUtil.saveXML (String.valueOf(nf.getAD_Org_ID()), NFeUtil.KIND_NFSE, NFeUtil.MESSAGE_XML, nf.getDocumentNo(), xmlText.toString());

		//
		return xmlText.getBytes(NFeUtil.NFE_ENCODING);
	}	//	getXML

	@Override
	public StringBuilder getRPS(List<MLBRNotaFiscal> nfs) throws Exception
	{
		String ccm = null;

		//	Contador de linhas do RPS
		int countReg 			= 0;

		//	Valor total dos serviços para validação do RPS
		BigDecimal servTotal 	= Env.ZERO;

		//	Valor total das deduções para validação do RPS
		BigDecimal dedTotal 	= Env.ZERO;

		//	Controle das datas
		Timestamp dateFrom = null;
		Timestamp dateTo = null;

		//	RPS
		StringBuilder rps = new StringBuilder();

		for (MLBRNotaFiscal nf : nfs)
		{
			//	Identifica o emissor
			MOrgInfo orgInfo = MOrgInfo.get(nf.getCtx(), nf.getAD_Org_ID(), nf.get_TrxName());
			String actualCCM = orgInfo.get_ValueAsString("lbr_CCM");

			//	Atribui o CCM deste lote
			if (ccm == null)
				ccm = actualCCM;

			//	Valida a Inscrição Municipal (IM / CCM)
			if (ccm == null)
				throw new Exception ("Impossível emitir RPS de múltiplas Organizações");

			//	Valida se todas as NFs são da mesma Organização
			if (!ccm.equals(actualCCM))
				throw new Exception ("Impossível emitir RPS de múltiplas Organizações");

			//	Procura o XML nos anexos
			byte[] xmlData = nf.getAttachmentData("xml");
			if (xmlData == null || xmlData.length == 0)
				xmlData = getXML (nf);	//	Gera um novo XML

			TpRPS tpRPS = TpRPS.Factory.parse(new String (xmlData));
			//
			rps.append("6");
			rps.append(TextUtil.rPad(tpRPS.xgetTipoRPS().getStringValue(), 5));
			rps.append(TextUtil.rPad(tpRPS.getChaveRPS().getSerieRPS(), 5));
			rps.append(TextUtil.lPad(tpRPS.getChaveRPS().xgetNumeroRPS().getStringValue(), 12));
			rps.append(date (tpRPS.getDataEmissao()));
			rps.append(TextUtil.rPad(statusRPS(tpRPS.xgetStatusRPS().getStringValue()), 1));

			//	v2 - Reforma Tributária: usar ValorFinalCobrado
			BigDecimal valorRPS = tpRPS.isSetValorFinalCobrado() ? tpRPS.getValorFinalCobrado() :
				(tpRPS.isSetValorInicialCobrado() ? tpRPS.getValorInicialCobrado() : Env.ZERO);
			rps.append(TextUtil.lPad(valorRPS, 15));
			rps.append(TextUtil.lPad(tpRPS.getValorDeducoes(), 15));
			rps.append(TextUtil.lPad(tpRPS.xgetCodigoServico().getStringValue(), 5));
			rps.append(TextUtil.lPad(tpRPS.getAliquotaServicos(), 4));
			rps.append(TextUtil.lPad(issWithhold(tpRPS.getISSRetido()), 1));
			//
			if (tpRPS.getCPFCNPJTomador() != null)
			{
				rps.append(TextUtil.lPad(cnpj(tpRPS.getCPFCNPJTomador().getCNPJ()), 1));
				rps.append(TextUtil.lPad(tpRPS.getCPFCNPJTomador().getCNPJ(), 14));
			}
			else
				rps.append("3"+TextUtil.lPad("0", 14));
			//
			rps.append(TextUtil.lPad("" + tpRPS.getInscricaoMunicipalTomador(), 8));
			rps.append(TextUtil.lPad("" + tpRPS.getInscricaoEstadualTomador(), 12));
			rps.append(TextUtil.rPad(tpRPS.getRazaoSocialTomador(), 75));
			rps.append(TextUtil.rPad(tpRPS.getEnderecoTomador().getTipoLogradouro(), 3));
			rps.append(TextUtil.rPad(tpRPS.getEnderecoTomador().getLogradouro(), 50));
			rps.append(TextUtil.rPad(tpRPS.getEnderecoTomador().getNumeroEndereco(), 10));
			rps.append(TextUtil.rPad(tpRPS.getEnderecoTomador().getComplementoEndereco(), 30));
			rps.append(TextUtil.rPad(tpRPS.getEnderecoTomador().getBairro(), 30));
			rps.append(TextUtil.rPad(city("" + tpRPS.getEnderecoTomador().getCidade()), 50));
			rps.append(TextUtil.rPad(tpRPS.getEnderecoTomador().getUF(), 2));
			rps.append(TextUtil.rPad("" + tpRPS.getEnderecoTomador().getCEP(), 8));
			rps.append(TextUtil.pad(tpRPS.getEmailTomador(), ' ', 75, false, false, false)); //	Não retira caracteres especiais

			rps.append(TextUtil.lPad(tpRPS.getValorPIS(), 15));
			rps.append(TextUtil.lPad(tpRPS.getValorCOFINS(), 15));
			rps.append(TextUtil.lPad(tpRPS.getValorINSS(), 15));
			rps.append(TextUtil.lPad(tpRPS.getValorIR(), 15));
			rps.append(TextUtil.lPad(tpRPS.getValorCSLL(), 15));
			rps.append(TextUtil.lPad("", 15)); 	// 	ValorCargaTributaria
			rps.append(TextUtil.lPad("", 5)); 	// 	PercentCargaTributaria
			rps.append(TextUtil.rPad("", 10)); 	// 	FonteCargaTributaria
			rps.append(TextUtil.lPad("", 12));	// 	CEI
			rps.append(TextUtil.lPad("", 12));	// 	MatriculaObra
			rps.append(TextUtil.lPad("", 7));	// 	CodMunicipioPrestacao
			rps.append(TextUtil.rPad("", 200)); //	Campo Reservado

			rps.append(TextUtil.checkSize(tpRPS.getDiscriminacao(), 0, 1000));
			rps.append(TextUtil.EOL_WIN32);

			//	Contadores
			countReg++;
			//	v2 - usar ValorFinalCobrado para totais
			BigDecimal valorServico = tpRPS.isSetValorFinalCobrado() ? tpRPS.getValorFinalCobrado() :
				(tpRPS.isSetValorInicialCobrado() ? tpRPS.getValorInicialCobrado() : Env.ZERO);
			servTotal  = servTotal.add(valorServico);
			dedTotal = dedTotal.add(tpRPS.getValorDeducoes());

			//	Datas
			if (dateFrom == null || tpRPS.getDataEmissao().getTime().before (dateFrom))
				dateFrom = new Timestamp (tpRPS.getDataEmissao().getTime().getTime());
			if (dateTo == null || tpRPS.getDataEmissao().getTime().after (dateTo))
				dateTo = new Timestamp (tpRPS.getDataEmissao().getTime().getTime());
		}

		//	Cabeçalho
		StringBuilder header = new StringBuilder("1");
		//
		header.append(VERSAO_RPS);
		header.append(TextUtil.lPad(ccm, 8));
		header.append(TextUtil.timeToString(dateFrom, "yyyyMMdd"));
		header.append(TextUtil.timeToString(dateTo, "yyyyMMdd"));
		header.append(TextUtil.EOL_WIN32);

		//	Rodapé
		StringBuilder footer = new StringBuilder("9");
		//
		footer.append(TextUtil.lPad(""+countReg, 7));
		footer.append(TextUtil.lPad(servTotal, 15));
		footer.append(TextUtil.lPad(dedTotal, 15));
		footer.append(TextUtil.EOL_WIN32);

		return header.append(rps).append(footer);
	}	//	getRPS


	// Tributado em São Paulo
    public static final String TRIB_SP = "T";

    // Tributado Fora de São Paulo
    public static final String TRIB_FORA_SP = "F";

    // Tributado em São Paulo, porém Isento
    public static final String TRIB_SP_ISENTO = "A";

    // Tributado Fora de São Paulo, porém Isento
    public static final String TRIB_FORA_SP_ISENTO = "B";

    // Tributado em São Paulo com isenção parcial
    public static final String TRIB_SP_ISENCAO_PARCIAL = "D";

    // Tributado em São Paulo, porém com indicação de imunidade subjetiva
    public static final String TRIB_SP_IMUNIDADE_SUBJ = "M";

    // Tributado Fora de São Paulo, porém com indicação de imunidade subjetiva
    public static final String TRIB_FORA_SP_IMUNIDADE_SUBJ = "N";

    // Tributado em São Paulo, porém com indicação de imunidade objetiva
    public static final String TRIB_SP_IMUNIDADE_OBJ = "R";

    // Tributado fora de São Paulo, porém com indicação de imunidade objetiva
    public static final String TRIB_FORA_SP_IMUNIDADE_OBJ = "S";

    // Tributado em São Paulo, porém Exigibilidade Suspensa
    public static final String TRIB_SP_EXIG_SUSPENSA = "X";

    // Tributado Fora de São Paulo, porém Exigibilidade Suspensa
    public static final String TRIB_FORA_SP_EXIG_SUSPENSA = "V";

    // Exportação de Serviços
    public static final String EXPORTACAO_SERVICOS = "P";

	private String getTributacao (String cstISS, boolean localTrib)
	{
		if (cstISS == null || MLBRTaxStatus.ISS_EXIGIVEL.equals(cstISS))
			return localTrib ? TRIB_SP : TRIB_FORA_SP;
//		else if (MLBRTaxStatus.ISS_NAO_INCIDENCIA.equals(cstISS))
//			return TpTributacao.E;
		else if (MLBRTaxStatus.ISS_ISENCAO.equals(cstISS))
			return localTrib ? TRIB_SP_ISENTO : TRIB_FORA_SP_ISENTO;
		else if (MLBRTaxStatus.ISS_EXPORTACAO.equals(cstISS))
			return EXPORTACAO_SERVICOS;
		else if (MLBRTaxStatus.ISS_IMUNIDADE.equals(cstISS))
			return localTrib ? TRIB_SP_IMUNIDADE_SUBJ : TRIB_FORA_SP_IMUNIDADE_SUBJ;
		else if (MLBRTaxStatus.ISS_SUSPENSA_JUDICIAL.equals(cstISS))
			return localTrib ? TRIB_SP_EXIG_SUSPENSA : TRIB_FORA_SP_EXIG_SUSPENSA;
//		else if (MLBRTaxStatus.ISS_SUSPENSA_ADM.equals(cstISS))
//			return TRIB_SP_EXIG_SUSPENSA;
		return localTrib ? TRIB_SP : TRIB_FORA_SP;
	}	//	getTributacao

	/**
	 * 	Apesar da prefeitura de SP permitir o envio de um único RPS sem a criação de um lote
	 *		decidimos implementar apenas o envio por lote para facilitar os testes, pois a
	 *		prefeitura não disponibiliza uma interface para testes de envio único de RPS.
	 */
	@Override
	public boolean transmit (MLBRNotaFiscal nf) throws Exception
	{
		List<MLBRNotaFiscal> nfArray = new ArrayList<MLBRNotaFiscal>();
		nfArray.add(nf);
		//
		return transmit (nf.getCtx(), nf.getAD_Org_ID(), nf.get_TrxName(), nfArray);
	}	//	transmit

	/**
	 * 	Transmissão de RPS em lote
	 */
	@Override
	public boolean transmit (Properties ctx, int AD_Org_ID, String trxName, List<MLBRNotaFiscal> nfs) throws Exception
	{
		log.info ("NFSETransmit Process");

		int p_AD_Org_ID = AD_Org_ID;

		MOrgInfo oi = MOrgInfo.get (ctx, p_AD_Org_ID, null);

		PedidoEnvioLoteRPSDocument envioLoteRPSDoc = PedidoEnvioLoteRPSDocument.Factory.newInstance();
		PedidoEnvioLoteRPS envioLoteRPS = envioLoteRPSDoc.addNewPedidoEnvioLoteRPS();

		Cabecalho cabecalho = envioLoteRPS.addNewCabecalho();
		cabecalho.setVersao(2);
		TpCPFCNPJ tpCPFCNPJ = cabecalho.addNewCPFCNPJRemetente();
		tpCPFCNPJ.setCNPJ(TextUtil.toNumeric(oi.get_ValueAsString("lbr_CNPJ")));

		//	Identifica o emissor
//		MOrgInfo orgInfo = MOrgInfo.get(nf.getCtx(), nf.getAD_Org_ID(), nf.get_TrxName());
//		String ccm = orgInfo.get_ValueAsString("lbr_CCM");

		//	Valor total dos serviços para validação do RPS
		BigDecimal servTotal 	= Env.ZERO;

		//	Valor total das deduções para validação do RPS
		BigDecimal dedTotal 	= Env.ZERO;

		//	Controle das datas
		Timestamp dateFrom = null;
		Timestamp dateTo = null;

		List<TpRPS> rps = new ArrayList<TpRPS>();

		for (MLBRNotaFiscal nf : nfs)
		{
			//			Procura o XML nos anexos
			byte[] xmlData = nf.getAttachmentData("xml");
			if (xmlData == null || xmlData.length == 0)
				xmlData = getXML (nf);	//	Gera um novo XML

			TpRPS tpRPS = TpRPS.Factory.parse (new String (xmlData, NFeUtil.NFE_ENCODING));
			//
			rps.add (tpRPS);

			//	Fix ZULU Date/Time
			Calendar cal = Calendar.getInstance();
			cal.setTimeInMillis(tpRPS.getDataEmissao().getTime().getTime());

			//	Set date this way to avoid time zone incompatibilities
			Calendar xmlCal = new XmlCalendar ();
			xmlCal.set(Calendar.YEAR, 			cal.get (Calendar.YEAR));
			xmlCal.set(Calendar.MONTH, 			cal.get (Calendar.MONTH));
			xmlCal.set(Calendar.DAY_OF_MONTH, 	cal.get (Calendar.DAY_OF_MONTH));

			//	Set date without timezone
			tpRPS.setDataEmissao(xmlCal);

			//	v2 - usar ValorFinalCobrado (tax-included) para totais
			BigDecimal valorServ = tpRPS.isSetValorFinalCobrado() ? tpRPS.getValorFinalCobrado() :
				(tpRPS.isSetValorInicialCobrado() ? tpRPS.getValorInicialCobrado() : Env.ZERO);
			servTotal  = servTotal.add(valorServ);
			dedTotal = dedTotal.add(tpRPS.getValorDeducoes());

			//	Datas
			if (dateFrom == null || tpRPS.getDataEmissao().getTime().before (dateFrom))
				dateFrom = new Timestamp (tpRPS.getDataEmissao().getTime().getTime());
			if (dateTo == null || tpRPS.getDataEmissao().getTime().after (dateTo))
				dateTo = new Timestamp (tpRPS.getDataEmissao().getTime().getTime());
		}
		//	Converter em Array
		TpRPS[] tpRPSArray = new TpRPS[rps.size()];
		rps.toArray(tpRPSArray);

		//
		envioLoteRPS.setRPSArray (tpRPSArray);

		//	Converter para calendário
		Calendar calFrom = new XmlCalendar ();
		calFrom.setTimeInMillis(dateFrom.getTime());
		//	Set date this way to avoid time zone incompatibilities
		Calendar xmlCalFrom = new XmlCalendar ();
		xmlCalFrom.set(Calendar.YEAR, 			calFrom.get (Calendar.YEAR));
		xmlCalFrom.set(Calendar.MONTH, 			calFrom.get (Calendar.MONTH));
		xmlCalFrom.set(Calendar.DAY_OF_MONTH, 	calFrom.get (Calendar.DAY_OF_MONTH));

		Calendar calTo = new XmlCalendar ();
		calTo.setTimeInMillis(dateTo.getTime());

		//	Set date this way to avoid time zone incompatibilities
		Calendar xmlCalTo = new XmlCalendar ();
		xmlCalTo.set(Calendar.YEAR, 			calTo.get (Calendar.YEAR));
		xmlCalTo.set(Calendar.MONTH, 			calTo.get (Calendar.MONTH));
		xmlCalTo.set(Calendar.DAY_OF_MONTH, 	calTo.get (Calendar.DAY_OF_MONTH));

		//	Cabeçalho para o Lote - v2 não tem mais ValorTotalServicos/ValorTotalDeducoes
		cabecalho.setDtInicio (xmlCalFrom);
		cabecalho.setDtFim (xmlCalTo);
		cabecalho.setQtdRPS (envioLoteRPS.sizeOfRPSArray());

		//	Gera o XML em arquivo para Assinatura
		new SignatureUtil (oi, SignatureUtil.RPS).sign (envioLoteRPSDoc, envioLoteRPSDoc.getPedidoEnvioLoteRPS().newCursor());
		StringBuilder xml = new StringBuilder (envioLoteRPSDoc.xmlText(NFeUtil.getXmlOpt()));

		//	Log
		NFeUtil.saveXML (String.valueOf(p_AD_Org_ID), NFeUtil.KIND_NFSE, NFeUtil.MESSAGE_REQ_AUTORIZE, nfs.get(0).getDocumentNo(), xml.toString());

		//	Retorno da Prefeitura
		String retornoXML = "";

		//	Valida o documento
		NFeUtil.validate (envioLoteRPSDoc);

		//	Set certificate
		MLBRDigitalCertificate certificate = MLBRDigitalCertificate.getCertificate (ctx, p_AD_Org_ID);
		if (certificate == null)
			throw new Exception ( "@Error@ Certificado Inválido" );

		boolean homolog = false;
		MLBRNFConfig config = MLBRNFConfig.get(p_AD_Org_ID, nfs.get(0).getlbr_NFModel());
		if (config != null && MLBRNFConfig.LBR_NFEENV_Homologation.equals(config.getlbr_NFeEnv()))
			homolog = true;

		//	Set certificate
		certificate.initialize();

		//	Stub
		LoteNFeStub stub = new LoteNFeStub();

		//	Monta o Lote para Teste
		if (homolog)
			retornoXML = stub.testeEnvioLoteRPS(2, xml.toString());

		//	Envio o Lote
		else
			retornoXML = stub.envioLoteRPS(2, xml.toString());

		NFeUtil.saveXML (String.valueOf(p_AD_Org_ID), NFeUtil.KIND_NFSE, NFeUtil.MESSAGE_RET_AUTORIZE, nfs.get(0).getDocumentNo(), retornoXML);

		//	Processa o Retorno
		RetornoEnvioLoteRPS result = RetornoEnvioLoteRPSDocument.Factory.parse(retornoXML).getRetornoEnvioLoteRPS();

		//	Read from XML
		TpEvento[] alertas 			= result.getAlertaArray();
		TpEvento[] erros 			= result.getErroArray();
		TpChaveNFeRPS[] chaveNFeRPS = result.getChaveNFeRPSArray();

		for (TpEvento alerta : alertas)
		{
			log.warning ("Alerta - NF=" + alerta.getChaveNFe() + ", Cod=" + alerta.getCodigo() + ", Desc=" + alerta.getDescricao());
		}
		for (TpEvento erro : erros)
		{
			log.warning ("Erro - NF=" + erro.getChaveNFe() + ", Cod=" + erro.getCodigo() + ", Desc=" + erro.getDescricao());
		}
		for (TpChaveNFeRPS chaves : chaveNFeRPS)
		{
			if (chaves.getChaveRPS() == null || chaves.getChaveNFe() == null)
				continue;

			proccessNFSe (ctx, trxName, "" + chaves.getChaveRPS().getNumeroRPS(), "" + chaves.getChaveNFe().getNumeroNFe(), chaves.getChaveNFe().getCodigoVerificacao(), p_AD_Org_ID);
		}

		return result.getCabecalho().getSucesso();
	}	//	transmit

	public boolean consult(MLBRNotaFiscal nf) throws Exception
	{
		return false;
	}

	public boolean consult(Properties ctx, int AD_Org_ID, String trxName,
			List<MLBRNotaFiscal> nfs) throws Exception
	{
		return false;
	}

	/**
	 * 	Retorna o valor das deduções
	 * @param nf
	 * @return
	 */
	@SuppressWarnings("unused")
	private static BigDecimal getDeducoes (MLBRNotaFiscal nf)
	{
		BigDecimal deducoes = Env.ZERO;
		//
		X_LBR_NFTax[] taxes = nf.getTaxes();
		for (X_LBR_NFTax tax : taxes)
		{
			X_LBR_TaxGroup tg = new X_LBR_TaxGroup (Env.getCtx(), tax.getLBR_TaxGroup_ID(), null);
			if (tg.getName() == null || tg.getName().equals("ISS"))	//	ISS ja e destacado normalmente
				continue;
			//
			if (tax.getlbr_TaxAmt().signum() == -1)
				deducoes = deducoes.add(tax.getlbr_TaxAmt().abs());
		}
		//
		return deducoes;
	}	//	getDeducoes

	private static BigDecimal toBD (BigDecimal value)
	{
		if (value == null)
			return Env.ZERO;
		return value.setScale(2, RoundingMode.HALF_UP).stripTrailingZeros();
	}	//	toBD

	private static Long toLong (String longStr)
	{
		if (longStr == null || TextUtil.toNumeric(longStr).trim().isEmpty())
			return (long) 0;
		return Long.valueOf(TextUtil.toNumeric(longStr));
	}	//	toLong

	private static int toInt (String intStr)
	{
		if (intStr == null)
			return 0;

		try
		{
			return Integer.parseInt(TextUtil.toNumeric(intStr));
		}
		catch (Exception e)	{}
		return 0;
	}	//	toInt

	/**
	 * 	Sign RPS
	 * 	@param AD_Org_ID
	 * 	@param rps
	 * @throws Exception
	 */
	private static void sign (int AD_Org_ID, TpRPS rps) throws Exception
	{
		StringBuilder ascii = new StringBuilder ("");
		//
		String indicador = rps.getCPFCNPJTomador().getCPF() != null ? "1" : "2";

		ascii.append(TextUtil.lPad (rps.getChaveRPS().getInscricaoPrestador()+"", 12));
		ascii.append(TextUtil.rPad (rps.getChaveRPS().getSerieRPS(), 5));
		ascii.append(TextUtil.lPad (rps.getChaveRPS().getNumeroRPS()+"", 12));
		//
		ascii.append(TextUtil.lPad ((rps.getDataEmissao()+"").substring(0, 10), 8));
		ascii.append(rps.getTributacaoRPS());
		ascii.append(rps.getStatusRPS());
		ascii.append(rps.getISSRetido() ? "S" : "N");

		//	v2 - Reforma Tributária: usar ValorFinalCobrado
		//	Usando ValorFinalCobrado como valor padrão para assinatura
		BigDecimal valorAssinatura = rps.isSetValorFinalCobrado() ? rps.getValorFinalCobrado() :
			(rps.isSetValorInicialCobrado() ? rps.getValorInicialCobrado() : Env.ZERO);
		ascii.append(TextUtil.lPad (valorAssinatura, 15));
		ascii.append(TextUtil.lPad (rps.getValorDeducoes(), 15));
		ascii.append(TextUtil.lPad (rps.getCodigoServico(), 5));
		ascii.append(indicador);
		ascii.append(TextUtil.lPad (indicador.equals("1") ? rps.getCPFCNPJTomador().getCPF() : rps.getCPFCNPJTomador().getCNPJ(), 14));
		//
		TpAssinatura tpAssinatura = TpAssinatura.Factory.newInstance(NFeUtil.getXmlOpt());

		MOrgInfo oi = MOrgInfo.get (Env.getCtx(), AD_Org_ID, null);
		tpAssinatura.setStringValue(new SignatureUtil (oi, SignatureUtil.RPS).signASCII (ascii.toString()));
		rps.xsetAssinatura (tpAssinatura);
	}	//	sign

	/**
	 * 	Formata a data
	 *
	 * @param data
	 * @return
	 */
	private static String date (Calendar cal)
	{
		return TextUtil.timeToString (new Timestamp (cal.getTimeInMillis()), "yyyyMMdd");
	}	//	date

	/**
	 * 	Pega o nome da cidade pelo código
	 *
	 * @param 	cidade
	 * @return 	Nome da Cidade
	 */
	private static String city (String cidade)
	{
		return DB.getSQLValueString(null, "SELECT MAX(Name) " +
				"FROM C_City c " +
				"WHERE c.lbr_CityCode='"+cidade+"'");
	}	//	city

	/**
	 * 	Identifica se é CPF ou CNPJ
	 *
	 * @param 	cnpj
	 * @return	1-CPF, 2-CNPJ, 3-Erro
	 */
	private static String cnpj (String cnpj)
	{
		if (cnpj==null || cnpj.length() < 5)
			return "3";
		else if (cnpj.length() > 12)
			return "2";
		else
			return "1";
	}	//	cnpj

	/**
	 * 	Identifica se o ISS é retido
	 *
	 * @param 	iss
	 * @return	1-true, 2-false
	 */
	private static String issWithhold (boolean iss)
	{
		if (iss)
			return "1";
		else
			return "2";
	}	//	issWithhold

	/**
	 * 	Converte o Status do XML para RPS
	 *
	 * @param status
	 * @return
	 */
	private static String statusRPS (String status)
	{
		if (status==null)
			return null;
		else if (status.equals("N"))
			return "T";
		else
			return status;
	}	//	statusRPS

	/**
	 * 		Processar NF-e
	 * 	@param p_RPS
	 * 	@param p_NFe
	 * 	@param p_VerifCode
	 * 	@param p_AD_Org_ID - Organization
	 */
	private void proccessNFSe (Properties ctx, String trxName, String p_RPS, String p_NFe, String p_VerifCode, int p_AD_Org_ID)
	{
		int LBR_NotaFiscal_ID = MLBRNotaFiscal.getLBR_NotaFiscal_ID (p_AD_Org_ID, p_RPS, true, MLBRNotaFiscal.LBR_NFMODEL_NotaFiscalDeServiçosEletrônicaRPS, trxName);
		if (LBR_NotaFiscal_ID > 0)
		{
			MLBRNotaFiscal nf = new MLBRNotaFiscal (ctx, LBR_NotaFiscal_ID, trxName);
			ProcReturnRPS.proccessNFSe (nf, p_NFe, p_VerifCode);

			//	Send mail accordingly with configuration
			ProcEMailNFe.sendEmailNFeThread (nf, false);
		}
	}	//	proccessNFSe

	/**
	 *	Imprimir a NFS-e
	 * 	@return
	 */
	public String printNFSe (MLBRNotaFiscal nf)
	{
		// Try Nacional print first if lbr_NFeID (chave de acesso) is set
		if (nf.getlbr_NFeID() != null && nf.getlbr_NFeID().length() == 50) {
			try {
				String result = new NFSeNacionalV101().printNFSe(nf);
				if ("@Success@".equals(result))
					return result;
			} catch (Exception e) {
				log.warning("Nacional print failed, falling back to own method: " + e.getMessage());
			}
		}

		try
		{
			JasperPrint jasperPrint = getReport (nf);
			JRViewerProvider viewerLauncher = Service.locator().locate(JRViewerProvider.class).getService();
			viewerLauncher.openViewer (jasperPrint, "Impress\\u00E3o de NFS-e para a Cidade de S\\u00E3o Paulo");
		}
		catch (Exception e)
		{
			return "@Error@ " + e.getMessage();
		}

		return "@Success@";
	}	//	printNFSe

	/**
	 * 	Get the NF PDF
	 */
	@Override
	public File getPDF(MLBRNotaFiscal nf)
	{
		// Try Nacional PDF first if lbr_NFeID is set
		if (nf.getlbr_NFeID() != null && nf.getlbr_NFeID().length() == 50) {
			try {
				File pdf = new NFSeNacionalV101().getPDF(nf);
				if (pdf != null)
					return pdf;
			} catch (Exception e) {
				log.warning("Nacional getPDF failed, falling back to own method: " + e.getMessage());
			}
		}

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

	@Override
	public boolean cancel (MLBRNotaFiscal nf) throws Exception
	{
		//	Set certificate
		MLBRDigitalCertificate certificate = MLBRDigitalCertificate.getCertificate (nf.getCtx(), nf.getAD_Org_ID());
		if (certificate == null)
			throw new Exception ( "@Error@ Certificado Inválido" );

		boolean homolog = false;
		MLBRNFConfig config = MLBRNFConfig.get(nf.getAD_Org_ID(), nf.getlbr_NFModel());
		if (config != null && MLBRNFConfig.LBR_NFEENV_Homologation.equals(config.getlbr_NFeEnv()))
			homolog = true;

		PedidoCancelamentoNFeDocument document = PedidoCancelamentoNFeDocument.Factory.newInstance();
		PedidoCancelamentoNFe cancelamentoNFe = document.addNewPedidoCancelamentoNFe();
		org.kenos.v02.br.gov.sp.prefeitura.nfe.PedidoCancelamentoNFeDocument.PedidoCancelamentoNFe.Cabecalho cabecalho = cancelamentoNFe.addNewCabecalho();
		cabecalho.setVersao(2);
		cabecalho.setTransacao(true);
		TpCPFCNPJ tpCPFCNPJ = cabecalho.addNewCPFCNPJRemetente();
		tpCPFCNPJ.setCNPJ(TextUtil.toNumeric(nf.getlbr_CNPJ()));

		Detalhe detalhe = cancelamentoNFe.addNewDetalhe();
		TpChaveNFe chaveNFe = detalhe.addNewChaveNFe();
		chaveNFe.setCodigoVerificacao(nf.getlbr_NFeProt());
		chaveNFe.setInscricaoPrestador(toLong (nf.getlbr_OrgCCM()));
		chaveNFe.setNumeroNFe(toLong (nf.getlbr_NFENo()));

		StringBuilder ascii = new StringBuilder ("");
		//
		ascii.append(TextUtil.lPad (chaveNFe.getInscricaoPrestador()+"", 8));
		ascii.append(TextUtil.lPad (chaveNFe.getNumeroNFe()+"", 12));
		//
		TpAssinaturaCancelamento tpAssinatura = TpAssinaturaCancelamento.Factory.newInstance(NFeUtil.getXmlOpt());

		MOrgInfo oi = MOrgInfo.get (Env.getCtx(), nf.getAD_Org_ID(), null);
		tpAssinatura.setStringValue(new SignatureUtil (oi, SignatureUtil.RPS).signASCII (ascii.toString()));
		detalhe.xsetAssinaturaCancelamento (tpAssinatura);

		new SignatureUtil (oi, SignatureUtil.RPS).sign (document, cancelamentoNFe.newCursor());
		StringBuilder xml = new StringBuilder (document.xmlText(NFeUtil.getXmlOpt()));

		NFeUtil.saveXML (String.valueOf(nf.getAD_Org_ID()), NFeUtil.KIND_NFSE, NFeUtil.MESSAGE_REQ_CANCEL, nf.getDocumentNo(), xml.toString());

		//	Set certificate
		certificate.initialize();

		//	Stub
		LoteNFeStub stub = new LoteNFeStub();
		String retornoXML;

		//	Monta o Lote para Teste
		if (homolog)
			retornoXML = stub.cancelamentoNFe(1, xml.toString());

		//	Envio o Lote
		else
			retornoXML = stub.cancelamentoNFe(1, xml.toString());

		NFeUtil.saveXML (String.valueOf(nf.getAD_Org_ID()), NFeUtil.KIND_NFSE, NFeUtil.MESSAGE_RET_CANCEL, nf.getDocumentNo(), retornoXML);

		//	Processa o Retorno
		RetornoCancelamentoNFe result = RetornoCancelamentoNFeDocument.Factory.parse(retornoXML).getRetornoCancelamentoNFe();

		TpEvento[] alertas 			= result.getAlertaArray();
		TpEvento[] erros 			= result.getErroArray();

		for (TpEvento alerta : alertas)
		{
			log.warning ("Alerta - NF=" + alerta.getChaveNFe() + ", Cod=" + alerta.getCodigo() + ", Desc=" + alerta.getDescricao());
		}
		for (TpEvento erro : erros)
		{
			log.warning ("Erro - NF=" + erro.getChaveNFe() + ", Cod=" + erro.getCodigo() + ", Desc=" + erro.getDescricao());
		}

		return result.getCabecalho().getSucesso();
	}	//	cancel

	/**
	 * 	Get JasperReport
	 * @param nf
	 * @return
	 * @throws Exception
	 */
	private JasperPrint getReport (MLBRNotaFiscal nf) throws Exception
	{
		InputStream is = null;

		try
		{
			//	Campos para Criar URL de Impressão da NFS-e
			String ccm = TextUtil.toNumeric (nf.getlbr_OrgCCM());
			String nfnum = TextUtil.toNumeric (nf.getlbr_NFENo());
			String cod = nf.getlbr_NFeProt();

			if (cod == null || cod.trim().isEmpty())
				throw new Exception ("NFS-e sem o c\\u00F3digo de autoriza\\u00E7\\u00E3o necess\\u00E1rio para a impress\\u00E3o");

			//	URL de Impressão
			String message = MSysConfig.getValue (SysConfig.LBR_NFSE_SP_PRINT_URL, "https://nfe.prefeitura.sp.gov.br/contribuinte/notaprintimg.aspx?ccm={0}&nf={1}&cod={2}&imprimir=1", nf.getAD_Client_ID(), nf.getAD_Org_ID());

			MessageFormat mf = null;
			mf = new MessageFormat (message);

			//	Use Apache Commons HttpClient so it picks up the custom HTTPS protocol
			//	registered by certificate.initialize() — URL.openStream() uses the JDK's
			//	HttpsURLConnection and ignores Protocol.registerProtocol()
			HttpClient httpClient = new HttpClient();
			GetMethod getMethod = new GetMethod(mf.format(new Object[]{ccm, nfnum, cod}));
			httpClient.executeMethod(getMethod);
			is = getMethod.getResponseBodyAsStream();

			BufferedImage image = null;
			image = ImageIO.read (is);

			if (image != null)
			{
				ClassLoader cl = getClass().getClassLoader();
				InputStream report = cl.getResourceAsStream("reports/ImpressaoNFSESP.jasper");

				Map<String, Object> map = new HashMap<String, Object>();
				map.put("DOCUMENT_IMAGE", image);

				JasperReport jasperReport = (JasperReport) JRLoader.loadObject (report);
				JREmptyDataSource dataSource = new JREmptyDataSource ();
				//
				return JasperFillManager.fillReport (jasperReport, map, dataSource);
			}
		}
		catch (MalformedURLException mue)
		{
			mue.printStackTrace();
		}
		catch (IOException ioe)
		{
			ioe.printStackTrace();
		}
		catch (Exception e)
		{
			e.printStackTrace();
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
				throw new Exception ("Erro na Emissão da Nota Fiscal de Serviço. Imprima a partir do Site da Prefeitura");
			}
		}

		throw new Exception ("Erro na Emissão da Nota Fiscal de Serviço. Imprima a partir do Site da Prefeitura");
	}	//	getReport
}	//	NFSeSaoPauloImpl
