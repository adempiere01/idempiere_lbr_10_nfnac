package org.kenos.idempiere.lbr.nfse;

import org.adempierelbr.nfse.INFSe;
import org.compiere.util.CLogger;
import org.kenos.idempiere.lbr.base.nfse.INFSeFactory;

/**
 * 
 * Interface NFS-e Factory
 * @author Rogério Feitosa (Kenos, www.kenos.com.br)
 * @version $Id: NFSeFactory.java, v1.0 2017/10/05 17:27:42, rfeitosa Exp $
 *
 */
public class NFSeFactory implements INFSeFactory
{
	CLogger log = CLogger.getCLogger (NFSeFactory.class);
	
	@Override
	public Class<?> getClass (String className) {

		try
		{
			//	Try to instantiate the class directly
			Class<?> clazz = Class.forName (className);
			if (INFSe.class.isAssignableFrom(clazz)) {
				return clazz;
		    }
		}
		catch (Throwable e) { e.printStackTrace();}
		
		return null;
	}	//	getClass
	
	/**
	 * 	Get class for City
	 */
	@Override
	public Class<?> getClass (int p_C_City_ID)
	{
		log.fine ("Trying to find class for [C_City_ID=" + p_C_City_ID + "]");
		
		//	Not Found
		return null;
	}	//	getClass
}	//	NFSeFactory
