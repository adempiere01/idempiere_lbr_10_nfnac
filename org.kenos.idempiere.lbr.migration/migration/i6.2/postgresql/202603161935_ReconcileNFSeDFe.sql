-- Mar 16, 2026, 6:18:56 PM BRT
INSERT INTO AD_Process (AD_Process_ID,AD_Client_ID,AD_Org_ID,IsActive,Created,CreatedBy,Updated,UpdatedBy,Name,Description,IsReport,Value,IsDirectPrint,Classname,AccessLevel,EntityType,Statistic_Count,Statistic_Seconds,IsBetaFunctionality,IsServerProcess,ShowHelp,CopyFromProcess,AD_Process_UU,AllowMultipleExecution) VALUES (1120352,0,0,'Y',TO_TIMESTAMP('2026-03-16 18:18:55','YYYY-MM-DD HH24:MI:SS'),100,TO_TIMESTAMP('2026-03-16 18:18:55','YYYY-MM-DD HH24:MI:SS'),100,'Reconcile NFSe DFe','Link existing unreconciled DFe records to MLBRNotaFiscal','N','LBR_ReconcileNFSeDFe','N','org.kenos.idempiere.lbr.nfse.process.ReconcileNFSeDFe','3','LBRA',0,0,'N','Y','Y','N','33533871-23e9-4a45-a2d5-df1c0aa12903','P')
;

-- Mar 16, 2026, 6:20:58 PM BRT
INSERT INTO AD_Process_Para (AD_Process_Para_ID,AD_Client_ID,AD_Org_ID,IsActive,Created,CreatedBy,Updated,UpdatedBy,Name,Description,Help,AD_Process_ID,SeqNo,AD_Reference_ID,IsRange,FieldLength,IsMandatory,ColumnName,IsCentrallyMaintained,EntityType,AD_Element_ID,AD_Process_Para_UU,IsEncrypted) VALUES (1120691,0,0,'Y',TO_TIMESTAMP('2026-03-16 18:20:58','YYYY-MM-DD HH24:MI:SS'),100,TO_TIMESTAMP('2026-03-16 18:20:58','YYYY-MM-DD HH24:MI:SS'),100,'Organization','Organizational entity within client','An organization is a unit of your client or legal entity - examples are store, department. You can share data between organizations.',1120352,10,19,'N',0,'N','AD_Org_ID','Y','U',113,'ec8bb426-3329-495a-9fa0-b9108d7adcb0','N')
;

-- Mar 16, 2026, 6:23:04 PM BRT
INSERT INTO AD_Process_Para (AD_Process_Para_ID,AD_Client_ID,AD_Org_ID,IsActive,Created,CreatedBy,Updated,UpdatedBy,Name,Description,Help,AD_Process_ID,SeqNo,AD_Reference_ID,IsRange,FieldLength,IsMandatory,ColumnName,IsCentrallyMaintained,EntityType,AD_Element_ID,AD_Process_Para_UU,IsEncrypted) VALUES (1120692,0,0,'Y',TO_TIMESTAMP('2026-03-16 18:23:04','YYYY-MM-DD HH24:MI:SS'),100,TO_TIMESTAMP('2026-03-16 18:23:04','YYYY-MM-DD HH24:MI:SS'),100,'Document Date','Date of the Document','The Document Date indicates the date the document was generated.  It may or may not be the same as the accounting date.',1120352,20,15,'Y',0,'N','DateDoc','Y','U',265,'96c91b4e-b16c-48b5-a067-563ffd0c7b65','N')
;

-- Mar 16, 2026, 6:26:44 PM BRT
INSERT INTO AD_Process_Para (AD_Process_Para_ID,AD_Client_ID,AD_Org_ID,IsActive,Created,CreatedBy,Updated,UpdatedBy,Name,AD_Process_ID,SeqNo,AD_Reference_ID,IsRange,FieldLength,IsMandatory,ColumnName,IsCentrallyMaintained,EntityType,AD_Process_Para_UU,IsEncrypted) VALUES (1120693,0,0,'Y',TO_TIMESTAMP('2026-03-16 18:26:44','YYYY-MM-DD HH24:MI:SS'),100,TO_TIMESTAMP('2026-03-16 18:26:44','YYYY-MM-DD HH24:MI:SS'),100,'lbr_NFeEnv',1120352,30,10,'N',0,'N','lbr_NFeEnv','N','U','c3a685e9-6d20-49a3-8bf9-ab497064fb83','N')
;

-- Mar 16, 2026, 6:28:30 PM BRT
INSERT INTO AD_Process_Para (AD_Process_Para_ID,AD_Client_ID,AD_Org_ID,IsActive,Created,CreatedBy,Updated,UpdatedBy,Name,AD_Process_ID,SeqNo,AD_Reference_ID,IsRange,FieldLength,IsMandatory,ColumnName,IsCentrallyMaintained,EntityType,AD_Process_Para_UU,IsEncrypted) VALUES (1120694,0,0,'Y',TO_TIMESTAMP('2026-03-16 18:28:29','YYYY-MM-DD HH24:MI:SS'),100,TO_TIMESTAMP('2026-03-16 18:28:29','YYYY-MM-DD HH24:MI:SS'),100,'LBR_DPSNo',1120352,40,10,'N',0,'N','LBR_DPSNo','N','U','6bba1405-2124-4233-850d-e198a14e818e','N')
;

-- 16 de mar de 2026 19:34:50 BRT
INSERT INTO AD_Menu (AD_Menu_ID,Name,"action",AD_Client_ID,AD_Org_ID,IsActive,Created,CreatedBy,Updated,UpdatedBy,IsSummary,AD_Process_ID,IsSOTrx,IsReadOnly,EntityType,IsCentrallyMaintained,AD_Menu_UU) VALUES (1120461,'Reconcile NFSe DFe','P',0,0,'Y',TO_TIMESTAMP('2026-03-16 19:34:49','YYYY-MM-DD HH24:MI:SS'),100,TO_TIMESTAMP('2026-03-16 19:34:49','YYYY-MM-DD HH24:MI:SS'),100,'N',1120352,'Y','N','U','Y','821b9f92-7f7c-4b20-a230-3c2ce3fb9426')
;

-- 16 de mar de 2026 19:34:50 BRT
INSERT INTO AD_TreeNodeMM (AD_Client_ID,AD_Org_ID, IsActive,Created,CreatedBy,Updated,UpdatedBy, AD_Tree_ID, Node_ID, Parent_ID, SeqNo, AD_TreeNodeMM_UU) SELECT t.AD_Client_ID, 0, 'Y', statement_timestamp(), 100, statement_timestamp(), 100,t.AD_Tree_ID, 1120461, 0, 999, Generate_UUID() FROM AD_Tree t WHERE t.AD_Client_ID=0 AND t.IsActive='Y' AND t.IsAllNodes='Y' AND t.TreeType='MM' AND NOT EXISTS (SELECT * FROM AD_TreeNodeMM e WHERE e.AD_Tree_ID=t.AD_Tree_ID AND Node_ID=1120461)
;

-- 16 de mar de 2026 19:35:02 BRT
UPDATE AD_TreeNodeMM SET Parent_ID=0, SeqNo=0, Updated=statement_timestamp() WHERE AD_Tree_ID=10 AND Node_ID=218
;

-- 16 de mar de 2026 19:35:02 BRT
UPDATE AD_TreeNodeMM SET Parent_ID=0, SeqNo=1, Updated=statement_timestamp() WHERE AD_Tree_ID=10 AND Node_ID=153
;

-- 16 de mar de 2026 19:35:02 BRT
UPDATE AD_TreeNodeMM SET Parent_ID=0, SeqNo=2, Updated=statement_timestamp() WHERE AD_Tree_ID=10 AND Node_ID=263
;

-- 16 de mar de 2026 19:35:02 BRT
UPDATE AD_TreeNodeMM SET Parent_ID=0, SeqNo=3, Updated=statement_timestamp() WHERE AD_Tree_ID=10 AND Node_ID=166
;

-- 16 de mar de 2026 19:35:02 BRT
UPDATE AD_TreeNodeMM SET Parent_ID=0, SeqNo=4, Updated=statement_timestamp() WHERE AD_Tree_ID=10 AND Node_ID=203
;

-- 16 de mar de 2026 19:35:02 BRT
UPDATE AD_TreeNodeMM SET Parent_ID=0, SeqNo=5, Updated=statement_timestamp() WHERE AD_Tree_ID=10 AND Node_ID=53242
;

-- 16 de mar de 2026 19:35:02 BRT
UPDATE AD_TreeNodeMM SET Parent_ID=0, SeqNo=6, Updated=statement_timestamp() WHERE AD_Tree_ID=10 AND Node_ID=1120359
;

-- 16 de mar de 2026 19:35:02 BRT
UPDATE AD_TreeNodeMM SET Parent_ID=0, SeqNo=7, Updated=statement_timestamp() WHERE AD_Tree_ID=10 AND Node_ID=236
;

-- 16 de mar de 2026 19:35:02 BRT
UPDATE AD_TreeNodeMM SET Parent_ID=0, SeqNo=8, Updated=statement_timestamp() WHERE AD_Tree_ID=10 AND Node_ID=183
;

-- 16 de mar de 2026 19:35:02 BRT
UPDATE AD_TreeNodeMM SET Parent_ID=0, SeqNo=9, Updated=statement_timestamp() WHERE AD_Tree_ID=10 AND Node_ID=160
;

-- 16 de mar de 2026 19:35:02 BRT
UPDATE AD_TreeNodeMM SET Parent_ID=0, SeqNo=10, Updated=statement_timestamp() WHERE AD_Tree_ID=10 AND Node_ID=278
;

-- 16 de mar de 2026 19:35:02 BRT
UPDATE AD_TreeNodeMM SET Parent_ID=0, SeqNo=11, Updated=statement_timestamp() WHERE AD_Tree_ID=10 AND Node_ID=345
;

-- 16 de mar de 2026 19:35:02 BRT
UPDATE AD_TreeNodeMM SET Parent_ID=0, SeqNo=12, Updated=statement_timestamp() WHERE AD_Tree_ID=10 AND Node_ID=53296
;

-- 16 de mar de 2026 19:35:02 BRT
UPDATE AD_TreeNodeMM SET Parent_ID=0, SeqNo=13, Updated=statement_timestamp() WHERE AD_Tree_ID=10 AND Node_ID=53014
;

-- 16 de mar de 2026 19:35:02 BRT
UPDATE AD_TreeNodeMM SET Parent_ID=0, SeqNo=14, Updated=statement_timestamp() WHERE AD_Tree_ID=10 AND Node_ID=53108
;

-- 16 de mar de 2026 19:35:02 BRT
UPDATE AD_TreeNodeMM SET Parent_ID=0, SeqNo=15, Updated=statement_timestamp() WHERE AD_Tree_ID=10 AND Node_ID=1000000
;

-- 16 de mar de 2026 19:35:02 BRT
UPDATE AD_TreeNodeMM SET Parent_ID=1120451, SeqNo=0, Updated=statement_timestamp() WHERE AD_Tree_ID=10 AND Node_ID=1120449
;

-- 16 de mar de 2026 19:35:02 BRT
UPDATE AD_TreeNodeMM SET Parent_ID=1120451, SeqNo=1, Updated=statement_timestamp() WHERE AD_Tree_ID=10 AND Node_ID=1120450
;

-- 16 de mar de 2026 19:35:02 BRT
UPDATE AD_TreeNodeMM SET Parent_ID=1120451, SeqNo=2, Updated=statement_timestamp() WHERE AD_Tree_ID=10 AND Node_ID=1120458
;

-- 16 de mar de 2026 19:35:02 BRT
UPDATE AD_TreeNodeMM SET Parent_ID=1120451, SeqNo=3, Updated=statement_timestamp() WHERE AD_Tree_ID=10 AND Node_ID=1120459
;

-- 16 de mar de 2026 19:35:02 BRT
UPDATE AD_TreeNodeMM SET Parent_ID=1120451, SeqNo=4, Updated=statement_timestamp() WHERE AD_Tree_ID=10 AND Node_ID=1120460
;

-- 16 de mar de 2026 19:35:02 BRT
UPDATE AD_TreeNodeMM SET Parent_ID=1120451, SeqNo=5, Updated=statement_timestamp() WHERE AD_Tree_ID=10 AND Node_ID=1120461
;

-- 16 de mar de 2026 19:35:05 BRT
UPDATE AD_TreeNodeMM SET Parent_ID=1000000, SeqNo=0, Updated=statement_timestamp() WHERE AD_Tree_ID=10 AND Node_ID=1000001
;

-- 16 de mar de 2026 19:35:05 BRT
UPDATE AD_TreeNodeMM SET Parent_ID=1000000, SeqNo=1, Updated=statement_timestamp() WHERE AD_Tree_ID=10 AND Node_ID=1000008
;

-- 16 de mar de 2026 19:35:05 BRT
UPDATE AD_TreeNodeMM SET Parent_ID=1000000, SeqNo=2, Updated=statement_timestamp() WHERE AD_Tree_ID=10 AND Node_ID=1000035
;

-- 16 de mar de 2026 19:35:05 BRT
UPDATE AD_TreeNodeMM SET Parent_ID=1000000, SeqNo=3, Updated=statement_timestamp() WHERE AD_Tree_ID=10 AND Node_ID=1120424
;

-- 16 de mar de 2026 19:35:05 BRT
UPDATE AD_TreeNodeMM SET Parent_ID=1000000, SeqNo=4, Updated=statement_timestamp() WHERE AD_Tree_ID=10 AND Node_ID=1000037
;

-- 16 de mar de 2026 19:35:05 BRT
UPDATE AD_TreeNodeMM SET Parent_ID=1000000, SeqNo=5, Updated=statement_timestamp() WHERE AD_Tree_ID=10 AND Node_ID=1120457
;

-- 16 de mar de 2026 19:35:08 BRT
UPDATE AD_TreeNodeMM SET Parent_ID=1000000, SeqNo=0, Updated=statement_timestamp() WHERE AD_Tree_ID=10 AND Node_ID=1000001
;

-- 16 de mar de 2026 19:35:08 BRT
UPDATE AD_TreeNodeMM SET Parent_ID=1000000, SeqNo=1, Updated=statement_timestamp() WHERE AD_Tree_ID=10 AND Node_ID=1000008
;

-- 16 de mar de 2026 19:35:08 BRT
UPDATE AD_TreeNodeMM SET Parent_ID=1000000, SeqNo=2, Updated=statement_timestamp() WHERE AD_Tree_ID=10 AND Node_ID=1000035
;

-- 16 de mar de 2026 19:35:08 BRT
UPDATE AD_TreeNodeMM SET Parent_ID=1000000, SeqNo=3, Updated=statement_timestamp() WHERE AD_Tree_ID=10 AND Node_ID=1120424
;

-- 16 de mar de 2026 19:35:08 BRT
UPDATE AD_TreeNodeMM SET Parent_ID=1000000, SeqNo=4, Updated=statement_timestamp() WHERE AD_Tree_ID=10 AND Node_ID=1120457
;

-- 16 de mar de 2026 19:35:08 BRT
UPDATE AD_TreeNodeMM SET Parent_ID=1000000, SeqNo=5, Updated=statement_timestamp() WHERE AD_Tree_ID=10 AND Node_ID=1000037
;


-- 16 de mar de 2026 20:26:02 BRT
UPDATE AD_Process_Para SET Name='NFe Environment', Description=NULL, Help=NULL, AD_Reference_ID=17, AD_Reference_Value_ID=1100001, ColumnName='lbr_NFeEnv', IsCentrallyMaintained='Y', AD_Element_ID=1100011,Updated=TO_TIMESTAMP('2026-03-16 20:26:02','YYYY-MM-DD HH24:MI:SS'),UpdatedBy=100 WHERE AD_Process_Para_ID=1120693
;

-- 16 de mar de 2026 20:26:10 BRT
UPDATE AD_Process_Para SET EntityType='LBRA', AD_Element_ID=1123554,Updated=TO_TIMESTAMP('2026-03-16 20:26:10','YYYY-MM-DD HH24:MI:SS'),UpdatedBy=100 WHERE AD_Process_Para_ID=1120694
;

-- 16 de mar de 2026 20:26:14 BRT
UPDATE AD_Process_Para SET EntityType='LBRA',Updated=TO_TIMESTAMP('2026-03-16 20:26:14','YYYY-MM-DD HH24:MI:SS'),UpdatedBy=100 WHERE AD_Process_Para_ID=1120693
;

-- 16 de mar de 2026 20:26:18 BRT
UPDATE AD_Process_Para SET EntityType='LBRA',Updated=TO_TIMESTAMP('2026-03-16 20:26:18','YYYY-MM-DD HH24:MI:SS'),UpdatedBy=100 WHERE AD_Process_Para_ID=1120692
;

-- 16 de mar de 2026 20:26:27 BRT
UPDATE AD_Process_Para SET EntityType='LBRA',Updated=TO_TIMESTAMP('2026-03-16 20:26:27','YYYY-MM-DD HH24:MI:SS'),UpdatedBy=100 WHERE AD_Process_Para_ID=1120691
;

-- 16 de mar de 2026 20:26:38 BRT
UPDATE AD_Process_Para SET IsCentrallyMaintained='Y',Updated=TO_TIMESTAMP('2026-03-16 20:26:38','YYYY-MM-DD HH24:MI:SS'),UpdatedBy=100 WHERE AD_Process_Para_ID=1120694
;

-- 16 de mar de 2026 20:26:57 BRT
UPDATE AD_Menu SET EntityType='LBRA',Updated=TO_TIMESTAMP('2026-03-16 20:26:57','YYYY-MM-DD HH24:MI:SS'),UpdatedBy=100 WHERE AD_Menu_ID=1120461
;

SELECT Register_Migration_Script ('202603161935_ReconcileNFSeDFe.sql') FROM DUAL
;
