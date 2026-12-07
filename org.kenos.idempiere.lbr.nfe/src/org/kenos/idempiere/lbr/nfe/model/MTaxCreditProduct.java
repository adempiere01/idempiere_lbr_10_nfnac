package org.kenos.idempiere.lbr.nfe.model;

import java.sql.ResultSet;
import java.sql.Timestamp;
import java.util.ArrayList;
import java.util.List;
import java.util.Properties;

import org.adempierelbr.model.X_LBR_TaxCredit_Product;
import org.compiere.model.Query;

/**
 * 		Presumed Tax Credit configuration
 *
 * 	@author Ricardo Santana (Kenos, www.kenos.com.br)
 */
public class MTaxCreditProduct extends X_LBR_TaxCredit_Product
{
	/**	Serial	*/
	private static final long serialVersionUID = -862166916864L;

	public MTaxCreditProduct (Properties ctx, int LBR_TaxCredit_Product_ID, String trxName)
	{
		super (ctx, LBR_TaxCredit_Product_ID, trxName);
	}	//	MTaxCreditProduct

	public MTaxCreditProduct (Properties ctx, ResultSet rs, String trxName)
	{
		super (ctx, rs, trxName);
	}	//	MTaxCreditProduct

	/**
	 * Retrieves a list of {@link MPresumedTaxCredit} objects based on the provided Product ID, NCM ID and Region ID.
	 * The number of records is limited to 4.
	 *
	 * This method first searches for tax credits configured specifically for the given product.
	 * If no product-specific configuration is found, it falls back to searching by NCM
	 * (Nomenclatura Comum do Mercosul) to maintain backward compatibility.
	 *
	 * The method queries the database for records that match the given parameters and, optionally, the Region ID.
	 * If the Region ID is not specified (i.e., null), it will also consider records where the Region ID is null.
	 *
	 * @param ctx           The properties context
	 * @param M_Product_ID  The Product ID used to filter the records. This parameter is mandatory
	 *                      and must be a valid Product ID.
	 * @param LBR_NCM_ID    The NCM (Nomenclatura Comum do Mercosul) ID used for fallback search.
	 *                      This parameter is mandatory and must be a valid NCM ID.
	 * @param C_Region_ID   The Region ID used to filter the records. This parameter is optional.
	 *                      If provided, it will match records with the specified Region ID or where the Region ID is null.
	 *                      If not provided, it will only match records where the Region ID is null.
	 * @param date          The date to check validity. Records must be valid on this date.
	 * @return A list of {@link MPresumedTaxCredit} objects that match the query criteria.
	 *         If no records are found, an empty list is returned.
	 */
	public static List<MPresumedTaxCredit> getPresumedTax (Properties ctx, int M_Product_ID, int LBR_NCM_ID, int C_Region_ID, Timestamp date) {
		//	Product is mandatory
		if (M_Product_ID < 1)
			return new ArrayList<MPresumedTaxCredit>();

		//	Use current date if not provided
		if (date == null)
			date = new Timestamp(System.currentTimeMillis());

		//	First, try to find product-specific tax credit configurations
		String where = COLUMNNAME_M_Product_ID + "=? AND " +
				"? BETWEEN ValidFrom AND COALESCE(ValidTo, ?)";
		List<MTaxCreditProduct> productTaxCredits = new Query (ctx, Table_Name, where, null)
			.setParameters(M_Product_ID, date, date)
			.setOnlyActiveRecords(true)
			.list();

		List<MPresumedTaxCredit> presumedTax = new ArrayList<MPresumedTaxCredit>();

		//	Load the presumed tax credit details for each product tax credit
		for (MTaxCreditProduct productTaxCredit : productTaxCredits) {
			MPresumedTaxCredit ptc = new MPresumedTaxCredit(ctx, productTaxCredit.getLBR_PresumedTaxCredit_ID(), null);
			if (ptc.isActive() && isRegionMatch(ptc, C_Region_ID))
				presumedTax.add(ptc);
		}

		//	If product-specific configuration found, return it
		if (!presumedTax.isEmpty()) {
			//	Max of 4 codes
			if (presumedTax.size() > 4)
				return presumedTax.subList(0, 4);
			return presumedTax;
		}

		//	Fallback to NCM-based search for backward compatibility
		return MPresumedTaxCredit.getPresumedTax(ctx, LBR_NCM_ID, C_Region_ID, date);
	}	//	getPresumedTax

	/**
	 * Helper method to check if the presumed tax credit matches the region criteria.
	 * A record matches if:
	 * - The region is not specified in the tax credit (null), OR
	 * - The region matches the provided region ID
	 *
	 * @param ptc         The presumed tax credit record
	 * @param C_Region_ID The region ID to match
	 * @return true if the region matches, false otherwise
	 */
	private static boolean isRegionMatch (MPresumedTaxCredit ptc, int C_Region_ID) {
		int creditRegion = ptc.getC_Region_ID();
		return creditRegion <= 0 || creditRegion == C_Region_ID;
	}	//	isRegionMatch
}	//	MTaxCreditProduct
