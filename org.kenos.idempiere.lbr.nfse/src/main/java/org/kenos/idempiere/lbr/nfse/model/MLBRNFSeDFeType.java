package org.kenos.idempiere.lbr.nfse.model;

import java.sql.ResultSet;
import java.util.Properties;

import org.adempierelbr.model.X_LBR_NFSeDFeType;
import org.compiere.model.Query;
import org.compiere.util.CCache;
import org.compiere.util.Env;

/**
 * 		NFSe DFe Type - Auto-creates entries when not found
 *
 * 	@author Ricardo Santana (Kenos, www.kenos.com.br)
 */
public class MLBRNFSeDFeType extends X_LBR_NFSeDFeType
{
	private static final long serialVersionUID = 20260218L;

	/** Cache by name → ID */
	private static final CCache<String, Integer> s_cache = new CCache<>(Table_Name, 20);

	/**
	 * 	Standard Constructor
	 */
	public MLBRNFSeDFeType (Properties ctx, int LBR_NFSeDFeType_ID, String trxName)
	{
		super (ctx, LBR_NFSeDFeType_ID, trxName);
	}

	/**
	 * 	Load Constructor
	 */
	public MLBRNFSeDFeType (Properties ctx, ResultSet rs, String trxName)
	{
		super (ctx, rs, trxName);
	}

	/**
	 * 	Get or create a DFe type by name.
	 * 	If a record with the given name does not exist, it is created automatically.
	 * 	Results are cached for performance.
	 * 	@param name Document type name (e.g. NFSE, EVENTO, DPS, PEDIDO_REGISTRO_EVENTO)
	 * 	@param trxName Transaction
	 * 	@return LBR_NFSeDFeType_ID
	 */
	public static int getOrCreate (String name, String trxName)
	{
		if (name == null || name.isBlank())
			return 0;

		Integer id = s_cache.get(name);
		if (id != null)
			return id;

		// Look up in DB — include system records (AD_Client_ID=0)
		MLBRNFSeDFeType type = new Query (Env.getCtx(), Table_Name,
				"AD_Client_ID IN (0,?) AND " + COLUMNNAME_Name + "=?", trxName)
			.setParameters(Env.getAD_Client_ID(Env.getCtx()), name)
			.setClient_ID(false)
			.first();

		if (type == null)
		{
			// Auto-create
			type = new MLBRNFSeDFeType(Env.getCtx(), 0, trxName);
			type.setName(name);
			type.setAD_Org_ID(0);
			type.saveEx();
		}

		s_cache.put(name, type.getLBR_NFSeDFeType_ID());
		return type.getLBR_NFSeDFeType_ID();
	}
}
