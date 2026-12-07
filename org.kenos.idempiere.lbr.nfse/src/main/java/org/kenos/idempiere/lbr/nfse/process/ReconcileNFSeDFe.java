package org.kenos.idempiere.lbr.nfse.process;

import java.sql.Timestamp;
import java.util.ArrayList;
import java.util.List;
import java.util.logging.Level;

import org.compiere.model.Query;
import org.compiere.process.ProcessInfoParameter;
import org.compiere.process.SvrProcess;
import org.compiere.util.CLogger;
import org.kenos.idempiere.lbr.nfse.model.MLBRNFSeDFe;

/**
 * 		Reconcile NFSe DFe - Link existing unreconciled DFe records to MLBRNotaFiscal
 *
 * 		Iterates over unreconciled MLBRNFSeDFe records and tries to find and link
 * 		each to its matching MLBRNotaFiscal (matched by DocumentNo, org, CNPJ, and
 * 		environment).
 *
 * 	@author Ricardo Santana (Kenos, www.kenos.com.br)
 */
public class ReconcileNFSeDFe extends SvrProcess
{
	/** Log */
	private static CLogger log = CLogger.getCLogger(ReconcileNFSeDFe.class);

	/** Organization filter (optional) */
	private int p_AD_Org_ID = -1;

	/** Document date from (optional) */
	private Timestamp p_DateDoc_From = null;

	/** Document date to (optional) */
	private Timestamp p_DateDoc_To = null;

	/** Environment filter: 1=Production, 2=Homologation (optional) */
	private String p_lbr_NFeEnv = null;

	/** Specific DPS number to reconcile (optional) */
	private String p_LBR_DPSNo = null;

	/** If true, match NFe by DateDoc + GrandTotal instead of document number */
	private boolean p_MatchByDateTotal = false;

	@Override
	protected void prepare()
	{
		ProcessInfoParameter[] para = getParameter();
		for (int i = 0; i < para.length; i++)
		{
			String name = para[i].getParameterName();
			if (para[i].getParameter() == null)
				;
			else if ("AD_Org_ID".equals(name))
				p_AD_Org_ID = para[i].getParameterAsInt();
			else if ("DateDoc".equals(name))
			{
				p_DateDoc_From = (Timestamp) para[i].getParameter();
				p_DateDoc_To   = (Timestamp) para[i].getParameter_To();
			}
			else if ("lbr_NFeEnv".equals(name))
				p_lbr_NFeEnv = para[i].getParameterAsString();
			else if ("LBR_DPSNo".equals(name))
				p_LBR_DPSNo = para[i].getParameterAsString();
			else if ("MatchByDateTotal".equals(name))
				p_MatchByDateTotal = "Y".equals(para[i].getParameterAsString());
			else
				log.log(Level.SEVERE, "Unknown Parameter: " + name);
		}
	}

	@Override
	protected String doIt() throws Exception
	{
		StringBuilder where = new StringBuilder();
		List<Object> params = new ArrayList<>();

		where.append(MLBRNFSeDFe.COLUMNNAME_IsReconciled).append("=?");
		params.add(false);

		where.append(" AND ").append(MLBRNFSeDFe.COLUMNNAME_LBR_DPSNo).append(" IS NOT NULL");
		where.append(" AND ").append(MLBRNFSeDFe.COLUMNNAME_LBR_DPSNo).append(" <> ''");
		where.append(" AND EXISTS (SELECT 1 FROM LBR_NFSeDFeType t WHERE t.Name='NFSE' AND t.LBR_NFSeDFeType_ID=LBR_NFSeDFe.LBR_NFSeDFeType_ID)");

		if (p_AD_Org_ID > 0)
		{
			where.append(" AND AD_Org_ID=?");
			params.add(p_AD_Org_ID);
		}

		if (p_DateDoc_From != null)
		{
			where.append(" AND TRUNC(").append(MLBRNFSeDFe.COLUMNNAME_DateDoc).append(")>=?");
			params.add(p_DateDoc_From);
		}

		if (p_DateDoc_To != null)
		{
			where.append(" AND TRUNC(").append(MLBRNFSeDFe.COLUMNNAME_DateDoc).append(")<=?");
			params.add(p_DateDoc_To);
		}

		if (p_lbr_NFeEnv != null && !p_lbr_NFeEnv.isBlank())
		{
			where.append(" AND ").append(MLBRNFSeDFe.COLUMNNAME_lbr_NFeEnv).append("=?");
			params.add(p_lbr_NFeEnv);
		}

		if (p_LBR_DPSNo != null && !p_LBR_DPSNo.isBlank())
		{
			where.append(" AND ").append(MLBRNFSeDFe.COLUMNNAME_LBR_DPSNo).append("=?");
			params.add(p_LBR_DPSNo);
		}

		int[] records = new Query(getCtx(), MLBRNFSeDFe.Table_Name,
				where.toString(), get_TrxName())
			.setParameters(params)
			.getIDs();

		addLog("Processing " + records.length + " unreconciled DFe record(s)...");

		int linked  = 0;
		int skipped = 0;

		for (int dfe_id : records)
		{
			MLBRNFSeDFe dfe = new MLBRNFSeDFe(getCtx(), dfe_id, get_TrxName());
			try
			{
				if (dfe.tryLink(p_MatchByDateTotal))
					linked++;
				else
					skipped++;
			}
			catch (Exception e)
			{
				log.log(Level.SEVERE, "Error linking DFe " + dfe.getLBR_NFSeKey(), e);
				skipped++;
			}
		}

		addLog(linked + " DFe(s) linked, " + skipped + " skipped (no matching NotaFiscal)");
		return "@Success@ " + linked + " linked";
	}
}
