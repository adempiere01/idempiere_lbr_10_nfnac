package org.kenos.idempiere.lbr.nfe;

import java.math.BigDecimal;
import java.math.RoundingMode;
import java.util.ArrayList;
import java.util.Calendar;
import java.util.List;

import org.adempierelbr.model.MLBRNotaFiscal;
import org.adempierelbr.model.MLBRNotaFiscalLine;
import org.adempierelbr.model.X_LBR_NFLineTax;
import org.compiere.model.MSysConfig;
import org.compiere.util.Env;

/**
 * AbstractTaxWrapper - Base class for tax data loading and validation
 *
 * This abstract class provides common functionality for loading tax data from Nota Fiscal,
 * including validation error collection, helper methods, and common tax totals.
 *
 * @author Ricardo Santana <rsantana@kenos.com.br>
 */
public abstract class AbstractTaxWrapper
{
	// Default values for 2026 tax reform (CBS/IBS)
	protected static final String DEFAULT_CBS_TAX_CLASS = "000001";
	protected static final String DEFAULT_CBS_CST = "000";
	protected static final BigDecimal DEFAULT_CBS_RATE = new BigDecimal("0.9");
	protected static final BigDecimal DEFAULT_IBSUF_RATE = new BigDecimal("0.1");
	protected static final BigDecimal DEFAULT_IBSMUN_RATE = new BigDecimal("0.0");
	protected static final int TAX_REFORM_YEAR = 2026;

	/** Source Nota Fiscal */
	protected final MLBRNotaFiscal nf;

	/** Validation errors collected during loading */
	protected final List<String> validationErrors;

	/** Flag for CBS/IBS presence */
	protected boolean hasCBSIBS;

	// NF-level tax amounts (aggregated)
	protected BigDecimal cbsibsTaxBaseAmt = Env.ZERO;
	protected BigDecimal cbsTaxAmt = Env.ZERO;
	protected BigDecimal cofinsTaxAmt = Env.ZERO;
	protected BigDecimal csllTaxAmt = Env.ZERO;
	protected BigDecimal ibsMunTaxAmt = Env.ZERO;
	protected BigDecimal ibsUFTaxAmt = Env.ZERO;
	protected BigDecimal inssTaxAmt = Env.ZERO;
	protected BigDecimal ipiTaxAmt = Env.ZERO;
	protected BigDecimal irTaxAmt = Env.ZERO;
	protected BigDecimal issTaxAmt = Env.ZERO;
	protected BigDecimal pisTaxAmt = Env.ZERO;

	// ========================================================================
	// CONSTRUCTOR
	// ========================================================================

	/**
	 * Constructor - Initializes base fields
	 *
	 * @param nf Nota Fiscal to load tax data from
	 */
	protected AbstractTaxWrapper(MLBRNotaFiscal nf)
	{
		this.nf = nf;
		this.validationErrors = new ArrayList<>();
	}

	// ========================================================================
	// ABSTRACT METHODS (implemented by subclasses)
	// ========================================================================

	/**
	 * Get the list of tax types to load for this document type
	 * @return array of tax type names
	 */
	protected abstract String[] getTaxTypes();

	/**
	 * Process a loaded tax for a specific line
	 * Subclasses implement this to store/validate the tax as needed
	 *
	 * @param nfl the line being processed
	 * @param taxType the type of tax (e.g., "CBS", "ISS")
	 * @param tax the Tax object containing tax data
	 */
	protected abstract void processTax(MLBRNotaFiscalLine nfl, String taxType, Tax tax);

	/**
	 * Post-process a line after all its taxes have been loaded
	 * This is called after all taxes for a line are processed, allowing
	 * subclasses to add missing taxes with defaults (e.g., CBS/IBS for 2026)
	 *
	 * @param nfl the line that was processed
	 */
	protected abstract void postProcessLine(MLBRNotaFiscalLine nfl);

	/**
	 * Perform any additional validation after lines are loaded
	 * Called at the end of loadLines()
	 */
	protected abstract void validateSpecificFields();

	// ========================================================================
	// PROTECTED LOADING METHODS
	// ========================================================================

	/**
	 * Load tax data from all NF lines
	 * This method iterates through all lines and loads taxes of the types
	 * specified by getTaxTypes(), calling processTax() for each loaded tax,
	 * then postProcessLine() to handle missing taxes.
	 */
	protected void loadLines()
	{
		MLBRNotaFiscalLine[] nfLines = nf.getLines();

		for (MLBRNotaFiscalLine nfl : nfLines)
		{
			// Load each tax type for this line
			for (String taxType : getTaxTypes())
			{
				X_LBR_NFLineTax tax = nfl.getTax(taxType);
				if (tax != null && tax.get_ID() > 0)
				{
					String taxStatus = tax.getLBR_TaxStatus_ID() > 0
						? tax.getLBR_TaxStatus().getName() : null;
					String taxClass = tax.getLBR_TaxClass_ID() > 0
						? tax.getLBR_TaxClass().getValue() : null;
					BigDecimal taxRate = toBD(nfl.getTaxRate(taxType));
					BigDecimal taxAmount = toBD(nfl.getTaxAmt(taxType));
					BigDecimal taxBaseAmt = toBD(tax.getlbr_TaxBaseAmt());

					Tax taxObj = new Tax(taxType, taxStatus, taxClass, taxRate, taxAmount, taxBaseAmt);
					processTax(nfl, taxType, taxObj);
				}
			}

			// Allow subclasses to add missing taxes (e.g., CBS/IBS defaults for 2026)
			postProcessLine(nfl);
		}

		// Allow subclasses to perform specific validations
		validateSpecificFields();
	}

	// ========================================================================
	// PROTECTED LOADING METHODS
	// ========================================================================

	/**
	 * Load NF-level aggregated tax amounts
	 */
	protected void loadNFTotals()
	{
		cbsibsTaxBaseAmt = toBD(nf.getTaxBaseAmt("CBS")).abs();
		//
		pisTaxAmt 		= toBD(nf.getTaxAmt("PIS")).abs();
		cofinsTaxAmt 	= toBD(nf.getTaxAmt("COFINS")).abs();
		inssTaxAmt 		= toBD(nf.getTaxAmt("INSS")).abs();
		ipiTaxAmt 		= toBD(nf.getTaxAmt("IPI")).abs();
		irTaxAmt 		= toBD(nf.getTaxAmt("IR")).abs();
		csllTaxAmt 		= toBD(nf.getTaxAmt("CSLL")).abs();
		cbsTaxAmt 		= toBD(nf.getTaxAmt("CBS")).abs();
		ibsUFTaxAmt 	= toBD(nf.getTaxAmt("IBSUF")).abs();
		ibsMunTaxAmt 	= toBD(nf.getTaxAmt("IBSMun")).abs();
		issTaxAmt 		= toBD(nf.getTaxAmt("ISSRT").add(nf.getTaxAmt("ISS")));
	}

	// ========================================================================
	// HELPER METHODS
	// ========================================================================

	/**
	 * Convert BigDecimal to non-null, scaled value
	 */
	protected static BigDecimal toBD(BigDecimal value)
	{
		if (value == null)
			return Env.ZERO;
		return value.setScale(2, RoundingMode.HALF_UP).stripTrailingZeros();
	}

	/**
	 * Check if two string values are the same (null-safe)
	 */
	protected static boolean isSameValue(String val1, String val2)
	{
		if (val1 == null && val2 == null)
			return true;
		if (val1 == null || val2 == null)
			return false;
		return val1.equals(val2);
	}

	/**
	 * Check if two BigDecimal values are the same (null-safe)
	 */
	protected static boolean isSameBigDecimal(BigDecimal val1, BigDecimal val2)
	{
		if (val1 == null && val2 == null)
			return true;
		if (val1 == null || val2 == null)
			return false;
		return val1.compareTo(val2) == 0;
	}

	/**
	 * Check if CBS/IBS defaults should be applied
	 * Returns true only if:
	 * 1. NF date is in 2026 (tax reform year) AND
	 * 2. System config LBR_APPLY_DEFAULT_CBS_IBS is enabled
	 *
	 * @return true if defaults should be applied
	 */
	protected boolean shouldApplyDefaults()
	{
		// Check system configuration
		boolean configEnabled = MSysConfig.getBooleanValue("LBR_APPLY_DEFAULT_CBS_IBS", true,
			nf.getAD_Client_ID(), nf.getAD_Org_ID());

		if (!configEnabled || !nf.isSOTrx())
			return false;

		// Check if document date is in 2026
		Calendar cal = Calendar.getInstance();
		if (nf.getDateDoc() != null)
			cal.setTime(nf.getDateDoc());
		else if (nf.getDateAcct() != null)
			cal.setTime(nf.getDateAcct());
		else
			return false; // No date available

		return cal.get(Calendar.YEAR) == TAX_REFORM_YEAR;
	}

	/**
	 * Apply 2026 tax reform defaults to a Tax object with tax base adjustment
	 * When applying CBS/IBS defaults automatically, the tax base is adjusted
	 * to exclude PIS, COFINS and ICMS amounts.
	 *
	 * @param tax the Tax object to apply defaults to
	 * @param taxBaseAmt the original tax base amount
	 */
	protected void applyDefaults(Tax tax, BigDecimal taxBaseAmt)
	{
		// Apply CBS defaults
		if (tax.taxName.equals("CBS"))
		{
			if (tax.taxClass == null || tax.taxClass.trim().isEmpty())
				tax.taxClass = DEFAULT_CBS_TAX_CLASS;

			if (tax.taxStatus == null || tax.taxStatus.trim().isEmpty())
				tax.taxStatus = DEFAULT_CBS_CST;

			if (tax.taxRate == null || tax.taxRate.compareTo(Env.ZERO) == 0)
				tax.taxRate = DEFAULT_CBS_RATE;

			// Calculate tax amount if not set
			if ((tax.taxAmount == null || tax.taxAmount.compareTo(Env.ZERO) == 0) && taxBaseAmt != null) {
				tax.taxBaseAmt = taxBaseAmt;
				tax.taxAmount = taxBaseAmt.multiply(tax.taxRate).divide(new BigDecimal(100), 2, RoundingMode.HALF_UP);
			}
		}

		// Apply IBSUF defaults
		if (tax.taxName.equals("IBSUF"))
		{
			if (tax.taxRate == null || tax.taxRate.compareTo(Env.ZERO) == 0)
				tax.taxRate = DEFAULT_IBSUF_RATE;

			// Calculate tax amount if not set
			if ((tax.taxAmount == null || tax.taxAmount.compareTo(Env.ZERO) == 0) && taxBaseAmt != null)
				tax.taxAmount = taxBaseAmt.multiply(tax.taxRate).divide(new BigDecimal(100), 2, RoundingMode.HALF_UP);
		}

		// Apply IBSMun defaults
		if (tax.taxName.equals("IBSMun"))
		{
			// IBSMun uses same rate as IBSUF by default
			if (tax.taxRate == null || tax.taxRate.compareTo(Env.ZERO) == 0)
				tax.taxRate = DEFAULT_IBSMUN_RATE;

			// Calculate tax amount if not set
			if ((tax.taxAmount == null || tax.taxAmount.compareTo(Env.ZERO) == 0) && taxBaseAmt != null)
				tax.taxAmount = taxBaseAmt.multiply(tax.taxRate).divide(new BigDecimal(100), 2, RoundingMode.HALF_UP);
		}
	}

	/**
	 * Calculate adjusted tax base for CBS/IBS by removing PIS, COFINS and ICMS
	 * This is required when CBS/IBS defaults are applied automatically per 2026 tax reform rules
	 *
	 * @param nfl the NF line to get tax amounts from
	 * @param originalTaxBase the original tax base amount
	 * @return adjusted tax base with PIS, COFINS and ICMS deducted
	 */
	protected BigDecimal calculateCBSIBSTaxBaseAmt(MLBRNotaFiscalLine nfl)
	{
		BigDecimal lineTotalAmt = nfl.getLineTotalAmt();

		BigDecimal pisTax = toBD(nfl.getTaxAmt("PIS"));
		BigDecimal cofinsTax = toBD(nfl.getTaxAmt("COFINS"));
		BigDecimal icmsTax = toBD(nfl.getTaxAmt("ICMS"));

		BigDecimal adjustedBase = lineTotalAmt
			.subtract(pisTax)
			.subtract(cofinsTax)
			.subtract(icmsTax);

		// Ensure non-negative
		if (adjustedBase.compareTo(Env.ZERO) < 0)
			adjustedBase = Env.ZERO;

		return adjustedBase;
	}

	// ========================================================================
	// PUBLIC VALIDATION METHODS
	// ========================================================================

	/**
	 * Check if all validations passed
	 * @return true if no validation errors
	 */
	public boolean isValid()
	{
		return validationErrors.isEmpty();
	}

	/**
	 * Get list of validation errors
	 * @return unmodifiable list of error messages
	 */
	public List<String> getValidationErrors()
	{
		return new ArrayList<>(validationErrors);
	}

	/**
	 * Get validation errors as a single formatted string
	 * @return formatted error message, or empty string if valid
	 */
	public String getValidationErrorMessage()
	{
		if (validationErrors.isEmpty())
			return "";

		StringBuilder sb = new StringBuilder("Tax validation errors:\n");
		for (String error : validationErrors)
		{
			sb.append("  - ").append(error).append("\n");
		}
		return sb.toString();
	}

	// ========================================================================
	// PUBLIC GETTER METHODS - NF-Level Taxes
	// ========================================================================

	public BigDecimal getPISAmt() {
		return pisTaxAmt;
	}

	public BigDecimal getCOFINSAmt() {
		return cofinsTaxAmt;
	}

	public BigDecimal getINSSAmt() {
		return inssTaxAmt;
	}

	public BigDecimal getIPIAmt() {
		return ipiTaxAmt;
	}

	public BigDecimal getIRAmt() {
		return irTaxAmt;
	}

	public BigDecimal getCSLLAmt() {
		return csllTaxAmt;
	}

	public BigDecimal getCBSAmt() {
		return cbsTaxAmt;
	}

	public BigDecimal getIBSUFAmt() {
		return ibsUFTaxAmt;
	}

	public BigDecimal getIBSMunAmt() {
		return ibsMunTaxAmt;
	}

	public BigDecimal getIBSAmt() {
		return ibsUFTaxAmt.add(ibsMunTaxAmt);
	}

	public BigDecimal getISSAmt() {
		return issTaxAmt;
	}

	public BigDecimal getCBSIBSTaxBaseAmt() {
		return cbsibsTaxBaseAmt;
	}

	/**
	 * Check if this NF has CBS/IBS taxes
	 *
	 * @return true if any CBS/IBSUF/IBSMun taxes are present
	 */
	public boolean hasCBSIBS() {
		return hasCBSIBS;
	}

	// ========================================================================
	// INNER CLASS - Tax
	// ========================================================================

	/**
	 * Tax - Represents tax metadata and amounts
	 */
	public class Tax
	{
		public String taxName;
		public String taxStatus;
		public String taxClass;
		public BigDecimal taxRate;
		public BigDecimal taxAmount;
		public BigDecimal taxBaseAmt;
		public boolean isDefault = false;

		public Tax(String taxName, String taxStatus, String taxClass, BigDecimal taxRate, BigDecimal taxAmount, BigDecimal taxBaseAmt) {
			this(taxName, taxStatus, taxClass, taxRate, taxAmount, taxBaseAmt, false);
		}
		
		public Tax(String taxName, String taxStatus, String taxClass, BigDecimal taxRate, BigDecimal taxAmount, BigDecimal taxBaseAmt, boolean isDefault) {
			this.taxName = taxName;
			this.taxStatus = taxStatus;
			this.taxClass = taxClass;
			this.taxRate = taxRate;
			this.taxAmount = taxAmount;
			this.taxBaseAmt = taxBaseAmt;
			this.isDefault = isDefault;
		}

		@Override
		public boolean equals(Object obj) {
			if (this == obj)
				return true;
			if (obj == null || getClass() != obj.getClass())
				return false;

			Tax other = (Tax) obj;

			if (!isSameValue(taxName, other.taxName))
				return false;
			if (!isSameValue(taxStatus, other.taxStatus))
				return false;
			if (!isSameValue(taxClass, other.taxClass))
				return false;
			if (!isSameBigDecimal(taxRate, other.taxRate))
				return false;

			return true;
		}

		@Override
		public int hashCode() {
			int result = 17;
			result = 31 * result + (taxName != null ? taxName.hashCode() : 0);
			result = 31 * result + (taxStatus != null ? taxStatus.hashCode() : 0);
			result = 31 * result + (taxClass != null ? taxClass.hashCode() : 0);
			result = 31 * result + (taxRate != null ? taxRate.hashCode() : 0);
			return result;
		}
	}
}
