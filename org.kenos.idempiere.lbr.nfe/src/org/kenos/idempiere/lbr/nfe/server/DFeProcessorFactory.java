package org.kenos.idempiere.lbr.nfe.server;

import java.util.List;
import java.util.Properties;
import java.util.stream.Collectors;

import org.adempiere.server.IServerFactory;

/**
 * 	DFe Processor Factory
 * 	@author Ricardo Santana <rsantana@kenos.com.br>
 */
public class DFeProcessorFactory implements IServerFactory<DFeServer, DFeProcessor> {

	private static DFeProcessor s_processor = null;

	/**
	 * DFeProcessorFactory
	 */
	public DFeProcessorFactory () {}

	@Override
	public DFeServer[] create (Properties ctx) {
		List<DFeProcessor> list = DFeProcessor.get(ctx);

		//	Cache the single global processor so callers can reach it later
		if (!list.isEmpty())
			s_processor = list.get(0);

		return list.stream().map(p -> new DFeServer(ctx, p))
			.collect(Collectors.toList())
			.toArray(new DFeServer[list.size()]);
	}	//	create

	@Override
	public Class<DFeProcessor> getProcessorClass () {
		return DFeProcessor.class;
	}	//	getProcessorClass

	@Override
	public DFeServer create (Properties ctx, DFeProcessor serverModel) {
		return new DFeServer(ctx, serverModel);
	}	//	create

	public static DFeProcessor getProcessor () {
		return s_processor;
	}	//	getProcessor
}	//	DFeProcessorFactory
