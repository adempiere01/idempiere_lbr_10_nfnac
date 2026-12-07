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

/** Generated Interface for LBR_NFSeDFe
 *  @author iDempiere (generated) 
 *  @version Release 6.2
 */
@SuppressWarnings("all")
public interface I_LBR_NFSeDFe 
{

    /** TableName=LBR_NFSeDFe */
    public static final String Table_Name = "LBR_NFSeDFe";

    /** AD_Table_ID=1120799 */
    public static final int Table_ID = MTable.getTable_ID(Table_Name);

    KeyNamePair Model = new KeyNamePair(Table_ID, Table_Name);

    /** AccessLevel = 3 - Client - Org 
     */
    BigDecimal accessLevel = BigDecimal.valueOf(3);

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

    /** Column name BPName */
    public static final String COLUMNNAME_BPName = "BPName";

	/** Set BP Name	  */
	public void setBPName (String BPName);

	/** Get BP Name	  */
	public String getBPName();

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

    /** Column name DateDoc */
    public static final String COLUMNNAME_DateDoc = "DateDoc";

	/** Set Document Date.
	  * Date of the Document
	  */
	public void setDateDoc (Timestamp DateDoc);

	/** Get Document Date.
	  * Date of the Document
	  */
	public Timestamp getDateDoc();

    /** Column name DateTrx */
    public static final String COLUMNNAME_DateTrx = "DateTrx";

	/** Set Transaction Date.
	  * Transaction Date
	  */
	public void setDateTrx (Timestamp DateTrx);

	/** Get Transaction Date.
	  * Transaction Date
	  */
	public Timestamp getDateTrx();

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

    /** Column name DocumentNo */
    public static final String COLUMNNAME_DocumentNo = "DocumentNo";

	/** Set Document No.
	  * Document sequence number of the document
	  */
	public void setDocumentNo (String DocumentNo);

	/** Get Document No.
	  * Document sequence number of the document
	  */
	public String getDocumentNo();

    /** Column name DocumentNote */
    public static final String COLUMNNAME_DocumentNote = "DocumentNote";

	/** Set Document Note.
	  * Additional information for a Document
	  */
	public void setDocumentNote (String DocumentNote);

	/** Get Document Note.
	  * Additional information for a Document
	  */
	public String getDocumentNote();

    /** Column name GrandTotal */
    public static final String COLUMNNAME_GrandTotal = "GrandTotal";

	/** Set Grand Total.
	  * Total amount of document
	  */
	public void setGrandTotal (BigDecimal GrandTotal);

	/** Get Grand Total.
	  * Total amount of document
	  */
	public BigDecimal getGrandTotal();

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

    /** Column name IsReconciled */
    public static final String COLUMNNAME_IsReconciled = "IsReconciled";

	/** Set Reconciled.
	  * Payment is reconciled with bank statement
	  */
	public void setIsReconciled (boolean IsReconciled);

	/** Get Reconciled.
	  * Payment is reconciled with bank statement
	  */
	public boolean isReconciled();

    /** Column name IsSOTrx */
    public static final String COLUMNNAME_IsSOTrx = "IsSOTrx";

	/** Set Sales Transaction.
	  * This is a Sales Transaction
	  */
	public void setIsSOTrx (boolean IsSOTrx);

	/** Get Sales Transaction.
	  * This is a Sales Transaction
	  */
	public boolean isSOTrx();

    /** Column name lbr_CCM */
    public static final String COLUMNNAME_lbr_CCM = "lbr_CCM";

	/** Set CCM.
	  * City Identification Code used in Brazil (City Tax ID)
	  */
	public void setlbr_CCM (String lbr_CCM);

	/** Get CCM.
	  * City Identification Code used in Brazil (City Tax ID)
	  */
	public String getlbr_CCM();

    /** Column name LBR_CityCodeExecuted */
    public static final String COLUMNNAME_LBR_CityCodeExecuted = "LBR_CityCodeExecuted";

	/** Set City Code Executed	  */
	public void setLBR_CityCodeExecuted (String LBR_CityCodeExecuted);

	/** Get City Code Executed	  */
	public String getLBR_CityCodeExecuted();

    /** Column name LBR_CityCodeTaxDue */
    public static final String COLUMNNAME_LBR_CityCodeTaxDue = "LBR_CityCodeTaxDue";

	/** Set City Code Tax Due	  */
	public void setLBR_CityCodeTaxDue (String LBR_CityCodeTaxDue);

	/** Get City Code Tax Due	  */
	public String getLBR_CityCodeTaxDue();

    /** Column name LBR_CityServiceCode */
    public static final String COLUMNNAME_LBR_CityServiceCode = "LBR_CityServiceCode";

	/** Set Service Code (City)	  */
	public void setLBR_CityServiceCode (String LBR_CityServiceCode);

	/** Get Service Code (City)	  */
	public String getLBR_CityServiceCode();

    /** Column name lbr_CNPJ */
    public static final String COLUMNNAME_lbr_CNPJ = "lbr_CNPJ";

	/** Set CNPJ.
	  * Used to identify Legal Entities in Brazil
	  */
	public void setlbr_CNPJ (String lbr_CNPJ);

	/** Get CNPJ.
	  * Used to identify Legal Entities in Brazil
	  */
	public String getlbr_CNPJ();

    /** Column name lbr_CPF */
    public static final String COLUMNNAME_lbr_CPF = "lbr_CPF";

	/** Set CPF.
	  * Used to identify individuals in Brazil
	  */
	public void setlbr_CPF (String lbr_CPF);

	/** Get CPF.
	  * Used to identify individuals in Brazil
	  */
	public String getlbr_CPF();

    /** Column name LBR_DPSKey */
    public static final String COLUMNNAME_LBR_DPSKey = "LBR_DPSKey";

	/** Set DPS Key	  */
	public void setLBR_DPSKey (String LBR_DPSKey);

	/** Get DPS Key	  */
	public String getLBR_DPSKey();

    /** Column name LBR_DPSNo */
    public static final String COLUMNNAME_LBR_DPSNo = "LBR_DPSNo";

	/** Set DPS No	  */
	public void setLBR_DPSNo (String LBR_DPSNo);

	/** Get DPS No	  */
	public String getLBR_DPSNo();

    /** Column name LBR_IsXMLValid */
    public static final String COLUMNNAME_LBR_IsXMLValid = "LBR_IsXMLValid";

	/** Set XML Valid	  */
	public void setLBR_IsXMLValid (boolean LBR_IsXMLValid);

	/** Get XML Valid	  */
	public boolean isLBR_IsXMLValid();

    /** Column name LBR_nDFSe */
    public static final String COLUMNNAME_LBR_nDFSe = "LBR_nDFSe";

	/** Set DFS-e Number	  */
	public void setLBR_nDFSe (String LBR_nDFSe);

	/** Get DFS-e Number	  */
	public String getLBR_nDFSe();

    /** Column name lbr_NFeEnv */
    public static final String COLUMNNAME_lbr_NFeEnv = "lbr_NFeEnv";

	/** Set NFe Environment	  */
	public void setlbr_NFeEnv (String lbr_NFeEnv);

	/** Get NFe Environment	  */
	public String getlbr_NFeEnv();

    /** Column name LBR_NFSeDFeEvtType_ID */
    public static final String COLUMNNAME_LBR_NFSeDFeEvtType_ID = "LBR_NFSeDFeEvtType_ID";

	/** Set NFS-e DF-e Event Type	  */
	public void setLBR_NFSeDFeEvtType_ID (int LBR_NFSeDFeEvtType_ID);

	/** Get NFS-e DF-e Event Type	  */
	public int getLBR_NFSeDFeEvtType_ID();

	public org.adempierelbr.model.I_LBR_NFSeDFeEvtType getLBR_NFSeDFeEvtType() throws RuntimeException;

    /** Column name LBR_NFSeDFe_ID */
    public static final String COLUMNNAME_LBR_NFSeDFe_ID = "LBR_NFSeDFe_ID";

	/** Set NFS-e DF-e	  */
	public void setLBR_NFSeDFe_ID (int LBR_NFSeDFe_ID);

	/** Get NFS-e DF-e	  */
	public int getLBR_NFSeDFe_ID();

    /** Column name LBR_NFSeDFeType_ID */
    public static final String COLUMNNAME_LBR_NFSeDFeType_ID = "LBR_NFSeDFeType_ID";

	/** Set NFS-e DF-e Type	  */
	public void setLBR_NFSeDFeType_ID (int LBR_NFSeDFeType_ID);

	/** Get NFS-e DF-e Type	  */
	public int getLBR_NFSeDFeType_ID();

	public org.adempierelbr.model.I_LBR_NFSeDFeType getLBR_NFSeDFeType() throws RuntimeException;

    /** Column name LBR_NFSeDFe_UU */
    public static final String COLUMNNAME_LBR_NFSeDFe_UU = "LBR_NFSeDFe_UU";

	/** Set LBR_NFSeDFe_UU	  */
	public void setLBR_NFSeDFe_UU (String LBR_NFSeDFe_UU);

	/** Get LBR_NFSeDFe_UU	  */
	public String getLBR_NFSeDFe_UU();

    /** Column name LBR_NFSeKey */
    public static final String COLUMNNAME_LBR_NFSeKey = "LBR_NFSeKey";

	/** Set NFSe Key	  */
	public void setLBR_NFSeKey (String LBR_NFSeKey);

	/** Get NFSe Key	  */
	public String getLBR_NFSeKey();

    /** Column name LBR_NSU */
    public static final String COLUMNNAME_LBR_NSU = "LBR_NSU";

	/** Set NSU.
	  * Unic Sequencial Number used on Manifest of Fiscal Documento
	  */
	public void setLBR_NSU (int LBR_NSU);

	/** Get NSU.
	  * Unic Sequencial Number used on Manifest of Fiscal Documento
	  */
	public int getLBR_NSU();

    /** Column name lbr_ServiceCode */
    public static final String COLUMNNAME_lbr_ServiceCode = "lbr_ServiceCode";

	/** Set Service Code.
	  * Service Code used for Nota Fiscal de Servicos Eletronica
	  */
	public void setlbr_ServiceCode (String lbr_ServiceCode);

	/** Get Service Code.
	  * Service Code used for Nota Fiscal de Servicos Eletronica
	  */
	public String getlbr_ServiceCode();

    /** Column name Processed */
    public static final String COLUMNNAME_Processed = "Processed";

	/** Set Processed.
	  * The document has been processed
	  */
	public void setProcessed (boolean Processed);

	/** Get Processed.
	  * The document has been processed
	  */
	public boolean isProcessed();

    /** Column name SeqNo */
    public static final String COLUMNNAME_SeqNo = "SeqNo";

	/** Set Sequence.
	  * Method of ordering records;
 lowest number comes first
	  */
	public void setSeqNo (int SeqNo);

	/** Get Sequence.
	  * Method of ordering records;
 lowest number comes first
	  */
	public int getSeqNo();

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
}
