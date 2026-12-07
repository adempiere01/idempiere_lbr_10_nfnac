package org.kenos.idempiere.lbr.nfse.model;

import java.sql.ResultSet;

import org.adempiere.base.IModelFactory;
import org.compiere.model.PO;
import org.compiere.util.Env;

/**
 * 		Model Factory
 * 
 * 	@author Ricardo Santana (Kenos, www.kenos.com.br)
 */
public class ModelFactory implements IModelFactory
{
	@Override
	public Class<?> getClass(String tableName)
	{
		if (MLBRNFSeDFe.Table_Name.equals(tableName))
			return MLBRNFSeDFe.class;
		else if (MLBRNFSeDFeType.Table_Name.equals(tableName))
			return MLBRNFSeDFeType.class;
		else if (MLBRNFSeDFeEvtType.Table_Name.equals(tableName))
			return MLBRNFSeDFeEvtType.class;
		return null;
	}	//	getClass

	@Override
	public PO getPO(String tableName, int Record_ID, String trxName)
	{
		if (MLBRNFSeDFe.Table_Name.equals(tableName))
			return new MLBRNFSeDFe (Env.getCtx(), Record_ID, trxName);
		else if (MLBRNFSeDFeType.Table_Name.equals(tableName))
			return new MLBRNFSeDFeType (Env.getCtx(), Record_ID, trxName);
		else if (MLBRNFSeDFeEvtType.Table_Name.equals(tableName))
			return new MLBRNFSeDFeEvtType (Env.getCtx(), Record_ID, trxName);
		return null;
	}	//	getPO

	@Override
	public PO getPO(String tableName, ResultSet rs, String trxName)
	{
		if (MLBRNFSeDFe.Table_Name.equals(tableName))
			return new MLBRNFSeDFe (Env.getCtx(), rs, trxName);
		else if (MLBRNFSeDFeType.Table_Name.equals(tableName))
			return new MLBRNFSeDFeType (Env.getCtx(), rs, trxName);
		else if (MLBRNFSeDFeEvtType.Table_Name.equals(tableName))
			return new MLBRNFSeDFeEvtType (Env.getCtx(), rs, trxName);
		return null;
	}	//	getPO
}	//	ModelFactory
