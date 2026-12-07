package org.kenos.idempiere.lbr.base.model;

import java.sql.ResultSet;
import java.util.Properties;
import java.util.regex.Pattern;

import org.adempiere.model.POWrapper;
import org.adempierelbr.model.X_LBR_BPartnerPIX;
import org.adempierelbr.util.BPartnerUtil;
import org.adempierelbr.util.TextUtil;
import org.adempierelbr.validator.ValidatorBPartner;
import org.adempierelbr.wrapper.I_W_C_BPartner;
import org.compiere.model.Query;
import org.compiere.util.DB;
import org.compiere.util.Util;
import org.kenos.idempiere.lbr.base.util.CNPJValidator;

/**
 * PIX Business Partner Model with validation logic
 * 
 * @author Kenos (www.kenos.com.br)
 */
public class MLBRBPartnerPIX extends X_LBR_BPartnerPIX
{
	/**
	 * 	Serial ID
	 */
	private static final long serialVersionUID = 5014926715925149285L;

	/** Phone regex pattern for Brazilian format */
	private static final String REGEX_PHONE = "^(\\+55)\\s?(\\(?[1-9]{2}\\)?)?\\s?[9]?[0-9]{4}[-\\s]?[0-9]{4}$";
	
	/** UUID regex pattern */
	private static final String REGEX_UUID = "^[0-9a-fA-F]{8}-[0-9a-fA-F]{4}-[0-9a-fA-F]{4}-[0-9a-fA-F]{4}-[0-9a-fA-F]{12}$";

	public MLBRBPartnerPIX (Properties ctx, int LBR_BPartnerPIX_ID, String trxName)
	{
		super (ctx, LBR_BPartnerPIX_ID, trxName);
	}	//	MLBRBPartnerPIX
	
	public MLBRBPartnerPIX (Properties ctx, ResultSet rs, String trxName)
	{
		super (ctx, rs, trxName);
	}	//	MLBRBPartnerPIX
	
	/**
	 * Validate PIX Code based on PIX Type
	 * @return true if valid
	 */
	public boolean isValidPIXCode()
	{
		String pixCode = getLBR_PIXCode();
		String pixType = getLBR_PIXType();
		
		if (Util.isEmpty(pixCode) || Util.isEmpty(pixType))
			return false;
		
		switch (pixType)
		{
			case LBR_PIXTYPE_CPF:
				return isValidCPF(pixCode);
			case LBR_PIXTYPE_CNPJ:
				return isValidCNPJ(pixCode);
			case LBR_PIXTYPE_E_Mail:
				return isValidEmail(pixCode);
			case LBR_PIXTYPE_Phone:
				return isValidPhone(pixCode);
			case LBR_PIXTYPE_Random:
				return isValidUUID(pixCode);
			default:
				return false;
		}
	}
	
	/**
	 * Validate CPF for PIX using existing BPartnerUtil regex and ValidatorBPartner logic
	 */
	private boolean isValidCPF(String cpf)
	{
		if (Util.isEmpty(cpf))
			return false;
		
		String cleanCPF = cpf.replaceAll("[^0-9]", "");
		
		if (cleanCPF.length() != 11)
			return false;
		
		return ValidatorBPartner.validaCPF(BPartnerUtil.maskCNPJF(cleanCPF));
	}
	
	/**
	 * Validate CNPJ for PIX, numeric or alphanumeric
	 */
	private boolean isValidCNPJ(String cnpj)
	{
		return CNPJValidator.isValid(cnpj);
	}
	
	/**
	 * Validate Email for PIX using existing ValidatorBPartner regex
	 */
	private boolean isValidEmail(String email)
	{
		if (Util.isEmpty(email))
			return false;
		
		return Pattern.matches(ValidatorBPartner.REGEX_EMAIL, email.trim());
	}
	
	/**
	 * Validate Phone for PIX
	 */
	private boolean isValidPhone(String phone)
	{
		if (Util.isEmpty(phone))
			return false;
		
		String cleanPhone = phone.replaceAll("[\\s\\-\\(\\)]", "");
		
		return Pattern.matches(REGEX_PHONE, phone) || 
		       (cleanPhone.startsWith("+55") && cleanPhone.length() >= 12 && cleanPhone.length() <= 14);
	}
	
	/**
	 * Validate UUID for PIX
	 */
	private boolean isValidUUID(String uuid)
	{
		if (Util.isEmpty(uuid))
			return false;
		
		return Pattern.matches(REGEX_UUID, uuid.trim());
	}
	
	/**
	 * Check for duplicate PIX codes for the same Business Partner
	 * @return true if no duplicates found
	 */
	private boolean checkForDuplicate()
	{
		String pixCode = getLBR_PIXCode();
		if (Util.isEmpty(pixCode))
			return true;
		
		String whereClause = "C_BPartner_ID=? AND LBR_PIXCode=? AND LBR_BPartnerPIX_ID!=? AND IsActive='Y'";
		int count = new Query(getCtx(), Table_Name, whereClause, get_TrxName())
			.setParameters(getC_BPartner_ID(), pixCode, getLBR_BPartnerPIX_ID())
			.count();
		
		if (count > 0)
		{
			log.saveError("Error", "PIX Code já existe para este Parceiro de Negócio");
			return false;
		}
		
		return true;
	}
	
	/**
	 * Handle IsDefault flag logic for PIX records
	 * @param newRecord true if this is a new record
	 */
	private void checkDefault(boolean newRecord)
	{
		// If IsActive=N, should never have default
		if (!isActive())
		{
			setIsDefault(false);
			return;
		}
		
		// Check if this is the first PIX record for this Business Partner
		if (newRecord)
		{
			String whereClause = "C_BPartner_ID=? AND IsActive='Y'";
			int count = new Query(getCtx(), Table_Name, whereClause, get_TrxName())
				.setParameters(getC_BPartner_ID())
				.count();
			
			// If this is the first active PIX record, make it default
			if (count == 0)
			{
				setIsDefault(true);
			}
		}
		
		// If this record is being marked as default, unmark others for the same BP
		if (isDefault())
		{
			String sql = "UPDATE LBR_BPartnerPIX SET IsDefault='N' " +
				"WHERE C_BPartner_ID=? AND LBR_BPartnerPIX_ID!=? AND IsActive='Y'";
			
			DB.executeUpdateEx(sql, new Object[]{getC_BPartner_ID(), getLBR_BPartnerPIX_ID()}, get_TrxName());
		}
	}
	
	@Override
	protected boolean beforeSave(boolean newRecord)
	{
		// Validate PIX code against selected PIX type
		if (!isValidPIXCode())
		{
			String errorMsg = "PIX Code inválido";
			
			log.saveError("Error", errorMsg);
			return false;
		}
		
		// Validate PIX CPF/CNPJ matches BPartner tax ID and type
		String pixType = getLBR_PIXType();
		String pixCode = getLBR_PIXCode();
		
		if (TextUtil.match(pixType, LBR_PIXTYPE_CPF, LBR_PIXTYPE_CNPJ))
		{
			I_W_C_BPartner bPartner = POWrapper.create(getC_BPartner(), I_W_C_BPartner.class);
			
			String bpType = bPartner.getlbr_BPTypeBR();
			String cleanPixCode = LBR_PIXTYPE_CNPJ.equals(pixType) ? CNPJValidator.unmask(pixCode) : pixCode.replaceAll("[^0-9]", "");
			
			if (LBR_PIXTYPE_CPF.equals(pixType))
			{
				if (!I_W_C_BPartner.LBR_BPTYPEBR_PF_Individual.equals(bpType))
				{
					log.saveError("Error", "PIX CPF só pode ser usado para Pessoa Física (PF)");
					return false;
				}
				
				String bpCPF = bPartner.getlbr_CPF();
				if (!Util.isEmpty(bpCPF))
				{
					String cleanBPCPF = bpCPF.replaceAll("[^0-9]", "");
					if (!cleanPixCode.equals(cleanBPCPF))
					{
						log.saveError("Error", "PIX CPF deve ser igual ao CPF do Parceiro de Negócio");
						return false;
					}
				}
			}
			else if (LBR_PIXTYPE_CNPJ.equals(pixType))
			{
				if (!I_W_C_BPartner.LBR_BPTYPEBR_PJ_LegalEntity.equals(bpType))
				{
					log.saveError("Error", "PIX CNPJ só pode ser usado para Pessoa Jurídica (PJ)");
					return false;
				}
				
				String bpCNPJ = bPartner.getlbr_CNPJ();
				if (!Util.isEmpty(bpCNPJ))
				{
					String cleanBPCNPJ = CNPJValidator.unmask(bpCNPJ);
					if (cleanPixCode.length() >= 8 && cleanBPCNPJ.length() >= 8)
					{
						String pixRoot = cleanPixCode.substring(0, 8);
						String bpRoot = cleanBPCNPJ.substring(0, 8);
						//
						if (!pixRoot.equals(bpRoot))
						{
							log.saveError("Error", "PIX CNPJ deve ter o mesmo Grupo Econômico do CNPJ do Parceiro de Negócio");
							return false;
						}
					}
				}
			}
			
			// Save masked
			setLBR_PIXCode(BPartnerUtil.maskCNPJF(cleanPixCode));
		}
		
		// Check for duplicate PIX codes for same BPartner
		if (isActive() && !checkForDuplicate())
			return false;
		
		// Handle IsDefault flag logic
		checkDefault(newRecord);
		
		return super.beforeSave(newRecord);
	}
}	//	MLBRBPartnerPIX
