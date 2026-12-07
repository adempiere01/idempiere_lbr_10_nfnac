package org.kenos.idempiere.lbr.nfe.validation;

import org.adempierelbr.model.MLBRNotaFiscal;

/**
 * NF-e (Nota Fiscal Eletrônica) validator factory implementation.
 * This factory provides access to validator classes for different NF-e models and versions.
 * Currently supports NF-e version 4.00 validation.
 * 
 * @author Ricardo Santana <rsantana@kenos.com.br>
 */
public class NFeValidatorFactory implements INFeValidatorFactory
{
	/** NF-e Version 4.00 */
	public static final String VERSION_400 = "4.00";
	
	/**
	 * Returns the validator class for the specified NF-e model and version code.
	 * Currently supports NF-e and NFC-e models with version 4.00.
	 * 
	 * @param nfModel The NF-e model identifier ("NFe" or "NFCe")
	 * @param versionCode The version code of the NF-e specification ("4.00")
	 * @return The NFeXMLValidator class for supported models/versions, or null if not supported
	 */
	@Override
	public INFeValidator getValidator(MLBRNotaFiscal notaFiscal)
	{
		if (notaFiscal == null)
			return null;
		
		// Support both NFe and NFCe models with version 4.00
		if (MLBRNotaFiscal.LBR_NFMODEL_NotaFiscalEletrônica.equals(notaFiscal.getlbr_NFModel()))
		{
			if (VERSION_400.equals(notaFiscal.getVersionNo()))
			{
				return new NFeValidator_v400(notaFiscal);
			}
		}
		
		// Return null for unsupported model/version combinations
		return null;
	}	//	getClass
}	//	NFeValidatorFactory
