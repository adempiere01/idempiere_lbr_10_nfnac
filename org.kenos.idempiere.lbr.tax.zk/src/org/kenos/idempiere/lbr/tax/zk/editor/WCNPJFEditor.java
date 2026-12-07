package org.kenos.idempiere.lbr.tax.zk.editor;

import org.adempiere.webui.editor.WStringEditor;
import org.compiere.model.GridField;
import org.kenos.idempiere.lbr.base.util.CNPJValidator;

/**
 * 		CNPJ and CPF Editor
 * 	@author Ricardo Santana (Kenos, www.kenos.com.br)
 *	@version $Id: WCNPJFEditor.java, v1.0 2018/08/17 18:37:06, ralexsander Exp $
 */
public class WCNPJFEditor extends WStringEditor
{
	public WCNPJFEditor (GridField gridField)
	{
    	super (gridField, false);
    }	//	WCNPJFEditor
	
	@Override
	public Object getValue()
	{
		Object value = super.getValue();
		if (value instanceof String)
		{
			String cnpjf = (String) value;
			String cleanCNPJF = CNPJValidator.unmask(cnpjf);

			if (cleanCNPJF.isEmpty())
				return null;
			else if (cleanCNPJF.length() == 14 && cleanCNPJF.endsWith("000000"))
			{
                // Extract the root CNPJ (first 8 characters)
                String rootCNPJ = cleanCNPJF.substring(0, 8);
                // Format the root CNPJ with mask
                String formattedRootCNPJ = rootCNPJ.replaceFirst("([A-Z0-9]{2})([A-Z0-9]{3})([A-Z0-9]{3})", "$1.$2.$3");
                return formattedRootCNPJ + "%";
            }
		}
		return value;
	}	//	getValue
}	//	WCNPJFEditor
