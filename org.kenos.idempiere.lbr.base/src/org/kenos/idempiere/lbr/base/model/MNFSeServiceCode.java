package org.kenos.idempiere.lbr.base.model;

import java.sql.ResultSet;
import java.util.Properties;

import org.adempierelbr.model.X_LBR_NFSeServiceCode;

/**
 * 		Customized model for MTimeExpense
 * 	@author Ricardo Santana (Kenos, www.kenos.com.br)
 */
public class MNFSeServiceCode extends X_LBR_NFSeServiceCode
{
	/**
	 * 	Serial ID
	 */
	private static final long serialVersionUID = 1674159356001653880L;

	public MNFSeServiceCode (Properties ctx, int LBR_NFSeServiceCode_ID, String trxName)
	{
		super (ctx, LBR_NFSeServiceCode_ID, trxName);
	}	//	MNFSeServiceCode
	
	public MNFSeServiceCode (Properties ctx, ResultSet rs, String trxName)
	{
		super (ctx, rs, trxName);
	}	//	MNFSeServiceCode
}	//	MNFSeServiceCode
