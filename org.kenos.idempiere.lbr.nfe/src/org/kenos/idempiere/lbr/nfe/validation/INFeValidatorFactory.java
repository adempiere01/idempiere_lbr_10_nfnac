package org.kenos.idempiere.lbr.nfe.validation;

import org.adempierelbr.model.MLBRNotaFiscal;

/**
 * Interface for NF-e (Nota Fiscal Eletrônica) validator factory implementations.
 * This factory provides access to validator classes for different NF-e models and versions.
 * 
 * @author Ricardo Santana
 */
public interface INFeValidatorFactory {
	
	/**
	 * Returns the validator instance for the specified NF-e.
	 * This method allows for dynamic loading of appropriate validator implementations
	 * based on the specific NF-e model and version requirements.
	 * 
	 * @param nf The MLBRNotaFiscal object to create a validator for
	 * @return The validator instance corresponding to the given NF-e, or null if no validator is available
	 */
	default public INFeValidator getValidator (MLBRNotaFiscal notaFiscal) { return null; };
}	//	INFeValidatorFactory
