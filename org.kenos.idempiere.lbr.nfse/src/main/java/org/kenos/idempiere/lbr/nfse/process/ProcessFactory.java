package org.kenos.idempiere.lbr.nfse.process;

import org.adempiere.base.IProcessFactory;
import org.compiere.process.ProcessCall;

/**
 * 		Process Factory
 * 
 * 	@author Ricardo Santana (Kenos, www.kenos.com.br)
 */
public class ProcessFactory implements IProcessFactory
{
	@Override
	public ProcessCall newProcessInstance (String className)
	{
		if (GetNFSeDFe.class.getName().equals (className))
			return new GetNFSeDFe ();
		if (ReconcileNFSeDFe.class.getName().equals (className))
			return new ReconcileNFSeDFe ();
		return null;
	}	//	newProcessInstance
}	//	CalloutFactory
