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
import org.compiere.util.KeyNamePair;

/** Generated Model for LBR_NFSeDFeType
 *  @author iDempiere (generated) 
 *  @version Release 6.2 - $Id$ */
public class X_LBR_NFSeDFeType extends PO implements I_LBR_NFSeDFeType, I_Persistent 
{

	/**
	 *
	 */
	private static final long serialVersionUID = 20260218L;

    /** Standard Constructor */
    public X_LBR_NFSeDFeType (Properties ctx, int LBR_NFSeDFeType_ID, String trxName)
    {
      super (ctx, LBR_NFSeDFeType_ID, trxName);
      /** if (LBR_NFSeDFeType_ID == 0)
        {
			setLBR_NFSeDFeType_ID (0);
			setName (null);
        } */
    }

    /** Load Constructor */
    public X_LBR_NFSeDFeType (Properties ctx, ResultSet rs, String trxName)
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
      StringBuffer sb = new StringBuffer ("X_LBR_NFSeDFeType[")
        .append(get_ID()).append("]");
      return sb.toString();
    }

	/** Set NFS-e DF-e Type.
		@param LBR_NFSeDFeType_ID NFS-e DF-e Type	  */
	public void setLBR_NFSeDFeType_ID (int LBR_NFSeDFeType_ID)
	{
		if (LBR_NFSeDFeType_ID < 1) 
			set_ValueNoCheck (COLUMNNAME_LBR_NFSeDFeType_ID, null);
		else 
			set_ValueNoCheck (COLUMNNAME_LBR_NFSeDFeType_ID, Integer.valueOf(LBR_NFSeDFeType_ID));
	}

	/** Get NFS-e DF-e Type.
		@return NFS-e DF-e Type	  */
	public int getLBR_NFSeDFeType_ID () 
	{
		Integer ii = (Integer)get_Value(COLUMNNAME_LBR_NFSeDFeType_ID);
		if (ii == null)
			 return 0;
		return ii.intValue();
	}

	/** Set LBR_NFSeDFeType_UU.
		@param LBR_NFSeDFeType_UU LBR_NFSeDFeType_UU	  */
	public void setLBR_NFSeDFeType_UU (String LBR_NFSeDFeType_UU)
	{
		set_ValueNoCheck (COLUMNNAME_LBR_NFSeDFeType_UU, LBR_NFSeDFeType_UU);
	}

	/** Get LBR_NFSeDFeType_UU.
		@return LBR_NFSeDFeType_UU	  */
	public String getLBR_NFSeDFeType_UU () 
	{
		return (String)get_Value(COLUMNNAME_LBR_NFSeDFeType_UU);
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

    /** Get Record ID/ColumnName
        @return ID/ColumnName pair
      */
    public KeyNamePair getKeyNamePair() 
    {
        return new KeyNamePair(get_ID(), getName());
    }
}