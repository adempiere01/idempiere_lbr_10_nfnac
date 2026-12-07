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
package org.adempierelbr.model;

import java.math.BigDecimal;
import java.sql.Timestamp;
import org.compiere.model.*;
import org.compiere.util.KeyNamePair;

/** Generated Interface for LBR_NFSeProviderURL
 *  @author iDempiere (generated) 
 *  @version Release 6.2
 */
@SuppressWarnings("all")
public interface I_LBR_NFSeProviderURL 
{

    /** TableName=LBR_NFSeProviderURL */
    public static final String Table_Name = "LBR_NFSeProviderURL";

    /** AD_Table_ID=1120793 */
    public static final int Table_ID = MTable.getTable_ID(Table_Name);

    KeyNamePair Model = new KeyNamePair(Table_ID, Table_Name);

    /** AccessLevel = 6 - System - Client 
     */
    BigDecimal accessLevel = BigDecimal.valueOf(6);

    /** Load Meta Data */

    /** Column name AD_Client_ID */
    public static final String COLUMNNAME_AD_Client_ID = "AD_Client_ID";

	/** Get Client.
	  * Client/Tenant for this installation.
	  */
	public int getAD_Client_ID();

    /** Column name AD_Org_ID */
    public static final String COLUMNNAME_AD_Org_ID = "AD_Org_ID";

	/** Set Organization.
	  * Organizational entity within client
	  */
	public void setAD_Org_ID (int AD_Org_ID);

	/** Get Organization.
	  * Organizational entity within client
	  */
	public int getAD_Org_ID();

    /** Column name Classname */
    public static final String COLUMNNAME_Classname = "Classname";

	/** Set Classname.
	  * Java Classname
	  */
	public void setClassname (String Classname);

	/** Get Classname.
	  * Java Classname
	  */
	public String getClassname();

    /** Column name Created */
    public static final String COLUMNNAME_Created = "Created";

	/** Get Created.
	  * Date this record was created
	  */
	public Timestamp getCreated();

    /** Column name CreatedBy */
    public static final String COLUMNNAME_CreatedBy = "CreatedBy";

	/** Get Created By.
	  * User who created this records
	  */
	public int getCreatedBy();

    /** Column name Description */
    public static final String COLUMNNAME_Description = "Description";

	/** Set Description.
	  * Optional short description of the record
	  */
	public void setDescription (String Description);

	/** Get Description.
	  * Optional short description of the record
	  */
	public String getDescription();

    /** Column name IsActive */
    public static final String COLUMNNAME_IsActive = "IsActive";

	/** Set Active.
	  * The record is active in the system
	  */
	public void setIsActive (boolean IsActive);

	/** Get Active.
	  * The record is active in the system
	  */
	public boolean isActive();

    /** Column name LBR_ADN_URL */
    public static final String COLUMNNAME_LBR_ADN_URL = "LBR_ADN_URL";

	/** Set ADN URL	  */
	public void setLBR_ADN_URL (String LBR_ADN_URL);

	/** Get ADN URL	  */
	public String getLBR_ADN_URL();

    /** Column name LBR_CDC_URL */
    public static final String COLUMNNAME_LBR_CDC_URL = "LBR_CDC_URL";

	/** Set CDC URL	  */
	public void setLBR_CDC_URL (String LBR_CDC_URL);

	/** Get CDC URL	  */
	public String getLBR_CDC_URL();

    /** Column name LBR_DANFSe_URL */
    public static final String COLUMNNAME_LBR_DANFSe_URL = "LBR_DANFSe_URL";

	/** Set DANFS-e URL	  */
	public void setLBR_DANFSe_URL (String LBR_DANFSe_URL);

	/** Get DANFS-e URL	  */
	public String getLBR_DANFSe_URL();

    /** Column name lbr_NFeEnv */
    public static final String COLUMNNAME_lbr_NFeEnv = "lbr_NFeEnv";

	/** Set NFe Environment	  */
	public void setlbr_NFeEnv (String lbr_NFeEnv);

	/** Get NFe Environment	  */
	public String getlbr_NFeEnv();

    /** Column name LBR_NFSeProvider_ID */
    public static final String COLUMNNAME_LBR_NFSeProvider_ID = "LBR_NFSeProvider_ID";

	/** Set NFS-e Provider	  */
	public void setLBR_NFSeProvider_ID (int LBR_NFSeProvider_ID);

	/** Get NFS-e Provider	  */
	public int getLBR_NFSeProvider_ID();

	public org.adempierelbr.model.I_LBR_NFSeProvider getLBR_NFSeProvider() throws RuntimeException;

    /** Column name LBR_NFSeProviderURL_ID */
    public static final String COLUMNNAME_LBR_NFSeProviderURL_ID = "LBR_NFSeProviderURL_ID";

	/** Set NFSe Provider	  */
	public void setLBR_NFSeProviderURL_ID (int LBR_NFSeProviderURL_ID);

	/** Get NFSe Provider	  */
	public int getLBR_NFSeProviderURL_ID();

    /** Column name LBR_NFSeProviderURL_UU */
    public static final String COLUMNNAME_LBR_NFSeProviderURL_UU = "LBR_NFSeProviderURL_UU";

	/** Set LBR_NFSeProviderURL_UU	  */
	public void setLBR_NFSeProviderURL_UU (String LBR_NFSeProviderURL_UU);

	/** Get LBR_NFSeProviderURL_UU	  */
	public String getLBR_NFSeProviderURL_UU();

    /** Column name Password */
    public static final String COLUMNNAME_Password = "Password";

	/** Set Password.
	  * Password of any length (case sensitive)
	  */
	public void setPassword (String Password);

	/** Get Password.
	  * Password of any length (case sensitive)
	  */
	public String getPassword();

    /** Column name Updated */
    public static final String COLUMNNAME_Updated = "Updated";

	/** Get Updated.
	  * Date this record was updated
	  */
	public Timestamp getUpdated();

    /** Column name UpdatedBy */
    public static final String COLUMNNAME_UpdatedBy = "UpdatedBy";

	/** Get Updated By.
	  * User who updated this records
	  */
	public int getUpdatedBy();

    /** Column name URL */
    public static final String COLUMNNAME_URL = "URL";

	/** Set URL.
	  * Full URL address - e.g. http://www.idempiere.org
	  */
	public void setURL (String URL);

	/** Get URL.
	  * Full URL address - e.g. http://www.idempiere.org
	  */
	public String getURL();

    /** Column name UserName */
    public static final String COLUMNNAME_UserName = "UserName";

	/** Set User Name	  */
	public void setUserName (String UserName);

	/** Get User Name	  */
	public String getUserName();

    /** Column name ValidFrom */
    public static final String COLUMNNAME_ValidFrom = "ValidFrom";

	/** Set Valid from.
	  * Valid from including this date (first day)
	  */
	public void setValidFrom (Timestamp ValidFrom);

	/** Get Valid from.
	  * Valid from including this date (first day)
	  */
	public Timestamp getValidFrom();
}
