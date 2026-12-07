package org.kenos.idempiere.lbr.base.callout;

import java.util.Properties;

import org.adempiere.base.IColumnCallout;
import org.adempiere.model.GridTabWrapper;
import org.adempiere.model.POWrapper;
import org.adempierelbr.model.I_LBR_BPartnerPIX;
import org.adempierelbr.wrapper.I_W_C_BPartner;
import org.compiere.model.GridField;
import org.compiere.model.GridTab;
import org.compiere.model.MBPartner;
import org.compiere.util.Util;
import org.kenos.idempiere.lbr.base.model.MLBRBPartnerPIX;

/**
 * BPartner PIX Callout - Handles formatting and validation of PIX codes
 * 
 * @author Ricardo Santana <rsantana@kenos.com.br>
 */
public class BPartnerPIX implements IColumnCallout 
{
	/**
	 * Column callout for BPartner PIX fields.
	 * Handles automatic formatting of phone numbers for PIX when type is Phone.
	 * Auto-fills PIX code from Business Partner tax ID when PIX type matches BP type.
	 * 
	 * @param ctx Properties context
	 * @param WindowNo Window number
	 * @param mTab Grid tab
	 * @param mField Grid field that triggered the callout
	 * @param value New field value
	 * @param oldValue Previous field value
	 * @return Error message or empty string if successful
	 */
	@Override
	public String start (Properties ctx, int WindowNo, GridTab mTab, GridField mField, Object value, Object oldValue)
	{
		String columnName = mField.getColumnName();
		
		I_LBR_BPartnerPIX pix = GridTabWrapper.create(mTab, I_LBR_BPartnerPIX.class);
		
		// Handle PIX Type changes - auto-fill from BP tax ID
		if (MLBRBPartnerPIX.COLUMNNAME_LBR_PIXType.equals(columnName))
		{
			String pixType = (String) value;
			String currentPixCode = pix.getLBR_PIXCode();
			
			// Only auto-fill if PIX Code is empty
			if (Util.isEmpty(currentPixCode) && !Util.isEmpty(pixType))
			{
				I_W_C_BPartner bPartnerExt = POWrapper.create((MBPartner) pix.getC_BPartner(), I_W_C_BPartner.class);
				
				String bpType = bPartnerExt.getlbr_BPTypeBR();
				
				if (MLBRBPartnerPIX.LBR_PIXTYPE_CPF.equals(pixType) && 
					I_W_C_BPartner.LBR_BPTYPEBR_PF_Individual.equals(bpType))
				{
					String cpf = bPartnerExt.getlbr_CPF();
					if (!Util.isEmpty(cpf))
					{
						pix.setLBR_PIXCode(cpf);
					}
				}
				else if (MLBRBPartnerPIX.LBR_PIXTYPE_CNPJ.equals(pixType) && 
						I_W_C_BPartner.LBR_BPTYPEBR_PJ_LegalEntity.equals(bpType))
				{
					String cnpj = bPartnerExt.getlbr_CNPJ();
					if (!Util.isEmpty(cnpj))
					{
						pix.setLBR_PIXCode(cnpj);
					}
				}
			}
		}
		// Handle PIX Code formatting when PIX Type is Phone
		else if (MLBRBPartnerPIX.COLUMNNAME_LBR_PIXCode.equals(columnName))
		{
			String pixType = pix.getLBR_PIXType();
			String pixCode = (String) value;
			
			if (MLBRBPartnerPIX.LBR_PIXTYPE_Phone.equals(pixType) && !Util.isEmpty(pixCode))
			{
				// Clean phone number - remove all non-digit characters
				String cleanPhone = pixCode.replaceAll("[^0-9]", "");
				
				// Add + prefix for Brazilian phones
				if (!pixCode.startsWith("+"))
				{
					String formattedPhone = null;
					
					// Case: 5511999999999 (13 digits starting with 55)
					if (cleanPhone.length() == 13 && cleanPhone.startsWith("55"))
					{
						formattedPhone = "+" + cleanPhone;
					}
					// Case: 11999999999 (11 digits) or 1199999999 (10 digits)
					else if (cleanPhone.length() == 10 || cleanPhone.length() == 11)
					{
						formattedPhone = "+55" + cleanPhone;
					}
					
					if (formattedPhone != null)
					{
						pix.setLBR_PIXCode(formattedPhone);
					}
				}
			}
		}
		
		return "";
	}	//	start
}	//	BPartnerPIX
