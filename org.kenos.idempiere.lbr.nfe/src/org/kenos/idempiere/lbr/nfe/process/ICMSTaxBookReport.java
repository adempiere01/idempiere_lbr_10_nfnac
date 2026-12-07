/******************************************************************************
 * Product: ADempiereLBR - ADempiere Localization Brazil                      *
 * This program is free software; you can redistribute it and/or modify it    *
 * under the terms version 2 of the GNU General Public License as published   *
 * by the Free Software Foundation. This program is distributed in the hope   *
 * that it will be useful, but WITHOUT ANY WARRANTY; without even the implied *
 * warranty of MERCHANTABILITY or FITNESS FOR A PARTICULAR PURPOSE.           *
 * See the GNU General Public License for more details.                       *
 * You should have received a copy of the GNU General Public License along    *
 * with this program; if not, write to the Free Software Foundation, Inc.,    *
 * 59 Temple Place, Suite 330, Boston, MA 02111-1307 USA.                     *
 *****************************************************************************/
package org.kenos.idempiere.lbr.nfe.process;

import java.util.logging.Level;

import org.compiere.process.ProcessInfoParameter;
import org.compiere.process.SvrProcess;
import org.compiere.util.DB;
import org.compiere.util.Env;

/**
 *	Livro Fiscal ICMS - Valores por CFOP
 *
 *	Populates T_LBR_ICMSTaxBook (keyed by AD_PInstance_ID) with ICMS values
 *	aggregated per CFOP code.  Each row is one of three types:
 *	  RowType 0 – detail line per CFOP
 *	  RowType 1 – sub-total per region group (Do estado / De outros estados / Do exterior)
 *	  RowType 2 – direction total (ENTRADAS / SAIDAS)
 *
 *	Parameters
 *	  AD_Org_ID   – Organisation
 *	  C_Period_ID – Accounting period (C_Period)
 *
 *	@author Ricardo Santana (Kenos, www.kenos.com.br)
 */
public class ICMSTaxBookReport extends SvrProcess
{
	/** Accounting period */
	private int	p_C_Period_ID = 0;
	/** Organisation */
	private int	p_AD_Org_ID   = 0;

	/**
	 *  Prepare – read parameters.
	 */
	@Override
	protected void prepare()
	{
		ProcessInfoParameter[] para = getParameter();
		for (int i = 0; i < para.length; i++)
		{
			String name = para[i].getParameterName();
			if (para[i].getParameter() == null)
				;
			else if (name.equals("AD_Org_ID"))
				p_AD_Org_ID = para[i].getParameterAsInt();
			else if (name.equals("C_Period_ID"))
				p_C_Period_ID = para[i].getParameterAsInt();
			else
				log.log(Level.SEVERE, "prepare - Unknown Parameter: " + name);
		}
	}	//	prepare

	/**
	 *  Execute – clear and fill T_LBR_ICMSTaxBook for this process instance.
	 *
	 *  @return success message
	 *  @throws Exception
	 */
	@Override
	protected String doIt() throws Exception
	{
		if (p_AD_Org_ID == 0)
			throw new Exception("@AD_Org_ID@ @Mandatory@");
		if (p_C_Period_ID == 0)
			throw new Exception("@C_Period_ID@ @Mandatory@");
		//
		prepareTable();
		fillTable();
		//
		return "@OK@";
	}	//	doIt

	/**
	 *	Remove stale rows for this process instance.
	 */
	private void prepareTable()
	{
		int no = DB.executeUpdate(
			"DELETE FROM T_LBR_ICMSTaxBook WHERE AD_PInstance_ID=" + getAD_PInstance_ID(),
			get_TrxName());
		if (no != 0 && log.isLoggable(Level.FINE))
			log.fine("Delete Existing=" + no);
	}	//	prepareTable

	/**
	 *	Aggregate LBR_TaxBook per CFOP and insert detail, sub-total and total rows
	 *	into T_LBR_ICMSTaxBook.
	 *	Period filter is derived from C_Period.StartDate (YYYY-MM match on LBR_PeriodName).
	 */
	private void fillTable()
	{
		StringBuilder sql = new StringBuilder(
			"INSERT INTO T_LBR_ICMSTaxBook"
			+ " (AD_PInstance_ID,AD_Client_ID,AD_Org_ID,C_Period_ID,"
			+ "  SeqNo,LBR_RowType,LBR_Direction,LBR_RegionGroup,lbr_CFOPName,"
			+ "  Amount,ICMS_TaxBaseAmt,ICMS_TaxAmt,LBR_TaxExemptAmt,LBR_TaxOtherAmt)"
			+ " WITH base AS ("
			+ "  SELECT tb.lbr_cfopname,"
			+ "   LEFT(tb.lbr_cfopname,1) AS cfop_digit,"
			+ "   CASE LEFT(tb.lbr_cfopname,1)"
			+ "    WHEN '1' THEN 'Entradas' WHEN '2' THEN 'Entradas' WHEN '3' THEN 'Entradas'"
			+ "    WHEN '5' THEN 'Saídas'   WHEN '6' THEN 'Saídas'   WHEN '7' THEN 'Saídas'"
			+ "    ELSE 'OUTROS' END AS direction,"
			+ "   CASE LEFT(tb.lbr_cfopname,1)"
			+ "    WHEN '1' THEN '1 - Do estado'         WHEN '5' THEN '1 - Do estado'"
			+ "    WHEN '2' THEN '2 - De outros estados'  WHEN '6' THEN '2 - De outros estados'"
			+ "    WHEN '3' THEN '3 - Do exterior'        WHEN '7' THEN '3 - Do exterior'"
			+ "    ELSE 'Outros' END AS region_group,"
			+ "   tb.amount,tb.icms_taxbaseamt,tb.icms_taxamt,tb.lbr_taxexemptamt,tb.lbr_taxotheramt"
			+ "  FROM lbr_taxbook tb"
			+ "  WHERE tb.iscancelled='N'"
			+ "    AND tb.ad_org_id=").append(p_AD_Org_ID)
			.append(" AND tb.lbr_periodname=(SELECT TO_CHAR(p.startdate,'YYYY-MM') FROM c_period p WHERE p.c_period_id=").append(p_C_Period_ID).append(")"
			+ " ),"
			+ " grouped AS ("
			// detail – one row per CFOP
			+ "  SELECT direction,cfop_digit,region_group,lbr_cfopname,"
			+ "   ROUND(SUM(amount),2)           AS amount,"
			+ "   ROUND(SUM(icms_taxbaseamt),2)  AS icms_taxbaseamt,"
			+ "   ROUND(SUM(icms_taxamt),2)      AS icms_taxamt,"
			+ "   ROUND(SUM(lbr_taxexemptamt),2) AS lbr_taxexemptamt,"
			+ "   ROUND(SUM(lbr_taxotheramt),2)  AS lbr_taxotheramt, 0 AS row_type"
			+ "  FROM base GROUP BY direction,cfop_digit,region_group,lbr_cfopname"
			// sub-totals per region group
			+ "  UNION ALL"
			+ "  SELECT direction,cfop_digit,region_group,NULL,"
			+ "   ROUND(SUM(amount),2),ROUND(SUM(icms_taxbaseamt),2),"
			+ "   ROUND(SUM(icms_taxamt),2),ROUND(SUM(lbr_taxexemptamt),2),"
			+ "   ROUND(SUM(lbr_taxotheramt),2), 1"
			+ "  FROM base GROUP BY direction,cfop_digit,region_group"
			// totals per direction (ENTRADAS / SAIDAS)
			+ "  UNION ALL"
			+ "  SELECT direction,NULL,NULL,NULL,"
			+ "   ROUND(SUM(amount),2),ROUND(SUM(icms_taxbaseamt),2),"
			+ "   ROUND(SUM(icms_taxamt),2),ROUND(SUM(lbr_taxexemptamt),2),"
			+ "   ROUND(SUM(lbr_taxotheramt),2), 2"
			+ "  FROM base GROUP BY direction"
			+ " )"
			+ " SELECT"
			+ "  ").append(getAD_PInstance_ID()).append(","
			+ "  ").append(Env.getAD_Client_ID(getCtx())).append(","
			+ "  ").append(p_AD_Org_ID).append(","
			+ "  ").append(p_C_Period_ID).append(","
			+ "  ROW_NUMBER() OVER (ORDER BY direction,COALESCE(cfop_digit,'Z'),row_type,COALESCE(lbr_cfopname,'ZZZZ')),"
			+ "  row_type,"
			+ "  direction,"
			+ "  CASE row_type"
			+ "   WHEN 0 THEN region_group"
			+ "   WHEN 1 THEN 'Sub-total ' || region_group"
			+ "   WHEN 2 THEN 'Total de ' || direction"
			+ "  END,"
			+ "  COALESCE(lbr_cfopname,''),"
			+ "  amount,icms_taxbaseamt,icms_taxamt,lbr_taxexemptamt,lbr_taxotheramt"
			+ " FROM grouped"
			+ " ORDER BY direction,COALESCE(cfop_digit,'Z'),row_type,COALESCE(lbr_cfopname,'ZZZZ')"
		);

		int no = DB.executeUpdate(sql.toString(), get_TrxName());
		if (log.isLoggable(Level.FINE)) log.fine("Insert #" + no);
		if (no <= 0)
			log.warning("No rows inserted - Org=" + p_AD_Org_ID + " C_Period_ID=" + p_C_Period_ID);
	}	//	fillTable

}	//	ICMSTaxBookReport
