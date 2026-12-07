/******************************************************************************
 * Product: Adempiere ERP & CRM Smart Business Solution                       *
 * Copyright (C) 1999-2006 ComPiere, Inc. All Rights Reserved.                *
 * This program is free software; you can redistribute it and/or modify it    *
 * under the terms version 2 of the GNU General Public License as published   *
 * by the Free Software Foundation. This program is distributed in the hope   *
 * that it will be useful, but WITHOUT ANY WARRANTY; without even the implied *
 * warranty of MERCHANTABILITY or FITNESS FOR A PARTICULAR PURPOSE.           *
 * See the GNU General Public License for more details.                       *
 * You should have received a copy of the GNU General Public License along    *
 * with this program; if not, write to the Free Software Foundation, Inc.,    *
 * 59 Temple Place, Suite 330, Boston, MA 02111-1307 USA.                     *
 * For the text or an alternative of this public license, you may reach us    *
 * ComPiere, Inc., 2620 Augustine Dr. #245, Santa Clara, CA 95054, USA        *
 * or via info@compiere.org or http://www.compiere.org/license.html           *
 *****************************************************************************/
package org.kenos.idempiere.lbr.tax.process;

import java.io.File;
import java.nio.file.Files;
import java.sql.Timestamp;
import java.util.ArrayList;
import java.util.concurrent.atomic.AtomicInteger;
import java.util.logging.Level;

import org.adempierelbr.model.MLBRTaxStatus;
import org.compiere.process.ProcessInfoParameter;
import org.compiere.process.SvrProcess;
import org.kenos.idempiere.lbr.base.model.MLBRTaxClass;

import com.fasterxml.jackson.annotation.JsonIgnoreProperties;
import com.fasterxml.jackson.annotation.JsonProperty;
import com.fasterxml.jackson.databind.ObjectMapper;

/**
 *	Tax Class Update - Update LBR_TaxStatus from JSON file
 *
 *  @author Ricardo Santana <rsantana@kenos.com.br>
 */
public class TaxClassUpdate extends SvrProcess
{
	private String p_FileName = null;
	private int p_LBR_TaxName_ID = 0;
	private Timestamp p_ValidFrom = null;

	/**
	 *  Prepare - e.g., get Parameters.
	 */
	protected void prepare()
	{
		p_LBR_TaxName_ID = getRecord_ID();

		ProcessInfoParameter[] para = getParameter();
		for (int i = 0; i < para.length; i++)
		{
			String name = para[i].getParameterName();
			if (para[i].getParameter() == null)
				;
			else if (name.equals("FileName"))
				p_FileName = para[i].getParameterAsString();
			else if (name.equals("ValidFrom"))
				p_ValidFrom = para[i].getParameterAsTimestamp();
			else
				log.log(Level.SEVERE, "Unknown Parameter: " + name);
		}
	}	//	prepare

	/**
	 *  Perform process.
	 *  @return Message (clear text)
	 *  @throws Exception if not successful
	 */
	protected String doIt() throws Exception
	{
		if (p_FileName == null || p_FileName.trim().length() == 0)
			throw new IllegalArgumentException("@FileName@ @NotFound@");

		if (p_LBR_TaxName_ID <= 0)
			throw new IllegalArgumentException("@LBR_TaxName_ID@ @NotFound@");
		
		if (p_ValidFrom == null)
			p_ValidFrom = new Timestamp(System.currentTimeMillis());

		File file = new File(p_FileName);
		if (!file.exists())
			throw new IllegalArgumentException("@FileName@ @NotFound@: " + p_FileName);

		statusUpdate("Reading JSON file...");

		// Read and parse JSON file
		String jsonContent = new String(Files.readAllBytes(file.toPath()));
		ObjectMapper mapper = new ObjectMapper();
		TaxClassRoot[] taxClasses = mapper.readValue(jsonContent, TaxClassRoot[].class);

		if (taxClasses == null || taxClasses.length == 0)
			throw new IllegalArgumentException("@NoRecordsFound@ in JSON file");

		statusUpdate("Processing " + taxClasses.length + " tax status records...");

		AtomicInteger processed = new AtomicInteger(0);
		AtomicInteger statusCreated = new AtomicInteger(0);
		AtomicInteger statusUpdated = new AtomicInteger(0);
		AtomicInteger classCreated = new AtomicInteger(0);
		AtomicInteger classUpdated = new AtomicInteger(0);

		int total = taxClasses.length;

		for (TaxClassRoot taxClass : taxClasses)
		{
			if (taxClass.getCST() == null || taxClass.getCST().trim().length() == 0)
			{
				log.warning("Skipping record with empty CST");
				continue;
			}

			processTaxStatus(taxClass, statusCreated, statusUpdated, classCreated, classUpdated);

			int progress = processed.incrementAndGet() * 100 / total;
			if (progress % 10 == 0)
				statusUpdate("Processing... " + progress + "%");
		}

		return "@Success@\n" +
			   "Tax Status - Created: " + statusCreated.get() + " | Updated: " + statusUpdated.get() + "\n" +
			   "Tax Class - Created: " + classCreated.get() + " | Updated: " + classUpdated.get();
	}	//	doIt

	/**
	 * Process Tax Status record and its Tax Classes
	 * @param taxClass
	 * @param statusCreated
	 * @param statusUpdated
	 * @param classCreated
	 * @param classUpdated
	 */
	private void processTaxStatus(TaxClassRoot taxClass, AtomicInteger statusCreated, AtomicInteger statusUpdated,
								   AtomicInteger classCreated, AtomicInteger classUpdated)
	{
		String cst = taxClass.getCST();
		String description = taxClass.getDescricaoCST();

		// Search for existing TaxStatus with this name and TaxName
		String whereClause = "LBR_TaxName_ID=? AND Name=?";
		MLBRTaxStatus taxStatus = new org.compiere.model.Query(getCtx(), MLBRTaxStatus.Table_Name, whereClause, get_TrxName())
			.setParameters(p_LBR_TaxName_ID, cst)
			.setOrderBy("Created DESC")
			.first();

		boolean isNew = false;
		if (taxStatus == null)
		{
			taxStatus = new MLBRTaxStatus(getCtx(), 0, get_TrxName());
			taxStatus.setLBR_TaxName_ID(p_LBR_TaxName_ID);
			taxStatus.setName(cst);
			taxStatus.setValidFrom(p_ValidFrom);
			isNew = true;
		}

		// Update fields
		taxStatus.setDescription(description);
		taxStatus.setIsActive(true);

		// Save
		if (taxStatus.save())
		{
			if (isNew)
				statusCreated.incrementAndGet();
			else
				statusUpdated.incrementAndGet();

			// Process Tax Classes (classificacoesTributarias)
			ArrayList<ClassificacaoTributaria> classificacoes = taxClass.getClassificacoesTributarias();
			if (classificacoes != null && !classificacoes.isEmpty())
			{
				for (ClassificacaoTributaria classificacao : classificacoes)
				{
					if (classificacao.getcClassTrib() == null || classificacao.getcClassTrib().trim().length() == 0)
					{
						log.warning("Skipping classificacao with empty cClassTrib for CST: " + cst);
						continue;
					}

					processTaxClass(taxStatus.getLBR_TaxStatus_ID(), classificacao, classCreated, classUpdated);
				}
			}
		}
		else
		{
			log.warning("Failed to save TaxStatus: " + cst);
		}
	}	//	processTaxStatus

	/**
	 * Process Tax Class record
	 * @param taxStatusID
	 * @param classificacao
	 * @param created
	 * @param updated
	 */
	private void processTaxClass(int taxStatusID, ClassificacaoTributaria classificacao,
								  AtomicInteger created, AtomicInteger updated)
	{
		String value = classificacao.getcClassTrib();
		String name = classificacao.getDescricaoClassTrib();

		// Search for existing TaxClass with this value and TaxStatus
		String whereClause = "LBR_TaxStatus_ID=? AND Value=?";
		MLBRTaxClass taxClass = new org.compiere.model.Query(getCtx(), MLBRTaxClass.Table_Name, whereClause, get_TrxName())
			.setParameters(taxStatusID, value)
			.setOrderBy("Created DESC")
			.first();

		boolean isNew = false;
		if (taxClass == null)
		{
			taxClass = new MLBRTaxClass(getCtx(), 0, get_TrxName());
			taxClass.setLBR_TaxStatus_ID(taxStatusID);
			taxClass.setValue(value);
			isNew = true;
		}

		// Update fields
		taxClass.setName(name);
		taxClass.setIsActive(true);

		// Save
		if (taxClass.save())
		{
			if (isNew)
				created.incrementAndGet();
			else
				updated.incrementAndGet();
		}
		else
		{
			log.warning("Failed to save TaxClass: " + value);
		}
	}	//	processTaxClass

}	//	TaxClassUpdate

/**
 * Root class for Tax Classification JSON structure
 */
@JsonIgnoreProperties(ignoreUnknown = true)
class TaxClassRoot
{
	@JsonProperty("CST")
	private String cst;

	@JsonProperty("DescricaoCST")
	private String descricaoCST;

	@JsonProperty("IndIBSCBS")
	private Boolean indIBSCBS;

	@JsonProperty("IndRedBC")
	private Boolean indRedBC;

	@JsonProperty("IndRedAliq")
	private Boolean indRedAliq;

	@JsonProperty("IndTransfCred")
	private Boolean indTransfCred;

	@JsonProperty("IndDif")
	private Boolean indDif;

	@JsonProperty("IndAjusteCompet")
	private Boolean indAjusteCompet;

	@JsonProperty("IndIBSCBSMono")
	private Boolean indIBSCBSMono;

	@JsonProperty("IndCredPresIBSZFM")
	private Boolean indCredPresIBSZFM;

	@JsonProperty("classificacoesTributarias")
	private ArrayList<ClassificacaoTributaria> classificacoesTributarias;

	public String getCST() {
		return cst;
	}

	public void setCST(String cst) {
		this.cst = cst;
	}

	public String getDescricaoCST() {
		return descricaoCST;
	}

	public void setDescricaoCST(String descricaoCST) {
		this.descricaoCST = descricaoCST;
	}

	public Boolean getIndIBSCBS() {
		return indIBSCBS;
	}

	public void setIndIBSCBS(Boolean indIBSCBS) {
		this.indIBSCBS = indIBSCBS;
	}

	public Boolean getIndRedBC() {
		return indRedBC;
	}

	public void setIndRedBC(Boolean indRedBC) {
		this.indRedBC = indRedBC;
	}

	public Boolean getIndRedAliq() {
		return indRedAliq;
	}

	public void setIndRedAliq(Boolean indRedAliq) {
		this.indRedAliq = indRedAliq;
	}

	public Boolean getIndTransfCred() {
		return indTransfCred;
	}

	public void setIndTransfCred(Boolean indTransfCred) {
		this.indTransfCred = indTransfCred;
	}

	public Boolean getIndDif() {
		return indDif;
	}

	public void setIndDif(Boolean indDif) {
		this.indDif = indDif;
	}

	public Boolean getIndAjusteCompet() {
		return indAjusteCompet;
	}

	public void setIndAjusteCompet(Boolean indAjusteCompet) {
		this.indAjusteCompet = indAjusteCompet;
	}

	public Boolean getIndIBSCBSMono() {
		return indIBSCBSMono;
	}

	public void setIndIBSCBSMono(Boolean indIBSCBSMono) {
		this.indIBSCBSMono = indIBSCBSMono;
	}

	public Boolean getIndCredPresIBSZFM() {
		return indCredPresIBSZFM;
	}

	public void setIndCredPresIBSZFM(Boolean indCredPresIBSZFM) {
		this.indCredPresIBSZFM = indCredPresIBSZFM;
	}

	public ArrayList<ClassificacaoTributaria> getClassificacoesTributarias() {
		return classificacoesTributarias;
	}

	public void setClassificacoesTributarias(ArrayList<ClassificacaoTributaria> classificacoesTributarias) {
		this.classificacoesTributarias = classificacoesTributarias;
	}
}	//	TaxClassRoot

/**
 * Classification Tributaria nested class
 */
@JsonIgnoreProperties(ignoreUnknown = true)
class ClassificacaoTributaria
{
	@JsonProperty("cClassTrib")
	private String cClassTrib;

	@JsonProperty("DescricaoClassTrib")
	private String descricaoClassTrib;

	@JsonProperty("pRedIBS")
	private Double pRedIBS;

	@JsonProperty("pRedCBS")
	private Double pRedCBS;

	// Additional fields can be added here when needed

	public String getcClassTrib() {
		return cClassTrib;
	}

	public void setcClassTrib(String cClassTrib) {
		this.cClassTrib = cClassTrib;
	}

	public String getDescricaoClassTrib() {
		return descricaoClassTrib;
	}

	public void setDescricaoClassTrib(String descricaoClassTrib) {
		this.descricaoClassTrib = descricaoClassTrib;
	}

	public Double getpRedIBS() {
		return pRedIBS;
	}

	public void setpRedIBS(Double pRedIBS) {
		this.pRedIBS = pRedIBS;
	}

	public Double getpRedCBS() {
		return pRedCBS;
	}

	public void setpRedCBS(Double pRedCBS) {
		this.pRedCBS = pRedCBS;
	}
}	//	ClassificacaoTributaria
