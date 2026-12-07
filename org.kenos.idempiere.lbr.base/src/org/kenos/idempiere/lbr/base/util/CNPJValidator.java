/******************************************************************************
 * Product: ADempiereLBR - ADempiere Localization Brazil                     *
 * This program is free software; you can redistribute it and/or modify it   *
 * under the terms version 2 of the GNU General Public License as published  *
 * by the Free Software Foundation. This program is distributed in the hope  *
 * that it will be useful, but WITHOUT ANY WARRANTY; without even the implied*
 * warranty of MERCHANTABILITY or FITNESS FOR A PARTICULAR PURPOSE. See the  *
 * GNU General Public License for more details.                              *
 * You should have received a copy of the GNU General Public License along   *
 * with this program; if not, write to the Free Software Foundation, Inc.,   *
 * 59 Temple Place, Suite 330, Boston, MA 02111-1307 USA.                    *
 *****************************************************************************/
package org.kenos.idempiere.lbr.base.util;

import java.util.regex.Pattern;

/**
 * 	CNPJ validator supporting both the classic numeric format and the
 * 	alphanumeric format defined by Receita Federal / SERPRO, in force
 * 	from July 2026: 12 alphanumeric characters + 2 numeric check digits.
 *
 * 	Each character is converted to its calculation value by subtracting
 * 	48 from its ASCII code (digits keep their face value, letters map to
 * 	17..42), so numeric CNPJs validate exactly as before.
 *
 * 	@author Ricardo Santana <rsantana@kenos.com.br>
 */
public class CNPJValidator
{
	/**	Unmasked CNPJ: 12 alphanumeric characters + 2 numeric check digits	*/
	public static final Pattern PATTERN = Pattern.compile ("[A-Z0-9]{12}[0-9]{2}");

	/**	Masked CNPJ groups, e.g. 12.ABC.345/01DE-35							*/
	public static final Pattern PATTERN_MASK = Pattern.compile ("([A-Z0-9]{2})([A-Z0-9]{3})([A-Z0-9]{3})([A-Z0-9]{4})([0-9]{2})");

	/**
	 * 	Validates a CNPJ, masked or unmasked, numeric or alphanumeric
	 * 	@param cnpj CNPJ
	 * 	@return true if valid
	 */
	public static boolean isValid (String cnpj)
	{
		String clean = unmask (cnpj);
		//
		if (!PATTERN.matcher (clean).matches ())
			return false;

		//	Reserved value, check digits would match but it is not a valid CNPJ
		if (clean.equals ("00000000000000"))
			return false;

		String base = clean.substring (0, 12);
		int dv1 = checkDigit (base);
		int dv2 = checkDigit (base + dv1);
		//
		return clean.charAt (12) - '0' == dv1
				&& clean.charAt (13) - '0' == dv2;
	}	//	isValid

	/**
	 * 	Removes the mask and converts to upper case,
	 * 	keeping only valid CNPJ characters [0-9A-Z]
	 * 	@param cnpj CNPJ
	 * 	@return unmasked CNPJ, never null
	 */
	public static String unmask (String cnpj)
	{
		if (cnpj == null)
			return "";
		//
		return cnpj.toUpperCase ().replaceAll ("[^0-9A-Z]", "");
	}	//	unmask

	/**
	 * 	Masks a CNPJ as XX.XXX.XXX/XXXX-XX
	 * 	@param cnpj CNPJ
	 * 	@return masked CNPJ or the original value when it is not 14 characters long
	 */
	public static String mask (String cnpj)
	{
		String clean = unmask (cnpj);
		//
		if (clean.length () != 14)
			return cnpj;
		//
		return clean.replaceAll (PATTERN_MASK.pattern (), "$1.$2.$3/$4-$5");
	}	//	mask

	/**
	 * 	Calculates a check digit using modulo 11 with weights 2..9
	 * 	distributed from right to left, per the SERPRO specification
	 * 	@param cnpj CNPJ base (12 or 13 characters)
	 * 	@return check digit
	 */
	private static int checkDigit (String cnpj)
	{
		int sum = 0;
		int weight = 2;
		//
		for (int i = cnpj.length () - 1; i >= 0; i--)
		{
			sum += (cnpj.charAt (i) - '0') * weight;
			weight = weight == 9 ? 2 : weight + 1;
		}
		//
		int mod = sum % 11;
		return mod < 2 ? 0 : 11 - mod;
	}	//	checkDigit
}	//	CNPJValidator
