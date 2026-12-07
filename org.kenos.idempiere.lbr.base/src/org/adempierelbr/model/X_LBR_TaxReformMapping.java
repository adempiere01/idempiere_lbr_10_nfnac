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

/** Generated Model for LBR_TaxReformMapping
 *  @author iDempiere (generated) 
 *  @version Release 6.2 - $Id$ */
public class X_LBR_TaxReformMapping extends PO implements I_LBR_TaxReformMapping, I_Persistent 
{

	/**
	 *
	 */
	private static final long serialVersionUID = 20260327L;

    /** Standard Constructor */
    public X_LBR_TaxReformMapping (Properties ctx, int LBR_TaxReformMapping_ID, String trxName)
    {
      super (ctx, LBR_TaxReformMapping_ID, trxName);
      /** if (LBR_TaxReformMapping_ID == 0)
        {
			setLBR_Tax_ID (null);
			setLBR_TaxReformMapping_ID (0);
			setTo_LBR_Tax_ID (null);
			setValidFrom (new Timestamp( System.currentTimeMillis() ));
        } */
    }

    /** Load Constructor */
    public X_LBR_TaxReformMapping (Properties ctx, ResultSet rs, String trxName)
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
      StringBuffer sb = new StringBuffer ("X_LBR_TaxReformMapping[")
        .append(get_ID()).append("]");
      return sb.toString();
    }

	/** Set Description.
		@param Description 
		Optional short description of the record
	  */
	public void setDescription (String Description)
	{
		set_Value (COLUMNNAME_Description, Description);
	}

	/** Get Description.
		@return Optional short description of the record
	  */
	public String getDescription () 
	{
		return (String)get_Value(COLUMNNAME_Description);
	}

	/** Set CFOP Name.
		@param lbr_CFOPName 
		Defines the CFOP Name
	  */
	public void setlbr_CFOPName (String lbr_CFOPName)
	{
		set_Value (COLUMNNAME_lbr_CFOPName, lbr_CFOPName);
	}

	/** Get CFOP Name.
		@return Defines the CFOP Name
	  */
	public String getlbr_CFOPName () 
	{
		return (String)get_Value(COLUMNNAME_lbr_CFOPName);
	}

	/** Set Brazilian Tax.
		@param LBR_Tax_ID 
		Primary key table LBR_Tax
	  */
	public void setLBR_Tax_ID (int LBR_Tax_ID)
	{
		if (LBR_Tax_ID < 1) 
			set_ValueNoCheck (COLUMNNAME_LBR_Tax_ID, null);
		else 
			set_ValueNoCheck (COLUMNNAME_LBR_Tax_ID, Integer.valueOf(LBR_Tax_ID));
	}

	/** Get Brazilian Tax.
		@return Primary key table LBR_Tax
	  */
	public int getLBR_Tax_ID () 
	{
		Integer ii = (Integer)get_Value(COLUMNNAME_LBR_Tax_ID);
		if (ii == null)
			 return 0;
		return ii.intValue();
	}

	/** Set Tax Reform Mapping.
		@param LBR_TaxReformMapping_ID Tax Reform Mapping	  */
	public void setLBR_TaxReformMapping_ID (int LBR_TaxReformMapping_ID)
	{
		if (LBR_TaxReformMapping_ID < 1) 
			set_ValueNoCheck (COLUMNNAME_LBR_TaxReformMapping_ID, null);
		else 
			set_ValueNoCheck (COLUMNNAME_LBR_TaxReformMapping_ID, Integer.valueOf(LBR_TaxReformMapping_ID));
	}

	/** Get Tax Reform Mapping.
		@return Tax Reform Mapping	  */
	public int getLBR_TaxReformMapping_ID () 
	{
		Integer ii = (Integer)get_Value(COLUMNNAME_LBR_TaxReformMapping_ID);
		if (ii == null)
			 return 0;
		return ii.intValue();
	}

	/** Set LBR_TaxReformMapping_UU.
		@param LBR_TaxReformMapping_UU LBR_TaxReformMapping_UU	  */
	public void setLBR_TaxReformMapping_UU (String LBR_TaxReformMapping_UU)
	{
		set_ValueNoCheck (COLUMNNAME_LBR_TaxReformMapping_UU, LBR_TaxReformMapping_UU);
	}

	/** Get LBR_TaxReformMapping_UU.
		@return LBR_TaxReformMapping_UU	  */
	public String getLBR_TaxReformMapping_UU () 
	{
		return (String)get_Value(COLUMNNAME_LBR_TaxReformMapping_UU);
	}

	/** Set Tax (To).
		@param To_LBR_Tax_ID Tax (To)	  */
	public void setTo_LBR_Tax_ID (int To_LBR_Tax_ID)
	{
		if (To_LBR_Tax_ID < 1) 
			set_ValueNoCheck (COLUMNNAME_To_LBR_Tax_ID, null);
		else 
			set_ValueNoCheck (COLUMNNAME_To_LBR_Tax_ID, Integer.valueOf(To_LBR_Tax_ID));
	}

	/** Get Tax (To).
		@return Tax (To)	  */
	public int getTo_LBR_Tax_ID () 
	{
		Integer ii = (Integer)get_Value(COLUMNNAME_To_LBR_Tax_ID);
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