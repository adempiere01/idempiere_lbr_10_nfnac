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

/** Generated Model for LBR_NFSeProviderURL
 *  @author iDempiere (generated) 
 *  @version Release 6.2 - $Id$ */
public class X_LBR_NFSeProviderURL extends PO implements I_LBR_NFSeProviderURL, I_Persistent 
{

	/**
	 *
	 */
	private static final long serialVersionUID = 20251222L;

    /** Standard Constructor */
    public X_LBR_NFSeProviderURL (Properties ctx, int LBR_NFSeProviderURL_ID, String trxName)
    {
      super (ctx, LBR_NFSeProviderURL_ID, trxName);
      /** if (LBR_NFSeProviderURL_ID == 0)
        {
			setClassname (null);
			setLBR_NFSeProviderURL_ID (0);
			setLBR_NFSeProvider_ID (0);
			setURL (null);
			setValidFrom (new Timestamp( System.currentTimeMillis() ));
			setlbr_NFeEnv (null);
        } */
    }

    /** Load Constructor */
    public X_LBR_NFSeProviderURL (Properties ctx, ResultSet rs, String trxName)
    {
      super (ctx, rs, trxName);
    }

    /** AccessLevel
      * @return 6 - System - Client 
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
      StringBuffer sb = new StringBuffer ("X_LBR_NFSeProviderURL[")
        .append(get_ID()).append("]");
      return sb.toString();
    }

	/** Set Classname.
		@param Classname 
		Java Classname
	  */
	public void setClassname (String Classname)
	{
		set_Value (COLUMNNAME_Classname, Classname);
	}

	/** Get Classname.
		@return Java Classname
	  */
	public String getClassname () 
	{
		return (String)get_Value(COLUMNNAME_Classname);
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

	/** Set ADN URL.
		@param LBR_ADN_URL ADN URL	  */
	public void setLBR_ADN_URL (String LBR_ADN_URL)
	{
		set_Value (COLUMNNAME_LBR_ADN_URL, LBR_ADN_URL);
	}

	/** Get ADN URL.
		@return ADN URL	  */
	public String getLBR_ADN_URL () 
	{
		return (String)get_Value(COLUMNNAME_LBR_ADN_URL);
	}

	/** Set CDC URL.
		@param LBR_CDC_URL CDC URL	  */
	public void setLBR_CDC_URL (String LBR_CDC_URL)
	{
		set_Value (COLUMNNAME_LBR_CDC_URL, LBR_CDC_URL);
	}

	/** Get CDC URL.
		@return CDC URL	  */
	public String getLBR_CDC_URL () 
	{
		return (String)get_Value(COLUMNNAME_LBR_CDC_URL);
	}

	/** Set DANFS-e URL.
		@param LBR_DANFSe_URL DANFS-e URL	  */
	public void setLBR_DANFSe_URL (String LBR_DANFSe_URL)
	{
		set_Value (COLUMNNAME_LBR_DANFSe_URL, LBR_DANFSe_URL);
	}

	/** Get DANFS-e URL.
		@return DANFS-e URL	  */
	public String getLBR_DANFSe_URL () 
	{
		return (String)get_Value(COLUMNNAME_LBR_DANFSe_URL);
	}

	/** Set NFSe Provider.
		@param LBR_NFSeProviderURL_ID NFSe Provider	  */
	public void setLBR_NFSeProviderURL_ID (int LBR_NFSeProviderURL_ID)
	{
		if (LBR_NFSeProviderURL_ID < 1) 
			set_ValueNoCheck (COLUMNNAME_LBR_NFSeProviderURL_ID, null);
		else 
			set_ValueNoCheck (COLUMNNAME_LBR_NFSeProviderURL_ID, Integer.valueOf(LBR_NFSeProviderURL_ID));
	}

	/** Get NFSe Provider.
		@return NFSe Provider	  */
	public int getLBR_NFSeProviderURL_ID () 
	{
		Integer ii = (Integer)get_Value(COLUMNNAME_LBR_NFSeProviderURL_ID);
		if (ii == null)
			 return 0;
		return ii.intValue();
	}

	/** Set LBR_NFSeProviderURL_UU.
		@param LBR_NFSeProviderURL_UU LBR_NFSeProviderURL_UU	  */
	public void setLBR_NFSeProviderURL_UU (String LBR_NFSeProviderURL_UU)
	{
		set_ValueNoCheck (COLUMNNAME_LBR_NFSeProviderURL_UU, LBR_NFSeProviderURL_UU);
	}

	/** Get LBR_NFSeProviderURL_UU.
		@return LBR_NFSeProviderURL_UU	  */
	public String getLBR_NFSeProviderURL_UU () 
	{
		return (String)get_Value(COLUMNNAME_LBR_NFSeProviderURL_UU);
	}

	public org.adempierelbr.model.I_LBR_NFSeProvider getLBR_NFSeProvider() throws RuntimeException
    {
		return (org.adempierelbr.model.I_LBR_NFSeProvider)MTable.get(getCtx(), org.adempierelbr.model.I_LBR_NFSeProvider.Table_Name)
			.getPO(getLBR_NFSeProvider_ID(), get_TrxName());	}

	/** Set NFS-e Provider.
		@param LBR_NFSeProvider_ID NFS-e Provider	  */
	public void setLBR_NFSeProvider_ID (int LBR_NFSeProvider_ID)
	{
		if (LBR_NFSeProvider_ID < 1) 
			set_ValueNoCheck (COLUMNNAME_LBR_NFSeProvider_ID, null);
		else 
			set_ValueNoCheck (COLUMNNAME_LBR_NFSeProvider_ID, Integer.valueOf(LBR_NFSeProvider_ID));
	}

	/** Get NFS-e Provider.
		@return NFS-e Provider	  */
	public int getLBR_NFSeProvider_ID () 
	{
		Integer ii = (Integer)get_Value(COLUMNNAME_LBR_NFSeProvider_ID);
		if (ii == null)
			 return 0;
		return ii.intValue();
	}

	/** Set Password.
		@param Password 
		Password of any length (case sensitive)
	  */
	public void setPassword (String Password)
	{
		set_Value (COLUMNNAME_Password, Password);
	}

	/** Get Password.
		@return Password of any length (case sensitive)
	  */
	public String getPassword () 
	{
		return (String)get_Value(COLUMNNAME_Password);
	}

	/** Set URL.
		@param URL 
		Full URL address - e.g. http://www.idempiere.org
	  */
	public void setURL (String URL)
	{
		set_ValueNoCheck (COLUMNNAME_URL, URL);
	}

	/** Get URL.
		@return Full URL address - e.g. http://www.idempiere.org
	  */
	public String getURL () 
	{
		return (String)get_Value(COLUMNNAME_URL);
	}

	/** Set User Name.
		@param UserName User Name	  */
	public void setUserName (String UserName)
	{
		set_Value (COLUMNNAME_UserName, UserName);
	}

	/** Get User Name.
		@return User Name	  */
	public String getUserName () 
	{
		return (String)get_Value(COLUMNNAME_UserName);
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

	/** Production = 1 */
	public static final String LBR_NFEENV_Production = "1";
	/** Homologation = 2 */
	public static final String LBR_NFEENV_Homologation = "2";
	/** Set NFe Environment.
		@param lbr_NFeEnv NFe Environment	  */
	public void setlbr_NFeEnv (String lbr_NFeEnv)
	{

		set_Value (COLUMNNAME_lbr_NFeEnv, lbr_NFeEnv);
	}

	/** Get NFe Environment.
		@return NFe Environment	  */
	public String getlbr_NFeEnv () 
	{
		return (String)get_Value(COLUMNNAME_lbr_NFeEnv);
	}
}