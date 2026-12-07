package org.kenos.idempiere.lbr.base.model;

import java.net.MalformedURLException;
import java.net.URL;
import java.sql.ResultSet;
import java.util.Optional;
import java.util.Properties;

import org.adempierelbr.model.X_LBR_NFSeProviderURL;

/**
 * 		Customized model for NFSeProviderURL
 * 	@author Ricardo Santana (Kenos, www.kenos.com.br)
 */
public class MNFSeProviderURL extends X_LBR_NFSeProviderURL
{
	/**
	 * 	Serial ID
	 */
	private static final long serialVersionUID = -6917528225501482170L;

	public MNFSeProviderURL (Properties ctx, int LBR_NFSeProvider_ID, String trxName)
	{
		super (ctx, LBR_NFSeProvider_ID, trxName);
	}	//	MNFSeProviderURL

	public MNFSeProviderURL (Properties ctx, ResultSet rs, String trxName)
	{
		super (ctx, rs, trxName);
	}	//	MNFSeProviderURL

	/**
	 * Get base URL as URL object
	 * @return URL object parsed from URL field
	 * @throws MalformedURLException if URL format is invalid
	 */
	public URL getURLAsURL() throws MalformedURLException {
		return parseURL(super.getURL());
	}	//	getURLAsURL

	/**
	 * Get ADN URL as URL object
	 * @return URL object parsed from LBR_ADN_URL field
	 * @throws MalformedURLException if URL format is invalid
	 */
	public URL getLBR_ADN_URLAsURL() throws MalformedURLException {
		return parseURL(super.getLBR_ADN_URL());
	}	//	getLBR_ADN_URLAsURL

	/**
	 * Get CDC URL as URL object
	 * @return URL object parsed from LBR_CDC_URL field
	 * @throws MalformedURLException if URL format is invalid
	 */
	public URL getLBR_CDC_URLAsURL() throws MalformedURLException {
		return parseURL(super.getLBR_CDC_URL());
	}	//	getLBR_CDC_URLAsURL

	/**
	 * Get DANFSe URL as URL object
	 * @return URL object parsed from LBR_DANFSe_URL field
	 * @throws MalformedURLException if URL format is invalid
	 */
	public URL getLBR_DANFSe_URLAsURL() throws MalformedURLException {
		return parseURL(super.getLBR_DANFSe_URL());
	}	//	getLBR_DANFSe_URLAsURL

	/**
	 * Parse URL string to URL object
	 * Handles URLs with or without protocol
	 * @param urlString URL string to parse
	 * @return URL object
	 * @throws MalformedURLException if URL format is invalid
	 */
	private URL parseURL(String urlString) throws MalformedURLException {
		if (urlString == null || urlString.trim().isEmpty()) {
			return null;
		}

		return new URL(urlString.trim());
	}	//	parseURL

	/**
	 * Get classname for this NFSe provider URL
	 * Falls back to parent NFSe provider's classname if not set
	 * @return classname from this URL config, or parent provider's classname if null
	 */
	@Override
	public String getClassname() {
		return Optional.ofNullable(super.getClassname())
				.orElse(getLBR_NFSeProvider().getClassname());
	}	//	getClassname
}	//	MNFSeProviderURL
