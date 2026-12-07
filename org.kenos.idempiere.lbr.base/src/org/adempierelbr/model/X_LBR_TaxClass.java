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
import java.util.Properties;
import org.compiere.model.*;

/** Generated Model for LBR_TaxClass
 *  @author iDempiere (generated) 
 *  @version Release 6.2 - $Id$ */
public class X_LBR_TaxClass extends PO implements I_LBR_TaxClass, I_Persistent 
{

	/**
	 *
	 */
	private static final long serialVersionUID = 20251113L;

    /** Standard Constructor */
    public X_LBR_TaxClass (Properties ctx, int LBR_TaxClass_ID, String trxName)
    {
      super (ctx, LBR_TaxClass_ID, trxName);
      /** if (LBR_TaxClass_ID == 0)
        {
			setLBR_TaxClass_ID (0);
			setName (null);
			setValue (null);
        } */
    }

    /** Load Constructor */
    public X_LBR_TaxClass (Properties ctx, ResultSet rs, String trxName)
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
      StringBuffer sb = new StringBuffer ("X_LBR_TaxClass[")
        .append(get_ID()).append("]");
      return sb.toString();
    }

	/** Set Tax Class.
		@param LBR_TaxClass_ID Tax Class	  */
	public void setLBR_TaxClass_ID (int LBR_TaxClass_ID)
	{
		if (LBR_TaxClass_ID < 1) 
			set_ValueNoCheck (COLUMNNAME_LBR_TaxClass_ID, null);
		else 
			set_ValueNoCheck (COLUMNNAME_LBR_TaxClass_ID, Integer.valueOf(LBR_TaxClass_ID));
	}

	/** Get Tax Class.
		@return Tax Class	  */
	public int getLBR_TaxClass_ID () 
	{
		Integer ii = (Integer)get_Value(COLUMNNAME_LBR_TaxClass_ID);
		if (ii == null)
			 return 0;
		return ii.intValue();
	}

	/** Set LBR_TaxClass_UU.
		@param LBR_TaxClass_UU LBR_TaxClass_UU	  */
	public void setLBR_TaxClass_UU (String LBR_TaxClass_UU)
	{
		set_ValueNoCheck (COLUMNNAME_LBR_TaxClass_UU, LBR_TaxClass_UU);
	}

	/** Get LBR_TaxClass_UU.
		@return LBR_TaxClass_UU	  */
	public String getLBR_TaxClass_UU () 
	{
		return (String)get_Value(COLUMNNAME_LBR_TaxClass_UU);
	}

	public org.adempierelbr.model.I_LBR_TaxStatus getLBR_TaxStatus() throws RuntimeException
    {
		return (org.adempierelbr.model.I_LBR_TaxStatus)MTable.get(getCtx(), org.adempierelbr.model.I_LBR_TaxStatus.Table_Name)
			.getPO(getLBR_TaxStatus_ID(), get_TrxName());	}

	/** Set Tax Status.
		@param LBR_TaxStatus_ID Tax Status	  */
	public void setLBR_TaxStatus_ID (int LBR_TaxStatus_ID)
	{
		if (LBR_TaxStatus_ID < 1) 
			set_ValueNoCheck (COLUMNNAME_LBR_TaxStatus_ID, null);
		else 
			set_ValueNoCheck (COLUMNNAME_LBR_TaxStatus_ID, Integer.valueOf(LBR_TaxStatus_ID));
	}

	/** Get Tax Status.
		@return Tax Status	  */
	public int getLBR_TaxStatus_ID () 
	{
		Integer ii = (Integer)get_Value(COLUMNNAME_LBR_TaxStatus_ID);
		if (ii == null)
			 return 0;
		return ii.intValue();
	}

	/** Set Name.
		@param Name 
		Alphanumeric identifier of the entity
	  */
	public void setName (String Name)
	{
		set_Value (COLUMNNAME_Name, Name);
	}

	/** Get Name.
		@return Alphanumeric identifier of the entity
	  */
	public String getName () 
	{
		return (String)get_Value(COLUMNNAME_Name);
	}

	/** Set Search Key.
		@param Value 
		Search key for the record in the format required - must be unique
	  */
	public void setValue (String Value)
	{
		set_Value (COLUMNNAME_Value, Value);
	}

	/** Get Search Key.
		@return Search key for the record in the format required - must be unique
	  */
	public String getValue () 
	{
		return (String)get_Value(COLUMNNAME_Value);
	}
}