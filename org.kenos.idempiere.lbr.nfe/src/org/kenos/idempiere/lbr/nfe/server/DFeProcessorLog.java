package org.kenos.idempiere.lbr.nfe.server;

import java.sql.Timestamp;

import org.compiere.model.AdempiereProcessorLog;
import org.compiere.process.ProcessInfo;

public class DFeProcessorLog implements AdempiereProcessorLog {

	public DFeProcessorLog(String summary, boolean isError) {
		setSummary(summary);
		setIsError(isError);
		setCreated(new Timestamp(System.currentTimeMillis()));
	}

	public DFeProcessorLog(ProcessInfo pi) {
		this(pi.getSummary(), pi.isError());
	}	//	DFeProcessorLog
	
	Timestamp created;
	String summary;
	String description;
	Boolean error;
	String reference;
	String txtMsg;
	
	@Override
	public Timestamp getCreated() {
		return created;
	}

	@Override
	public String getSummary() {
		return summary;
	}

	@Override
	public String getDescription() {
		return description;
	}

	@Override
	public boolean isError() {
		return error;
	}

	@Override
	public String getReference() {
		return reference;
	}

	@Override
	public String getTextMsg() {
		return txtMsg;
	}

	public void setCreated(Timestamp created) {
		this.created = created;
	}

	public void setSummary(String summary) {
		this.summary = summary;
	}

	public void setDescription(String description) {
		this.description = description;
	}

	public void setIsError(Boolean error) {
		this.error = error;
	}

	public void setReference(String reference) {
		this.reference = reference;
	}

	public void setTxtMsg(String txtMsg) {
		this.txtMsg = txtMsg;
	}
}	//	BankSlipProcessorLog
