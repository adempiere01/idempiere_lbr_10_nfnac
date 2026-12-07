-- 8 de jan de 2026 15:26:23 BRT
INSERT INTO LBR_NFSeProvider (LBR_NFSeProvider_ID,LBR_NFSeProvider_UU,AD_Client_ID,AD_Org_ID,IsActive,Created,CreatedBy,Updated,UpdatedBy,Name) VALUES (1120002,'73a0f118-66af-405f-be51-7b8c1e6b7b49',0,0,'Y',TO_TIMESTAMP('2026-01-08 15:26:21','YYYY-MM-DD HH24:MI:SS'),100,TO_TIMESTAMP('2026-01-08 15:26:21','YYYY-MM-DD HH24:MI:SS'),100,'NFS-e DSF')
;

-- 8 de jan de 2026 15:27:14 BRT
INSERT INTO LBR_NFSeProviderURL (LBR_NFSeProviderURL_ID,LBR_NFSeProviderURL_UU,AD_Client_ID,AD_Org_ID,IsActive,Created,CreatedBy,Updated,UpdatedBy,URL,Classname,ValidFrom,lbr_NFeEnv,LBR_NFSeProvider_ID) VALUES (1120004,'f0355043-3816-4630-84ec-87fed366b08c',0,0,'Y',TO_TIMESTAMP('2026-01-08 15:27:13','YYYY-MM-DD HH24:MI:SS'),100,TO_TIMESTAMP('2026-01-08 15:27:13','YYYY-MM-DD HH24:MI:SS'),100,'http://issdigital.pmcg.ms.gov.br/WsNFe2/LoteRps.jws','org.kenos.idempiere.lbr.nfse.NFSeDSFV100',TO_TIMESTAMP('2020-01-01','YYYY-MM-DD'),'1',1120002)
;

-- 8 de jan de 2026 15:27:51 BRT
UPDATE LBR_NFSeProvider SET Name='NFS-e DSF (Campo Grande)',Updated=TO_TIMESTAMP('2026-01-08 15:27:51','YYYY-MM-DD HH24:MI:SS'),UpdatedBy=100 WHERE LBR_NFSeProvider_ID=1120002
;

-- 8 de jan de 2026 15:28:48 BRT
INSERT INTO AD_Column (AD_Column_ID,Version,Name,Description,Help,AD_Table_ID,ColumnName,FieldLength,IsKey,IsParent,IsMandatory,IsTranslated,IsIdentifier,SeqNo,IsEncrypted,AD_Reference_ID,AD_Client_ID,AD_Org_ID,IsActive,Created,CreatedBy,Updated,UpdatedBy,AD_Element_ID,IsUpdateable,IsSelectionColumn,EntityType,IsSyncDatabase,IsAlwaysUpdateable,IsAutocomplete,IsAllowLogging,AD_Column_UU,IsAllowCopy,SeqNoSelection,IsToolbarButton,IsSecure,IsHtml) VALUES (1134505,0,'Classname','Java Classname','The Classname identifies the Java classname used by this report or process.',1120794,'Classname',60,'N','N','N','N','N',0,'N',10,0,0,'Y',TO_TIMESTAMP('2026-01-08 15:28:48','YYYY-MM-DD HH24:MI:SS'),100,TO_TIMESTAMP('2026-01-08 15:28:48','YYYY-MM-DD HH24:MI:SS'),100,1299,'Y','N','LBRA','N','N','N','Y','52927287-ba60-4dad-abcd-a87ac39db639','Y',0,'N','N','N')
;

-- 8 de jan de 2026 15:29:30 BRT
UPDATE AD_Column SET DefaultValue='localhost', IsMandatory='Y',Updated=TO_TIMESTAMP('2026-01-08 15:29:30','YYYY-MM-DD HH24:MI:SS'),UpdatedBy=100 WHERE AD_Column_ID=1134505
;

-- 8 de jan de 2026 15:29:36 BRT
UPDATE AD_Column SET FieldLength=256,Updated=TO_TIMESTAMP('2026-01-08 15:29:36','YYYY-MM-DD HH24:MI:SS'),UpdatedBy=100 WHERE AD_Column_ID=1134505
;

-- 8 de jan de 2026 15:29:38 BRT
ALTER TABLE LBR_NFSeProvider ADD COLUMN Classname VARCHAR(256) DEFAULT 'localhost' NOT NULL
;

-- 8 de jan de 2026 15:29:57 BRT
INSERT INTO AD_Field (AD_Field_ID,Name,Description,Help,AD_Tab_ID,AD_Column_ID,IsDisplayed,DisplayLength,SeqNo,IsSameLine,IsHeading,IsFieldOnly,IsEncrypted,AD_Client_ID,AD_Org_ID,IsActive,Created,CreatedBy,Updated,UpdatedBy,IsReadOnly,IsCentrallyMaintained,EntityType,AD_Field_UU,IsDisplayedGrid,SeqNoGrid,ColumnSpan) VALUES (1132392,'Classname','Java Classname','The Classname identifies the Java classname used by this report or process.',1120547,1134505,'Y',256,60,'N','N','N','N',0,0,'Y',TO_TIMESTAMP('2026-01-08 15:29:57','YYYY-MM-DD HH24:MI:SS'),100,TO_TIMESTAMP('2026-01-08 15:29:57','YYYY-MM-DD HH24:MI:SS'),100,'N','Y','LBRA','0c5a0269-a192-4cfc-aa20-16f45ce22f90','Y',30,5)
;

-- 8 de jan de 2026 15:30:09 BRT
UPDATE AD_Field SET IsDisplayed='Y', SeqNo=40, AD_Reference_Value_ID=NULL, AD_Val_Rule_ID=NULL, XPosition=1, IsToolbarButton=NULL,Updated=TO_TIMESTAMP('2026-01-08 15:30:09','YYYY-MM-DD HH24:MI:SS'),UpdatedBy=100 WHERE AD_Field_ID=1132392
;

-- 8 de jan de 2026 15:30:09 BRT
UPDATE AD_Field SET SeqNo=50, AD_Reference_Value_ID=NULL, AD_Val_Rule_ID=NULL, IsToolbarButton=NULL,Updated=TO_TIMESTAMP('2026-01-08 15:30:09','YYYY-MM-DD HH24:MI:SS'),UpdatedBy=100 WHERE AD_Field_ID=1132362
;

-- 8 de jan de 2026 15:30:09 BRT
UPDATE AD_Field SET SeqNo=60, AD_Reference_Value_ID=NULL, AD_Val_Rule_ID=NULL, IsToolbarButton=NULL,Updated=TO_TIMESTAMP('2026-01-08 15:30:09','YYYY-MM-DD HH24:MI:SS'),UpdatedBy=100 WHERE AD_Field_ID=1132365
;

-- 8 de jan de 2026 15:30:26 BRT
UPDATE AD_Column SET IsMandatory='N',Updated=TO_TIMESTAMP('2026-01-08 15:30:26','YYYY-MM-DD HH24:MI:SS'),UpdatedBy=100 WHERE AD_Column_ID=1134456
;

-- 8 de jan de 2026 15:30:27 BRT
INSERT INTO t_alter_column values('lbr_nfseproviderurl','Classname','VARCHAR(90)',null,'NULL')
;

-- 8 de jan de 2026 15:30:27 BRT
INSERT INTO t_alter_column values('lbr_nfseproviderurl','Classname',null,'NULL',null)
;

-- 8 de jan de 2026 15:30:41 BRT
UPDATE LBR_NFSeProvider SET Classname='org.kenos.idempiere.lbr.nfse.NFSeDSFV100',Updated=TO_TIMESTAMP('2026-01-08 15:30:41','YYYY-MM-DD HH24:MI:SS'),UpdatedBy=100 WHERE LBR_NFSeProvider_ID=1120002
;

-- 8 de jan de 2026 15:30:50 BRT
UPDATE LBR_NFSeProvider SET Name='NFS-e DSF',Updated=TO_TIMESTAMP('2026-01-08 15:30:50','YYYY-MM-DD HH24:MI:SS'),UpdatedBy=100 WHERE LBR_NFSeProvider_ID=1120002
;

-- 8 de jan de 2026 15:30:54 BRT
DELETE FROM LBR_NFSeProviderURL WHERE LBR_NFSeProviderURL_ID=1120004
;

-- 8 de jan de 2026 15:31:05 BRT
UPDATE LBR_NFSeProviderURL SET Classname=NULL,Updated=TO_TIMESTAMP('2026-01-08 15:31:05','YYYY-MM-DD HH24:MI:SS'),UpdatedBy=100 WHERE LBR_NFSeProviderURL_ID=1120002
;

-- 8 de jan de 2026 15:31:05 BRT
UPDATE LBR_NFSeProvider SET Classname='org.kenos.idempiere.lbr.nfse.NFSeSaoPauloV02',Updated=TO_TIMESTAMP('2026-01-08 15:31:05','YYYY-MM-DD HH24:MI:SS'),UpdatedBy=100 WHERE LBR_NFSeProvider_ID=1120001
;

-- 8 de jan de 2026 15:31:09 BRT
UPDATE LBR_NFSeProviderURL SET Classname=NULL,Updated=TO_TIMESTAMP('2026-01-08 15:31:09','YYYY-MM-DD HH24:MI:SS'),UpdatedBy=100 WHERE LBR_NFSeProviderURL_ID=1120003
;

-- 8 de jan de 2026 15:31:21 BRT
UPDATE LBR_NFSeProviderURL SET Classname=NULL,Updated=TO_TIMESTAMP('2026-01-08 15:31:21','YYYY-MM-DD HH24:MI:SS'),UpdatedBy=100 WHERE LBR_NFSeProviderURL_ID=1120000
;

-- 8 de jan de 2026 15:31:21 BRT
UPDATE LBR_NFSeProvider SET Classname='org.kenos.idempiere.lbr.nfse.NFSeNacionalV101',Updated=TO_TIMESTAMP('2026-01-08 15:31:21','YYYY-MM-DD HH24:MI:SS'),UpdatedBy=100 WHERE LBR_NFSeProvider_ID=1120000
;

-- 8 de jan de 2026 15:31:25 BRT
UPDATE LBR_NFSeProviderURL SET Classname=NULL,Updated=TO_TIMESTAMP('2026-01-08 15:31:25','YYYY-MM-DD HH24:MI:SS'),UpdatedBy=100 WHERE LBR_NFSeProviderURL_ID=1120001
;

-- 8 de jan de 2026 15:31:25 BRT
SELECT Register_Migration_Script ('202601081541_DSF.sql') FROM DUAL
;

