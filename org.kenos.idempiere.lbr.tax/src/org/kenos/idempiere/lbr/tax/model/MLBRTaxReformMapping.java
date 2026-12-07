package org.kenos.idempiere.lbr.tax.model;

import java.sql.ResultSet;
import java.sql.Timestamp;
import java.util.List;
import java.util.Map;
import java.util.Properties;

import org.adempierelbr.model.MLBRCFOP;
import org.adempierelbr.model.MLBRTax;
import org.adempierelbr.model.MLBRTaxLine;
import org.adempierelbr.model.X_LBR_TaxReformMapping;
import org.compiere.model.Query;
import org.compiere.util.DB;
import org.compiere.util.Env;

/**
 * 	Tax Reform Mapping - Drives the from/to tax derivation for the
 * 	Brazilian Reforma Tributária transition (CBS, IBS, IS).
 *
 * 	When a resolved tax configuration matches the FROM condition
 * 	(LBR_Tax_ID + optional lbr_CFOPName), the TO tax lines
 * 	(To_LBR_Tax_ID) are merged into the transaction's tax map.
 *
 * 	@author Ricardo Santana <rsantana@kenos.com.br>
 */
public class MLBRTaxReformMapping extends X_LBR_TaxReformMapping
{
	/**
	 * 	Serial
	 */
	private static final long serialVersionUID = 8211762263960719951L;

	/**
	 * Default Constructor
	 * @param ctx
	 * @param LBR_TaxReformMapping_ID
	 * @param trxName
	 */
	public MLBRTaxReformMapping (Properties ctx, int LBR_TaxReformMapping_ID, String trxName)
	{
		super (ctx, LBR_TaxReformMapping_ID, trxName);
	}	//	MLBRTaxReformMapping

	/**
	 * Load Constructor
	 * @param ctx
	 * @param rs
	 * @param trxName
	 */
	public MLBRTaxReformMapping (Properties ctx, ResultSet rs, String trxName)
	{
		super (ctx, rs, trxName);
	}	//	MLBRTaxReformMapping

	/**
	 * 	Get all active mappings valid for the given date.
	 * 	@param dateAcct  document date used for ValidFrom/ValidTo filtering
	 * 	@param AD_Client_ID
	 * 	@return array of active mappings, ordered by ValidFrom
	 */
	public static MLBRTaxReformMapping[] get (Timestamp dateAcct, int AD_Client_ID)
	{
		String where = "IsActive='Y' AND AD_Client_ID IN (0,?) "
			+ "AND ValidFrom <= " + DB.TO_DATE(dateAcct) + " "
			+ "AND (ValidTo IS NULL OR ValidTo >= " + DB.TO_DATE(dateAcct) + ")";

		List<MLBRTaxReformMapping> list = new Query(Env.getCtx(), Table_Name, where, null)
			.setParameters(AD_Client_ID)
			.setOrderBy(COLUMNNAME_ValidFrom)
			.list();

		return list.toArray(new MLBRTaxReformMapping[0]);
	}	//	get

	/**
	 * 	Check if this mapping's FROM condition is satisfied by the
	 * 	already-resolved taxes and CFOP of the current transaction.
	 *
	 * 	Matching rules:
	 * 	<ul>
	 * 	  <li>If {@code lbr_CFOPName} is set, the resolved CFOP code must match.</li>
	 * 	  <li>If {@code LBR_Tax_ID} is set, every line in that tax group must be
	 * 	      present in the resolved map; if the line carries a TaxStatus it must
	 * 	      also match the resolved line's status (all-lines AND logic).</li>
	 * 	  <li>If neither condition is set the mapping always fires (use with care).</li>
	 * 	</ul>
	 *
	 * 	@param taxes      resolved tax map keyed by LBR_TaxName_ID
	 * 	@param LBR_CFOP_ID resolved CFOP (0 if none)
	 * 	@return {@code true} if the mapping should be applied
	 */
	public boolean matches (Map<Integer, MLBRTaxLine> taxes, int LBR_CFOP_ID)
	{
		//	CFOP name condition
		String cfopName = getlbr_CFOPName();
		if (cfopName != null && !cfopName.isEmpty())
		{
			if (LBR_CFOP_ID <= 0)
				return false;
			MLBRCFOP cfop = new MLBRCFOP(Env.getCtx(), LBR_CFOP_ID, null);
			if (!cfopName.trim().equals(cfop.getValue() == null ? "" : cfop.getValue().trim()))
				return false;
		}

		//	FROM tax condition (all lines must match)
		int fromTaxID = getLBR_Tax_ID();
		if (fromTaxID > 0)
		{
			MLBRTax fromTax = new MLBRTax(Env.getCtx(), fromTaxID, null);
			for (MLBRTaxLine fromLine : fromTax.getLines())
			{
				MLBRTaxLine resolvedLine = taxes.get(fromLine.getLBR_TaxName_ID());
				if (resolvedLine == null)
					return false;

				//	If the FROM line carries a status, the resolved line must match it
				if (fromLine.getLBR_TaxStatus_ID() > 0
						&& resolvedLine.getLBR_TaxStatus_ID() != fromLine.getLBR_TaxStatus_ID())
					return false;
			}
		}

		return true;
	}	//	matches
}	//	MLBRTaxReformMapping
