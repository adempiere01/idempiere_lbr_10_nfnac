CREATE TABLE LBR_TaxReformMapping (
      LBR_TaxReformMapping_ID    NUMERIC(10,0)   NOT NULL,
      LBR_TaxReformMapping_UU    VARCHAR(36)      DEFAULT NULL,
      AD_Client_ID               NUMERIC(10,0)    NOT NULL,
      AD_Org_ID                  NUMERIC(10,0)    NOT NULL,
      IsActive                   CHAR(1)          DEFAULT 'Y' NOT NULL,
      Created                    TIMESTAMP        DEFAULT NOW() NOT NULL,
      CreatedBy                  NUMERIC(10,0)    NOT NULL,
      Updated                    TIMESTAMP        DEFAULT NOW() NOT NULL,
      UpdatedBy                  NUMERIC(10,0)    NOT NULL,

      -- Source (FROM): condition to match on the resolved tax
      LBR_Tax_ID                 NUMERIC(10,0)    NOT NULL,
      lbr_CFOPName               VARCHAR(5) DEFAULT NULL,

      -- Target (TO): tax line to add/modify
      To_LBR_Tax_ID               NUMERIC(10,0)    NOT NULL,

      -- Validity period
      ValidFrom                  TIMESTAMP        NOT NULL,
      ValidTo                    TIMESTAMP        DEFAULT NULL,

      -- Documentation
      Description                VARCHAR(255)     DEFAULT NULL,

      CONSTRAINT LBR_TaxReformMapping_Key PRIMARY KEY (LBR_TaxReformMapping_ID)
  );

-- 27 de mar de 2026 11:51:31 BRT
INSERT INTO AD_Table (AD_Table_ID,Name,TableName,LoadSeq,AccessLevel,AD_Client_ID,AD_Org_ID,IsActive,Created,CreatedBy,Updated,UpdatedBy,IsSecurityEnabled,IsDeleteable,IsHighVolume,IsView,EntityType,ImportTable,IsChangeLog,ReplicationType,CopyColumnsFromTable,IsCentrallyMaintained,AD_Table_UU,Processing,DatabaseViewDrop,CopyComponentsFromView,IsSystemLanguage) VALUES (1120800,'Tax Reform Mapping','LBR_TaxReformMapping',0,'3',0,0,'Y',TO_TIMESTAMP('2026-03-27 11:51:30','YYYY-MM-DD HH24:MI:SS'),100,TO_TIMESTAMP('2026-03-27 11:51:30','YYYY-MM-DD HH24:MI:SS'),100,'N','Y','N','N','LBRA','N','Y','L','N','Y','1d9f029f-0e7a-4549-9d53-10ec22b8cf69','N','N','N','N')
;

-- 27 de mar de 2026 11:51:31 BRT
INSERT INTO AD_Sequence (Name,CurrentNext,IsAudited,StartNewYear,Description,IsActive,IsTableID,AD_Client_ID,AD_Org_ID,Created,CreatedBy,Updated,UpdatedBy,AD_Sequence_ID,IsAutoSequence,StartNo,IncrementNo,CurrentNextSys,AD_Sequence_UU) VALUES ('LBR_TaxReformMapping',1000000,'N','N','Table LBR_TaxReformMapping','Y','Y',0,0,TO_TIMESTAMP('2026-03-27 11:51:31','YYYY-MM-DD HH24:MI:SS'),100,TO_TIMESTAMP('2026-03-27 11:51:31','YYYY-MM-DD HH24:MI:SS'),100,1154110,'Y',1000000,1,200000,'00a9c6e5-70d5-407e-99f0-c950eb83eb80')
;

-- 27 de mar de 2026 11:51:39 BRT
INSERT INTO AD_Element (AD_Element_ID,AD_Client_ID,AD_Org_ID,IsActive,Created,CreatedBy,Updated,UpdatedBy,ColumnName,Name,PrintName,EntityType,AD_Element_UU) VALUES (1123555,0,0,'Y',TO_TIMESTAMP('2026-03-27 11:51:38','YYYY-MM-DD HH24:MI:SS'),100,TO_TIMESTAMP('2026-03-27 11:51:38','YYYY-MM-DD HH24:MI:SS'),100,'LBR_TaxReformMapping_ID','Tax Reform Mapping','Tax Reform Mapping','LBRA','a21b2f65-7667-400a-936a-dd19dc7a3b5b')
;

-- 27 de mar de 2026 11:51:39 BRT
INSERT INTO AD_Column (AD_Column_ID,Version,Name,AD_Table_ID,ColumnName,FieldLength,IsKey,IsParent,IsMandatory,IsTranslated,IsIdentifier,IsEncrypted,AD_Reference_ID,AD_Client_ID,AD_Org_ID,IsActive,Created,CreatedBy,Updated,UpdatedBy,AD_Element_ID,IsUpdateable,IsSelectionColumn,EntityType,IsAlwaysUpdateable,AD_Column_UU,IsToolbarButton) VALUES (1134563,0.0,'Tax Reform Mapping',1120800,'LBR_TaxReformMapping_ID',10,'Y','N','Y','N','N','N',13,0,0,'Y',TO_TIMESTAMP('2026-03-27 11:51:38','YYYY-MM-DD HH24:MI:SS'),100,TO_TIMESTAMP('2026-03-27 11:51:38','YYYY-MM-DD HH24:MI:SS'),100,1123555,'N','N','LBRA','N','abd149a4-3f03-4702-871f-b0498c72b31f','N')
;

-- 27 de mar de 2026 11:51:39 BRT
INSERT INTO AD_Element (AD_Element_ID,AD_Client_ID,AD_Org_ID,IsActive,Created,CreatedBy,Updated,UpdatedBy,ColumnName,Name,PrintName,EntityType,AD_Element_UU) VALUES (1123556,0,0,'Y',TO_TIMESTAMP('2026-03-27 11:51:39','YYYY-MM-DD HH24:MI:SS'),100,TO_TIMESTAMP('2026-03-27 11:51:39','YYYY-MM-DD HH24:MI:SS'),100,'LBR_TaxReformMapping_UU','LBR_TaxReformMapping_UU','LBR_TaxReformMapping_UU','LBRA','cb41965d-7f28-438a-92ca-dc5429ad60cd')
;

-- 27 de mar de 2026 11:51:40 BRT
INSERT INTO AD_Column (AD_Column_ID,Version,Name,AD_Table_ID,ColumnName,FieldLength,IsKey,IsParent,IsMandatory,IsTranslated,IsIdentifier,IsEncrypted,AD_Reference_ID,AD_Client_ID,AD_Org_ID,IsActive,Created,CreatedBy,Updated,UpdatedBy,AD_Element_ID,IsUpdateable,IsSelectionColumn,EntityType,IsAlwaysUpdateable,AD_Column_UU,IsToolbarButton) VALUES (1134564,0.0,'LBR_TaxReformMapping_UU',1120800,'LBR_TaxReformMapping_UU',36,'N','N','N','N','N','N',10,0,0,'Y',TO_TIMESTAMP('2026-03-27 11:51:39','YYYY-MM-DD HH24:MI:SS'),100,TO_TIMESTAMP('2026-03-27 11:51:39','YYYY-MM-DD HH24:MI:SS'),100,1123556,'N','N','LBRA','N','98114439-903e-4bf2-8807-921dd0c56caa','N')
;

-- 27 de mar de 2026 11:51:40 BRT
INSERT INTO AD_Column (AD_Column_ID,Version,Name,Description,Help,AD_Table_ID,AD_Val_Rule_ID,ColumnName,DefaultValue,FieldLength,IsKey,IsParent,IsMandatory,IsTranslated,IsIdentifier,IsEncrypted,AD_Reference_ID,AD_Client_ID,AD_Org_ID,IsActive,Created,CreatedBy,Updated,UpdatedBy,AD_Element_ID,IsUpdateable,IsSelectionColumn,EntityType,IsAlwaysUpdateable,AD_Column_UU,IsToolbarButton,FKConstraintType) VALUES (1134565,0.0,'Client','Client/Tenant for this installation.','A Client is a company or a legal entity. You cannot share data between Clients. Tenant is a synonym for Client.',1120800,129,'AD_Client_ID','@#AD_Client_ID@',10,'N','N','Y','N','N','N',19,0,0,'Y',TO_TIMESTAMP('2026-03-27 11:51:40','YYYY-MM-DD HH24:MI:SS'),100,TO_TIMESTAMP('2026-03-27 11:51:40','YYYY-MM-DD HH24:MI:SS'),100,102,'N','N','LBRA','N','610d0a68-f208-4499-a5a9-445f1349d97e','N','D')
;

-- 27 de mar de 2026 11:51:40 BRT
INSERT INTO AD_Column (AD_Column_ID,Version,Name,Description,Help,AD_Table_ID,AD_Val_Rule_ID,ColumnName,DefaultValue,FieldLength,IsKey,IsParent,IsMandatory,IsTranslated,IsIdentifier,IsEncrypted,AD_Reference_ID,AD_Client_ID,AD_Org_ID,IsActive,Created,CreatedBy,Updated,UpdatedBy,AD_Element_ID,IsUpdateable,IsSelectionColumn,EntityType,IsAlwaysUpdateable,AD_Column_UU,IsToolbarButton,FKConstraintType) VALUES (1134566,0.0,'Organization','Organizational entity within client','An organization is a unit of your client or legal entity - examples are store, department. You can share data between organizations.',1120800,104,'AD_Org_ID','@#AD_Org_ID@',10,'N','N','Y','N','N','N',19,0,0,'Y',TO_TIMESTAMP('2026-03-27 11:51:40','YYYY-MM-DD HH24:MI:SS'),100,TO_TIMESTAMP('2026-03-27 11:51:40','YYYY-MM-DD HH24:MI:SS'),100,113,'N','N','LBRA','N','fcbb5965-5eaa-4f7d-9f74-33df7d02768b','N','D')
;

-- 27 de mar de 2026 11:51:41 BRT
INSERT INTO AD_Column (AD_Column_ID,Version,Name,Description,Help,AD_Table_ID,ColumnName,DefaultValue,FieldLength,IsKey,IsParent,IsMandatory,IsTranslated,IsIdentifier,IsEncrypted,AD_Reference_ID,AD_Client_ID,AD_Org_ID,IsActive,Created,CreatedBy,Updated,UpdatedBy,AD_Element_ID,IsUpdateable,IsSelectionColumn,EntityType,IsAlwaysUpdateable,AD_Column_UU,IsToolbarButton) VALUES (1134567,0.0,'Active','The record is active in the system','There are two methods of making records unavailable in the system: One is to delete the record, the other is to de-activate the record. A de-activated record is not available for selection, but available for reports.
There are two reasons for de-activating and not deleting records:
(1) The system requires the record for audit purposes.
(2) The record is referenced by other records. E.g., you cannot delete a Business Partner, if there are invoices for this partner record existing. You de-activate the Business Partner and prevent that this record is used for future entries.',1120800,'IsActive','Y',1,'N','N','Y','N','N','N',20,0,0,'Y',TO_TIMESTAMP('2026-03-27 11:51:40','YYYY-MM-DD HH24:MI:SS'),100,TO_TIMESTAMP('2026-03-27 11:51:40','YYYY-MM-DD HH24:MI:SS'),100,348,'Y','N','LBRA','N','7d4d6c29-21f7-459e-8b81-9cc7a176be0c','N')
;

-- 27 de mar de 2026 11:51:41 BRT
INSERT INTO AD_Column (AD_Column_ID,Version,Name,Description,Help,AD_Table_ID,ColumnName,DefaultValue,FieldLength,IsKey,IsParent,IsMandatory,IsTranslated,IsIdentifier,IsEncrypted,AD_Reference_ID,AD_Client_ID,AD_Org_ID,IsActive,Created,CreatedBy,Updated,UpdatedBy,AD_Element_ID,IsUpdateable,IsSelectionColumn,EntityType,IsAlwaysUpdateable,AD_Column_UU,IsToolbarButton) VALUES (1134568,0.0,'Created','Date this record was created','The Created field indicates the date that this record was created.',1120800,'Created','SYSDATE',29,'N','N','Y','N','N','N',16,0,0,'Y',TO_TIMESTAMP('2026-03-27 11:51:41','YYYY-MM-DD HH24:MI:SS'),100,TO_TIMESTAMP('2026-03-27 11:51:41','YYYY-MM-DD HH24:MI:SS'),100,245,'N','N','LBRA','N','95a20e88-6ca0-4065-8604-2d9dc94e7493','N')
;

-- 27 de mar de 2026 11:51:41 BRT
INSERT INTO AD_Column (AD_Column_ID,Version,Name,Description,Help,AD_Table_ID,ColumnName,FieldLength,IsKey,IsParent,IsMandatory,IsTranslated,IsIdentifier,IsEncrypted,AD_Reference_ID,AD_Reference_Value_ID,AD_Client_ID,AD_Org_ID,IsActive,Created,CreatedBy,Updated,UpdatedBy,AD_Element_ID,IsUpdateable,IsSelectionColumn,EntityType,IsAlwaysUpdateable,AD_Column_UU,IsToolbarButton,FKConstraintType) VALUES (1134569,0.0,'Created By','User who created this records','The Created By field indicates the user who created this record.',1120800,'CreatedBy',10,'N','N','Y','N','N','N',18,110,0,0,'Y',TO_TIMESTAMP('2026-03-27 11:51:41','YYYY-MM-DD HH24:MI:SS'),100,TO_TIMESTAMP('2026-03-27 11:51:41','YYYY-MM-DD HH24:MI:SS'),100,246,'N','N','LBRA','N','871a1693-796f-4b89-bd5a-6a3aece79f2a','N','D')
;

-- 27 de mar de 2026 11:51:42 BRT
INSERT INTO AD_Column (AD_Column_ID,Version,Name,Description,Help,AD_Table_ID,ColumnName,DefaultValue,FieldLength,IsKey,IsParent,IsMandatory,IsTranslated,IsIdentifier,IsEncrypted,AD_Reference_ID,AD_Client_ID,AD_Org_ID,IsActive,Created,CreatedBy,Updated,UpdatedBy,AD_Element_ID,IsUpdateable,IsSelectionColumn,EntityType,IsAlwaysUpdateable,AD_Column_UU,IsToolbarButton) VALUES (1134570,0.0,'Updated','Date this record was updated','The Updated field indicates the date that this record was updated.',1120800,'Updated','SYSDATE',29,'N','N','Y','N','N','N',16,0,0,'Y',TO_TIMESTAMP('2026-03-27 11:51:41','YYYY-MM-DD HH24:MI:SS'),100,TO_TIMESTAMP('2026-03-27 11:51:41','YYYY-MM-DD HH24:MI:SS'),100,607,'N','N','LBRA','N','fb2a1052-da5b-459c-a514-701e618bee36','N')
;

-- 27 de mar de 2026 11:51:42 BRT
INSERT INTO AD_Column (AD_Column_ID,Version,Name,Description,Help,AD_Table_ID,ColumnName,FieldLength,IsKey,IsParent,IsMandatory,IsTranslated,IsIdentifier,IsEncrypted,AD_Reference_ID,AD_Reference_Value_ID,AD_Client_ID,AD_Org_ID,IsActive,Created,CreatedBy,Updated,UpdatedBy,AD_Element_ID,IsUpdateable,IsSelectionColumn,EntityType,IsAlwaysUpdateable,AD_Column_UU,IsToolbarButton,FKConstraintType) VALUES (1134571,0.0,'Updated By','User who updated this records','The Updated By field indicates the user who updated this record.',1120800,'UpdatedBy',10,'N','N','Y','N','N','N',18,110,0,0,'Y',TO_TIMESTAMP('2026-03-27 11:51:42','YYYY-MM-DD HH24:MI:SS'),100,TO_TIMESTAMP('2026-03-27 11:51:42','YYYY-MM-DD HH24:MI:SS'),100,608,'N','N','LBRA','N','f3e8c10f-4491-48b3-8675-7b447ff33ea3','N','D')
;

-- 27 de mar de 2026 11:51:42 BRT
INSERT INTO AD_Column (AD_Column_ID,Version,Name,Description,Help,AD_Table_ID,ColumnName,FieldLength,IsKey,IsParent,IsMandatory,IsTranslated,IsIdentifier,IsEncrypted,AD_Reference_ID,AD_Client_ID,AD_Org_ID,IsActive,Created,CreatedBy,Updated,UpdatedBy,AD_Element_ID,IsUpdateable,IsSelectionColumn,EntityType,IsAlwaysUpdateable,AD_Column_UU,IsToolbarButton) VALUES (1134572,0.0,'Brazilian Tax','Primary key table LBR_Tax','Primary key table LBR_Tax',1120800,'LBR_Tax_ID',10,'N','N','Y','N','N','N',1000006,0,0,'Y',TO_TIMESTAMP('2026-03-27 11:51:42','YYYY-MM-DD HH24:MI:SS'),100,TO_TIMESTAMP('2026-03-27 11:51:42','YYYY-MM-DD HH24:MI:SS'),100,1000094,'Y','N','LBRA','N','5f42f2cf-ca2f-4d5a-b945-8c203c6b751a','N')
;

-- 27 de mar de 2026 11:51:43 BRT
INSERT INTO AD_Column (AD_Column_ID,Version,Name,Description,Help,AD_Table_ID,ColumnName,FieldLength,IsKey,IsParent,IsMandatory,IsTranslated,IsIdentifier,IsEncrypted,AD_Reference_ID,AD_Client_ID,AD_Org_ID,IsActive,Created,CreatedBy,Updated,UpdatedBy,AD_Element_ID,IsUpdateable,IsSelectionColumn,EntityType,IsAlwaysUpdateable,AD_Column_UU,SeqNoSelection,IsToolbarButton,FKConstraintType) VALUES (1134573,0.0,'CFOP Name','Defines the CFOP Name','Defines the CFOP Name',1120800,'lbr_CFOPName',5,'N','N','N','N','N','N',10,0,0,'Y',TO_TIMESTAMP('2026-03-27 11:51:42','YYYY-MM-DD HH24:MI:SS'),100,TO_TIMESTAMP('2026-03-27 11:51:42','YYYY-MM-DD HH24:MI:SS'),100,1000228,'Y','Y','LBRA','N','fd261479-da26-4510-a15e-f7c8407bbb3d',10,'N','N')
;

-- 27 de mar de 2026 11:51:43 BRT
INSERT INTO AD_Element (AD_Element_ID,AD_Client_ID,AD_Org_ID,IsActive,Created,CreatedBy,Updated,UpdatedBy,ColumnName,Name,PrintName,EntityType,AD_Element_UU) VALUES (1123557,0,0,'Y',TO_TIMESTAMP('2026-03-27 11:51:43','YYYY-MM-DD HH24:MI:SS'),100,TO_TIMESTAMP('2026-03-27 11:51:43','YYYY-MM-DD HH24:MI:SS'),100,'to_lbr_tax_id','to_lbr_tax_id','to_lbr_tax_id','LBRA','5d10e3d2-3209-41d8-aee6-9370baba838d')
;

-- 27 de mar de 2026 11:51:43 BRT
INSERT INTO AD_Column (AD_Column_ID,Version,Name,AD_Table_ID,ColumnName,FieldLength,IsKey,IsParent,IsMandatory,IsTranslated,IsIdentifier,IsEncrypted,AD_Reference_ID,AD_Client_ID,AD_Org_ID,IsActive,Created,CreatedBy,Updated,UpdatedBy,AD_Element_ID,IsUpdateable,IsSelectionColumn,EntityType,IsAlwaysUpdateable,AD_Column_UU,IsToolbarButton) VALUES (1134574,0.0,'to_lbr_tax_id',1120800,'to_lbr_tax_id',10,'N','N','Y','N','N','N',19,0,0,'Y',TO_TIMESTAMP('2026-03-27 11:51:43','YYYY-MM-DD HH24:MI:SS'),100,TO_TIMESTAMP('2026-03-27 11:51:43','YYYY-MM-DD HH24:MI:SS'),100,1123557,'Y','N','LBRA','N','06eaf5d4-2c1f-48e7-9306-72f27b1f0d3a','N')
;

-- 27 de mar de 2026 11:51:44 BRT
INSERT INTO AD_Column (AD_Column_ID,Version,Name,Description,Help,AD_Table_ID,ColumnName,FieldLength,IsKey,IsParent,IsMandatory,IsTranslated,IsIdentifier,IsEncrypted,AD_Reference_ID,AD_Client_ID,AD_Org_ID,IsActive,Created,CreatedBy,Updated,UpdatedBy,AD_Element_ID,IsUpdateable,IsSelectionColumn,EntityType,IsAlwaysUpdateable,AD_Column_UU,IsToolbarButton) VALUES (1134575,0.0,'Valid from','Valid from including this date (first day)','The Valid From date indicates the first day of a date range',1120800,'ValidFrom',29,'N','N','Y','N','N','N',15,0,0,'Y',TO_TIMESTAMP('2026-03-27 11:51:43','YYYY-MM-DD HH24:MI:SS'),100,TO_TIMESTAMP('2026-03-27 11:51:43','YYYY-MM-DD HH24:MI:SS'),100,617,'Y','N','LBRA','N','ea8e6a5e-18ff-4733-a504-d7b88e0ce4ba','N')
;

-- 27 de mar de 2026 11:51:44 BRT
INSERT INTO AD_Column (AD_Column_ID,Version,Name,Description,Help,AD_Table_ID,ColumnName,FieldLength,IsKey,IsParent,IsMandatory,IsTranslated,IsIdentifier,IsEncrypted,AD_Reference_ID,AD_Client_ID,AD_Org_ID,IsActive,Created,CreatedBy,Updated,UpdatedBy,AD_Element_ID,IsUpdateable,IsSelectionColumn,EntityType,IsAlwaysUpdateable,AD_Column_UU,IsToolbarButton) VALUES (1134576,0.0,'Valid to','Valid to including this date (last day)','The Valid To date indicates the last day of a date range',1120800,'ValidTo',29,'N','N','N','N','N','N',15,0,0,'Y',TO_TIMESTAMP('2026-03-27 11:51:44','YYYY-MM-DD HH24:MI:SS'),100,TO_TIMESTAMP('2026-03-27 11:51:44','YYYY-MM-DD HH24:MI:SS'),100,618,'Y','N','LBRA','N','42a990c6-bffa-4086-880b-3cbdda2c107b','N')
;

-- 27 de mar de 2026 11:51:45 BRT
INSERT INTO AD_Column (AD_Column_ID,Version,Name,Description,Help,AD_Table_ID,ColumnName,FieldLength,IsKey,IsParent,IsMandatory,IsTranslated,IsIdentifier,IsEncrypted,AD_Reference_ID,AD_Client_ID,AD_Org_ID,IsActive,Created,CreatedBy,Updated,UpdatedBy,AD_Element_ID,IsUpdateable,IsSelectionColumn,EntityType,IsAlwaysUpdateable,AD_Column_UU,SeqNoSelection,IsToolbarButton) VALUES (1134577,0.0,'Description','Optional short description of the record','A description is limited to 255 characters.',1120800,'Description',255,'N','N','N','N','N','N',10,0,0,'Y',TO_TIMESTAMP('2026-03-27 11:51:44','YYYY-MM-DD HH24:MI:SS'),100,TO_TIMESTAMP('2026-03-27 11:51:44','YYYY-MM-DD HH24:MI:SS'),100,275,'Y','Y','LBRA','N','d6aa3ccf-f718-4d46-88fb-757fb729e7c5',20,'N')
;

-- 27 de mar de 2026 11:52:36 BRT
UPDATE AD_Element SET ColumnName='To_LBR_Tax_ID', Name='Tax (To)', PrintName='Tax (To)',Updated=TO_TIMESTAMP('2026-03-27 11:52:36','YYYY-MM-DD HH24:MI:SS'),UpdatedBy=100 WHERE AD_Element_ID=1123557
;

-- 27 de mar de 2026 11:52:36 BRT
UPDATE AD_Column SET ColumnName='To_LBR_Tax_ID', Name='Tax (To)', Description=NULL, Help=NULL, Placeholder=NULL WHERE AD_Element_ID=1123557
;

-- 27 de mar de 2026 11:52:36 BRT
UPDATE AD_Process_Para SET ColumnName='To_LBR_Tax_ID', Name='Tax (To)', Description=NULL, Help=NULL, AD_Element_ID=1123557 WHERE UPPER(ColumnName)='TO_LBR_TAX_ID' AND IsCentrallyMaintained='Y' AND AD_Element_ID IS NULL
;

-- 27 de mar de 2026 11:52:36 BRT
UPDATE AD_Process_Para SET ColumnName='To_LBR_Tax_ID', Name='Tax (To)', Description=NULL, Help=NULL, Placeholder=NULL WHERE AD_Element_ID=1123557 AND IsCentrallyMaintained='Y'
;

-- 27 de mar de 2026 11:52:36 BRT
UPDATE AD_InfoColumn SET ColumnName='To_LBR_Tax_ID', Name='Tax (To)', Description=NULL, Help=NULL, Placeholder=NULL WHERE AD_Element_ID=1123557 AND IsCentrallyMaintained='Y'
;

-- 27 de mar de 2026 11:52:36 BRT
UPDATE AD_Field SET Name='Tax (To)', Description=NULL, Help=NULL, Placeholder=NULL WHERE AD_Column_ID IN (SELECT AD_Column_ID FROM AD_Column WHERE AD_Element_ID=1123557) AND IsCentrallyMaintained='Y'
;

-- 27 de mar de 2026 11:52:36 BRT
UPDATE AD_PrintFormatItem SET PrintName='Tax (To)', Name='Tax (To)' WHERE IsCentrallyMaintained='Y' AND EXISTS (SELECT * FROM AD_Column c WHERE c.AD_Column_ID=AD_PrintFormatItem.AD_Column_ID AND c.AD_Element_ID=1123557)
;

-- 27 de mar de 2026 11:54:18 BRT
INSERT INTO AD_Window (AD_Window_ID,Name,AD_Client_ID,AD_Org_ID,IsActive,Created,CreatedBy,Updated,UpdatedBy,WindowType,Processing,EntityType,IsSOTrx,IsDefault,WinHeight,WinWidth,IsBetaFunctionality,AD_Window_UU) VALUES (1120196,'Tax Reform Mapping',0,0,'Y',TO_TIMESTAMP('2026-03-27 11:54:18','YYYY-MM-DD HH24:MI:SS'),100,TO_TIMESTAMP('2026-03-27 11:54:18','YYYY-MM-DD HH24:MI:SS'),100,'M','N','LBRA','Y','N',0,0,'N','6cd07a5c-3e11-4a7d-a6dc-2a18bc8086a0')
;

-- 27 de mar de 2026 11:55:59 BRT
INSERT INTO AD_Tab (AD_Tab_ID,Name,AD_Window_ID,SeqNo,IsSingleRow,AD_Table_ID,AD_Client_ID,AD_Org_ID,IsActive,Created,CreatedBy,Updated,UpdatedBy,HasTree,IsInfoTab,IsTranslationTab,IsReadOnly,Processing,ImportFields,TabLevel,IsSortTab,EntityType,IsInsertRecord,IsAdvancedTab,AD_Tab_UU,TreeDisplayedOn) VALUES (1120554,'Map',1120196,10,'Y',1120800,0,0,'Y',TO_TIMESTAMP('2026-03-27 11:55:59','YYYY-MM-DD HH24:MI:SS'),100,TO_TIMESTAMP('2026-03-27 11:55:59','YYYY-MM-DD HH24:MI:SS'),100,'N','N','N','N','N','N',0,'N','LBRA','Y','N','0d7d89ed-6edb-4497-b054-350d08d35035','B')
;

-- 27 de mar de 2026 11:56:28 BRT
INSERT INTO AD_Field (AD_Field_ID,Name,Description,Help,AD_Tab_ID,AD_Column_ID,IsDisplayed,DisplayLength,SeqNo,IsSameLine,IsHeading,IsFieldOnly,IsEncrypted,AD_Client_ID,AD_Org_ID,IsActive,Created,CreatedBy,Updated,UpdatedBy,IsReadOnly,IsCentrallyMaintained,EntityType,AD_Field_UU,IsDisplayedGrid,ColumnSpan) VALUES (1132441,'Client','Client/Tenant for this installation.','A Client is a company or a legal entity. You cannot share data between Clients. Tenant is a synonym for Client.',1120554,1134565,'Y',10,10,'N','N','N','N',0,0,'Y',TO_TIMESTAMP('2026-03-27 11:56:27','YYYY-MM-DD HH24:MI:SS'),100,TO_TIMESTAMP('2026-03-27 11:56:27','YYYY-MM-DD HH24:MI:SS'),100,'N','Y','LBRA','32cf7d59-d1b4-4cc4-8c26-2b141e42490a','N',2)
;

-- 27 de mar de 2026 11:56:28 BRT
INSERT INTO AD_Field (AD_Field_ID,Name,Description,Help,AD_Tab_ID,AD_Column_ID,IsDisplayed,DisplayLength,SeqNo,IsSameLine,IsHeading,IsFieldOnly,IsEncrypted,AD_Client_ID,AD_Org_ID,IsActive,Created,CreatedBy,Updated,UpdatedBy,IsReadOnly,IsCentrallyMaintained,EntityType,AD_Field_UU,IsAllowCopy,IsDisplayedGrid,SeqNoGrid,XPosition,ColumnSpan) VALUES (1132442,'Organization','Organizational entity within client','An organization is a unit of your client or legal entity - examples are store, department. You can share data between organizations.',1120554,1134566,'Y',10,20,'N','N','N','N',0,0,'Y',TO_TIMESTAMP('2026-03-27 11:56:28','YYYY-MM-DD HH24:MI:SS'),100,TO_TIMESTAMP('2026-03-27 11:56:28','YYYY-MM-DD HH24:MI:SS'),100,'N','Y','LBRA','1fe78650-08b3-4739-8545-680ff8001f03','Y','Y',10,4,2)
;

-- 27 de mar de 2026 11:56:28 BRT
INSERT INTO AD_Field (AD_Field_ID,Name,Description,Help,AD_Tab_ID,AD_Column_ID,IsDisplayed,DisplayLength,SeqNo,IsSameLine,IsHeading,IsFieldOnly,IsEncrypted,AD_Client_ID,AD_Org_ID,IsActive,Created,CreatedBy,Updated,UpdatedBy,IsReadOnly,IsCentrallyMaintained,EntityType,AD_Field_UU,IsDisplayedGrid,SeqNoGrid,ColumnSpan) VALUES (1132443,'Description','Optional short description of the record','A description is limited to 255 characters.',1120554,1134577,'Y',255,30,'N','N','N','N',0,0,'Y',TO_TIMESTAMP('2026-03-27 11:56:28','YYYY-MM-DD HH24:MI:SS'),100,TO_TIMESTAMP('2026-03-27 11:56:28','YYYY-MM-DD HH24:MI:SS'),100,'N','Y','LBRA','36044702-185d-48f6-a6b1-ba50276836d6','Y',20,5)
;

-- 27 de mar de 2026 11:56:29 BRT
INSERT INTO AD_Field (AD_Field_ID,Name,AD_Tab_ID,AD_Column_ID,IsDisplayed,DisplayLength,IsSameLine,IsHeading,IsFieldOnly,IsEncrypted,AD_Client_ID,AD_Org_ID,IsActive,Created,CreatedBy,Updated,UpdatedBy,IsReadOnly,IsCentrallyMaintained,EntityType,AD_Field_UU,IsDisplayedGrid,ColumnSpan) VALUES (1132444,'Tax Reform Mapping',1120554,1134563,'N',10,'N','N','N','N',0,0,'Y',TO_TIMESTAMP('2026-03-27 11:56:28','YYYY-MM-DD HH24:MI:SS'),100,TO_TIMESTAMP('2026-03-27 11:56:28','YYYY-MM-DD HH24:MI:SS'),100,'N','Y','LBRA','8ddd5847-a242-438e-9acd-6e105e9ee08e','N',2)
;

-- 27 de mar de 2026 11:56:29 BRT
INSERT INTO AD_Field (AD_Field_ID,Name,AD_Tab_ID,AD_Column_ID,IsDisplayed,DisplayLength,IsSameLine,IsHeading,IsFieldOnly,IsEncrypted,AD_Client_ID,AD_Org_ID,IsActive,Created,CreatedBy,Updated,UpdatedBy,IsReadOnly,IsCentrallyMaintained,EntityType,AD_Field_UU,IsDisplayedGrid,ColumnSpan) VALUES (1132445,'LBR_TaxReformMapping_UU',1120554,1134564,'N',36,'N','N','N','N',0,0,'Y',TO_TIMESTAMP('2026-03-27 11:56:29','YYYY-MM-DD HH24:MI:SS'),100,TO_TIMESTAMP('2026-03-27 11:56:29','YYYY-MM-DD HH24:MI:SS'),100,'N','Y','LBRA','6e48dd70-d131-46f1-bb42-bb1ef0907603','N',2)
;

-- 27 de mar de 2026 11:56:30 BRT
INSERT INTO AD_Field (AD_Field_ID,Name,Description,Help,AD_Tab_ID,AD_Column_ID,IsDisplayed,DisplayLength,SeqNo,IsSameLine,IsHeading,IsFieldOnly,IsEncrypted,AD_Client_ID,AD_Org_ID,IsActive,Created,CreatedBy,Updated,UpdatedBy,IsReadOnly,IsCentrallyMaintained,EntityType,AD_Field_UU,IsDisplayedGrid,SeqNoGrid,ColumnSpan) VALUES (1132446,'Brazilian Tax','Primary key table LBR_Tax','Primary key table LBR_Tax',1120554,1134572,'Y',10,40,'N','N','N','N',0,0,'Y',TO_TIMESTAMP('2026-03-27 11:56:29','YYYY-MM-DD HH24:MI:SS'),100,TO_TIMESTAMP('2026-03-27 11:56:29','YYYY-MM-DD HH24:MI:SS'),100,'N','Y','LBRA','097639e9-b653-4393-a494-a75ff8d7a4ae','Y',30,2)
;

-- 27 de mar de 2026 11:56:30 BRT
INSERT INTO AD_Field (AD_Field_ID,Name,Description,Help,AD_Tab_ID,AD_Column_ID,IsDisplayed,DisplayLength,SeqNo,IsSameLine,IsHeading,IsFieldOnly,IsEncrypted,AD_Client_ID,AD_Org_ID,IsActive,Created,CreatedBy,Updated,UpdatedBy,IsReadOnly,IsCentrallyMaintained,EntityType,AD_Field_UU,IsDisplayedGrid,SeqNoGrid,ColumnSpan) VALUES (1132447,'CFOP Name','Defines the CFOP Name','Defines the CFOP Name',1120554,1134573,'Y',5,50,'N','N','N','N',0,0,'Y',TO_TIMESTAMP('2026-03-27 11:56:30','YYYY-MM-DD HH24:MI:SS'),100,TO_TIMESTAMP('2026-03-27 11:56:30','YYYY-MM-DD HH24:MI:SS'),100,'N','Y','LBRA','ddc8cac3-5821-4aaf-a33c-d30fea274122','Y',40,2)
;

-- 27 de mar de 2026 11:56:30 BRT
INSERT INTO AD_Field (AD_Field_ID,Name,AD_Tab_ID,AD_Column_ID,IsDisplayed,DisplayLength,SeqNo,IsSameLine,IsHeading,IsFieldOnly,IsEncrypted,AD_Client_ID,AD_Org_ID,IsActive,Created,CreatedBy,Updated,UpdatedBy,IsReadOnly,IsCentrallyMaintained,EntityType,AD_Field_UU,IsDisplayedGrid,SeqNoGrid,ColumnSpan) VALUES (1132448,'Tax (To)',1120554,1134574,'Y',10,60,'N','N','N','N',0,0,'Y',TO_TIMESTAMP('2026-03-27 11:56:30','YYYY-MM-DD HH24:MI:SS'),100,TO_TIMESTAMP('2026-03-27 11:56:30','YYYY-MM-DD HH24:MI:SS'),100,'N','Y','LBRA','8961c05d-2f34-4895-bb5f-a81b14701b7d','Y',50,2)
;

-- 27 de mar de 2026 11:56:31 BRT
INSERT INTO AD_Field (AD_Field_ID,Name,Description,Help,AD_Tab_ID,AD_Column_ID,IsDisplayed,DisplayLength,SeqNo,IsSameLine,IsHeading,IsFieldOnly,IsEncrypted,AD_Client_ID,AD_Org_ID,IsActive,Created,CreatedBy,Updated,UpdatedBy,IsReadOnly,IsCentrallyMaintained,EntityType,AD_Field_UU,IsDisplayedGrid,SeqNoGrid,ColumnSpan) VALUES (1132449,'Valid from','Valid from including this date (first day)','The Valid From date indicates the first day of a date range',1120554,1134575,'Y',29,70,'N','N','N','N',0,0,'Y',TO_TIMESTAMP('2026-03-27 11:56:30','YYYY-MM-DD HH24:MI:SS'),100,TO_TIMESTAMP('2026-03-27 11:56:30','YYYY-MM-DD HH24:MI:SS'),100,'N','Y','LBRA','02fbe594-3938-43a8-814b-1fe5315d45e1','Y',60,2)
;

-- 27 de mar de 2026 11:56:31 BRT
INSERT INTO AD_Field (AD_Field_ID,Name,Description,Help,AD_Tab_ID,AD_Column_ID,IsDisplayed,DisplayLength,SeqNo,IsSameLine,IsHeading,IsFieldOnly,IsEncrypted,AD_Client_ID,AD_Org_ID,IsActive,Created,CreatedBy,Updated,UpdatedBy,IsReadOnly,IsCentrallyMaintained,EntityType,AD_Field_UU,IsDisplayedGrid,SeqNoGrid,ColumnSpan) VALUES (1132450,'Valid to','Valid to including this date (last day)','The Valid To date indicates the last day of a date range',1120554,1134576,'Y',29,80,'N','N','N','N',0,0,'Y',TO_TIMESTAMP('2026-03-27 11:56:31','YYYY-MM-DD HH24:MI:SS'),100,TO_TIMESTAMP('2026-03-27 11:56:31','YYYY-MM-DD HH24:MI:SS'),100,'N','Y','LBRA','cc371404-3ed3-41cc-b39d-b1d880501b1e','Y',70,2)
;

-- 27 de mar de 2026 11:56:31 BRT
INSERT INTO AD_Field (AD_Field_ID,Name,Description,Help,AD_Tab_ID,AD_Column_ID,IsDisplayed,DisplayLength,SeqNo,IsSameLine,IsHeading,IsFieldOnly,IsEncrypted,AD_Client_ID,AD_Org_ID,IsActive,Created,CreatedBy,Updated,UpdatedBy,IsReadOnly,IsCentrallyMaintained,EntityType,AD_Field_UU,IsDisplayedGrid,SeqNoGrid,XPosition,ColumnSpan) VALUES (1132451,'Active','The record is active in the system','There are two methods of making records unavailable in the system: One is to delete the record, the other is to de-activate the record. A de-activated record is not available for selection, but available for reports.
There are two reasons for de-activating and not deleting records:
(1) The system requires the record for audit purposes.
(2) The record is referenced by other records. E.g., you cannot delete a Business Partner, if there are invoices for this partner record existing. You de-activate the Business Partner and prevent that this record is used for future entries.',1120554,1134567,'Y',1,90,'N','N','N','N',0,0,'Y',TO_TIMESTAMP('2026-03-27 11:56:31','YYYY-MM-DD HH24:MI:SS'),100,TO_TIMESTAMP('2026-03-27 11:56:31','YYYY-MM-DD HH24:MI:SS'),100,'N','Y','LBRA','eef38c9f-90e5-4a1d-8a87-c32c009a7884','Y',80,2,2)
;

-- 27 de mar de 2026 11:59:33 BRT
UPDATE AD_Field SET IsDisplayed='Y', SeqNo=30, AD_Reference_Value_ID=NULL, AD_Val_Rule_ID=NULL, XPosition=1, ColumnSpan=5, NumLines=3, IsToolbarButton=NULL,Updated=TO_TIMESTAMP('2026-03-27 11:59:33','YYYY-MM-DD HH24:MI:SS'),UpdatedBy=100 WHERE AD_Field_ID=1132443
;

-- 27 de mar de 2026 11:59:33 BRT
UPDATE AD_Field SET IsDisplayed='Y', SeqNo=40, AD_FieldGroup_ID=1120091, AD_Reference_Value_ID=NULL, AD_Val_Rule_ID=NULL, XPosition=1, ColumnSpan=1, IsToolbarButton=NULL,Updated=TO_TIMESTAMP('2026-03-27 11:59:33','YYYY-MM-DD HH24:MI:SS'),UpdatedBy=100 WHERE AD_Field_ID=1132449
;

-- 27 de mar de 2026 11:59:33 BRT
UPDATE AD_Field SET IsDisplayed='Y', SeqNo=50, AD_Reference_Value_ID=NULL, AD_Val_Rule_ID=NULL, XPosition=5, ColumnSpan=1, IsToolbarButton=NULL,Updated=TO_TIMESTAMP('2026-03-27 11:59:33','YYYY-MM-DD HH24:MI:SS'),UpdatedBy=100 WHERE AD_Field_ID=1132451
;

-- 27 de mar de 2026 11:59:33 BRT
UPDATE AD_Field SET IsDisplayed='Y', SeqNo=60, AD_Reference_Value_ID=NULL, AD_Val_Rule_ID=NULL, XPosition=1, ColumnSpan=1, IsToolbarButton=NULL,Updated=TO_TIMESTAMP('2026-03-27 11:59:33','YYYY-MM-DD HH24:MI:SS'),UpdatedBy=100 WHERE AD_Field_ID=1132450
;

-- 27 de mar de 2026 11:59:33 BRT
UPDATE AD_Field SET IsDisplayed='Y', SeqNo=70, AD_Reference_Value_ID=NULL, AD_Val_Rule_ID=NULL, XPosition=1, IsToolbarButton=NULL,Updated=TO_TIMESTAMP('2026-03-27 11:59:33','YYYY-MM-DD HH24:MI:SS'),UpdatedBy=100 WHERE AD_Field_ID=1132446
;

-- 27 de mar de 2026 11:59:33 BRT
UPDATE AD_Field SET IsDisplayed='Y', SeqNo=80, AD_Reference_Value_ID=NULL, AD_Val_Rule_ID=NULL, XPosition=4, IsToolbarButton=NULL,Updated=TO_TIMESTAMP('2026-03-27 11:59:33','YYYY-MM-DD HH24:MI:SS'),UpdatedBy=100 WHERE AD_Field_ID=1132447
;

-- 27 de mar de 2026 11:59:33 BRT
UPDATE AD_Field SET IsDisplayed='Y', SeqNo=90, AD_FieldGroup_ID=111, AD_Reference_Value_ID=NULL, AD_Val_Rule_ID=NULL, XPosition=1, ColumnSpan=2, IsToolbarButton=NULL,Updated=TO_TIMESTAMP('2026-03-27 11:59:33','YYYY-MM-DD HH24:MI:SS'),UpdatedBy=100 WHERE AD_Field_ID=1132448
;

-- 27 de mar de 2026 11:59:33 BRT
UPDATE AD_Field SET SeqNo=0, AD_Reference_Value_ID=NULL, AD_Val_Rule_ID=NULL, IsToolbarButton=NULL,Updated=TO_TIMESTAMP('2026-03-27 11:59:33','YYYY-MM-DD HH24:MI:SS'),UpdatedBy=100 WHERE AD_Field_ID=1132445
;

-- 27 de mar de 2026 11:59:33 BRT
UPDATE AD_Field SET SeqNo=0, AD_Reference_Value_ID=NULL, AD_Val_Rule_ID=NULL, IsToolbarButton=NULL,Updated=TO_TIMESTAMP('2026-03-27 11:59:33','YYYY-MM-DD HH24:MI:SS'),UpdatedBy=100 WHERE AD_Field_ID=1132444
;

-- 27 de mar de 2026 12:00:21 BRT
UPDATE AD_Column SET AD_Reference_ID=1000006,Updated=TO_TIMESTAMP('2026-03-27 12:00:21','YYYY-MM-DD HH24:MI:SS'),UpdatedBy=100 WHERE AD_Column_ID=1134574
;

-- 27 de mar de 2026 12:02:03 BRT
INSERT INTO AD_Menu (AD_Menu_ID,Name,"action",AD_Window_ID,AD_Client_ID,AD_Org_ID,IsActive,Created,CreatedBy,Updated,UpdatedBy,IsSummary,IsSOTrx,IsReadOnly,EntityType,IsCentrallyMaintained,AD_Menu_UU) VALUES (1120462,'Tax Reform Mapping','W',1120196,0,0,'Y',TO_TIMESTAMP('2026-03-27 12:02:03','YYYY-MM-DD HH24:MI:SS'),100,TO_TIMESTAMP('2026-03-27 12:02:03','YYYY-MM-DD HH24:MI:SS'),100,'N','Y','N','LBRA','Y','d746b0c4-325b-4105-b066-a5ddf8fc1286')
;

-- 27 de mar de 2026 12:02:03 BRT
INSERT INTO AD_TreeNodeMM (AD_Client_ID,AD_Org_ID, IsActive,Created,CreatedBy,Updated,UpdatedBy, AD_Tree_ID, Node_ID, Parent_ID, SeqNo, AD_TreeNodeMM_UU) SELECT t.AD_Client_ID, 0, 'Y', statement_timestamp(), 100, statement_timestamp(), 100,t.AD_Tree_ID, 1120462, 0, 999, Generate_UUID() FROM AD_Tree t WHERE t.AD_Client_ID=0 AND t.IsActive='Y' AND t.IsAllNodes='Y' AND t.TreeType='MM' AND NOT EXISTS (SELECT * FROM AD_TreeNodeMM e WHERE e.AD_Tree_ID=t.AD_Tree_ID AND Node_ID=1120462)
;

-- 27 de mar de 2026 12:02:26 BRT
UPDATE AD_TreeNodeMM SET Parent_ID=0, SeqNo=0, Updated=statement_timestamp() WHERE AD_Tree_ID=10 AND Node_ID=218
;

-- 27 de mar de 2026 12:02:26 BRT
UPDATE AD_TreeNodeMM SET Parent_ID=0, SeqNo=1, Updated=statement_timestamp() WHERE AD_Tree_ID=10 AND Node_ID=153
;

-- 27 de mar de 2026 12:02:27 BRT
UPDATE AD_TreeNodeMM SET Parent_ID=0, SeqNo=2, Updated=statement_timestamp() WHERE AD_Tree_ID=10 AND Node_ID=263
;

-- 27 de mar de 2026 12:02:27 BRT
UPDATE AD_TreeNodeMM SET Parent_ID=0, SeqNo=3, Updated=statement_timestamp() WHERE AD_Tree_ID=10 AND Node_ID=166
;

-- 27 de mar de 2026 12:02:27 BRT
UPDATE AD_TreeNodeMM SET Parent_ID=0, SeqNo=4, Updated=statement_timestamp() WHERE AD_Tree_ID=10 AND Node_ID=203
;

-- 27 de mar de 2026 12:02:27 BRT
UPDATE AD_TreeNodeMM SET Parent_ID=0, SeqNo=5, Updated=statement_timestamp() WHERE AD_Tree_ID=10 AND Node_ID=53242
;

-- 27 de mar de 2026 12:02:27 BRT
UPDATE AD_TreeNodeMM SET Parent_ID=0, SeqNo=6, Updated=statement_timestamp() WHERE AD_Tree_ID=10 AND Node_ID=1120359
;

-- 27 de mar de 2026 12:02:27 BRT
UPDATE AD_TreeNodeMM SET Parent_ID=0, SeqNo=7, Updated=statement_timestamp() WHERE AD_Tree_ID=10 AND Node_ID=236
;

-- 27 de mar de 2026 12:02:27 BRT
UPDATE AD_TreeNodeMM SET Parent_ID=0, SeqNo=8, Updated=statement_timestamp() WHERE AD_Tree_ID=10 AND Node_ID=183
;

-- 27 de mar de 2026 12:02:27 BRT
UPDATE AD_TreeNodeMM SET Parent_ID=0, SeqNo=9, Updated=statement_timestamp() WHERE AD_Tree_ID=10 AND Node_ID=160
;

-- 27 de mar de 2026 12:02:27 BRT
UPDATE AD_TreeNodeMM SET Parent_ID=0, SeqNo=10, Updated=statement_timestamp() WHERE AD_Tree_ID=10 AND Node_ID=278
;

-- 27 de mar de 2026 12:02:27 BRT
UPDATE AD_TreeNodeMM SET Parent_ID=0, SeqNo=11, Updated=statement_timestamp() WHERE AD_Tree_ID=10 AND Node_ID=345
;

-- 27 de mar de 2026 12:02:27 BRT
UPDATE AD_TreeNodeMM SET Parent_ID=0, SeqNo=12, Updated=statement_timestamp() WHERE AD_Tree_ID=10 AND Node_ID=53296
;

-- 27 de mar de 2026 12:02:27 BRT
UPDATE AD_TreeNodeMM SET Parent_ID=0, SeqNo=13, Updated=statement_timestamp() WHERE AD_Tree_ID=10 AND Node_ID=53014
;

-- 27 de mar de 2026 12:02:27 BRT
UPDATE AD_TreeNodeMM SET Parent_ID=0, SeqNo=14, Updated=statement_timestamp() WHERE AD_Tree_ID=10 AND Node_ID=53108
;

-- 27 de mar de 2026 12:02:27 BRT
UPDATE AD_TreeNodeMM SET Parent_ID=0, SeqNo=15, Updated=statement_timestamp() WHERE AD_Tree_ID=10 AND Node_ID=1000000
;

-- 27 de mar de 2026 12:02:27 BRT
UPDATE AD_TreeNodeMM SET Parent_ID=1000015, SeqNo=0, Updated=statement_timestamp() WHERE AD_Tree_ID=10 AND Node_ID=1120182
;

-- 27 de mar de 2026 12:02:27 BRT
UPDATE AD_TreeNodeMM SET Parent_ID=1000015, SeqNo=1, Updated=statement_timestamp() WHERE AD_Tree_ID=10 AND Node_ID=1000018
;

-- 27 de mar de 2026 12:02:27 BRT
UPDATE AD_TreeNodeMM SET Parent_ID=1000015, SeqNo=2, Updated=statement_timestamp() WHERE AD_Tree_ID=10 AND Node_ID=1120018
;

-- 27 de mar de 2026 12:02:27 BRT
UPDATE AD_TreeNodeMM SET Parent_ID=1000015, SeqNo=3, Updated=statement_timestamp() WHERE AD_Tree_ID=10 AND Node_ID=1120363
;

-- 27 de mar de 2026 12:02:27 BRT
UPDATE AD_TreeNodeMM SET Parent_ID=1000015, SeqNo=4, Updated=statement_timestamp() WHERE AD_Tree_ID=10 AND Node_ID=1000017
;

-- 27 de mar de 2026 12:02:27 BRT
UPDATE AD_TreeNodeMM SET Parent_ID=1000015, SeqNo=5, Updated=statement_timestamp() WHERE AD_Tree_ID=10 AND Node_ID=1120422
;

-- 27 de mar de 2026 12:02:27 BRT
UPDATE AD_TreeNodeMM SET Parent_ID=1000015, SeqNo=6, Updated=statement_timestamp() WHERE AD_Tree_ID=10 AND Node_ID=1000019
;

-- 27 de mar de 2026 12:02:27 BRT
UPDATE AD_TreeNodeMM SET Parent_ID=1000015, SeqNo=7, Updated=statement_timestamp() WHERE AD_Tree_ID=10 AND Node_ID=1120462
;

-- 27 de mar de 2026 12:02:27 BRT
UPDATE AD_TreeNodeMM SET Parent_ID=1000015, SeqNo=8, Updated=statement_timestamp() WHERE AD_Tree_ID=10 AND Node_ID=1000013
;

-- 27 de mar de 2026 12:02:27 BRT
UPDATE AD_TreeNodeMM SET Parent_ID=1000015, SeqNo=9, Updated=statement_timestamp() WHERE AD_Tree_ID=10 AND Node_ID=1000028
;

-- 27 de mar de 2026 12:02:27 BRT
UPDATE AD_TreeNodeMM SET Parent_ID=1000015, SeqNo=10, Updated=statement_timestamp() WHERE AD_Tree_ID=10 AND Node_ID=1120287
;

-- 27 de mar de 2026 12:02:27 BRT
UPDATE AD_TreeNodeMM SET Parent_ID=1000015, SeqNo=11, Updated=statement_timestamp() WHERE AD_Tree_ID=10 AND Node_ID=1120243
;

-- 27 de mar de 2026 12:02:27 BRT
UPDATE AD_TreeNodeMM SET Parent_ID=1000015, SeqNo=12, Updated=statement_timestamp() WHERE AD_Tree_ID=10 AND Node_ID=1000009
;

-- 27 de mar de 2026 12:02:55 BRT
UPDATE AD_Column SET IsUpdateable='Y', IsAllowCopy='N',Updated=TO_TIMESTAMP('2026-03-27 12:02:55','YYYY-MM-DD HH24:MI:SS'),UpdatedBy=100 WHERE AD_Column_ID=1134566
;


SELECT Register_Migration_Script ('202603271330_TaxReformMapping.sql') FROM DUAL
;
