/******************************************************************************
 * Copyright (C) 2011 Kenos Assessoria e Consultoria de Sistemas Ltda         *
 * Copyright (C) 2011 Ricardo Santana                                         *
 * This program is free software; you can redistribute it and/or modify it    *
 * under the terms version 2 of the GNU General Public License as published   *
 * by the Free Software Foundation. This program is distributed in the hope   *
 * that it will be useful, but WITHOUT ANY WARRANTY; without even the implied *
 * warranty of MERCHANTABILITY or FITNESS FOR A PARTICULAR PURPOSE.           *
 * See the GNU General Public License for more details.                       *
 * You should have received a copy of the GNU General Public License along    *
 * with this program; if not, write to the Free Software Foundation, Inc.,    *
 * 59 Temple Place, Suite 330, Boston, MA 02111-1307 USA.                     *
 *****************************************************************************/
package org.kenos.idempiere.lbr.base.util;

import java.math.BigDecimal;
import java.math.RoundingMode;

import org.compiere.model.MClientInfo;
import org.compiere.model.MOrder;
import org.compiere.model.MOrderLine;
import org.compiere.model.MProduct;
import org.compiere.util.Env;

/**
 * 	Validation utility for freight recalculation on processed orders
 *
 * 	@author Ricardo Santana (Kenos, www.kenos.com.br)
 * 	@version $Id: FreightValidation.java, v1.0 2025/12/02, rsantana Exp $
 */
public class FreightValidation
{
	/**
	 * 	Refaz os cálculos de Frete por linha
	 * 
	 * 	@param order Pedido
	 */
	public static void recalcuteFreight (MOrder order)
	{
		recalcuteFreight(order, order.getFreightAmt());
	}	//	recalcuteFreight
	
	/**
	 * 	Refaz os cálculos de Frete por linha
	 * 
	 * 	@param order Pedido
	 * 	@param freightAmt Frete do Pedido
	 */
	public static void recalcuteFreight (MOrder order, BigDecimal freightAmt)
	{
		int M_ProductFreight_ID = MClientInfo.get(Env.getCtx()).getM_ProductFreight_ID();
		
		//	Total da NF sem considerar o valor do frete
		BigDecimal totalLines = Env.ZERO;
		int lineCount = 0;
		
		//	Compõe o TotalLines
		for (MOrderLine ol : order.getLines())
		{
			if (ol.getM_Product_ID() > 0 
					&& ol.getM_Product_ID() != M_ProductFreight_ID
					&& ol.getM_Product().getProductType().equals(MProduct.PRODUCTTYPE_Item))
			{
				totalLines = totalLines.add(ol.getLineNetAmt());
				lineCount++;
			}
		}
		
		//	Calcula o valor remanescente do frete, para evitar problema de arredondamento
		BigDecimal remaingFreightAmt = freightAmt;
		int currentLine = 0;
		
		//	Rateia o Frete
		for (MOrderLine ol : order.getLines())
		{
			//	Skip price validation, just add freight
			ol = new MOrderLine (ol.getCtx(), ol.getC_OrderLine_ID(), ol.get_TrxName()) {
				private static final long serialVersionUID = 318172464340213574L;
				@Override
				protected boolean beforeSave(boolean newRecord) { return true; }
			};
			
			//	Não ratear a linha do frete e para serviços
			if (ol.getM_Product_ID() == 0 
					|| ol.getM_Product_ID() == M_ProductFreight_ID
					|| !ol.getM_Product().getProductType().equals(MProduct.PRODUCTTYPE_Item)
					|| ol.getLineNetAmt().compareTo(Env.ZERO) == 0)
				continue;
			
			//	Faz o rateiro do valor do frete
			BigDecimal lineAmt 			= ol.getLineNetAmt();
			BigDecimal lineFreightAmt 	= lineAmt.multiply(freightAmt).divide(totalLines, 2, RoundingMode.HALF_UP);
			
			//	Verifica se a linha atual é a última linha,
			//		caso positivo, o valor residual é inserido nesta linha
			if (++currentLine == lineCount)
				lineFreightAmt = remaingFreightAmt;
			else
				remaingFreightAmt = remaingFreightAmt.subtract(lineFreightAmt);
			
			if (MOrder.FREIGHTCOSTRULE_FreightIncluded.equals(order.getFreightCostRule()))
				ol.setFreightAmt(Env.ZERO);
			else
				ol.setFreightAmt(lineFreightAmt);
			//
			ol.saveEx();
		}
		
		/**
		 * 	Após calcular o frete, o valor é distribuido para as linhas
		 * 		e a regra de custo é modificada para LINHA, pois assim
		 * 		caso seja adicionado ou removido uma linha, é necessário
		 * 		redistribuir o frete.
		 */
		if (MOrder.FREIGHTCOSTRULE_FixPrice.equals(order.getFreightCostRule()))
			order.setFreightCostRule(MOrder.FREIGHTCOSTRULE_Line);
		
		// Set freight	
		order.setFreightAmt(freightAmt);
	}	//	recalcuteOrder
}	//	OrderFreightValidation