package org.adempierelbr.nfse;

import java.util.Arrays;
import java.util.List;
import java.util.logging.Level;
import java.util.stream.Stream;

import org.adempiere.base.Service;
import org.adempierelbr.model.MLBRNFConfig;
import org.adempierelbr.model.MLBRNotaFiscal;
import org.adempierelbr.util.NFeUtil;
import org.apache.xmlbeans.XmlObject;
import org.apache.xmlbeans.XmlOptions;
import org.compiere.model.MOrgInfo;
import org.compiere.util.CLogger;
import org.kenos.idempiere.lbr.base.nfse.INFSeFactory;

public class NFSeUtil
{
	/**	Static Logger	*/
	private static CLogger 	s_log = CLogger.getCLogger (NFSeUtil.class);

	/** Rewrites root element namespace as {@code nfse:} prefix with alias declaration */
	public static final String MODE_CREATE_ALIAS = "0";
	/** Strips bare {@code xmlns="..."} declarations from all elements */
	public static final String MODE_CLEAN_NAMESPACE = "1";

	/**
	 * Serializes doc to XML applying {@link #MODE_CREATE_ALIAS} with default options.
	 * @param doc XMLBeans document
	 * @return serialized XML string
	 */
	public static String toXml(XmlObject doc)
	{
		return toXml(doc, NFeUtil.getXmlOpt(), MODE_CREATE_ALIAS);
	}	//	toXml

	/**
	 * Serializes doc to XML with default options and the given modes.
	 * @param doc  XMLBeans document
	 * @param mode one or more of {@link #MODE_CREATE_ALIAS}, {@link #MODE_CLEAN_NAMESPACE}
	 * @return serialized XML string
	 */
	public static String toXml(XmlObject doc, String... mode)
	{
		return toXml(doc, NFeUtil.getXmlOpt(), mode);
	}	//	toXml

	/**
	 * Serializes doc to XML, applying namespace rewriting according to the requested modes.
	 * Stream entries use the format {@code "ElementName@namespace"}.
	 * @param doc  XMLBeans document
	 * @param opt  serialization options
	 * @param mode one or more of {@link #MODE_CREATE_ALIAS}, {@link #MODE_CLEAN_NAMESPACE}
	 * @return serialized XML string
	 */
	public static String toXml(XmlObject doc, XmlOptions opt, String... mode)
	{
		List<String> modes = Arrays.asList(mode);

		return Stream.of("GerarNfseEnvio@http://www.abrasf.org.br/nfse.xsd")
			.reduce(doc.xmlText(opt), (xml, entry) -> {
				String[] p = entry.split("@", 2);
				String e = p[0], ns = p[1];
				String result = xml;
				if (modes.contains(MODE_CREATE_ALIAS))
					result = result
						.replace("<" + e + " xmlns=\"" + ns + "\"",
								 "<nfse:" + e + " xmlns:nfse=\"" + ns + "\"")
						.replace("</" + e + ">", "</nfse:" + e + ">");
				if (modes.contains(MODE_CLEAN_NAMESPACE))
					result = result
						.replace(" xmlns=\"" + ns + "\"", "");
				return result;
			}, (a, b) -> b);
	}	//	toXml

	/**
	 *  Factory - called from APanel
	 *  @param  mTab        Model Tab for the trx
	 *  @return JDialog
	 */
	public static INFSe get (MLBRNotaFiscal nf)
	{
		MOrgInfo oi = MOrgInfo.get (nf.getCtx(), nf.getAD_Org_ID(), nf.get_TrxName());
		int C_City_ID = oi.getC_Location().getC_City_ID();
		//
		String className = null;
		MLBRNFConfig config = nf.getConfig();
		if (config != null)
			className = config.getClassname(nf.getlbr_NFeEnv(), nf.getDateDoc());

		MLBRNFConfig.get(nf.getAD_Org_ID(), nf.getlbr_NFModel());
		return get (C_City_ID, className);
	}
	
	/**
	 * Factory method to retrieve an instance of INFSe.
	 * Called from APanel.
	 * 
	 * @param C_City_ID The ID of the city.
	 * @return An instance of INFSe.
	 */
	public static INFSe get (int C_City_ID)
	{
		return get (C_City_ID, null);
	}
	
	/**
	 * Factory method to retrieve an instance of INFSe.
	 * Called from APanel.
	 * 
	 * @param C_City_ID The ID of the city.
	 * @param className The fully qualified class name of the INFSe implementation.
	 * @return An instance of INFSe.
	 */
	@SuppressWarnings("unchecked")
	public static INFSe get (int C_City_ID, String className)
	{
		//	Failed to instantiate, 
		INFSe retValue = null;
		Class<? extends INFSe> cl = null;
		List<INFSeFactory> factoryList = Service.locator().list(INFSeFactory.class).getServices();

		//	Locate by class name
		if (className != null && !className.isBlank())
			for (INFSeFactory factory : factoryList)
			{
				cl = (Class<? extends INFSe>) factory.getClass(className);
				if (cl != null)
					break;
			}
		
		//	Locate by city code
		if (cl == null)
			for (INFSeFactory factory : factoryList)
			{
				cl = (Class<? extends INFSe>) factory.getClass(C_City_ID);
				if (cl != null)
					break;
			}
		
		if (cl != null)
		{
			try
			{
				java.lang.reflect.Constructor<? extends INFSe> ctor = cl.getConstructor ();
				retValue = ctor.newInstance ();
			}
			catch (Throwable e)
			{
				s_log.log (Level.SEVERE, e.getLocalizedMessage(), e);
				return null;
			}
		}
		if (retValue == null)
		{
			s_log.info("Unsupported C_City_ID=" + C_City_ID);
			return null;
		}
		return retValue;
	}   //  create
}	//	NFSeUtil