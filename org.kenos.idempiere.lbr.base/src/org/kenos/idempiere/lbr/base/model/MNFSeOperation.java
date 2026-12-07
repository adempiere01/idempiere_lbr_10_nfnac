package org.kenos.idempiere.lbr.base.model;

import java.sql.ResultSet;
import java.util.Properties;

import org.adempierelbr.model.X_LBR_NFSeOperation;

/**
 * 		Customized model for MTimeExpense
 * 	@author Ricardo Santana (Kenos, www.kenos.com.br)
 */
public class MNFSeOperation extends X_LBR_NFSeOperation
{
	/**
	 * 	Serial ID
	 */
	private static final long serialVersionUID = 7817097877773666297L;

	public MNFSeOperation (Properties ctx, int LBR_NFSeOperation_ID, String trxName)
	{
		super (ctx, LBR_NFSeOperation_ID, trxName);
	}	//	MNFSeOperation
	
	public MNFSeOperation (Properties ctx, ResultSet rs, String trxName)
	{
		super (ctx, rs, trxName);
	}	//	MNFSeOperation
}	//	MNFSeOperation
