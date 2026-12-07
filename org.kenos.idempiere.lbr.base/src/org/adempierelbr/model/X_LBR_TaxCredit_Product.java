/******************************************************************************
 * Product: iDempiere ERP & CRM Smart Business Solution                       *
 * Copyright (C) 1999-2012 ComPiere, Inc. All Rights Reserved.                *
 * This program is free software, you can redistribute it and/or modify it    *
 * under the terms version 2 of the GNU General Public License as published   *
 * by the Free Software Foundation. This program is distributed in the hope   *
 * that it will be useful, but WITHOUT ANY WARRANTY, without even the implied *
 * warranty of MERCHANTABILITY or FITNESS FOR A PARTICULAR PURPOSE.           *
 * See the GNU General Public License for more details.                       *
 * You should have received a copy of the GNU General Public License along    *
 * with this program, if not, write to the Free Software Foundation, Inc.,    *
 * 59 Temple Place, Suite 330, Boston, MA 02111-1307 USA.                     *
 * For the text or an alternative of this public license, you may reach us    *
 * ComPiere, Inc., 2620 Augustine Dr. #245, Santa Clara, CA 95054, USA        *
 * or via info@compiere.org or http://www.compiere.org/license.html           *
 *****************************************************************************/
/** Generated Model - DO NOT CHANGE */
package org.adempierelbr.model;

import java.sql.ResultSet;
import java.sql.Timestamp;
import java.util.Properties;
import org.compiere.model.*;

/** Generated Model for LBR_TaxCredit_Product
 *  @author iDempiere (generated) 
 *  @version Release 6.2 - $Id$ */
public class X_LBR_TaxCredit_Product extends PO implements I_LBR_TaxCredit_Product, I_Persistent 
{

	/**
	 *
	 */
	private static final long serialVersionUID = 20251110L;

    /** Standard Constructor */
    public X_LBR_TaxCredit_Product (Properties ctx, int LBR_TaxCredit_Product_ID, String trxName)
    {
      super (ctx, LBR_TaxCredit_Product_ID, trxName);
      /** if (LBR_TaxCredit_Product_ID == 0)
        {
			setLBR_PresumedTaxCredit_ID (0);
			setLBR_TaxCredit_Product_ID (0);
			setM_Product_ID (0);
			setValidFrom (new Timestamp( System.currentTimeMillis() ));
        } */
    }

    /** Load Constructor */
    public X_LBR_TaxCredit_Product (Properties ctx, ResultSet rs, String trxName)
    {
      super (ctx, rs, trxName);
    }

    /** AccessLevel
      * @return 3 - Client - Org 
      */
    protected int get_AccessLevel()
    {
      return accessLevel.intValue();
    }

    /** Load Meta Data */
    protected POInfo initPO (Properties ctx)
    {
      POInfo poi = POInfo.getPOInfo (ctx, Table_ID, get_TrxName());
      return poi;
    }

    public String toString()
    {
      StringBuffer sb = new StringBuffer ("X_LBR_TaxCredit_Product[")
        .append(get_ID()).append("]");
      return sb.toString();
    }

	public org.adempierelbr.model.I_LBR_PresumedTaxCredit getLBR_PresumedTaxCredit() throws RuntimeException
    {
		return (org.adempierelbr.model.I_LBR_PresumedTaxCredit)MTable.get(getCtx(), org.adempierelbr.model.I_LBR_PresumedTaxCredit.Table_Name)
			.getPO(getLBR_PresumedTaxCredit_ID(), get_TrxName());	}

	/** Set Presumed Tax Credit.
		@param LBR_PresumedTaxCredit_ID Presumed Tax Credit	  */
	public void setLBR_PresumedTaxCredit_ID (int LBR_PresumedTaxCredit_ID)
	{
		if (LBR_PresumedTaxCredit_ID < 1) 
			set_ValueNoCheck (COLUMNNAME_LBR_PresumedTaxCredit_ID, null);
		else 
			set_ValueNoCheck (COLUMNNAME_LBR_PresumedTaxCredit_ID, Integer.valueOf(LBR_PresumedTaxCredit_ID));
	}

	/** Get Presumed Tax Credit.
		@return Presumed Tax Credit	  */
	public int getLBR_PresumedTaxCredit_ID () 
	{
		Integer ii = (Integer)get_Value(COLUMNNAME_LBR_PresumedTaxCredit_ID);
		if (ii == null)
			 return 0;
		return ii.intValue();
	}

	/** Set Presumed Tax Product.
		@param LBR_TaxCredit_Product_ID Presumed Tax Product	  */
	public void setLBR_TaxCredit_Product_ID (int LBR_TaxCredit_Product_ID)
	{
		if (LBR_TaxCredit_Product_ID < 1) 
			set_ValueNoCheck (COLUMNNAME_LBR_TaxCredit_Product_ID, null);
		else 
			set_ValueNoCheck (COLUMNNAME_LBR_TaxCredit_Product_ID, Integer.valueOf(LBR_TaxCredit_Product_ID));
	}

	/** Get Presumed Tax Product.
		@return Presumed Tax Product	  */
	public int getLBR_TaxCredit_Product_ID () 
	{
		Integer ii = (Integer)get_Value(COLUMNNAME_LBR_TaxCredit_Product_ID);
		if (ii == null)
			 return 0;
		return ii.intValue();
	}

	/** Set LBR_TaxCredit_Product_UU.
		@param LBR_TaxCredit_Product_UU LBR_TaxCredit_Product_UU	  */
	public void setLBR_TaxCredit_Product_UU (String LBR_TaxCredit_Product_UU)
	{
		set_ValueNoCheck (COLUMNNAME_LBR_TaxCredit_Product_UU, LBR_TaxCredit_Product_UU);
	}

	/** Get LBR_TaxCredit_Product_UU.
		@return LBR_TaxCredit_Product_UU	  */
	public String getLBR_TaxCredit_Product_UU () 
	{
		return (String)get_Value(COLUMNNAME_LBR_TaxCredit_Product_UU);
	}

	public org.compiere.model.I_M_Product getM_Product() throws RuntimeException
    {
		return (org.compiere.model.I_M_Product)MTable.get(getCtx(), org.compiere.model.I_M_Product.Table_Name)
			.getPO(getM_Product_ID(), get_TrxName());	}

	/** Set Product.
		@param M_Product_ID 
		Product, Service, Item
	  */
	public void setM_Product_ID (int M_Product_ID)
	{
		if (M_Product_ID < 1) 
			set_Value (COLUMNNAME_M_Product_ID, null);
		else 
			set_Value (COLUMNNAME_M_Product_ID, Integer.valueOf(M_Product_ID));
	}

	/** Get Product.
		@return Product, Service, Item
	  */
	public int getM_Product_ID () 
	{
		Integer ii = (Integer)get_Value(COLUMNNAME_M_Product_ID);
		if (ii == null)
			 return 0;
		return ii.intValue();
	}

	/** Set Valid from.
		@param ValidFrom 
		Valid from including this date (first day)
	  */
	public void setValidFrom (Timestamp ValidFrom)
	{
		set_Value (COLUMNNAME_ValidFrom, ValidFrom);
	}

	/** Get Valid from.
		@return Valid from including this date (first day)
	  */
	public Timestamp getValidFrom () 
	{
		return (Timestamp)get_Value(COLUMNNAME_ValidFrom);
	}

	/** Set Valid to.
		@param ValidTo 
		Valid to including this date (last day)
	  */
	public void setValidTo (Timestamp ValidTo)
	{
		set_Value (COLUMNNAME_ValidTo, ValidTo);
	}

	/** Get Valid to.
		@return Valid to including this date (last day)
	  */
	public Timestamp getValidTo () 
	{
		return (Timestamp)get_Value(COLUMNNAME_ValidTo);
	}
}