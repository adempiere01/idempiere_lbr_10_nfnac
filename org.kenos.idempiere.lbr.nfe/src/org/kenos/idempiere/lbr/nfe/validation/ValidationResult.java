package org.kenos.idempiere.lbr.nfe.validation;

import java.util.ArrayList;
import java.util.List;

/**
 * Represents the result of NF-e validation containing a list of validation errors.
 * This class provides methods to check if validation passed and to retrieve validation errors.
 * 
 * @author Ricardo Santana
 */
public class ValidationResult {
	
	/** List of validation errors found during validation */
	private final List<ValidationError> errors;
	
	/**
	 * Constructs a new validation result with an empty error list.
	 */
	public ValidationResult() {
		this.errors = new ArrayList<>();
	}
	
	/**
	 * Constructs a new validation result with the specified error list.
	 * 
	 * @param errors The list of validation errors
	 */
	public ValidationResult(List<ValidationError> errors) {
		this.errors = new ArrayList<>(errors);
	}
	
	/**
	 * Adds a validation error to the result.
	 * 
	 * @param error The validation error to add
	 */
	public void addError(ValidationError error) {
		errors.add(error);
	}
	
	/**
	 * Adds a validation error with just a message.
	 * 
	 * @param message The error message
	 */
	public void addError(String message) {
		errors.add(new ValidationError(message));
	}
	
	/**
	 * Adds a validation error with rule code and message.
	 * 
	 * @param ruleCode The validation rule code
	 * @param message The error message
	 */
	public void addError(String ruleCode, String message) {
		errors.add(new ValidationError(ruleCode, message));
	}
	
	/**
	 * Adds a validation error with full details.
	 * 
	 * @param ruleCode The validation rule code (e.g., "Y09-50")
	 * @param message The error message
	 * @param rejectionCode The rejection error occurrence number (e.g., "797")
	 */
	public void addError(String ruleCode, String message, String rejectionCode) {
		errors.add(new ValidationError(ruleCode, message, rejectionCode));
	}
	
	/**
	 * Adds a validation error with full details.
	 * 
	 * @param ruleCode The validation rule code (e.g., "Y09-50")
	 * @param message The error message
	 * @param rejectionCode The rejection error occurrence number (e.g., "797")
	 */
	public void addError(String ruleCode, String message, String rejectionCode, String versionNumber) {
		errors.add(new ValidationError(ruleCode, message, rejectionCode, versionNumber));
	}
	
	/**
	 * Checks if the validation passed (no errors found).
	 * 
	 * @return true if validation passed, false if there are errors
	 */
	public boolean isValid() {
		return errors.isEmpty();
	}
	
	/**
	 * Checks if the validation failed (errors were found).
	 * 
	 * @return true if there are validation errors, false if validation passed
	 */
	public boolean hasErrors() {
		return !errors.isEmpty();
	}
	
	/**
	 * Gets the list of validation errors.
	 * 
	 * @return An unmodifiable list of validation errors
	 */
	public List<ValidationError> getErrors() {
		return new ArrayList<>(errors);
	}
	
	/**
	 * Gets the number of validation errors.
	 * 
	 * @return The number of validation errors
	 */
	public int getErrorCount() {
		return errors.size();
	}
	
	/**
	 * Gets the first validation error, if any.
	 * 
	 * @return The first validation error, or null if no errors exist
	 */
	public ValidationError getFirstError() {
		return errors.isEmpty() ? null : errors.get(0);
	}
	
	/**
	 * Gets a formatted string with all validation errors.
	 * 
	 * @return A string containing all formatted error messages, separated by newlines
	 */
	public String getFormattedErrors() {
		if (errors.isEmpty()) {
			return "";
		}
		
		StringBuilder sb = new StringBuilder();
		for (int i = 0; i < errors.size(); i++) {
			if (i > 0) {
				sb.append("\n");
			}
			sb.append(errors.get(i).getFormattedMessage());
		}
		return sb.toString();
	}
	
	@Override
	public String toString() {
		return String.format("ValidationResult[valid=%b, errorCount=%d]", isValid(), getErrorCount());
	}
}	//	ValidationResult