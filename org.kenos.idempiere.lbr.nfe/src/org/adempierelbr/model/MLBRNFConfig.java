package org.adempierelbr.model;

import java.sql.ResultSet;
import java.sql.Timestamp;
import java.text.SimpleDateFormat;
import java.util.Objects;
import java.util.Optional;
import java.util.Properties;

import org.adempierelbr.util.TextUtil;
import org.compiere.model.MProcess;
import org.compiere.model.MScheduler;
import org.compiere.model.Query;
import org.compiere.util.CCache;
import org.compiere.util.DB;
import org.compiere.util.Env;
import org.compiere.util.Msg;
import org.kenos.idempiere.lbr.base.model.MNFSeProviderURL;


public class MLBRNFConfig extends X_LBR_NFConfig
{
	/**
	 * 	Serial
	 */
	private static final long serialVersionUID = 4939937317639019135L;

	/** NFSe Nacional model code */
	public static final String LBR_NFMODEL_NFSeNacional = "NN";

	/**************************************************************************
	 * Default Constructor
	 * @param ctx context
	 * @param LBR_NFConfig_ID ID (0 to create new)
	 * @param trx transaction
	 */
	public MLBRNFConfig (Properties ctx, int LBR_NFConfig_ID, String trx)
	{
		super (ctx, LBR_NFConfig_ID, trx);
	}	//	MLBRNFConfig

	/**
	 * Load Constructor
	 * @param ctx context
	 * @param rs result set record
	 * @param trxName transaction
	 */
	public MLBRNFConfig (Properties ctx, ResultSet rs, String trxName)
	{
		super (ctx, rs, trxName);
	}	//	MLBRNFConfig
	
	/**
	 * 	Before Save
	 */
	@Override
	protected boolean beforeSave (boolean newRecord)
	{
		//	Modo de Contingência ATIVADO
		if (!LBR_TPEMIS_EmissãoNormal.equals (getLBR_TPEmis()))
		{
			if (getlbr_DateScan() == null)
			{
				log.saveError("FillMandatory", Msg.getElement(getCtx(), "lbr_DateScan"));
				return false;
			}
			
			if (getlbr_MotivoScan() == null)
			{
				log.saveError("FillMandatory", Msg.getElement(getCtx(), "lbr_MotivoScan"));
				return false;
			}
			
			int length = getlbr_MotivoScan().length();
			if (length < 15 || length > 255)
			{
				log.saveError("FillMandatory", "Tamanho do motivo não permitido (mínimo 15 - máximo 255)");
				return false;
			}
		}
		
		else
		{
			setlbr_DateScan(null);
			setlbr_MotivoScan(null);
		}

		if (LBR_NFMODEL_NFSeNacional.equals(getlbr_NFModel()))
		{
			if (getAD_Client_ID() > 0)
			{
				log.saveError("Error", "NFSe Nacional não pode ser configurado por empresa. Use o cliente Sistema (*)");
				return false;
			}
			setAD_Org_ID(0);
		}

		if (LBR_NFMODEL_NotaFiscalDeConsumidorEletrônica.equals(getlbr_NFModel()))
		{
			if (!TextUtil.match(getlbr_DANFEFormat(), LBR_DANFEFORMAT_3_SimpleDANFE, 
														LBR_DANFEFORMAT_4_DANFENFC_E, 
														LBR_DANFEFORMAT_5_DANFENFC_EInEletronicMessage))
			{
				log.saveError("FillMandatory", "Formato da DANFE não compatível com NFC-e");
				return false;
			}
		}
		
		/**
		 * 	Check scheduler before enable this feature
		 */
		if (isLBR_DFeAutoRetrieve() && (newRecord || is_ValueChanged(COLUMNNAME_LBR_DFeAutoRetrieve))) {
			int count = DB.getSQLValue(null, "SELECT COUNT(*) FROM " + 
					MScheduler.Table_Name + " WHERE " + MScheduler.COLUMNNAME_AD_Client_ID + "=" + getAD_Client_ID() + " AND " +
					MScheduler.COLUMNNAME_IsActive + "='Y' AND " +
					MScheduler.COLUMNNAME_AD_Process_ID + " IN (SELECT x." + 
						MProcess.COLUMNNAME_AD_Process_ID + " FROM " + 
						MProcess.Table_Name + " x WHERE x." + 
						MProcess.COLUMNNAME_AD_Process_UU + "='7b0b45f7-a642-4fc2-b666-db4839b15185')");
			//
			if (count > 0) {
				log.saveError("Error", "Não é possível habilitar a obtenção de DF-e, pois existe agendador configurado para este fim");
				return false;
			}
		}
		
		return true;
	}	//	beforeSave
	
	/**
	 * Get Configuration for this Organization with default model 55 (NF-e)
	 * @param AD_Org_ID organization ID
	 * @return NFConfig for the organization or null if not found
	 */
	public static MLBRNFConfig get (int AD_Org_ID)
	{
		return get (AD_Org_ID, LBR_NFMODEL_NotaFiscalEletrônica);
	}	//	get
	
	/**
	 * Get Configuration for this Organization with specified model
	 * @param AD_Org_ID organization ID
	 * @param modelNF model of NF (usually 55 for NF-e or 65 for NFC-e)
	 * @return NFConfig for the organization and model or null if not found
	 */
	public static MLBRNFConfig get (int AD_Org_ID, String modelNF)
	{
		return new Query (Env.getCtx(), Table_Name, "AD_Org_ID IN (?,0) AND LBR_NFModel=?", null)
				.setParameters(AD_Org_ID, Objects.requireNonNullElse (modelNF, LBR_NFMODEL_NotaFiscalEletrônica)).first();
	}	//	get
	
	/**
	 * Retrieve the classname from NFSe Provider if present,
	 * otherwise return the classname from NF config.
	 * Compatibility with legacy calls
	 * @return classname for NFSe provider or the parent's classname if provider not found
	 */
	public String getClassname() {
		return getClassname(null, null);
	}	//	getClassname
	
	/**
	 * Retrieve the classname from NFSe Provider if present,
	 * otherwise return the classname from NF config.
	 * @param envType the environment type (production or homologation)
	 * @param date the date to determine which provider configuration to use
	 * @return classname for NFSe provider or the parent's classname if provider not found
	 */
	public String getClassname(String envType, Timestamp date) {
		return getProvider(envType == null ? getlbr_NFeEnv() : envType, date)
				.map(MNFSeProviderURL::getClassname)
				.orElseGet(() -> super.getClassname());
	}	//	getClassname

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
}	//	MLBRNFConfig
