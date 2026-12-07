package org.kenos.idempiere.lbr.nfe.server;

import java.sql.Timestamp;
import java.util.ArrayList;
import java.util.Calendar;
import java.util.List;
import java.util.Properties;

import org.adempiere.exceptions.AdempiereException;
import org.compiere.model.AdempiereProcessor;
import org.compiere.model.AdempiereProcessor2;
import org.compiere.model.AdempiereProcessorLog;
import org.compiere.model.MClient;
import org.compiere.model.MSchedule;
import org.compiere.model.MSysConfig;
import org.compiere.model.Query;
import org.compiere.util.TimeUtil;
import org.kenos.idempiere.lbr.base.model.SysConfig;

public class DFeProcessor implements AdempiereProcessor, AdempiereProcessor2 {

	private static final int LOG_SIZE = 100;

	public DFeProcessor(Properties ctx, int AD_Client_ID) {
		m_ctx = ctx;
		m_dateLastRun = new Timestamp(System.currentTimeMillis());
		m_dateNextRun = TimeUtil.addMinutess(m_dateLastRun, 1);
		m_AD_Client_ID = AD_Client_ID;
	}	//	DFeProcessor

	private Timestamp m_dateLastRun = null;
	private Timestamp m_dateNextRun = null;
	private Properties m_ctx = null;
	private int m_AD_Client_ID = 0;
	private List<AdempiereProcessorLog> logs = new ArrayList<AdempiereProcessorLog>();

	@Override
	public boolean isIgnoreProcessingTime() {
		return true;
	}

	@Override
	public int getAD_Schedule_ID() {
		return 0;
	}

	@Override
	public int getAD_Client_ID() {
		return m_AD_Client_ID;
	}

	@Override
	public String getName() {
		return MClient.get(m_ctx, m_AD_Client_ID).getName() + " - Processador de DF-e (NF-e)";
	}

	@Override
	public String getDescription() {
		return "DF-e Processor - Processador de DF-e (NF-e)";
	}

	@Override
	public Properties getCtx() {
		return m_ctx;
	}

	@Override
	public String getFrequencyType() {
		return MSchedule.FREQUENCYTYPE_Minute;
	}

	@Override
	public String getScheduleType() {
		return MSchedule.SCHEDULETYPE_Frequency;
	}

	@Override
	public String getCronPattern() {
		return null;
	}

	@Override
	public int getFrequency() {
		return MSysConfig.getIntValue(SysConfig.LBR_DFE_RETRIEVE_INTERVAL, 65, m_AD_Client_ID);
	}

	@Override
	public String getServerID() {
		return "DFe[" + getAD_Client_ID() + "]";
	}

	@Override
	public Timestamp getDateNextRun(boolean requery) {
		return m_dateNextRun;
	}

	@Override
	public void setDateNextRun(Timestamp dateNextWork) {
		m_dateNextRun = dateNextWork;
	}

	@Override
	public Timestamp getDateLastRun() {
		return m_dateLastRun;
	}

	@Override
	public void setDateLastRun(Timestamp dateLastRun) {
		m_dateLastRun = dateLastRun;
	}

	@Override
	public boolean save() {
		return true;
	}

	@Override
	public void saveEx() throws AdempiereException {
		save();
	}

	@Override
	public AdempiereProcessorLog[] getLogs() {
		return logs.toArray(new AdempiereProcessorLog[logs.size()]);
	}	//	getLogs

	public void addLog(AdempiereProcessorLog log) {
		if (logs.size() >= LOG_SIZE)
			logs.remove(0);
		logs.add(log);
	}

	public static List<DFeProcessor> get(Properties ctx) {
		String where = "EXISTS (SELECT 1 FROM LBR_NFConfig c WHERE c.AD_Client_ID=AD_Client.AD_Client_ID AND c.LBR_DFeAutoRetrieve='Y')";
		int[] ids = new Query(ctx, MClient.Table_Name, where, null)
			.setOnlyActiveRecords(true)
			.getIDs();
		List<DFeProcessor> processors = new ArrayList<DFeProcessor>();
		for (Integer AD_Client_ID : ids)
			processors.add(new DFeProcessor(ctx, AD_Client_ID));
		return processors;
	}	//	get

	/**
	 * Checks whether the current hour is within the window configured in
	 * LBR_DFE_ALLOWED_HOURS for the given org. Accepts "8-18" (range, inclusive)
	 * or "5,6,7" (explicit hours). An empty/missing value means always allowed.
	 */
	public static boolean isAllowedHour(int AD_Client_ID, int AD_Org_ID) {
		String value = MSysConfig.getValue(SysConfig.LBR_DFE_ALLOWED_HOURS, "", AD_Client_ID, AD_Org_ID);
		if (value == null || value.trim().isEmpty())
			return true;
		int hour = Calendar.getInstance().get(Calendar.HOUR_OF_DAY);
		value = value.trim();
		if (value.contains("-")) {
			String[] parts = value.split("-", 2);
			int start = Integer.parseInt(parts[0].trim());
			int end   = Integer.parseInt(parts[1].trim());
			return hour >= start && hour <= end;
		}
		for (String h : value.split(",")) {
			if (Integer.parseInt(h.trim()) == hour)
				return true;
		}
		return false;
	}	//	isAllowedHour

	@Override
	public String toString() {
		return "DF-e Processor (NF-e)";
	}	//	toString
}	//	DFeProcessor
