package org.kenos.idempiere.lbr.nfe.validation;

/**
 * Interface for NF-e (Nota Fiscal Eletrônica) validator implementations.
 * This interface defines the contract for validating NF-e documents according to
 * Brazilian tax authority specifications and business rules.
 * 
 * @author Ricardo Santana
 */
public interface INFeValidator {
	
	/**
	 * Validates the Nota Fiscal object according to NF-e specifications.
	 * This method performs comprehensive validation including mandatory fields,
	 * business rules, tax calculations, and format requirements.
	 * 
	 * @return ValidationResult containing any validation errors found
	 */
	public ValidationResult validate ();
}	//	INFeValidator
