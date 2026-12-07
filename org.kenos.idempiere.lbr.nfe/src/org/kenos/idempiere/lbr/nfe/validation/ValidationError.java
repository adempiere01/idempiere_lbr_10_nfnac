package org.kenos.idempiere.lbr.nfe.validation;

/**
 * Represents a validation error found during NF-e validation.
 * Contains the rule code, error message, and occurrence information.
 * 
 * @author Ricardo Santana
 */
public class ValidationError {
	
	/** The validation rule code (e.g., "Y09-40") */
	private final String ruleCode;
	
	/** The error message describing the validation failure */
	private final String message;
	
	/** The error rejection code number */
	private final String rejectionCode;
	
	/** The version number from manual de orientações or nota técnica (e.g., "NT2025.005") */
	private final String versionNumber;
	
	/**
	 * Constructs a new validation error with just a message.
	 * 
	 * @param message The error message
	 */
	public ValidationError(String message) {
		this(null, message, null, null);
	}
	
	/**
	 * Constructs a new validation error with rule code and message.
	 * 
	 * @param ruleCode The validation rule code
	 * @param message The error message
	 */
	public ValidationError(String ruleCode, String message) {
		this(ruleCode, message, null, null);
	}
	
	/**
	 * Constructs a new validation error with rule code, message and rejection code.
	 * 
	 * @param ruleCode The validation rule code (e.g., "Y09-50")
	 * @param message The error message
	 * @param rejectionCode The error occurrence number (e.g., "797")
	 */
	public ValidationError(String ruleCode, String message, String rejectionCode) {
		this(ruleCode, message, rejectionCode, null);
	}
	
	/**
	 * Constructs a new validation error with full details.
	 * 
	 * @param ruleCode The validation rule code (e.g., "Y09-50")
	 * @param message The error message
	 * @param rejectionCode The error occurrence number (e.g., "797")
	 * @param versionNumber The version number from manual de orientações or nota técnica (e.g., "NT2025.005")
	 */
	public ValidationError(String ruleCode, String message, String rejectionCode, String versionNumber) {
		this.ruleCode = ruleCode;
		this.message = message;
		this.rejectionCode = rejectionCode;
		this.versionNumber = versionNumber;
	}
	
	/**
	 * Gets the validation rule code.
	 * 
	 * @return The validation rule code (e.g., "Y09-40"), or null if not specified
	 */
	public String getRuleCode() {
		return ruleCode;
	}
	
	/**
	 * Gets the error message.
	 * 
	 * @return The error message
	 */
	public String getMessage() {
		return message;
	}
	
	/**
	 * Gets the error occurrence number.
	 * 
	 * @return The error occurrence number, or null if not specified
	 */
	public String getRejectionCode() {
		return rejectionCode;
	}
	
	/**
	 * Gets the version number from manual de orientações or nota técnica.
	 * 
	 * @return The version number (e.g., "NT2025.005"), or null if not specified
	 */
	public String getVersionNumber() {
		return versionNumber;
	}
	
	/**
	 * Gets the formatted error message including rule code, occurrence and version number.
	 * 
	 * @return The formatted error message
	 */
	public String getFormattedMessage() {
		StringBuilder sb = new StringBuilder();
		if (ruleCode != null && !ruleCode.isEmpty()) {
			sb.append(ruleCode).append(": ");
		}
		sb.append(message);
		if (rejectionCode != null && !rejectionCode.isEmpty()) {
			sb.append(" [Rej: ").append(rejectionCode).append("]");
		}
		if (versionNumber != null && !versionNumber.isEmpty()) {
			sb.append(" [Ver: ").append(versionNumber).append("]");
		}
		return sb.toString();
	}
	
	@Override
	public String toString() {
		return getFormattedMessage();
	}
}	//	ValidationError