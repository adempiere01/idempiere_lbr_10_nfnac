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

/** Generated Model for LBR_TaxBenefit
 *  @author iDempiere (generated) 
 *  @version Release 6.2 - $Id$ */
public class X_LBR_TaxBenefit extends PO implements I_LBR_TaxBenefit, I_Persistent 
{

	/**
	 *
	 */
	private static final long serialVersionUID = 20260704L;

    /** Standard Constructor */
    public X_LBR_TaxBenefit (Properties ctx, int LBR_TaxBenefit_ID, String trxName)
    {
      super (ctx, LBR_TaxBenefit_ID, trxName);
      /** if (LBR_TaxBenefit_ID == 0)
        {
			setC_Region_ID (0);
			setLBR_ICMS_CSTs (null);
			setLBR_IsSimplesNacional (false);
			setLBR_TaxBenefit_ID (0);
			setName (null);
			setSeqNo (0);
			setValue (null);
        } */
    }

    /** Load Constructor */
    public X_LBR_TaxBenefit (Properties ctx, ResultSet rs, String trxName)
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
      StringBuffer sb = new StringBuffer ("X_LBR_TaxBenefit[")
        .append(get_ID()).append("]");
      return sb.toString();
    }

	public org.compiere.model.I_C_Region getC_Region() throws RuntimeException
    {
		return (org.compiere.model.I_C_Region)MTable.get(getCtx(), org.compiere.model.I_C_Region.Table_Name)
			.getPO(getC_Region_ID(), get_TrxName());	}

	/** Set Region.
		@param C_Region_ID 
		Identifies a geographical Region
	  */
	public void setC_Region_ID (int C_Region_ID)
	{
		if (C_Region_ID < 1) 
			set_Value (COLUMNNAME_C_Region_ID, null);
		else 
			set_Value (COLUMNNAME_C_Region_ID, Integer.valueOf(C_Region_ID));
	}

	/** Get Region.
		@return Identifies a geographical Region
	  */
	public int getC_Region_ID () 
	{
		Integer ii = (Integer)get_Value(COLUMNNAME_C_Region_ID);
		if (ii == null)
			 return 0;
		return ii.intValue();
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

	/** Set CFOPs.
		@param LBR_CFOPs CFOPs	  */
	public void setLBR_CFOPs (String LBR_CFOPs)
	{
		set_Value (COLUMNNAME_LBR_CFOPs, LBR_CFOPs);
	}

	/** Get CFOPs.
		@return CFOPs	  */
	public String getLBR_CFOPs () 
	{
		return (String)get_Value(COLUMNNAME_LBR_CFOPs);
	}

	/** Set CSTs (ICMS).
		@param LBR_ICMS_CSTs CSTs (ICMS)	  */
	public void setLBR_ICMS_CSTs (String LBR_ICMS_CSTs)
	{
		set_Value (COLUMNNAME_LBR_ICMS_CSTs, LBR_ICMS_CSTs);
	}

	/** Get CSTs (ICMS).
		@return CSTs (ICMS)	  */
	public String getLBR_ICMS_CSTs () 
	{
		return (String)get_Value(COLUMNNAME_LBR_ICMS_CSTs);
	}

	/** Set Simples Nacional.
		@param LBR_IsSimplesNacional Simples Nacional	  */
	public void setLBR_IsSimplesNacional (boolean LBR_IsSimplesNacional)
	{
		set_Value (COLUMNNAME_LBR_IsSimplesNacional, Boolean.valueOf(LBR_IsSimplesNacional));
	}

	/** Get Simples Nacional.
		@return Simples Nacional	  */
	public boolean isLBR_IsSimplesNacional () 
	{
		Object oo = get_Value(COLUMNNAME_LBR_IsSimplesNacional);
		if (oo != null) 
		{
			 if (oo instanceof Boolean) 
				 return ((Boolean)oo).booleanValue(); 
			return "Y".equals(oo);
		}
		return false;
	}

	/** Set Tax Benefit.
		@param LBR_TaxBenefit_ID Tax Benefit	  */
	public void setLBR_TaxBenefit_ID (int LBR_TaxBenefit_ID)
	{
		if (LBR_TaxBenefit_ID < 1) 
			set_ValueNoCheck (COLUMNNAME_LBR_TaxBenefit_ID, null);
		else 
			set_ValueNoCheck (COLUMNNAME_LBR_TaxBenefit_ID, Integer.valueOf(LBR_TaxBenefit_ID));
	}

	/** Get Tax Benefit.
		@return Tax Benefit	  */
	public int getLBR_TaxBenefit_ID () 
	{
		Integer ii = (Integer)get_Value(COLUMNNAME_LBR_TaxBenefit_ID);
		if (ii == null)
			 return 0;
		return ii.intValue();
	}

	/** Set LBR_TaxBenefit_UU.
		@param LBR_TaxBenefit_UU LBR_TaxBenefit_UU	  */
	public void setLBR_TaxBenefit_UU (String LBR_TaxBenefit_UU)
	{
		set_ValueNoCheck (COLUMNNAME_LBR_TaxBenefit_UU, LBR_TaxBenefit_UU);
	}

	/** Get LBR_TaxBenefit_UU.
		@return LBR_TaxBenefit_UU	  */
	public String getLBR_TaxBenefit_UU () 
	{
		return (String)get_Value(COLUMNNAME_LBR_TaxBenefit_UU);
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

	/** Set Sequence.
		@param SeqNo 
		Method of ordering records; lowest number comes first
	  */
	public void setSeqNo (int SeqNo)
	{
		set_Value (COLUMNNAME_SeqNo, Integer.valueOf(SeqNo));
	}

	/** Get Sequence.
		@return Method of ordering records; lowest number comes first
	  */
	public int getSeqNo () 
	{
		Integer ii = (Integer)get_Value(COLUMNNAME_SeqNo);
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