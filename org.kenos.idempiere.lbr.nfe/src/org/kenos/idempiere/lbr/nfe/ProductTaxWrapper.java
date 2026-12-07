package org.kenos.idempiere.lbr.nfe;

import java.math.BigDecimal;
import java.util.ArrayList;
import java.util.HashMap;
import java.util.List;
import java.util.Map;

import org.adempierelbr.model.MLBRNotaFiscal;
import org.adempierelbr.model.MLBRNotaFiscalLine;
import org.compiere.util.Env;

/**
 * ProductTaxWrapper - Centralizes tax data loading for NFe product taxes
 *
 * This class loads all tax-related data from a Nota Fiscal and its product lines,
 * providing both per-line and NF-level aggregated tax access.
 * Unlike ServiceTaxWrapper, this class does NOT validate consistency across lines
 * since product lines can have different tax configurations.
 *
 * Note: Defaults for CBS/IBS are NOT applied at the NF level for products,
 * as each product line can have different tax configurations.
 *
 * @author Ricardo Santana <rsantana@kenos.com.br>
 */
public class ProductTaxWrapper extends AbstractTaxWrapper
{
	// Per-line tax storage
	private Map<Integer, LineTaxes> taxesByLine;

	// List of all line IDs (for iteration)
	private List<Integer> lineIds;

	// ========================================================================
	// CONSTRUCTOR
	// ========================================================================

	/**
	 * Constructor - Loads all tax data from product lines
	 *
	 * @param nf Nota Fiscal to load tax data from
	 */
	public ProductTaxWrapper(MLBRNotaFiscal nf)
	{
		super(nf);

		// Initialize data structures
		initializeDataStructures();

		// Load data
		loadNFTotals(); // Product lines don't have retained ISS
		loadLines();
		// Note: No defaults applied - each product line may have different tax configuration
	}	//	ProductTaxWrapper

	// ========================================================================
	// ABSTRACT METHOD IMPLEMENTATIONS
	// ========================================================================

	@Override
	protected String[] getTaxTypes()
	{
		// Product tax types (excluding service-specific: PISSERV, COFINSSERV, ICMSSERV)
		return new String[] {"PIS", "COFINS", "ICMS", "ICMSST", "IPI",
			"ISS", "ISSRT", "CBS", "IBSUF", "IBSMun",
			"FCP", "FCPST", "II", "IS"};
	}

	@Override
	protected void processTax(MLBRNotaFiscalLine nfl, String taxType, Tax tax)
	{
		int lineId = nfl.getLBR_NotaFiscalLine_ID();

		// Initialize line tax storage if needed
		if (!taxesByLine.containsKey(lineId))
		{
			lineIds.add(lineId);
			taxesByLine.put(lineId, new LineTaxes(lineId));
		}

		// Store tax for this line
		LineTaxes lineTaxes = taxesByLine.get(lineId);
		lineTaxes.addTax(taxType, tax);

		// Set CBS/IBS flag if present
		if (taxType.equals("CBS") || taxType.equals("IBSUF") || taxType.equals("IBSMun"))
		{
			hasCBSIBS = true;
		}
	}

	@Override
	protected void postProcessLine(MLBRNotaFiscalLine nfl)
	{
		// Add missing CBS/IBS taxes with defaults (if config enabled and year is 2026)
		if (!shouldApplyDefaults())
			return;

		int lineId = nfl.getLBR_NotaFiscalLine_ID();
		LineTaxes lineTaxes = taxesByLine.get(lineId);
		if (lineTaxes == null)
			return;

		// Get line total as tax base for calculations
		BigDecimal lineTotal = calculateCBSIBSTaxBaseAmt(nfl);

		boolean autoIncluded = false;
		
		// Check and add missing CBS tax
		if (!lineTaxes.hasTax("CBS"))
		{
			Tax cbsTax = new Tax("CBS", null, null, null, Env.ZERO, lineTotal, true);
			applyDefaults(cbsTax, lineTotal);
			lineTaxes.addTax("CBS", cbsTax);
			//	Include default tax
			cbsTaxAmt = cbsTaxAmt.add(cbsTax.taxAmount);
			hasCBSIBS = true;
			autoIncluded = true;
		}

		// Check and add missing IBSUF tax
		if (!lineTaxes.hasTax("IBSUF"))
		{
			Tax ibsUFTax = new Tax("IBSUF", null, null, null, Env.ZERO, lineTotal, true);
			applyDefaults(ibsUFTax, lineTotal);
			lineTaxes.addTax("IBSUF", ibsUFTax);
			//	Include default tax
			ibsUFTaxAmt = ibsUFTaxAmt.add(ibsUFTax.taxAmount);
			hasCBSIBS = true;
		}

		// Check and add missing IBSMun tax
		if (!lineTaxes.hasTax("IBSMun"))
		{
			Tax ibsMunTax = new Tax("IBSMun", null, null, null, Env.ZERO, lineTotal, true);
			applyDefaults(ibsMunTax, lineTotal);
			lineTaxes.addTax("IBSMun", ibsMunTax);
			//	Include default tax
			ibsMunTaxAmt = ibsMunTaxAmt.add(ibsMunTax.taxAmount);
			hasCBSIBS = true;
		}
		
		//	Also include the tax base
		if (autoIncluded)
			cbsibsTaxBaseAmt = cbsibsTaxBaseAmt.add(lineTotal);
	}

	@Override
	protected void validateSpecificFields()
	{
		// No specific validation for products - each line can have different tax configuration
	}

	// ========================================================================
	// CONSTRUCTOR INITIALIZATION
	// ========================================================================

	/**
	 * Initialize product-specific data structures
	 * Called before loadLines() in constructor
	 */
	private void initializeDataStructures()
	{
		taxesByLine = new HashMap<>();
		lineIds = new ArrayList<>();
	}

	// ========================================================================
	// PUBLIC ACCESS METHODS - Per-Line Taxes
	// ========================================================================

	/**
	 * Get all taxes for a specific line
	 *
	 * @param lineId Line ID
	 * @return LineTaxes object with all taxes for the line, or null if not found
	 */
	public LineTaxes getTaxesForLine(int lineId)
	{
		return taxesByLine.get(lineId);
	}

	/**
	 * Check if a line has taxes loaded
	 *
	 * @param lineId Line ID
	 * @return true if line has taxes
	 */
	public boolean hasLineTaxes(int lineId)
	{
		return taxesByLine.containsKey(lineId);
	}

	// ========================================================================
	// CONVENIENCE METHODS - Specific Tax Access
	// ========================================================================

	public Tax getCBSTaxForLine(int lineId)
	{
		LineTaxes lineTaxes = taxesByLine.get(lineId);
		Tax tax = lineTaxes != null ? lineTaxes.getTax("CBS") : null;
		return tax != null ? tax : new Tax("CBS", null, null, Env.ZERO, Env.ZERO, Env.ZERO);
	}

	public Tax getIBSUFTaxForLine(int lineId)
	{
		LineTaxes lineTaxes = taxesByLine.get(lineId);
		Tax tax = lineTaxes != null ? lineTaxes.getTax("IBSUF") : null;
		return tax != null ? tax : new Tax("IBSUF", null, null, Env.ZERO, Env.ZERO, Env.ZERO);
	}

	public Tax getIBSMunTaxForLine(int lineId)
	{
		LineTaxes lineTaxes = taxesByLine.get(lineId);
		Tax tax = lineTaxes != null ? lineTaxes.getTax("IBSMun") : null;
		return tax != null ? tax : new Tax("IBSMun", null, null, Env.ZERO, Env.ZERO, Env.ZERO);
	}

	public Tax getPISTaxForLine(int lineId)
	{
		LineTaxes lineTaxes = taxesByLine.get(lineId);
		return lineTaxes != null ? lineTaxes.getTax("PIS") : null;
	}

	public Tax getCOFINSTaxForLine(int lineId)
	{
		LineTaxes lineTaxes = taxesByLine.get(lineId);
		return lineTaxes != null ? lineTaxes.getTax("COFINS") : null;
	}

	public Tax getICMSTaxForLine(int lineId)
	{
		LineTaxes lineTaxes = taxesByLine.get(lineId);
		return lineTaxes != null ? lineTaxes.getTax("ICMS") : null;
	}

	public Tax getIPITaxForLine(int lineId)
	{
		LineTaxes lineTaxes = taxesByLine.get(lineId);
		return lineTaxes != null ? lineTaxes.getTax("IPI") : null;
	}

	public Tax getISSTaxForLine(int lineId)
	{
		LineTaxes lineTaxes = taxesByLine.get(lineId);
		return lineTaxes != null ? lineTaxes.getTax("ISS") : null;
	}

	/**
	 * Determines if gIBSCBS group should be included based on CST code
	 *
	 * @param cst Tax Status Code (CST)
	 * @return true if gIBSCBS should be included (ind_gIBSCBS = 1), false otherwise
	 */
	public boolean shouldIncludeGIBSCBS(String cst)
	{
		if (cst == null)
			return false;

		// CST codes where ind_gIBSCBS = 1
		return "000".equals(cst) || "200".equals(cst) || "220".equals(cst) ||
		       "222".equals(cst) || "510".equals(cst) || "515".equals(cst) ||
		       "550".equals(cst) || "830".equals(cst);
	}	//	shouldIncludeGIBSCBS

	// ========================================================================
	// PUBLIC GETTER METHODS - Product-Specific
	// ========================================================================

	/**
	 * Get list of all line IDs in this NF
	 *
	 * @return list of line IDs
	 */
	public List<Integer> getLineIds()
	{
		return new ArrayList<>(lineIds);
	}

	// ========================================================================
	// INNER CLASS - LineTaxes
	// ========================================================================

	/**
	 * LineTaxes - Holds all taxes for a single line
	 */
	public class LineTaxes
	{
		private final int lineId;
		private final Map<String, Tax> taxesByName;

		public LineTaxes(int lineId)
		{
			this.lineId = lineId;
			this.taxesByName = new HashMap<>();
		}

		public void addTax(String taxName, Tax tax)
		{
			taxesByName.put(taxName, tax);
		}

		public Tax getTax(String taxName)
		{
			return taxesByName.get(taxName);
		}

		public boolean hasTax(String taxName)
		{
			return taxesByName.containsKey(taxName);
		}

		public BigDecimal getTaxAmount(String taxName)
		{
			Tax tax = taxesByName.get(taxName);
			return tax != null ? tax.taxAmount : toBD(null);
		}

		public BigDecimal getTaxRate(String taxName)
		{
			Tax tax = taxesByName.get(taxName);
			return tax != null ? tax.taxRate : toBD(null);
		}

		public String getTaxStatus(String taxName)
		{
			Tax tax = taxesByName.get(taxName);
			return tax != null ? tax.taxStatus : "";
		}

		public String getTaxClass(String taxName)
		{
			Tax tax = taxesByName.get(taxName);
			return tax != null ? tax.taxClass : "";
		}

		public int getLineId()
		{
			return lineId;
		}
	}
}
