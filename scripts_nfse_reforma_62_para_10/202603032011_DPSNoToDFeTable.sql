-- 3 de mar de 2026 18:58:23 BRT
INSERT INTO AD_Element (AD_Element_ID,AD_Client_ID,AD_Org_ID,IsActive,Created,CreatedBy,Updated,UpdatedBy,ColumnName,Name,Description,Help,PrintName,EntityType,AD_Element_UU) VALUES (1123554,0,0,'Y',TO_TIMESTAMP('2026-03-03 18:57:59','YYYY-MM-DD HH24:MI:SS'),100,TO_TIMESTAMP('2026-03-03 18:57:59','YYYY-MM-DD HH24:MI:SS'),100,'LBR_DPSNo','DPS No',NULL,NULL,'DPS No','LBRA','e624eb0f-2791-478d-aabd-391cbe38d630')
;

-- 3 de mar de 2026 18:58:34 BRT
INSERT INTO AD_Column (AD_Column_ID,Version,Name,AD_Table_ID,ColumnName,FieldLength,IsKey,IsParent,IsMandatory,IsTranslated,IsIdentifier,SeqNo,IsEncrypted,AD_Reference_ID,AD_Client_ID,AD_Org_ID,IsActive,Created,CreatedBy,Updated,UpdatedBy,AD_Element_ID,IsUpdateable,IsSelectionColumn,EntityType,IsSyncDatabase,IsAlwaysUpdateable,IsAutocomplete,IsAllowLogging,AD_Column_UU,IsAllowCopy,SeqNoSelection,IsToolbarButton,IsSecure,IsHtml) VALUES (1134561,0,'DPS No',1120799,'LBR_DPSNo',15,'N','N','N','N','N',0,'N',10,0,0,'Y',TO_TIMESTAMP('2026-03-03 18:58:34','YYYY-MM-DD HH24:MI:SS'),100,TO_TIMESTAMP('2026-03-03 18:58:34','YYYY-MM-DD HH24:MI:SS'),100,1123554,'Y','N','LBRA','N','N','N','Y','f9ee618b-5786-44a9-ad4e-147b6bf5f3c6','Y',0,'N','N','N')
;

-- 3 de mar de 2026 18:58:38 BRT
ALTER TABLE LBR_NFSeDFe ADD COLUMN LBR_DPSNo VARCHAR(15) DEFAULT NULL
;

-- 3 de mar de 2026 18:59:37 BRT
INSERT INTO AD_Column (AD_Column_ID,Version,Name,Description,AD_Table_ID,ColumnName,DefaultValue,FieldLength,IsKey,IsParent,IsMandatory,IsTranslated,IsIdentifier,SeqNo,IsEncrypted,AD_Reference_ID,AD_Client_ID,AD_Org_ID,IsActive,Created,CreatedBy,Updated,UpdatedBy,AD_Element_ID,IsUpdateable,IsSelectionColumn,EntityType,IsSyncDatabase,IsAlwaysUpdateable,IsAutocomplete,IsAllowLogging,AD_Column_UU,IsAllowCopy,SeqNoSelection,IsToolbarButton,IsSecure,IsHtml) VALUES (1134562,0,'Reconciled','Payment is reconciled with bank statement',1120799,'IsReconciled','N',1,'N','N','Y','N','N',0,'N',20,0,0,'Y',TO_TIMESTAMP('2026-03-03 18:59:37','YYYY-MM-DD HH24:MI:SS'),100,TO_TIMESTAMP('2026-03-03 18:59:37','YYYY-MM-DD HH24:MI:SS'),100,1105,'Y','N','LBRA','N','N','N','Y','f5b2eaa6-8df3-4cfc-a72b-33bb46c161f9','Y',0,'N','N','N')
;

-- 3 de mar de 2026 18:59:38 BRT
ALTER TABLE LBR_NFSeDFe ADD COLUMN IsReconciled CHAR(1) DEFAULT 'N' CHECK (IsReconciled IN ('Y','N')) NOT NULL
;

-- 3 de mar de 2026 19:00:12 BRT
INSERT INTO AD_Field (AD_Field_ID,Name,AD_Tab_ID,AD_Column_ID,IsDisplayed,DisplayLength,SeqNo,IsSameLine,IsHeading,IsFieldOnly,IsEncrypted,AD_Client_ID,AD_Org_ID,IsActive,Created,CreatedBy,Updated,UpdatedBy,IsReadOnly,IsCentrallyMaintained,EntityType,AD_Field_UU,IsDisplayedGrid,SeqNoGrid,ColumnSpan) VALUES (1132439,'DPS No',1120553,1134561,'Y',15,280,'N','N','N','N',0,0,'Y',TO_TIMESTAMP('2026-03-03 19:00:12','YYYY-MM-DD HH24:MI:SS'),100,TO_TIMESTAMP('2026-03-03 19:00:12','YYYY-MM-DD HH24:MI:SS'),100,'N','Y','LBRA','19aa56bf-1bcc-4487-a6d9-638678ac9411','Y',120,2)
;

-- 3 de mar de 2026 19:00:13 BRT
INSERT INTO AD_Field (AD_Field_ID,Name,Description,AD_Tab_ID,AD_Column_ID,IsDisplayed,DisplayLength,SeqNo,IsSameLine,IsHeading,IsFieldOnly,IsEncrypted,AD_Client_ID,AD_Org_ID,IsActive,Created,CreatedBy,Updated,UpdatedBy,IsReadOnly,IsCentrallyMaintained,EntityType,AD_Field_UU,IsDisplayedGrid,SeqNoGrid,XPosition,ColumnSpan) VALUES (1132440,'Reconciled','Payment is reconciled with bank statement',1120553,1134562,'Y',1,290,'N','N','N','N',0,0,'Y',TO_TIMESTAMP('2026-03-03 19:00:12','YYYY-MM-DD HH24:MI:SS'),100,TO_TIMESTAMP('2026-03-03 19:00:12','YYYY-MM-DD HH24:MI:SS'),100,'N','Y','LBRA','030d7ca0-3011-4b48-9bcf-6997ccbb9e3d','Y',130,2,2)
;

-- 3 de mar de 2026 19:00:47 BRT
UPDATE AD_Field SET IsDisplayed='Y', SeqNo=130, AD_Reference_Value_ID=NULL, AD_Val_Rule_ID=NULL, XPosition=4, IsToolbarButton=NULL,Updated=TO_TIMESTAMP('2026-03-03 19:00:47','YYYY-MM-DD HH24:MI:SS'),UpdatedBy=100 WHERE AD_Field_ID=1132414
;

-- 3 de mar de 2026 19:00:47 BRT
UPDATE AD_Field SET IsDisplayed='Y', SeqNo=150, AD_Reference_Value_ID=NULL, AD_Val_Rule_ID=NULL, XPosition=1, IsToolbarButton=NULL,Updated=TO_TIMESTAMP('2026-03-03 19:00:47','YYYY-MM-DD HH24:MI:SS'),UpdatedBy=100 WHERE AD_Field_ID=1132413
;

-- 3 de mar de 2026 19:00:47 BRT
UPDATE AD_Field SET IsDisplayed='Y', SeqNo=160, AD_Reference_Value_ID=NULL, AD_Val_Rule_ID=NULL, XPosition=4, IsToolbarButton=NULL,Updated=TO_TIMESTAMP('2026-03-03 19:00:47','YYYY-MM-DD HH24:MI:SS'),UpdatedBy=100 WHERE AD_Field_ID=1132439
;

-- 3 de mar de 2026 19:00:47 BRT
UPDATE AD_Field SET IsDisplayed='Y', SeqNo=260, AD_Reference_Value_ID=NULL, AD_Val_Rule_ID=NULL, XPosition=7, IsToolbarButton=NULL,Updated=TO_TIMESTAMP('2026-03-03 19:00:47','YYYY-MM-DD HH24:MI:SS'),UpdatedBy=100 WHERE AD_Field_ID=1132415
;

-- 3 de mar de 2026 19:00:47 BRT
UPDATE AD_Field SET SeqNo=270, AD_Reference_Value_ID=NULL, AD_Val_Rule_ID=NULL, IsToolbarButton=NULL,Updated=TO_TIMESTAMP('2026-03-03 19:00:47','YYYY-MM-DD HH24:MI:SS'),UpdatedBy=100 WHERE AD_Field_ID=1132408
;

-- 3 de mar de 2026 19:00:47 BRT
UPDATE AD_Field SET SeqNo=280, AD_Reference_Value_ID=NULL, AD_Val_Rule_ID=NULL, IsToolbarButton=NULL,Updated=TO_TIMESTAMP('2026-03-03 19:00:47','YYYY-MM-DD HH24:MI:SS'),UpdatedBy=100 WHERE AD_Field_ID=1132433
;

-- 3 de mar de 2026 19:00:47 BRT
UPDATE AD_Field SET IsDisplayed='Y', SeqNo=290, AD_Reference_Value_ID=NULL, AD_Val_Rule_ID=NULL, XPosition=8, IsToolbarButton=NULL,Updated=TO_TIMESTAMP('2026-03-03 19:00:47','YYYY-MM-DD HH24:MI:SS'),UpdatedBy=100 WHERE AD_Field_ID=1132440
;

-- 3 de mar de 2026 19:01:16 BRT
UPDATE AD_Field SET SeqNoGrid=50,IsDisplayedGrid='Y', Updated=statement_timestamp(), UpdatedBy=100 WHERE AD_Field_ID=1132439
;

-- 3 de mar de 2026 19:01:16 BRT
UPDATE AD_Field SET SeqNoGrid=60,IsDisplayedGrid='Y', Updated=statement_timestamp(), UpdatedBy=100 WHERE AD_Field_ID=1132414
;

-- 3 de mar de 2026 19:01:16 BRT
UPDATE AD_Field SET SeqNoGrid=70,IsDisplayedGrid='Y', Updated=statement_timestamp(), UpdatedBy=100 WHERE AD_Field_ID=1132424
;

-- 3 de mar de 2026 19:01:16 BRT
UPDATE AD_Field SET SeqNoGrid=80,IsDisplayedGrid='Y', Updated=statement_timestamp(), UpdatedBy=100 WHERE AD_Field_ID=1132412
;

-- 3 de mar de 2026 19:01:16 BRT
UPDATE AD_Field SET SeqNoGrid=90,IsDisplayedGrid='Y', Updated=statement_timestamp(), UpdatedBy=100 WHERE AD_Field_ID=1132413
;

-- 3 de mar de 2026 19:01:16 BRT
UPDATE AD_Field SET SeqNoGrid=100,IsDisplayedGrid='Y', Updated=statement_timestamp(), UpdatedBy=100 WHERE AD_Field_ID=1132416
;

-- 3 de mar de 2026 19:01:16 BRT
UPDATE AD_Field SET SeqNoGrid=110,IsDisplayedGrid='Y', Updated=statement_timestamp(), UpdatedBy=100 WHERE AD_Field_ID=1132417
;

-- 3 de mar de 2026 19:01:16 BRT
UPDATE AD_Field SET SeqNoGrid=120,IsDisplayedGrid='Y', Updated=statement_timestamp(), UpdatedBy=100 WHERE AD_Field_ID=1132425
;

-- 3 de mar de 2026 19:01:16 BRT
UPDATE AD_Field SET SeqNoGrid=130,IsDisplayedGrid='Y', Updated=statement_timestamp(), UpdatedBy=100 WHERE AD_Field_ID=1132411
;

-- 3 de mar de 2026 19:01:16 BRT
UPDATE AD_Field SET SeqNoGrid=140,IsDisplayedGrid='Y', Updated=statement_timestamp(), UpdatedBy=100 WHERE AD_Field_ID=1132440
;

SELECT Register_Migration_Script ('202603032011_DPSNoToDFeTable.sql') FROM DUAL
;
