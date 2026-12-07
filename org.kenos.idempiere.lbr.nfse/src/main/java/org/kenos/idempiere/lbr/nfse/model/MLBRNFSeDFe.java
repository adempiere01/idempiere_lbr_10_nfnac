package org.kenos.idempiere.lbr.nfse.model;

import java.math.BigDecimal;
import java.sql.ResultSet;
import java.text.ParseException;
import java.util.ArrayList;
import java.util.List;
import java.util.Properties;

import javax.swing.text.MaskFormatter;

import org.adempierelbr.model.MLBRNotaFiscal;
import org.adempierelbr.model.X_LBR_NFSeDFe;
import org.adempierelbr.util.TextUtil;
import org.compiere.model.Query;
import org.compiere.util.Env;

/**
 * 		NFSe DFe - Distributed NFSe fiscal documents
 *
 * 	@author Ricardo Santana (Kenos, www.kenos.com.br)
 */
public class MLBRNFSeDFe extends X_LBR_NFSeDFe
{
	private static final long serialVersionUID = 20260217L;

	private transient boolean m_isLinking = false;

	/**
	 * 	Standard Constructor
	 */
	public MLBRNFSeDFe (Properties ctx, int LBR_NFSeDFe_ID, String trxName)
	{
		super (ctx, LBR_NFSeDFe_ID, trxName);
	}

	/**
	 * 	Load Constructor
	 */
	public MLBRNFSeDFe (Properties ctx, ResultSet rs, String trxName)
	{
		super (ctx, rs, trxName);
	}

	/**
	 * 	Apply mask to CNPJ
	 */
	@Override
	public void setlbr_CNPJ (String lbr_CNPJ)
	{
		try
		{
			if (lbr_CNPJ != null && TextUtil.isNumber(lbr_CNPJ) && lbr_CNPJ.length() == 14)
			{
				MaskFormatter mf = new MaskFormatter ("##.###.###/####-##");
				mf.setValueContainsLiteralCharacters(false);
				lbr_CNPJ = mf.valueToString (lbr_CNPJ);
			}
		}
		catch (ParseException e) {}
		super.setlbr_CNPJ (lbr_CNPJ);
	}

	/**
	 * 	Apply mask to CPF
	 */
	@Override
	public void setlbr_CPF (String lbr_CPF)
	{
		try
		{
			if (lbr_CPF != null && TextUtil.isNumber(lbr_CPF) && lbr_CPF.length() == 11)
			{
				MaskFormatter mf = new MaskFormatter("###.###.###-##");
				mf.setValueContainsLiteralCharacters(false);
				lbr_CPF = mf.valueToString (lbr_CPF);
			}
		}
		catch (ParseException e) {}
		super.setlbr_CPF (lbr_CPF);
	}

	/**
	 * 	Link DFe to MLBRNotaFiscal on new record save
	 */
	@Override
	protected boolean afterSave(boolean newRecord, boolean success)
	{
		if (!success || !newRecord || m_isLinking)
			return success;

		tryLink();
		return success;
	}

	/**
	 * 	Try to link this DFe to a matching MLBRNotaFiscal.
	 * 	Matches by DPS number, org, CNPJ, and environment.
	 * 	Sets lbr_NFeID on the NotaFiscal and marks this DFe as reconciled.
	 * 	@return true if a matching NotaFiscal was found and linked
	 */
	public boolean tryLink()
	{
		return tryLink(false);
	}

	/**
	 * 	Try to link this DFe to a matching MLBRNotaFiscal.
	 * 	Two matching strategies are supported:
	 * 	<ul>
	 * 	  <li><b>Default (matchByDateTotal=false):</b> matches by DPS number (lbr_NFENo), org, CNPJ, and environment.</li>
	 * 	  <li><b>Alternative (matchByDateTotal=true):</b> matches by DateDoc + GrandTotal, org, CNPJ, and environment.
	 * 	      In this case both lbr_NFeID and lbr_NFENo are filled on the NotaFiscal.</li>
	 * 	</ul>
	 * 	@param matchByDateTotal if true, match by date and grand total instead of document number
	 * 	@return true if a matching NotaFiscal was found and linked
	 */
	public boolean tryLink(boolean matchByDateTotal)
	{
		if (getLBR_NFSeDFeType_ID() < 0
				|| !getLBR_NFSeDFeType().getName().equalsIgnoreCase("NFSE"))	//	Not NFSE (Events, etc)
			return false;

		StringBuilder where = new StringBuilder();
		where.append(MLBRNotaFiscal.COLUMNNAME_IsCancelled).append("='N' AND ");
		
		List<Object> params = new ArrayList<>();

		if (matchByDateTotal)
		{
			where.append("TRUNC(").append(MLBRNotaFiscal.COLUMNNAME_DateDoc).append(")=TRUNC(?)");
			params.add(getDateDoc());

			BigDecimal total = getGrandTotal();
			where.append(" AND ").append(MLBRNotaFiscal.COLUMNNAME_GrandTotal).append("=?");
			params.add(total);
		}
		else
		{
			where.append(MLBRNotaFiscal.COLUMNNAME_lbr_NFENo).append("=?");
			params.add(getDocumentNo());
		}

		where.append(" AND AD_Org_ID=?");
		params.add(getAD_Org_ID());

		where.append(" AND IsSOTrx=?");
		params.add(isSOTrx());

		String cnpj = getlbr_CNPJ();
		if (cnpj != null && !cnpj.isBlank())
		{
			where.append(" AND ").append(MLBRNotaFiscal.COLUMNNAME_lbr_BPCNPJ).append("=?");
			params.add(cnpj);
		}

		String env = getlbr_NFeEnv();
		if (env != null && !env.isBlank())
		{
			where.append(" AND ").append(MLBRNotaFiscal.COLUMNNAME_lbr_NFeEnv).append("=?");
			params.add(env);
		}

		MLBRNotaFiscal nf = new Query(getCtx(), MLBRNotaFiscal.Table_Name,
				where.toString(), get_TrxName())
			.setParameters(params)
			.firstOnly();

		if (nf == null)
			return false;

		if (nf.getlbr_NFeID() == null || nf.getlbr_NFeID().isBlank())
		{
			nf.setlbr_NFeID(getLBR_NFSeKey());
			if (matchByDateTotal && (nf.getlbr_NFENo() == null || nf.getlbr_NFENo().isBlank()))
				nf.setlbr_NFENo(getDocumentNo());
			nf.saveEx();
		}

		setIsReconciled(true);
		m_isLinking = true;
		try {
			saveEx();
		} finally {
			m_isLinking = false;
		}
		return true;
	}

	/**
	 * 	Retrieve DFe by access key (chaveAcesso) and organization
	 * 	@param chaveAcesso NFSe access key
	 * 	@param AD_Org_ID Organization
	 * 	@param trxName Transaction
	 * 	@return MLBRNFSeDFe or null if not found
	 */
	public static MLBRNFSeDFe getByChaveAcesso (String chaveAcesso, int AD_Org_ID, String trxName)
	{
		if (chaveAcesso == null || chaveAcesso.isBlank())
			return null;

		return new Query (Env.getCtx(), Table_Name,
				COLUMNNAME_LBR_NFSeKey + "=? AND AD_Org_ID=?", trxName)
			.setParameters(chaveAcesso, AD_Org_ID)
			.setOrderBy(COLUMNNAME_DateTrx + " DESC")
			.first();
	}

	/**
	 * 	Retrieve DFe by NSU and organization
	 * 	@param nsu NSU number
	 * 	@param AD_Org_ID Organization
	 * 	@param trxName Transaction
	 * 	@return MLBRNFSeDFe or null if not found
	 */
	public static MLBRNFSeDFe getByNSU (Long nsu, int AD_Org_ID, String trxName)
	{
		if (nsu == null)
			return null;

		return new Query (Env.getCtx(), Table_Name,
				COLUMNNAME_LBR_NSU + "=? AND AD_Org_ID=?", trxName)
			.setParameters(nsu.intValue(), AD_Org_ID)
			.first();
	}

	/**
	 * 	Retrieve DFe by access key, doc type and org (for duplicate detection)
	 * 	@param chaveAcesso NFSe access key
	 * 	@param docType Document type (NFSE, EVENTO, etc.)
	 * 	@param AD_Org_ID Organization
	 * 	@param trxName Transaction
	 * 	@return MLBRNFSeDFe or null if not found
	 */
	public static MLBRNFSeDFe getByChaveAcessoAndDocType (String chaveAcesso, String docType, int AD_Org_ID, String trxName)
	{
		if (chaveAcesso == null || chaveAcesso.isBlank())
			return null;

		int LBR_NFSeDFeType_ID = MLBRNFSeDFeType.getOrCreate(docType, trxName);
		if (LBR_NFSeDFeType_ID <= 0)
			return null;

		String whereClause = COLUMNNAME_LBR_NFSeKey + "=? AND " + COLUMNNAME_LBR_NFSeDFeType_ID + "=? AND AD_Org_ID=?";
		return new Query (Env.getCtx(), Table_Name, whereClause, trxName)
			.setParameters(chaveAcesso, LBR_NFSeDFeType_ID, AD_Org_ID)
			.setOrderBy(COLUMNNAME_DateTrx + " DESC")
			.first();
	}
}
