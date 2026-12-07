package org.kenos.idempiere.lbr.nfe.validation;

import java.util.Calendar;

import org.adempierelbr.model.MLBRNFPaySchedule;
import org.adempierelbr.model.MLBRNotaFiscal;
import org.adempierelbr.model.MLBRNotaFiscalLine;

/**
 * NFeValidator class for validating Brazilian electronic invoices (NF-e).
 * This class provides methods to validate and check mandatory fields in MLBRNotaFiscal objects.
 */
public class NFeValidator_v400 implements INFeValidator
{
	protected MLBRNotaFiscal notaFiscal;
	
	/**
	 * Constructor for NFeValidator_v400.
	 * 
	 * @param notaFiscal The MLBRNotaFiscal object to be validated
	 */
	public NFeValidator_v400 (MLBRNotaFiscal notaFiscal) {
		this.notaFiscal = notaFiscal;
	}	//	NFeValidator_v400
	
	/**
	 * Validates the Nota Fiscal object.
	 *
	 * @return ValidationResult containing any validation errors found
	 */
	public ValidationResult validate ()
	{
		ValidationResult result = new ValidationResult();
		checkForMandatory (notaFiscal, result);
		validateProductNames (notaFiscal, result);
		validateDueDates (notaFiscal, result);
		return result;
	}	//	validate
	
	/**
	 * Checks for mandatory fields in the given Nota Fiscal object.
	 *
	 * @param nf The MLBRNotaFiscal object to be checked
	 * @param result The ValidationResult to add errors to
	 */
	private static void checkForMandatory (MLBRNotaFiscal nf, ValidationResult result)
	{
		if (nf == null) {
			result.addError("Nota Fiscal inválida (objeto nulo)");
		}
	}	//	checkForMandatory
	
	/**
	 * Validates that product names do not exceed 120 characters.
	 * I04-04: Product name (xProd) must be between 1 and 120 characters.
	 *
	 * @param nf The MLBRNotaFiscal object to be validated
	 * @param result The ValidationResult to add errors to
	 */
	private static void validateProductNames (MLBRNotaFiscal nf, ValidationResult result)
	{
		for (MLBRNotaFiscalLine nfl : nf.getLines())
		{
			String productName = nfl.getProductName();
			if (productName != null && productName.length() > 120)
			{
				result.addError("XSD", "Rejeição: Nome do produto/serviço deve ter no máximo 120 caracteres: " + productName, "215");
			}
		}
	}	//	validateProductNames

	/**
	 * Validates due dates for installments (duplicatas) in the given Nota Fiscal object.
	 * Y09-40: Validates that due dates are not more than 10 years from current date.
	 * Skip validation if due date equals document date (cash transactions).
	 *
	 * @param nf The MLBRNotaFiscal object to be validated
	 * @param result The ValidationResult to add errors to
	 */
	private static void validateDueDates (MLBRNotaFiscal nf, ValidationResult result)
	{
		String trxName = nf.get_TrxName();
		
		// Create calendars for validation
		Calendar tenYearsFromNow = Calendar.getInstance();
		if (nf.getDateDoc() != null) {
			tenYearsFromNow.setTime(nf.getDateDoc());
		}
		tenYearsFromNow.add(Calendar.YEAR, 10);
		
		// Check MLBRNFPaySchedule due dates
		MLBRNFPaySchedule[] paySchedules = MLBRNFPaySchedule.getNFPaySchedule(nf.getCtx(), nf.getLBR_NotaFiscal_ID(), 0, trxName);
		if (paySchedules.length > 0)
		{
			for (MLBRNFPaySchedule nfps : paySchedules)
			{
				if (nfps.getDueDate() != null)
				{
					Calendar dueDate = Calendar.getInstance();
					dueDate.setTime(nfps.getDueDate());
					
					if (dueDate.after(tenYearsFromNow)) {
						result.addError("Y09-50", "Rejeição: Data de vencimento da parcela superior a 10 anos da data atual", "797", "NT2025.001-v1.02");
					}
				}
			}
		}
	}	//	validateDueDates
}	//	NFeValidator