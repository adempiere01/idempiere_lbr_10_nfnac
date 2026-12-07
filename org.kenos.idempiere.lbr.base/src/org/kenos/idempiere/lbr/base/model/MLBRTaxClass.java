package org.kenos.idempiere.lbr.base.model;

import java.sql.ResultSet;
import java.util.Properties;

import org.adempierelbr.model.X_LBR_TaxClass;

/**
 * 	Tax Class
 * 	@author Ricardo Santana <rsantana@kenos.com.br>
 */
public class MLBRTaxClass extends X_LBR_TaxClass
{
	/**
	 * 	Serial
	 */
	private static final long serialVersionUID = 1891088010240L;

	/**
	 * Default Constructor
	 * @param ctx
	 * @param LBR_TaxHold_ID
	 * @param trxName
	 */
	public MLBRTaxClass (Properties ctx, int LBR_TaxClass_ID, String trxName)
	{
		super (ctx, LBR_TaxClass_ID, trxName);
	}	//	MLBRTaxClass
	
	/**
	 * Load Constructor
	 * @param ctx
	 * @param rs
	 * @param trxName
	 */
	public MLBRTaxClass (Properties ctx, ResultSet rs, String trxName)
	{
		super (ctx, rs, trxName);
	}	//	MLBRTaxClass
}	//	MLBRTaxClass
