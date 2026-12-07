-- 4 de fev de 2026 12:50:11 BRT
INSERT INTO AD_Column (AD_Column_ID,Version,Name,Description,Help,AD_Table_ID,ColumnName,DefaultValue,FieldLength,IsKey,IsParent,IsMandatory,IsTranslated,IsIdentifier,SeqNo,IsEncrypted,AD_Reference_ID,AD_Client_ID,AD_Org_ID,IsActive,Created,CreatedBy,Updated,UpdatedBy,AD_Element_ID,IsUpdateable,IsSelectionColumn,EntityType,IsSyncDatabase,IsAlwaysUpdateable,IsAutocomplete,IsAllowLogging,AD_Column_UU,IsAllowCopy,SeqNoSelection,IsToolbarButton,IsSecure,IsHtml) VALUES (1134506,0,'Sales Transaction','This is a Sales Transaction','The Sales Transaction checkbox indicates if this item is a Sales Transaction.',1120582,'IsSOTrx','Y',1,'N','N','Y','N','N',0,'N',20,0,0,'Y',TO_TIMESTAMP('2026-02-04 12:50:10','YYYY-MM-DD HH24:MI:SS'),100,TO_TIMESTAMP('2026-02-04 12:50:10','YYYY-MM-DD HH24:MI:SS'),100,1106,'N','N','LBRA','N','N','N','Y','fe200413-5d76-4f19-a6fd-ac57535bd8b2','Y',0,'N','N','N')
;

-- 4 de fev de 2026 12:50:12 BRT
ALTER TABLE LBR_ProductionGroup ADD COLUMN IsSOTrx CHAR(1) DEFAULT 'N' CHECK (IsSOTrx IN ('Y','N')) NOT NULL
;

-- 4 de fev de 2026 12:50:33 BRT
INSERT INTO AD_Field (AD_Field_ID,Name,Description,Help,AD_Tab_ID,AD_Column_ID,IsDisplayed,DisplayLength,SeqNo,IsSameLine,IsHeading,IsFieldOnly,IsEncrypted,AD_Client_ID,AD_Org_ID,IsActive,Created,CreatedBy,Updated,UpdatedBy,IsReadOnly,IsCentrallyMaintained,EntityType,AD_Field_UU,IsDisplayedGrid,SeqNoGrid,XPosition,ColumnSpan) VALUES (1132393,'Sales Transaction','This is a Sales Transaction','The Sales Transaction checkbox indicates if this item is a Sales Transaction.',1120281,1134506,'Y',1,175,'N','N','N','N',0,0,'Y',TO_TIMESTAMP('2026-02-04 12:50:32','YYYY-MM-DD HH24:MI:SS'),100,TO_TIMESTAMP('2026-02-04 12:50:32','YYYY-MM-DD HH24:MI:SS'),100,'N','Y','LBRA','98ec4e88-26a2-4c9b-88e4-730af63f4872','Y',175,2,2)
;

-- 4 de fev de 2026 12:50:48 BRT
UPDATE AD_Field SET SeqNo=170, AD_Reference_Value_ID=NULL, AD_Val_Rule_ID=NULL, IsToolbarButton=NULL,Updated=TO_TIMESTAMP('2026-02-04 12:50:48','YYYY-MM-DD HH24:MI:SS'),UpdatedBy=100 WHERE AD_Field_ID=1127485
;

-- 4 de fev de 2026 12:50:48 BRT
UPDATE AD_Field SET IsDisplayed='Y', SeqNo=180, AD_Reference_Value_ID=NULL, AD_Val_Rule_ID=NULL, XPosition=5, IsToolbarButton=NULL,Updated=TO_TIMESTAMP('2026-02-04 12:50:48','YYYY-MM-DD HH24:MI:SS'),UpdatedBy=100 WHERE AD_Field_ID=1132393
;

-- 4 de fev de 2026 12:50:54 BRT
UPDATE AD_Field SET IsReadOnly='Y', AD_Reference_Value_ID=NULL, AD_Val_Rule_ID=NULL, IsToolbarButton=NULL,Updated=TO_TIMESTAMP('2026-02-04 12:50:54','YYYY-MM-DD HH24:MI:SS'),UpdatedBy=100 WHERE AD_Field_ID=1132393
;

-- 4 de fev de 2026 12:50:54 BRT
UPDATE C_DocType SET IsSOTrx='N' WHERE DocBaseType='POG' AND IsSOTrx='Y'
;

-- 4 de fev de 2026 12:50:54 BRT
SELECT Register_Migration_Script ('202602041325_TrxTypeProductionGroup.sql') FROM DUAL
;