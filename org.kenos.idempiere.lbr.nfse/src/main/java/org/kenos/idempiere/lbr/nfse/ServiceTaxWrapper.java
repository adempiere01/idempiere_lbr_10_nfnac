package org.kenos.idempiere.lbr.nfse;

import java.math.BigDecimal;
import java.math.RoundingMode;
import java.util.Arrays;
import java.util.HashMap;
import java.util.HashSet;
import java.util.Map;
import java.util.Set;
import java.util.function.Predicate;
import java.util.logging.Level;

import org.adempierelbr.model.MLBRNotaFiscal;
import org.adempierelbr.model.MLBRNotaFiscalLine;
import org.adempierelbr.util.BPartnerUtil;
import org.compiere.model.MLocation;
import org.compiere.model.X_C_City;
import org.compiere.util.CLogger;
import org.compiere.util.Env;
import org.kenos.idempiere.lbr.nfe.AbstractTaxWrapper;

/**
 * ServiceTaxWrapper - Centralizes tax data loading and validation for NFSe
 *
 * This class loads all tax-related data from a Nota Fiscal and its service lines,
 * validates consistency across lines, and provides a clean interface for tax access.
 *
 * @author Ricardo Santana <rsantana@kenos.com.br>
 */
public class ServiceTaxWrapper extends AbstractTaxWrapper
{
	/** Logger */
	private static CLogger log = CLogger.getCLogger(ServiceTaxWrapper.class);

	// Service-specific fields (from service lines, validated for consistency)
	private BigDecimal issRate;           // ISS or ISSRT rate (as percentage, not decimal)
	private String serviceCode;           // Service classification code
	private String nbsCode;               // NBS code
	private String issIndicator;          // ISS Tax Status (CST)
	private boolean isRetainedISS;        // Whether ISS is retained
	private boolean isRetainedPCC;        // Whether PIS/COFINS/CSLL is retained
	private boolean isRetainedIR;         // Whether IR/IRRF is retained
	private String serviceOp;             // Service operation code
	private String cityCode;              // City code for service location
	private boolean internalService;  // Flag indicating if service location matches org location

	// CBS/IBS metadata (service-specific, validated for consistency)
	private String cbsTaxClass;
	private String cbsCST;
	private BigDecimal cbsRate;
	private BigDecimal ibsUFRate;

	// Temporary fields used during loadLines() processing
	private Set<String> serviceCodes;
	private Set<String> nbsCodes;
	private Set<String> serviceOps;
	private Set<String> cityCodes;
	private Map<String, Tax> taxesByName;

	// ========================================================================
	// CONSTRUCTOR
	// ========================================================================

	/**
	 * Constructor - Loads and validates all tax data
	 *
	 * @param nf Nota Fiscal to load tax data from
	 */
	public ServiceTaxWrapper(MLBRNotaFiscal nf)
	{
		super(nf);

		// Initialize data structures
		initializeDataStructures();

		// Load data
		loadNFTotals();
		loadLines();
		loadDefaults2026();
	}	//	ServiceTaxWrapper

	/**
	 * Initialize service-specific data structures
	 */
	private void initializeDataStructures()
	{
		serviceCodes = new HashSet<>();
		nbsCodes = new HashSet<>();
		serviceOps = new HashSet<>();
		cityCodes = new HashSet<>();
		taxesByName = new HashMap<>();
	}

	// ========================================================================
	// ABSTRACT METHOD IMPLEMENTATIONS
	// ========================================================================

	@Override
	protected String[] getTaxTypes()
	{
		// Service tax types (excluding PISSERV, COFINSSERV, ICMSSERV as requested)
		return new String[] {"PIS", "COFINS", "ICMS", "CSLL", "IR", "INSS",
			"ISS", "ISSRT", "CBS", "IBSUF", "IBSMun"};
	}

	@Override
	protected void processTax(MLBRNotaFiscalLine nfl, String taxType, Tax tax)
	{
		// Collect service-specific fields
		if (nfl.getlbr_ServiceCode() != null)
			serviceCodes.add(nfl.getlbr_ServiceCode().trim());

		if (nfl.getLBR_NBSValue() != null)
			nbsCodes.add(nfl.getLBR_NBSValue().trim());

		if (nfl.getLBR_NFSeOpValue() != null)
			serviceOps.add(nfl.getLBR_NFSeOpValue().trim());

		// Validate and accumulate tax
		Tax existingTax = taxesByName.get(taxType);
		if (existingTax == null)
		{
			// First occurrence - add new tax
			taxesByName.put(taxType, tax);
		}
		else
		{
			// Tax already exists - validate consistency and accumulate amount
			if (!isSameValue(existingTax.taxStatus, tax.taxStatus))
			{
				validationErrors.add(String.format(
					"Imposto '%s' possui situação tributária inconsistente entre linhas: '%s' vs '%s'",
					taxType, existingTax.taxStatus, tax.taxStatus));
			}
			if (!isSameValue(existingTax.taxClass, tax.taxClass))
			{
				validationErrors.add(String.format(
					"Imposto '%s' possui classe tributária inconsistente entre linhas: '%s' vs '%s'",
					taxType, existingTax.taxClass, tax.taxClass));
			}
			if (existingTax.taxRate != null && tax.taxRate != null
					&& existingTax.taxRate.compareTo(tax.taxRate) != 0)
			{
				validationErrors.add(String.format(
					"Imposto '%s' possui alíquota inconsistente entre linhas: %s vs %s",
					taxType, existingTax.taxRate, tax.taxRate));
			}
			// Accumulate tax amount
			existingTax.taxAmount = existingTax.taxAmount.add(tax.taxAmount);
		}
	}

	@Override
	protected void postProcessLine(MLBRNotaFiscalLine nfl)
	{
		//	Collect service code
		if (nfl.getlbr_ServiceCode() != null)
			serviceCodes.add(nfl.getlbr_ServiceCode().trim());

		//	NBS
		if (nfl.getLBR_NBSValue() != null)
			nbsCodes.add(nfl.getLBR_NBSValue().trim());

		//	Service operation
		if (nfl.getLBR_NFSeOpValue() != null)
			serviceOps.add(nfl.getLBR_NFSeOpValue().trim());

		//	City code (service location)
		if (nfl.getlbr_CityCode() > 0)
			cityCodes.add(String.valueOf(nfl.getlbr_CityCode()));
	}

	@Override
	protected void validateSpecificFields()
	{
		// Validate all lines are service lines
		if (Arrays.stream(nf.getLines()).anyMatch(Predicate.not(MLBRNotaFiscalLine::islbr_IsService)))
			validationErrors.add("NFS-e contém linhas que não são de serviço");

		// Validate service code
		if (serviceCodes.size() > 1)
			validationErrors.add("NFS-e contém mais de um código de serviço: " + String.join(", ", serviceCodes));
		if (serviceCodes.size() == 0)
			validationErrors.add("NFS-e não possui código de serviço");

		// Validate NBS
		if (nbsCodes.size() > 1)
			validationErrors.add("NFS-e contém mais de um código NBS: " + String.join(", ", nbsCodes));
		if (nbsCodes.size() == 0)
			validationErrors.add("NFS-e não possui código NBS");

		// Validate service operation
		if (serviceOps.size() > 1)
			validationErrors.add("NFS-e contém mais de uma operação de serviço: " + String.join(", ", serviceOps));
		if (serviceOps.size() == 0)
			validationErrors.add("NFS-e não possui operação de serviço");

		// Validate city code (service location)
		if (cityCodes.size() > 1)
			validationErrors.add("NFS-e contém mais de um código de cidade para local de prestação: " + String.join(", ", cityCodes));

		// Extract single values
		serviceCode = serviceCodes.size() > 0 ? serviceCodes.iterator().next() : null;
		nbsCode = nbsCodes.size() > 0 ? nbsCodes.iterator().next() : null;
		serviceOp = serviceOps.size() > 0 ? serviceOps.iterator().next() : null;
		cityCode = cityCodes.size() > 0 ? cityCodes.iterator().next() : null;

		// Validate service code is not null/empty
		if (serviceCode == null || serviceCode.trim().isEmpty())
		{
			validationErrors.add("Código de serviço está vazio ou nulo");
			log.log(Level.SEVERE, "Código de serviço não informado para Nota Fiscal");
		}

		// Determine if service location is same as organization location
		internalService = checkInternalService();

		// Set isRetainedISS flag based on ISSRT presence
		isRetainedISS = taxesByName.containsKey("ISSRT");

		// Track retained social contributions separately from IR/IRRF.
		isRetainedPCC = taxesByName.containsKey("PIS")
				|| taxesByName.containsKey("COFINS")
				|| taxesByName.containsKey("CSLL");
		isRetainedIR = taxesByName.containsKey("IR")
				|| taxesByName.containsKey("IRRF");

		// Extract ISS rate and status from the appropriate tax (ISSRT or ISS)
		String issKey = isRetainedISS ? "ISSRT" : "ISS";
		if (taxesByName.containsKey(issKey))
		{
			Tax issTax = taxesByName.get(issKey);
			issRate = issTax.taxRate;
			issIndicator = issTax.taxStatus;
		}

		// Extract CBS data if present
		if (taxesByName.containsKey("CBS"))
		{
			Tax cbsTax = taxesByName.get("CBS");
			cbsTaxClass = cbsTax.taxClass;
			cbsCST = cbsTax.taxStatus;
			cbsRate = cbsTax.taxRate;
		}

		// Extract IBSUF rate if present
		if (taxesByName.containsKey("IBSUF"))
		{
			Tax ibsUFTax = taxesByName.get("IBSUF");
			ibsUFRate = ibsUFTax.taxRate;
		}

		// Set CBS/IBS presence flag
		hasCBSIBS = taxesByName.containsKey("CBS")
			|| taxesByName.containsKey("IBSUF")
			|| taxesByName.containsKey("IBSMun");
	}

	/**
	 * Check if service location city code matches organization city code
	 *
	 * @return true if service location matches org location, false otherwise
	 */
	private boolean checkInternalService()
	{
		// If no service city code is set, can't determine
		if (cityCode == null || cityCode.trim().isEmpty())
			return true;
		
		X_C_City orgCity = BPartnerUtil.getX_C_City(nf.getCtx(), (MLocation) nf.getOrg_Location(), null);
		String orgCityCode = "";

		if (orgCity != null)
			orgCityCode = orgCity.get_ValueAsString("lbr_CityCode");
		
		return orgCityCode == null || cityCode.equals(orgCityCode);
	}	//	checkInternalService

	/**
	 * Load default values for CBS and IBSUF taxes
	 * Applies only if config enabled and year is 2026
	 * Sets default values when they are null, blank, or zero
	 */
	private void loadDefaults2026()
	{
		// Check if defaults should be applied (config + year check)
		if (!shouldApplyDefaults())
			return;

		// Apply CBS defaults
		if (cbsTaxClass == null || cbsTaxClass.trim().isEmpty())
			cbsTaxClass = DEFAULT_CBS_TAX_CLASS;

		if (cbsCST == null || cbsCST.trim().isEmpty())
			cbsCST = DEFAULT_CBS_CST;

		if (cbsRate == null || cbsRate.compareTo(Env.ZERO) == 0)
			cbsRate = DEFAULT_CBS_RATE;

		// Apply IBSUF defaults
		if (ibsUFRate == null || ibsUFRate.compareTo(Env.ZERO) == 0)
			ibsUFRate = DEFAULT_IBSUF_RATE;

		//	Can't calculate tax totals without service total amount
		BigDecimal serviceTotalAmt = nf.getlbr_ServiceTotalAmt();
		if (serviceTotalAmt == null)
			return;

		// Adjust tax base for CBS/IBS by removing PIS, COFINS and ICMS
		BigDecimal adjustedTaxBase = serviceTotalAmt
			.subtract(pisTaxAmt != null ? pisTaxAmt : Env.ZERO)
			.subtract(cofinsTaxAmt != null ? cofinsTaxAmt : Env.ZERO)
			.subtract(toBD(nf.getTaxAmt("ICMS")));

		// Ensure non-negative
		if (adjustedTaxBase.compareTo(Env.ZERO) < 0)
			adjustedTaxBase = Env.ZERO;

		if (cbsTaxAmt == null || cbsTaxAmt.compareTo(Env.ZERO) == 0)
			cbsTaxAmt = adjustedTaxBase.multiply(cbsRate).divide(new BigDecimal(100), 2, RoundingMode.HALF_UP);

		if (ibsUFTaxAmt == null || ibsUFTaxAmt.compareTo(Env.ZERO) == 0)
			ibsUFTaxAmt = adjustedTaxBase.multiply(ibsUFRate).divide(new BigDecimal(100), 2, RoundingMode.HALF_UP);
	}

	// ========================================================================
	// PUBLIC GETTER METHODS - Service-Specific
	// ========================================================================

	public BigDecimal getISSRate() {
		return issRate != null ? issRate : super.toBD(null);
	}

	public String getServiceCode() {
		return serviceCode != null ? serviceCode : "";
	}

	public String getNBSCode() {
		return nbsCode != null ? nbsCode : "";
	}

	public boolean isRetainedISS() {
		return isRetainedISS;
	}

	public boolean isRetainedPCC() {
		return isRetainedPCC;
	}

	public boolean isRetainedIR() {
		return isRetainedIR;
	}

	public String getISSIndicator() {
		return issIndicator != null ? issIndicator : "";
	}

	public String getServiceOp() {
		return serviceOp != null ? serviceOp : "";
	}

	public String getCBSTaxClass() {
		return cbsTaxClass != null ? cbsTaxClass : "";
	}

	public String getCBSCST() {
		return cbsCST != null ? cbsCST : "";
	}

	public BigDecimal getCBSRate() {
		return cbsRate != null ? cbsRate : Env.ZERO;
	}

	public BigDecimal getIBSUFRate() {
		return ibsUFRate != null ? ibsUFRate : Env.ZERO;
	}

	public String getCityCode() {
		return cityCode != null ? cityCode : "";
	}

	public boolean isInternalService() {
		return internalService;
	}
}
