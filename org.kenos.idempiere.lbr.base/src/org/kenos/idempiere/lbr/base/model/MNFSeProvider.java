package org.kenos.idempiere.lbr.base.model;

import java.sql.ResultSet;
import java.sql.Timestamp;
import java.text.SimpleDateFormat;
import java.util.Optional;
import java.util.Properties;

import org.adempierelbr.model.X_LBR_NFSeProvider;
import org.compiere.model.Query;
import org.compiere.util.CCache;
import org.compiere.util.DB;

/**
 * 		Customized model for MTimeExpense
 * 	@author Ricardo Santana (Kenos, www.kenos.com.br)
 */
public class MNFSeProvider extends X_LBR_NFSeProvider
{
	/**
	 * 	Serial ID
	 */
	private static final long serialVersionUID = -4683971880263044991L;

	public MNFSeProvider (Properties ctx, int LBR_NFSeProvider_ID, String trxName)
	{
		super (ctx, LBR_NFSeProvider_ID, trxName);
	}	//	MNFSeProvider
	
	public MNFSeProvider (Properties ctx, ResultSet rs, String trxName)
	{
		super (ctx, rs, trxName);
	}	//	MNFSeProvider

	/**	Cache					*/
	private CCache<String,MNFSeProviderURL> s_url_cache = new CCache<String,MNFSeProviderURL>(MNFSeProviderURL.Table_Name, "NFSE_URL", 100, 600, true);
	
	/**
	 * Gets the NFSe provider URL configuration for the specified environment and date
	 * @param envType the environment type (production or homologation)
	 * @param date the date to determine which provider configuration to use based on ValidFrom
	 * @return Optional containing the provider URL if found, empty otherwise
	 */
	public Optional<MNFSeProviderURL> getProvider (String envType, Timestamp date) {
		//	Mandatory date
		if (date == null)
			date = new Timestamp (System.currentTimeMillis());

		//	Check cache with date included in key (date only, without time)
		SimpleDateFormat sdf = new SimpleDateFormat("yyyyMMdd");
		String cacheKey = envType + "_" + getLBR_NFSeProvider_ID() + "_" + sdf.format(date);
		MNFSeProviderURL url = s_url_cache.get(cacheKey);
		if (url != null)
			return Optional.of(url);

		String whereClause = MNFSeProviderURL.COLUMNNAME_LBR_NFSeProvider_ID + "=? AND "
				+ MNFSeProviderURL.COLUMNNAME_lbr_NFeEnv + "=? AND "
				+ MNFSeProviderURL.COLUMNNAME_ValidFrom + "<=" + DB.TO_DATE(date);
		MNFSeProviderURL first = new Query (getCtx(), MNFSeProviderURL.Table_Name, whereClause, null)
			.setParameters(getLBR_NFSeProvider_ID(), envType)
			.setOrderBy(MNFSeProviderURL.COLUMNNAME_ValidFrom + " DESC")
			.first();

		//	Uses most recent SeFaz configuration
		if (first != null) {
			s_url_cache.put(cacheKey, first);
			return Optional.of(first);
		}
		return Optional.empty();
	}	//	getProvider
}	//	MNFSeProvider
