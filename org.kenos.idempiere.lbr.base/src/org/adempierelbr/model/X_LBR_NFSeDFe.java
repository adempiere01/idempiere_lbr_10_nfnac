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

import java.math.BigDecimal;
import java.sql.ResultSet;
import java.sql.Timestamp;
import java.util.Properties;
import org.compiere.model.*;
import org.compiere.util.Env;

/** Generated Model for LBR_NFSeDFe
 *  @author iDempiere (generated) 
 *  @version Release 6.2 - $Id$ */
public class X_LBR_NFSeDFe extends PO implements I_LBR_NFSeDFe, I_Persistent 
{

	/**
	 *
	 */
	private static final long serialVersionUID = 20260303L;

    /** Standard Constructor */
    public X_LBR_NFSeDFe (Properties ctx, int LBR_NFSeDFe_ID, String trxName)
    {
      super (ctx, LBR_NFSeDFe_ID, trxName);
      /** if (LBR_NFSeDFe_ID == 0)
        {
			setIsReconciled (false);
// N
			setLBR_NFSeDFe_ID (0);
			setLBR_NSU (0);
			setProcessed (false);
        } */
    }

    /** Load Constructor */
    public X_LBR_NFSeDFe (Properties ctx, ResultSet rs, String trxName)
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
      StringBuffer sb = new StringBuffer ("X_LBR_NFSeDFe[")
        .append(get_ID()).append("]");
      return sb.toString();
    }

	/** Set BP Name.
		@param BPName BP Name	  */
	public void setBPName (String BPName)
	{
		set_ValueNoCheck (COLUMNNAME_BPName, BPName);
	}

	/** Get BP Name.
		@return BP Name	  */
	public String getBPName () 
	{
		return (String)get_Value(COLUMNNAME_BPName);
	}

	/** Set Document Date.
		@param DateDoc 
		Date of the Document
	  */
	public void setDateDoc (Timestamp DateDoc)
	{
		set_Value (COLUMNNAME_DateDoc, DateDoc);
	}

	/** Get Document Date.
		@return Date of the Document
	  */
	public Timestamp getDateDoc () 
	{
		return (Timestamp)get_Value(COLUMNNAME_DateDoc);
	}

	/** Set Transaction Date.
		@param DateTrx 
		Transaction Date
	  */
	public void setDateTrx (Timestamp DateTrx)
	{
		set_ValueNoCheck (COLUMNNAME_DateTrx, DateTrx);
	}

	/** Get Transaction Date.
		@return Transaction Date
	  */
	public Timestamp getDateTrx () 
	{
		return (Timestamp)get_Value(COLUMNNAME_DateTrx);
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

	/** Set Document No.
		@param DocumentNo 
		Document sequence number of the document
	  */
	public void setDocumentNo (String DocumentNo)
	{
		set_ValueNoCheck (COLUMNNAME_DocumentNo, DocumentNo);
	}

	/** Get Document No.
		@return Document sequence number of the document
	  */
	public String getDocumentNo () 
	{
		return (String)get_Value(COLUMNNAME_DocumentNo);
	}

	/** Set Document Note.
		@param DocumentNote 
		Additional information for a Document
	  */
	public void setDocumentNote (String DocumentNote)
	{
		set_ValueNoCheck (COLUMNNAME_DocumentNote, DocumentNote);
	}

	/** Get Document Note.
		@return Additional information for a Document
	  */
	public String getDocumentNote () 
	{
		return (String)get_Value(COLUMNNAME_DocumentNote);
	}

	/** Set Grand Total.
		@param GrandTotal 
		Total amount of document
	  */
	public void setGrandTotal (BigDecimal GrandTotal)
	{
		set_ValueNoCheck (COLUMNNAME_GrandTotal, GrandTotal);
	}

	/** Get Grand Total.
		@return Total amount of document
	  */
	public BigDecimal getGrandTotal () 
	{
		BigDecimal bd = (BigDecimal)get_Value(COLUMNNAME_GrandTotal);
		if (bd == null)
			 return Env.ZERO;
		return bd;
	}

	/** Set Reconciled.
		@param IsReconciled 
		Payment is reconciled with bank statement
	  */
	public void setIsReconciled (boolean IsReconciled)
	{
		set_Value (COLUMNNAME_IsReconciled, Boolean.valueOf(IsReconciled));
	}

	/** Get Reconciled.
		@return Payment is reconciled with bank statement
	  */
	public boolean isReconciled () 
	{
		Object oo = get_Value(COLUMNNAME_IsReconciled);
		if (oo != null) 
		{
			 if (oo instanceof Boolean) 
				 return ((Boolean)oo).booleanValue(); 
			return "Y".equals(oo);
		}
		return false;
	}

	/** Set Sales Transaction.
		@param IsSOTrx 
		This is a Sales Transaction
	  */
	public void setIsSOTrx (boolean IsSOTrx)
	{
		set_ValueNoCheck (COLUMNNAME_IsSOTrx, Boolean.valueOf(IsSOTrx));
	}

	/** Get Sales Transaction.
		@return This is a Sales Transaction
	  */
	public boolean isSOTrx () 
	{
		Object oo = get_Value(COLUMNNAME_IsSOTrx);
		if (oo != null) 
		{
			 if (oo instanceof Boolean) 
				 return ((Boolean)oo).booleanValue(); 
			return "Y".equals(oo);
		}
		return false;
	}

	/** Set CCM.
		@param lbr_CCM 
		City Identification Code used in Brazil (City Tax ID)
	  */
	public void setlbr_CCM (String lbr_CCM)
	{
		set_Value (COLUMNNAME_lbr_CCM, lbr_CCM);
	}

	/** Get CCM.
		@return City Identification Code used in Brazil (City Tax ID)
	  */
	public String getlbr_CCM () 
	{
		return (String)get_Value(COLUMNNAME_lbr_CCM);
	}

	/** Set City Code Executed.
		@param LBR_CityCodeExecuted City Code Executed	  */
	public void setLBR_CityCodeExecuted (String LBR_CityCodeExecuted)
	{
		set_Value (COLUMNNAME_LBR_CityCodeExecuted, LBR_CityCodeExecuted);
	}

	/** Get City Code Executed.
		@return City Code Executed	  */
	public String getLBR_CityCodeExecuted () 
	{
		return (String)get_Value(COLUMNNAME_LBR_CityCodeExecuted);
	}

	/** Set City Code Tax Due.
		@param LBR_CityCodeTaxDue City Code Tax Due	  */
	public void setLBR_CityCodeTaxDue (String LBR_CityCodeTaxDue)
	{
		set_Value (COLUMNNAME_LBR_CityCodeTaxDue, LBR_CityCodeTaxDue);
	}

	/** Get City Code Tax Due.
		@return City Code Tax Due	  */
	public String getLBR_CityCodeTaxDue () 
	{
		return (String)get_Value(COLUMNNAME_LBR_CityCodeTaxDue);
	}

	/** Set Service Code (City).
		@param LBR_CityServiceCode Service Code (City)	  */
	public void setLBR_CityServiceCode (String LBR_CityServiceCode)
	{
		set_Value (COLUMNNAME_LBR_CityServiceCode, LBR_CityServiceCode);
	}

	/** Get Service Code (City).
		@return Service Code (City)	  */
	public String getLBR_CityServiceCode () 
	{
		return (String)get_Value(COLUMNNAME_LBR_CityServiceCode);
	}

	/** Set CNPJ.
		@param lbr_CNPJ 
		Used to identify Legal Entities in Brazil
	  */
	public void setlbr_CNPJ (String lbr_CNPJ)
	{
		set_Value (COLUMNNAME_lbr_CNPJ, lbr_CNPJ);
	}

	/** Get CNPJ.
		@return Used to identify Legal Entities in Brazil
	  */
	public String getlbr_CNPJ () 
	{
		return (String)get_Value(COLUMNNAME_lbr_CNPJ);
	}

	/** Set CPF.
		@param lbr_CPF 
		Used to identify individuals in Brazil
	  */
	public void setlbr_CPF (String lbr_CPF)
	{
		set_Value (COLUMNNAME_lbr_CPF, lbr_CPF);
	}

	/** Get CPF.
		@return Used to identify individuals in Brazil
	  */
	public String getlbr_CPF () 
	{
		return (String)get_Value(COLUMNNAME_lbr_CPF);
	}

	/** Set DPS Key.
		@param LBR_DPSKey DPS Key	  */
	public void setLBR_DPSKey (String LBR_DPSKey)
	{
		set_Value (COLUMNNAME_LBR_DPSKey, LBR_DPSKey);
	}

	/** Get DPS Key.
		@return DPS Key	  */
	public String getLBR_DPSKey () 
	{
		return (String)get_Value(COLUMNNAME_LBR_DPSKey);
	}

	/** Set DPS No.
		@param LBR_DPSNo DPS No	  */
	public void setLBR_DPSNo (String LBR_DPSNo)
	{
		set_Value (COLUMNNAME_LBR_DPSNo, LBR_DPSNo);
	}

	/** Get DPS No.
		@return DPS No	  */
	public String getLBR_DPSNo () 
	{
		return (String)get_Value(COLUMNNAME_LBR_DPSNo);
	}

	/** Set XML Valid.
		@param LBR_IsXMLValid XML Valid	  */
	public void setLBR_IsXMLValid (boolean LBR_IsXMLValid)
	{
		set_Value (COLUMNNAME_LBR_IsXMLValid, Boolean.valueOf(LBR_IsXMLValid));
	}

	/** Get XML Valid.
		@return XML Valid	  */
	public boolean isLBR_IsXMLValid () 
	{
		Object oo = get_Value(COLUMNNAME_LBR_IsXMLValid);
		if (oo != null) 
		{
			 if (oo instanceof Boolean) 
				 return ((Boolean)oo).booleanValue(); 
			return "Y".equals(oo);
		}
		return false;
	}

	/** Set DFS-e Number.
		@param LBR_nDFSe DFS-e Number	  */
	public void setLBR_nDFSe (String LBR_nDFSe)
	{
		set_Value (COLUMNNAME_LBR_nDFSe, LBR_nDFSe);
	}

	/** Get DFS-e Number.
		@return DFS-e Number	  */
	public String getLBR_nDFSe () 
	{
		return (String)get_Value(COLUMNNAME_LBR_nDFSe);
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

	public org.adempierelbr.model.I_LBR_NFSeDFeEvtType getLBR_NFSeDFeEvtType() throws RuntimeException
    {
		return (org.adempierelbr.model.I_LBR_NFSeDFeEvtType)MTable.get(getCtx(), org.adempierelbr.model.I_LBR_NFSeDFeEvtType.Table_Name)
			.getPO(getLBR_NFSeDFeEvtType_ID(), get_TrxName());	}

	/** Set NFS-e DF-e Event Type.
		@param LBR_NFSeDFeEvtType_ID NFS-e DF-e Event Type	  */
	public void setLBR_NFSeDFeEvtType_ID (int LBR_NFSeDFeEvtType_ID)
	{
		if (LBR_NFSeDFeEvtType_ID < 1) 
			set_ValueNoCheck (COLUMNNAME_LBR_NFSeDFeEvtType_ID, null);
		else 
			set_ValueNoCheck (COLUMNNAME_LBR_NFSeDFeEvtType_ID, Integer.valueOf(LBR_NFSeDFeEvtType_ID));
	}

	/** Get NFS-e DF-e Event Type.
		@return NFS-e DF-e Event Type	  */
	public int getLBR_NFSeDFeEvtType_ID () 
	{
		Integer ii = (Integer)get_Value(COLUMNNAME_LBR_NFSeDFeEvtType_ID);
		if (ii == null)
			 return 0;
		return ii.intValue();
	}

	/** Set NFS-e DF-e.
		@param LBR_NFSeDFe_ID NFS-e DF-e	  */
	public void setLBR_NFSeDFe_ID (int LBR_NFSeDFe_ID)
	{
		if (LBR_NFSeDFe_ID < 1) 
			set_ValueNoCheck (COLUMNNAME_LBR_NFSeDFe_ID, null);
		else 
			set_ValueNoCheck (COLUMNNAME_LBR_NFSeDFe_ID, Integer.valueOf(LBR_NFSeDFe_ID));
	}

	/** Get NFS-e DF-e.
		@return NFS-e DF-e	  */
	public int getLBR_NFSeDFe_ID () 
	{
		Integer ii = (Integer)get_Value(COLUMNNAME_LBR_NFSeDFe_ID);
		if (ii == null)
			 return 0;
		return ii.intValue();
	}

	public org.adempierelbr.model.I_LBR_NFSeDFeType getLBR_NFSeDFeType() throws RuntimeException
    {
		return (org.adempierelbr.model.I_LBR_NFSeDFeType)MTable.get(getCtx(), org.adempierelbr.model.I_LBR_NFSeDFeType.Table_Name)
			.getPO(getLBR_NFSeDFeType_ID(), get_TrxName());	}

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

	/** Set LBR_NFSeDFe_UU.
		@param LBR_NFSeDFe_UU LBR_NFSeDFe_UU	  */
	public void setLBR_NFSeDFe_UU (String LBR_NFSeDFe_UU)
	{
		set_ValueNoCheck (COLUMNNAME_LBR_NFSeDFe_UU, LBR_NFSeDFe_UU);
	}

	/** Get LBR_NFSeDFe_UU.
		@return LBR_NFSeDFe_UU	  */
	public String getLBR_NFSeDFe_UU () 
	{
		return (String)get_Value(COLUMNNAME_LBR_NFSeDFe_UU);
	}

	/** Set NFSe Key.
		@param LBR_NFSeKey NFSe Key	  */
	public void setLBR_NFSeKey (String LBR_NFSeKey)
	{
		set_Value (COLUMNNAME_LBR_NFSeKey, LBR_NFSeKey);
	}

	/** Get NFSe Key.
		@return NFSe Key	  */
	public String getLBR_NFSeKey () 
	{
		return (String)get_Value(COLUMNNAME_LBR_NFSeKey);
	}

	/** Set NSU.
		@param LBR_NSU 
		Unic Sequencial Number used on Manifest of Fiscal Documento
	  */
	public void setLBR_NSU (int LBR_NSU)
	{
		set_Value (COLUMNNAME_LBR_NSU, Integer.valueOf(LBR_NSU));
	}

	/** Get NSU.
		@return Unic Sequencial Number used on Manifest of Fiscal Documento
	  */
	public int getLBR_NSU () 
	{
		Integer ii = (Integer)get_Value(COLUMNNAME_LBR_NSU);
		if (ii == null)
			 return 0;
		return ii.intValue();
	}

	/** Set Service Code.
		@param lbr_ServiceCode 
		Service Code used for Nota Fiscal de Servicos Eletronica
	  */
	public void setlbr_ServiceCode (String lbr_ServiceCode)
	{
		set_Value (COLUMNNAME_lbr_ServiceCode, lbr_ServiceCode);
	}

	/** Get Service Code.
		@return Service Code used for Nota Fiscal de Servicos Eletronica
	  */
	public String getlbr_ServiceCode () 
	{
		return (String)get_Value(COLUMNNAME_lbr_ServiceCode);
	}

	/** Set Processed.
		@param Processed 
		The document has been processed
	  */
	public void setProcessed (boolean Processed)
	{
		set_Value (COLUMNNAME_Processed, Boolean.valueOf(Processed));
	}

	/** Get Processed.
		@return The document has been processed
	  */
	public boolean isProcessed () 
	{
		Object oo = get_Value(COLUMNNAME_Processed);
		if (oo != null) 
		{
			 if (oo instanceof Boolean) 
				 return ((Boolean)oo).booleanValue(); 
			return "Y".equals(oo);
		}
		return false;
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
}