/******************************************************************************
 * Copyright (C) 2026 Kenos Assessoria e Consultoria de Sistemas Ltda         *
 * Copyright (C) 2026 Ricardo Santana                                         *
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
package org.kenos.idempiere.lbr.tax.model;

import java.sql.ResultSet;
import java.sql.Timestamp;
import java.util.List;
import java.util.Properties;

import org.adempierelbr.model.X_LBR_TaxBenefit;
import org.adempierelbr.util.TextUtil;
import org.compiere.model.Query;
import org.compiere.util.DB;
import org.compiere.util.Env;
import org.compiere.util.Msg;
import org.kenos.idempiere.lbr.tax.validation.TaxBenefCode;

/**
 * 		Model Tax Benefit (cBenef)
 *
 * 		Rule table to resolve the tax benefit code based on the
 * 		emitter UF, the ICMS CST and optionally the CFOP.
 *
 * 	@author Ricardo Santana (Kenos, www.kenos.com.br)
 */
public class MLBRTaxBenefit extends X_LBR_TaxBenefit
{
	/**
	 *
	 */
	private static final long serialVersionUID = 1L;

	/**************************************************************************
	 *  Default Constructor
	 *  @param Properties ctx
	 *  @param int ID (0 create new)
	 *  @param String trx
	 */
	public MLBRTaxBenefit (Properties ctx, int ID, String trx)
	{
		super (ctx, ID, trx);
	}	//	MLBRTaxBenefit

	/**
	 *  Load Constructor
	 *  @param ctx context
	 *  @param rs result set record
	 *  @param trxName transaction
	 */
	public MLBRTaxBenefit (Properties ctx, ResultSet rs, String trxName)
	{
		super (ctx, rs, trxName);
	}	//	MLBRTaxBenefit

	/**
	 * 		Retorna o benefício fiscal mais relevante para os filtros informados
	 *
	 * 	@param ctx					Context
	 * 	@param AD_Org_ID			Organização emitente
	 * 	@param C_Region_ID			UF do emitente (que concede o benefício)
	 * 	@param cst					CST do ICMS da linha (ex. 40)
	 * 	@param cfop					CFOP da linha, com ou sem pontuação
	 * 	@param isSimplesNacional	Contribuinte optante pelo Simples Nacional
	 * 	@param validFrom			Data do documento
	 * 	@param trxName				Transação
	 * 	@return	Tax Benefit ou null quando o CST não exige cBenef
	 */
	public static MLBRTaxBenefit get (Properties ctx, int AD_Org_ID, int C_Region_ID,
			String cst, String cfop, boolean isSimplesNacional, Timestamp validFrom, String trxName)
	{
		if (C_Region_ID < 1 || cst == null || cst.isBlank())
			return null;
		//
		String where = "AD_Org_ID IN (0, ?) AND C_Region_ID=? ";
		//
		if (validFrom != null)
			where += "AND (ValidFrom IS NULL OR ValidFrom<=" + DB.TO_DATE(validFrom) + ") "
					+ "AND (ValidTo IS NULL OR ValidTo>=" + DB.TO_DATE(validFrom) + ") ";
		//
		List<MLBRTaxBenefit> benefits = new Query (ctx, Table_Name, where, trxName)
			.setParameters(AD_Org_ID, C_Region_ID)
			.setOnlyActiveRecords(true)
			.setOrderBy("AD_Org_ID DESC, SeqNo, ValidFrom DESC NULLS LAST")
			.list();
		//
		for (MLBRTaxBenefit benefit : benefits)
		{
			if (isSimplesNacional && !benefit.isLBR_IsSimplesNacional())
				continue;
			if (benefit.matchesCST (cst) && benefit.matchesCFOP (cfop))
				return benefit;
		}
		return null;
	}	//	get

	/**
	 * 		Verifica se o CST está na lista de CSTs do benefício
	 *
	 * 	@param cst CST do ICMS (ex. 40)
	 * 	@return true quando o benefício se aplica ao CST
	 */
	public boolean matchesCST (String cst)
	{
		if (cst == null || cst.isBlank())
			return false;
		//
		String csts = getLBR_ICMS_CSTs();
		if (csts == null || csts.isBlank())
			return false;
		//
		cst = cst.trim();
		for (String allowed : csts.split(","))
		{
			if (cst.equals(allowed.trim()))
				return true;
		}
		return false;
	}	//	matchesCST

	/**
	 * 		Verifica se o CFOP está na lista de CFOPs do benefício.
	 * 		Lista vazia aplica-se a qualquer CFOP. Aceita coringa no
	 * 		início ou no fim da entrada, ex. 5* para todos os CFOPs de
	 * 		saída interna e *.101 para a mesma operação em qualquer
	 * 		destino (5.101, 6.101 e 7.101).
	 *
	 * 	@param cfop CFOP da linha, com ou sem pontuação (5.101 ou 5101)
	 * 	@return true quando o benefício se aplica ao CFOP
	 */
	public boolean matchesCFOP (String cfop)
	{
		String cfops = getLBR_CFOPs();
		if (cfops == null || cfops.isBlank())
			return true;
		//
		if (cfop == null || cfop.isBlank())
			return false;
		//
		cfop = TextUtil.toNumeric (cfop);
		for (String pattern : cfops.split(","))
		{
			pattern = pattern.trim();
			boolean startsWildcard = pattern.startsWith("*");
			boolean endsWildcard = pattern.endsWith("*");
			//
			String digits = TextUtil.toNumeric (pattern);
			if (digits.isEmpty())
				continue;
			//
			//	Coringa implícito para prefixos curtos, ex. 5 equivale a 5*
			if (!startsWildcard && !endsWildcard && digits.length() < 4)
				endsWildcard = true;
			//
			boolean match;
			if (startsWildcard && endsWildcard)
				match = cfop.contains(digits);
			else if (startsWildcard)
				match = cfop.endsWith(digits);
			else if (endsWildcard)
				match = cfop.startsWith(digits);
			else
				match = cfop.equals(digits);
			//
			if (match)
				return true;
		}
		return false;
	}	//	matchesCFOP

	@Override
	protected boolean beforeSave (boolean newRecord)
	{
		//	Check if Benef code is valid
		if (newRecord || is_ValueChanged(COLUMNNAME_Value))
		{
			String code = getValue() == null ? null : getValue().trim();
			setValue(code);
			//
			String validation = TaxBenefCode.validate (code, true);
			if (validation != null)
			{
				log.saveError("Error", validation);
				return false;
			}
		}

		//	Normalize and check the CST list, entries must be 2 or 3 digits
		if (newRecord || is_ValueChanged(COLUMNNAME_LBR_ICMS_CSTs))
		{
			StringBuilder normalized = new StringBuilder();
			for (String cst : getLBR_ICMS_CSTs().split(","))
			{
				cst = cst.trim();
				if (cst.isEmpty())
					continue;
				//
				if (!cst.matches("\\d{2,3}"))
				{
					log.saveError("Error", Msg.parseTranslation (Env.getCtx(), "@Invalid@ @LBR_ICMS_CSTs@: " + cst));
					return false;
				}
				if (normalized.length() > 0)
					normalized.append(",");
				normalized.append(cst);
			}
			setLBR_ICMS_CSTs(normalized.toString());
		}
		return true;
	}	//	beforeSave
}	//	MLBRTaxBenefit
