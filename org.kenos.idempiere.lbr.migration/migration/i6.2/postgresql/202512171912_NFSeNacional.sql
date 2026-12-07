CREATE TABLE LBR_NFSeProviderURL (
    LBR_NFSeProviderURL_ID     NUMERIC(10,0)    NOT NULL,
    LBR_NFSeProviderURL_UU     VARCHAR(36)      DEFAULT NULL,
    AD_Client_ID            NUMERIC(10,0)    NOT NULL,
    AD_Org_ID               NUMERIC(10,0)    NOT NULL,
    IsActive                CHAR(1)          DEFAULT 'Y' CHECK (IsActive IN ('Y','N')) NOT NULL,
    Created                 TIMESTAMP        DEFAULT statement_timestamp() NOT NULL,
    CreatedBy               NUMERIC(10,0)    NOT NULL,
    Updated                 TIMESTAMP        DEFAULT statement_timestamp() NOT NULL,
    UpdatedBy               NUMERIC(10,0)    NOT NULL,
    Name					VARCHAR (255) NOT NULL DEFAULT NULL,
    CONSTRAINT LBR_NFSeProviderURL_Key PRIMARY KEY (LBR_NFSeProviderURL_ID),
    CONSTRAINT LBR_NFSeProviderURL_UU_UQ UNIQUE (LBR_NFSeProviderURL_UU)
);

CREATE TABLE LBR_NFSeProvider (
    LBR_NFSeProvider_ID     NUMERIC(10,0)    NOT NULL,
    LBR_NFSeProvider_UU     VARCHAR(36)      DEFAULT NULL,
    AD_Client_ID            NUMERIC(10,0)    NOT NULL,
    AD_Org_ID               NUMERIC(10,0)    NOT NULL,
    IsActive                CHAR(1)          DEFAULT 'Y' CHECK (IsActive IN ('Y','N')) NOT NULL,
    Created                 TIMESTAMP        DEFAULT statement_timestamp() NOT NULL,
    CreatedBy               NUMERIC(10,0)    NOT NULL,
    Updated                 TIMESTAMP        DEFAULT statement_timestamp() NOT NULL,
    UpdatedBy               NUMERIC(10,0)    NOT NULL,
    Name					VARCHAR (255) NOT NULL DEFAULT NULL,
    CONSTRAINT LBR_NFSeProvider_Key PRIMARY KEY (LBR_NFSeProvider_ID),
    CONSTRAINT LBR_NFSeProvider_UU_UQ UNIQUE (LBR_NFSeProvider_UU)
);

CREATE TABLE LBR_NFSeServiceCode (
    LBR_NFSeServiceCode_ID     NUMERIC(10,0)    NOT NULL,
    LBR_NFSeServiceCode_UU     VARCHAR(36)      DEFAULT NULL,
    AD_Client_ID            NUMERIC(10,0)    NOT NULL,
    AD_Org_ID               NUMERIC(10,0)    NOT NULL,
    IsActive                CHAR(1)          DEFAULT 'Y' CHECK (IsActive IN ('Y','N')) NOT NULL,
    Created                 TIMESTAMP        DEFAULT statement_timestamp() NOT NULL,
    CreatedBy               NUMERIC(10,0)    NOT NULL,
    Updated                 TIMESTAMP        DEFAULT statement_timestamp() NOT NULL,
    UpdatedBy               NUMERIC(10,0)    NOT NULL,
    Value					VARCHAR (6) NOT NULL DEFAULT NULL,
    Name					VARCHAR (512) NOT NULL DEFAULT NULL,
    Description				VARCHAR (1024) DEFAULT NULL,
    CONSTRAINT LBR_NFSeServiceCode_Key PRIMARY KEY (LBR_NFSeServiceCode_ID),
    CONSTRAINT LBR_NFSeServiceCode_UU_UQ UNIQUE (LBR_NFSeServiceCode_UU)
);

CREATE TABLE LBR_NFSeOperation (
    LBR_NFSeOperation_ID     NUMERIC(10,0)    NOT NULL,
    LBR_NFSeOperation_UU     VARCHAR(36)      DEFAULT NULL,
    AD_Client_ID            NUMERIC(10,0)    NOT NULL,
    AD_Org_ID               NUMERIC(10,0)    NOT NULL,
    IsActive                CHAR(1)          DEFAULT 'Y' CHECK (IsActive IN ('Y','N')) NOT NULL,
    Created                 TIMESTAMP        DEFAULT statement_timestamp() NOT NULL,
    CreatedBy               NUMERIC(10,0)    NOT NULL,
    Updated                 TIMESTAMP        DEFAULT statement_timestamp() NOT NULL,
    UpdatedBy               NUMERIC(10,0)    NOT NULL,
    Value					VARCHAR (12) NOT NULL DEFAULT NULL,
    Name					VARCHAR (255) NOT NULL DEFAULT NULL,
    Description				VARCHAR (1024) DEFAULT NULL,
    CONSTRAINT LBR_NFSeOperation_Key PRIMARY KEY (LBR_NFSeOperation_ID),
    CONSTRAINT LBR_NFSeOperation_UU_UQ UNIQUE (LBR_NFSeOperation_UU)
);

-- 17 de dez de 2025 16:44:55 BRT
INSERT INTO AD_Column (AD_Column_ID,Version,Name,Description,Help,AD_Table_ID,ColumnName,FieldLength,IsKey,IsParent,IsMandatory,IsTranslated,IsIdentifier,SeqNo,IsEncrypted,AD_Reference_ID,AD_Client_ID,AD_Org_ID,IsActive,Created,CreatedBy,Updated,UpdatedBy,AD_Element_ID,IsUpdateable,IsSelectionColumn,EntityType,IsSyncDatabase,IsAlwaysUpdateable,IsAutocomplete,IsAllowLogging,AD_Column_UU,IsAllowCopy,SeqNoSelection,IsToolbarButton,IsSecure,IsHtml) VALUES (1134441,0,'Name','Alphanumeric identifier of the entity','The name of an entity (record) is used as an default search option in addition to the search key. The name is up to 60 characters in length.',1120576,'Name',60,'N','N','N','N','Y',0,'N',10,0,0,'Y',TO_TIMESTAMP('2025-12-17 16:44:54','YYYY-MM-DD HH24:MI:SS'),100,TO_TIMESTAMP('2025-12-17 16:44:54','YYYY-MM-DD HH24:MI:SS'),100,469,'Y','Y','LBRA','N','N','N','Y','4c6b3c03-5655-49ff-b322-f5ceeec7c446','Y',10,'N','N','N')
;

-- 17 de dez de 2025 16:44:59 BRT
ALTER TABLE LBR_NBS ADD COLUMN Name VARCHAR(60) DEFAULT NULL 
;

-- 17 de dez de 2025 16:45:05 BRT
UPDATE AD_Column SET SeqNo=2,Updated=TO_TIMESTAMP('2025-12-17 16:45:05','YYYY-MM-DD HH24:MI:SS'),UpdatedBy=100 WHERE AD_Column_ID=1134441
;

-- 17 de dez de 2025 16:45:53 BRT
UPDATE AD_Column SET FieldLength=255,Updated=TO_TIMESTAMP('2025-12-17 16:45:53','YYYY-MM-DD HH24:MI:SS'),UpdatedBy=100 WHERE AD_Column_ID=1134441
;

-- 17 de dez de 2025 16:45:55 BRT
INSERT INTO t_alter_column values('lbr_nbs','Name','VARCHAR(255)',null,'NULL')
;

-- 17 de dez de 2025 16:47:06 BRT
INSERT INTO AD_Field (AD_Field_ID,Name,Description,Help,AD_Tab_ID,AD_Column_ID,IsDisplayed,DisplayLength,SeqNo,IsSameLine,IsHeading,IsFieldOnly,IsEncrypted,AD_Client_ID,AD_Org_ID,IsActive,Created,CreatedBy,Updated,UpdatedBy,IsReadOnly,IsCentrallyMaintained,EntityType,AD_Field_UU,IsDisplayedGrid,SeqNoGrid,ColumnSpan) VALUES (1132329,'Name','Alphanumeric identifier of the entity','The name of an entity (record) is used as an default search option in addition to the search key. The name is up to 60 characters in length.',1120276,1134441,'Y',255,50,'N','N','N','N',0,0,'Y',TO_TIMESTAMP('2025-12-17 16:47:06','YYYY-MM-DD HH24:MI:SS'),100,TO_TIMESTAMP('2025-12-17 16:47:06','YYYY-MM-DD HH24:MI:SS'),100,'N','Y','LBRA','d6a744f4-816c-4dc9-9901-a0ea5bfd8c39','Y',50,5)
;

-- 17 de dez de 2025 16:47:19 BRT
UPDATE AD_Field SET IsDisplayed='Y', SeqNo=40, AD_Reference_Value_ID=NULL, AD_Val_Rule_ID=NULL, XPosition=5, IsToolbarButton=NULL,Updated=TO_TIMESTAMP('2025-12-17 16:47:19','YYYY-MM-DD HH24:MI:SS'),UpdatedBy=100 WHERE AD_Field_ID=1127143
;

-- 17 de dez de 2025 16:47:19 BRT
UPDATE AD_Field SET SeqNo=60, AD_Reference_Value_ID=NULL, AD_Val_Rule_ID=NULL, IsToolbarButton=NULL,Updated=TO_TIMESTAMP('2025-12-17 16:47:19','YYYY-MM-DD HH24:MI:SS'),UpdatedBy=100 WHERE AD_Field_ID=1127145
;

-- 17 de dez de 2025 16:47:19 BRT
UPDATE AD_Field SET SeqNo=0, AD_Reference_Value_ID=NULL, AD_Val_Rule_ID=NULL, IsToolbarButton=NULL,Updated=TO_TIMESTAMP('2025-12-17 16:47:19','YYYY-MM-DD HH24:MI:SS'),UpdatedBy=100 WHERE AD_Field_ID=1127146
;

-- 17 de dez de 2025 16:50:33 BRT
UPDATE AD_Column SET FieldLength=1024,Updated=TO_TIMESTAMP('2025-12-17 16:50:33','YYYY-MM-DD HH24:MI:SS'),UpdatedBy=100 WHERE AD_Column_ID=1134441
;

-- 17 de dez de 2025 16:50:34 BRT
INSERT INTO t_alter_column values('lbr_nbs','Name','VARCHAR(1024)',null,'NULL')
;

-- 17 de dez de 2025 16:52:12 BRT
UPDATE AD_Table SET AccessLevel='6',Updated=TO_TIMESTAMP('2025-12-17 16:52:12','YYYY-MM-DD HH24:MI:SS'),UpdatedBy=100 WHERE AD_Table_ID=1120576
;

-- 17 de dez de 2025 16:52:24 BRT
UPDATE AD_Table SET AccessLevel='6',Updated=TO_TIMESTAMP('2025-12-17 16:52:24','YYYY-MM-DD HH24:MI:SS'),UpdatedBy=100 WHERE AD_Table_ID=1000009
;

-- 17 de dez de 2025 16:56:05 BRT
INSERT INTO AD_Table (AD_Table_ID,Name,TableName,LoadSeq,AccessLevel,AD_Client_ID,AD_Org_ID,IsActive,Created,CreatedBy,Updated,UpdatedBy,IsSecurityEnabled,IsDeleteable,IsHighVolume,IsView,EntityType,ImportTable,IsChangeLog,ReplicationType,CopyColumnsFromTable,IsCentrallyMaintained,AD_Table_UU,Processing,DatabaseViewDrop,CopyComponentsFromView,IsSystemLanguage) VALUES (1120793,'NFSe Provider','LBR_NFSeProviderURL',0,'6',0,0,'Y',TO_TIMESTAMP('2025-12-17 16:56:05','YYYY-MM-DD HH24:MI:SS'),100,TO_TIMESTAMP('2025-12-17 16:56:05','YYYY-MM-DD HH24:MI:SS'),100,'N','Y','N','N','LBRA','N','Y','L','N','Y','56cd2f76-2191-4ed4-95b8-bfd1128a31f4','N','N','N','N')
;

-- 17 de dez de 2025 16:56:06 BRT
INSERT INTO AD_Sequence (Name,CurrentNext,IsAudited,StartNewYear,Description,IsActive,IsTableID,AD_Client_ID,AD_Org_ID,Created,CreatedBy,Updated,UpdatedBy,AD_Sequence_ID,IsAutoSequence,StartNo,IncrementNo,CurrentNextSys,AD_Sequence_UU) VALUES ('LBR_NFSeProviderURL',1000000,'N','N','Table LBR_NFSeProviderURL','Y','Y',0,0,TO_TIMESTAMP('2025-12-17 16:56:05','YYYY-MM-DD HH24:MI:SS'),100,TO_TIMESTAMP('2025-12-17 16:56:05','YYYY-MM-DD HH24:MI:SS'),100,1154103,'Y',1000000,1,200000,'d2b3f778-297a-405d-9fd2-4c22263a0744')
;

-- 17 de dez de 2025 16:59:20 BRT
INSERT INTO AD_Element (AD_Element_ID,AD_Client_ID,AD_Org_ID,IsActive,Created,CreatedBy,Updated,UpdatedBy,ColumnName,Name,PrintName,EntityType,AD_Element_UU) VALUES (1123529,0,0,'Y',TO_TIMESTAMP('2025-12-17 16:59:19','YYYY-MM-DD HH24:MI:SS'),100,TO_TIMESTAMP('2025-12-17 16:59:19','YYYY-MM-DD HH24:MI:SS'),100,'LBR_NFSeProviderURL_ID','NFSe Provider','NFSe Provider','LBRA','9fcbb843-4d26-48f2-be96-15064b7628e1')
;

-- 17 de dez de 2025 16:59:20 BRT
INSERT INTO AD_Column (AD_Column_ID,Version,Name,AD_Table_ID,ColumnName,FieldLength,IsKey,IsParent,IsMandatory,IsTranslated,IsIdentifier,IsEncrypted,AD_Reference_ID,AD_Client_ID,AD_Org_ID,IsActive,Created,CreatedBy,Updated,UpdatedBy,AD_Element_ID,IsUpdateable,IsSelectionColumn,EntityType,IsAlwaysUpdateable,AD_Column_UU,IsToolbarButton) VALUES (1134442,0.0,'NFSe Provider',1120793,'LBR_NFSeProviderURL_ID',10,'Y','N','Y','N','N','N',13,0,0,'Y',TO_TIMESTAMP('2025-12-17 16:59:19','YYYY-MM-DD HH24:MI:SS'),100,TO_TIMESTAMP('2025-12-17 16:59:19','YYYY-MM-DD HH24:MI:SS'),100,1123529,'N','N','LBRA','N','9b52eac9-7ff3-492c-ac4c-6ffab5cf32b9','N')
;

-- 17 de dez de 2025 16:59:20 BRT
INSERT INTO AD_Element (AD_Element_ID,AD_Client_ID,AD_Org_ID,IsActive,Created,CreatedBy,Updated,UpdatedBy,ColumnName,Name,PrintName,EntityType,AD_Element_UU) VALUES (1123530,0,0,'Y',TO_TIMESTAMP('2025-12-17 16:59:20','YYYY-MM-DD HH24:MI:SS'),100,TO_TIMESTAMP('2025-12-17 16:59:20','YYYY-MM-DD HH24:MI:SS'),100,'LBR_NFSeProviderURL_UU','LBR_NFSeProviderURL_UU','LBR_NFSeProviderURL_UU','LBRA','564e6552-0cfb-40d0-8094-94cdfc2325d7')
;

-- 17 de dez de 2025 16:59:21 BRT
INSERT INTO AD_Column (AD_Column_ID,Version,Name,AD_Table_ID,ColumnName,FieldLength,IsKey,IsParent,IsMandatory,IsTranslated,IsIdentifier,IsEncrypted,AD_Reference_ID,AD_Client_ID,AD_Org_ID,IsActive,Created,CreatedBy,Updated,UpdatedBy,AD_Element_ID,IsUpdateable,IsSelectionColumn,EntityType,IsAlwaysUpdateable,AD_Column_UU,IsToolbarButton) VALUES (1134443,0.0,'LBR_NFSeProviderURL_UU',1120793,'LBR_NFSeProviderURL_UU',36,'N','N','N','N','N','N',10,0,0,'Y',TO_TIMESTAMP('2025-12-17 16:59:20','YYYY-MM-DD HH24:MI:SS'),100,TO_TIMESTAMP('2025-12-17 16:59:20','YYYY-MM-DD HH24:MI:SS'),100,1123530,'N','N','LBRA','N','69d691b8-8f5b-4991-9003-1de81182646e','N')
;

-- 17 de dez de 2025 16:59:21 BRT
INSERT INTO AD_Column (AD_Column_ID,Version,Name,Description,Help,AD_Table_ID,AD_Val_Rule_ID,ColumnName,DefaultValue,FieldLength,IsKey,IsParent,IsMandatory,IsTranslated,IsIdentifier,IsEncrypted,AD_Reference_ID,AD_Client_ID,AD_Org_ID,IsActive,Created,CreatedBy,Updated,UpdatedBy,AD_Element_ID,IsUpdateable,IsSelectionColumn,EntityType,IsAlwaysUpdateable,AD_Column_UU,IsToolbarButton,FKConstraintType) VALUES (1134444,0.0,'Client','Client/Tenant for this installation.','A Client is a company or a legal entity. You cannot share data between Clients. Tenant is a synonym for Client.',1120793,129,'AD_Client_ID','@#AD_Client_ID@',10,'N','N','Y','N','N','N',19,0,0,'Y',TO_TIMESTAMP('2025-12-17 16:59:21','YYYY-MM-DD HH24:MI:SS'),100,TO_TIMESTAMP('2025-12-17 16:59:21','YYYY-MM-DD HH24:MI:SS'),100,102,'N','N','LBRA','N','f6f33722-26d7-452b-9a39-2391ad8efb09','N','D')
;

-- 17 de dez de 2025 16:59:22 BRT
INSERT INTO AD_Column (AD_Column_ID,Version,Name,Description,Help,AD_Table_ID,AD_Val_Rule_ID,ColumnName,DefaultValue,FieldLength,IsKey,IsParent,IsMandatory,IsTranslated,IsIdentifier,IsEncrypted,AD_Reference_ID,AD_Client_ID,AD_Org_ID,IsActive,Created,CreatedBy,Updated,UpdatedBy,AD_Element_ID,IsUpdateable,IsSelectionColumn,EntityType,IsAlwaysUpdateable,AD_Column_UU,IsToolbarButton,FKConstraintType) VALUES (1134445,0.0,'Organization','Organizational entity within client','An organization is a unit of your client or legal entity - examples are store, department. You can share data between organizations.',1120793,104,'AD_Org_ID','@#AD_Org_ID@',10,'N','N','Y','N','N','N',19,0,0,'Y',TO_TIMESTAMP('2025-12-17 16:59:21','YYYY-MM-DD HH24:MI:SS'),100,TO_TIMESTAMP('2025-12-17 16:59:21','YYYY-MM-DD HH24:MI:SS'),100,113,'N','N','LBRA','N','7be1d109-683e-4eec-9cf5-e3a83eb2fed9','N','D')
;

-- 17 de dez de 2025 16:59:22 BRT
INSERT INTO AD_Column (AD_Column_ID,Version,Name,Description,Help,AD_Table_ID,ColumnName,DefaultValue,FieldLength,IsKey,IsParent,IsMandatory,IsTranslated,IsIdentifier,IsEncrypted,AD_Reference_ID,AD_Client_ID,AD_Org_ID,IsActive,Created,CreatedBy,Updated,UpdatedBy,AD_Element_ID,IsUpdateable,IsSelectionColumn,EntityType,IsAlwaysUpdateable,AD_Column_UU,IsToolbarButton) VALUES (1134446,0.0,'Active','The record is active in the system','There are two methods of making records unavailable in the system: One is to delete the record, the other is to de-activate the record. A de-activated record is not available for selection, but available for reports.
There are two reasons for de-activating and not deleting records:
(1) The system requires the record for audit purposes.
(2) The record is referenced by other records. E.g., you cannot delete a Business Partner, if there are invoices for this partner record existing. You de-activate the Business Partner and prevent that this record is used for future entries.',1120793,'IsActive','Y',1,'N','N','Y','N','N','N',20,0,0,'Y',TO_TIMESTAMP('2025-12-17 16:59:22','YYYY-MM-DD HH24:MI:SS'),100,TO_TIMESTAMP('2025-12-17 16:59:22','YYYY-MM-DD HH24:MI:SS'),100,348,'Y','N','LBRA','N','09e90841-8af2-48f2-9af9-fa99b04b1ce7','N')
;

-- 17 de dez de 2025 16:59:23 BRT
INSERT INTO AD_Column (AD_Column_ID,Version,Name,Description,Help,AD_Table_ID,ColumnName,DefaultValue,FieldLength,IsKey,IsParent,IsMandatory,IsTranslated,IsIdentifier,IsEncrypted,AD_Reference_ID,AD_Client_ID,AD_Org_ID,IsActive,Created,CreatedBy,Updated,UpdatedBy,AD_Element_ID,IsUpdateable,IsSelectionColumn,EntityType,IsAlwaysUpdateable,AD_Column_UU,IsToolbarButton) VALUES (1134447,0.0,'Created','Date this record was created','The Created field indicates the date that this record was created.',1120793,'Created','SYSDATE',29,'N','N','Y','N','N','N',16,0,0,'Y',TO_TIMESTAMP('2025-12-17 16:59:22','YYYY-MM-DD HH24:MI:SS'),100,TO_TIMESTAMP('2025-12-17 16:59:22','YYYY-MM-DD HH24:MI:SS'),100,245,'N','N','LBRA','N','7a3fbbde-ade2-458f-98ed-2e1c8664863f','N')
;

-- 17 de dez de 2025 16:59:23 BRT
INSERT INTO AD_Column (AD_Column_ID,Version,Name,Description,Help,AD_Table_ID,ColumnName,FieldLength,IsKey,IsParent,IsMandatory,IsTranslated,IsIdentifier,IsEncrypted,AD_Reference_ID,AD_Reference_Value_ID,AD_Client_ID,AD_Org_ID,IsActive,Created,CreatedBy,Updated,UpdatedBy,AD_Element_ID,IsUpdateable,IsSelectionColumn,EntityType,IsAlwaysUpdateable,AD_Column_UU,IsToolbarButton,FKConstraintType) VALUES (1134448,0.0,'Created By','User who created this records','The Created By field indicates the user who created this record.',1120793,'CreatedBy',10,'N','N','Y','N','N','N',18,110,0,0,'Y',TO_TIMESTAMP('2025-12-17 16:59:23','YYYY-MM-DD HH24:MI:SS'),100,TO_TIMESTAMP('2025-12-17 16:59:23','YYYY-MM-DD HH24:MI:SS'),100,246,'N','N','LBRA','N','6a92e526-4978-4cf1-a6d0-e40f242b1a64','N','D')
;

-- 17 de dez de 2025 16:59:23 BRT
INSERT INTO AD_Column (AD_Column_ID,Version,Name,Description,Help,AD_Table_ID,ColumnName,DefaultValue,FieldLength,IsKey,IsParent,IsMandatory,IsTranslated,IsIdentifier,IsEncrypted,AD_Reference_ID,AD_Client_ID,AD_Org_ID,IsActive,Created,CreatedBy,Updated,UpdatedBy,AD_Element_ID,IsUpdateable,IsSelectionColumn,EntityType,IsAlwaysUpdateable,AD_Column_UU,IsToolbarButton) VALUES (1134449,0.0,'Updated','Date this record was updated','The Updated field indicates the date that this record was updated.',1120793,'Updated','SYSDATE',29,'N','N','Y','N','N','N',16,0,0,'Y',TO_TIMESTAMP('2025-12-17 16:59:23','YYYY-MM-DD HH24:MI:SS'),100,TO_TIMESTAMP('2025-12-17 16:59:23','YYYY-MM-DD HH24:MI:SS'),100,607,'N','N','LBRA','N','490621f7-066d-455c-aec3-4e7a278bfe58','N')
;

-- 17 de dez de 2025 16:59:24 BRT
INSERT INTO AD_Column (AD_Column_ID,Version,Name,Description,Help,AD_Table_ID,ColumnName,FieldLength,IsKey,IsParent,IsMandatory,IsTranslated,IsIdentifier,IsEncrypted,AD_Reference_ID,AD_Reference_Value_ID,AD_Client_ID,AD_Org_ID,IsActive,Created,CreatedBy,Updated,UpdatedBy,AD_Element_ID,IsUpdateable,IsSelectionColumn,EntityType,IsAlwaysUpdateable,AD_Column_UU,IsToolbarButton,FKConstraintType) VALUES (1134450,0.0,'Updated By','User who updated this records','The Updated By field indicates the user who updated this record.',1120793,'UpdatedBy',10,'N','N','Y','N','N','N',18,110,0,0,'Y',TO_TIMESTAMP('2025-12-17 16:59:23','YYYY-MM-DD HH24:MI:SS'),100,TO_TIMESTAMP('2025-12-17 16:59:23','YYYY-MM-DD HH24:MI:SS'),100,608,'N','N','LBRA','N','abf7a060-2518-4377-a21f-0c1ab8dee111','N','D')
;

-- 17 de dez de 2025 16:59:24 BRT
INSERT INTO AD_Column (AD_Column_ID,Version,Name,Description,Help,AD_Table_ID,ColumnName,FieldLength,IsKey,IsParent,IsMandatory,IsTranslated,IsIdentifier,IsEncrypted,AD_Reference_ID,AD_Client_ID,AD_Org_ID,IsActive,Created,CreatedBy,Updated,UpdatedBy,AD_Element_ID,IsUpdateable,IsSelectionColumn,EntityType,IsAlwaysUpdateable,AD_Column_UU,SeqNoSelection,IsToolbarButton) VALUES (1134451,0.0,'Name','Alphanumeric identifier of the entity','The name of an entity (record) is used as an default search option in addition to the search key. The name is up to 60 characters in length.',1120793,'Name',255,'N','N','Y','N','Y','N',10,0,0,'Y',TO_TIMESTAMP('2025-12-17 16:59:24','YYYY-MM-DD HH24:MI:SS'),100,TO_TIMESTAMP('2025-12-17 16:59:24','YYYY-MM-DD HH24:MI:SS'),100,469,'Y','Y','LBRA','N','249203e0-9036-4526-abee-afe6a484a2d6',10,'N')
;

-- 17 de dez de 2025 16:59:37 BRT
INSERT INTO AD_Column (AD_Column_ID,Version,Name,Description,Help,AD_Table_ID,ColumnName,FieldLength,IsKey,IsParent,IsMandatory,IsTranslated,IsIdentifier,SeqNo,IsEncrypted,AD_Reference_ID,AD_Client_ID,AD_Org_ID,IsActive,Created,CreatedBy,Updated,UpdatedBy,AD_Element_ID,IsUpdateable,IsSelectionColumn,EntityType,IsSyncDatabase,IsAlwaysUpdateable,IsAutocomplete,IsAllowLogging,AD_Column_UU,IsAllowCopy,SeqNoSelection,IsToolbarButton,IsSecure,IsHtml) VALUES (1134452,0,'URL','Full URL address - e.g. http://www.idempiere.org','The URL defines an fully qualified web address like http://www.idempiere.org',1120793,'URL',120,'N','N','N','N','N',0,'N',40,0,0,'Y',TO_TIMESTAMP('2025-12-17 16:59:37','YYYY-MM-DD HH24:MI:SS'),100,TO_TIMESTAMP('2025-12-17 16:59:37','YYYY-MM-DD HH24:MI:SS'),100,983,'N','N','LBRA','N','N','N','Y','db333ac0-620c-48ea-8e44-fdb4a80e3b27','Y',0,'N','N','N')
;

-- 17 de dez de 2025 16:59:42 BRT
UPDATE AD_Column SET IsMandatory='Y',Updated=TO_TIMESTAMP('2025-12-17 16:59:42','YYYY-MM-DD HH24:MI:SS'),UpdatedBy=100 WHERE AD_Column_ID=1134452
;

-- 17 de dez de 2025 16:59:44 BRT
ALTER TABLE LBR_NFSeProviderURL ADD COLUMN URL VARCHAR(120) NOT NULL
;

-- 17 de dez de 2025 17:00:25 BRT
INSERT INTO AD_Element (AD_Element_ID,AD_Client_ID,AD_Org_ID,IsActive,Created,CreatedBy,Updated,UpdatedBy,ColumnName,Name,Description,Help,PrintName,EntityType,AD_Element_UU) VALUES (1123531,0,0,'Y',TO_TIMESTAMP('2025-12-17 16:59:50','YYYY-MM-DD HH24:MI:SS'),100,TO_TIMESTAMP('2025-12-17 16:59:50','YYYY-MM-DD HH24:MI:SS'),100,'LBR_DANFSe_URL','DANFS-e URL',NULL,NULL,'DANFS-e URL','LBRA','3af5914c-1d4c-4308-b3f8-127dd9954359')
;

-- 17 de dez de 2025 17:00:42 BRT
INSERT INTO AD_Column (AD_Column_ID,Version,Name,AD_Table_ID,ColumnName,FieldLength,IsKey,IsParent,IsMandatory,IsTranslated,IsIdentifier,SeqNo,IsEncrypted,AD_Reference_ID,AD_Client_ID,AD_Org_ID,IsActive,Created,CreatedBy,Updated,UpdatedBy,AD_Element_ID,IsUpdateable,IsSelectionColumn,EntityType,IsSyncDatabase,IsAlwaysUpdateable,IsAutocomplete,IsAllowLogging,AD_Column_UU,IsAllowCopy,SeqNoSelection,IsToolbarButton,IsSecure,FKConstraintType,IsHtml) VALUES (1134453,0,'DANFS-e URL',1120793,'LBR_DANFSe_URL',256,'N','N','N','N','N',0,'N',40,0,0,'Y',TO_TIMESTAMP('2025-12-17 17:00:42','YYYY-MM-DD HH24:MI:SS'),100,TO_TIMESTAMP('2025-12-17 17:00:42','YYYY-MM-DD HH24:MI:SS'),100,1123531,'Y','N','LBRA','N','N','N','Y','1dc761d8-1a05-47d8-b1f1-2f01fdff2866','Y',0,'N','N','N','N')
;

-- 17 de dez de 2025 17:00:43 BRT
ALTER TABLE LBR_NFSeProviderURL ADD COLUMN LBR_DANFSe_URL VARCHAR(256) DEFAULT NULL 
;

-- 17 de dez de 2025 17:01:16 BRT
INSERT INTO AD_Element (AD_Element_ID,AD_Client_ID,AD_Org_ID,IsActive,Created,CreatedBy,Updated,UpdatedBy,ColumnName,Name,Description,Help,PrintName,EntityType,AD_Element_UU) VALUES (1123532,0,0,'Y',TO_TIMESTAMP('2025-12-17 17:00:48','YYYY-MM-DD HH24:MI:SS'),100,TO_TIMESTAMP('2025-12-17 17:00:48','YYYY-MM-DD HH24:MI:SS'),100,'LBR_CDC_URL','CDC URL',NULL,NULL,'CDC URL','LBRA','02e651f9-a744-4075-b861-30acdc85df49')
;

-- 17 de dez de 2025 17:01:26 BRT
INSERT INTO AD_Column (AD_Column_ID,Version,Name,AD_Table_ID,ColumnName,FieldLength,IsKey,IsParent,IsMandatory,IsTranslated,IsIdentifier,SeqNo,IsEncrypted,AD_Reference_ID,AD_Client_ID,AD_Org_ID,IsActive,Created,CreatedBy,Updated,UpdatedBy,AD_Element_ID,IsUpdateable,IsSelectionColumn,EntityType,IsSyncDatabase,IsAlwaysUpdateable,IsAutocomplete,IsAllowLogging,AD_Column_UU,IsAllowCopy,SeqNoSelection,IsToolbarButton,IsSecure,FKConstraintType,IsHtml) VALUES (1134454,0,'CDC URL',1120793,'LBR_CDC_URL',256,'N','N','N','N','N',0,'N',40,0,0,'Y',TO_TIMESTAMP('2025-12-17 17:01:26','YYYY-MM-DD HH24:MI:SS'),100,TO_TIMESTAMP('2025-12-17 17:01:26','YYYY-MM-DD HH24:MI:SS'),100,1123532,'Y','N','LBRA','N','N','N','Y','4b54bf75-4c99-479a-9e1e-fa8f41fd451a','Y',0,'N','N','N','N')
;

-- 17 de dez de 2025 17:01:29 BRT
ALTER TABLE LBR_NFSeProviderURL ADD COLUMN LBR_CDC_URL VARCHAR(256) DEFAULT NULL 
;

-- 17 de dez de 2025 17:02:07 BRT
INSERT INTO AD_Element (AD_Element_ID,AD_Client_ID,AD_Org_ID,IsActive,Created,CreatedBy,Updated,UpdatedBy,ColumnName,Name,Description,Help,PrintName,EntityType,AD_Element_UU) VALUES (1123533,0,0,'Y',TO_TIMESTAMP('2025-12-17 17:01:46','YYYY-MM-DD HH24:MI:SS'),100,TO_TIMESTAMP('2025-12-17 17:01:46','YYYY-MM-DD HH24:MI:SS'),100,'LBR_ADN_URL','ADN URL',NULL,NULL,'ADN URL','LBRA','7f059947-bcae-41a8-ba89-c4ce7e939984')
;

-- 17 de dez de 2025 17:02:18 BRT
INSERT INTO AD_Column (AD_Column_ID,Version,Name,AD_Table_ID,ColumnName,FieldLength,IsKey,IsParent,IsMandatory,IsTranslated,IsIdentifier,SeqNo,IsEncrypted,AD_Reference_ID,AD_Client_ID,AD_Org_ID,IsActive,Created,CreatedBy,Updated,UpdatedBy,AD_Element_ID,IsUpdateable,IsSelectionColumn,EntityType,IsSyncDatabase,IsAlwaysUpdateable,IsAutocomplete,IsAllowLogging,AD_Column_UU,IsAllowCopy,SeqNoSelection,IsToolbarButton,IsSecure,FKConstraintType,IsHtml) VALUES (1134455,0,'ADN URL',1120793,'LBR_ADN_URL',256,'N','N','N','N','N',0,'N',40,0,0,'Y',TO_TIMESTAMP('2025-12-17 17:02:18','YYYY-MM-DD HH24:MI:SS'),100,TO_TIMESTAMP('2025-12-17 17:02:18','YYYY-MM-DD HH24:MI:SS'),100,1123533,'Y','N','LBRA','N','N','N','Y','d63c4d2e-28de-4b44-a9d8-28293c346fff','Y',0,'N','N','N','N')
;

-- 17 de dez de 2025 17:02:21 BRT
ALTER TABLE LBR_NFSeProviderURL ADD COLUMN LBR_ADN_URL VARCHAR(256) DEFAULT NULL 
;

-- 17 de dez de 2025 17:03:02 BRT
INSERT INTO AD_Column (AD_Column_ID,Version,Name,Description,Help,AD_Table_ID,ColumnName,FieldLength,IsKey,IsParent,IsMandatory,IsTranslated,IsIdentifier,SeqNo,IsEncrypted,AD_Reference_ID,AD_Client_ID,AD_Org_ID,IsActive,Created,CreatedBy,Updated,UpdatedBy,AD_Element_ID,IsUpdateable,IsSelectionColumn,EntityType,IsSyncDatabase,IsAlwaysUpdateable,IsAutocomplete,IsAllowLogging,AD_Column_UU,IsAllowCopy,SeqNoSelection,IsToolbarButton,IsSecure,IsHtml) VALUES (1134456,0,'Classname','Java Classname','The Classname identifies the Java classname used by this report or process.',1120793,'Classname',90,'N','N','Y','N','N',0,'N',10,0,0,'Y',TO_TIMESTAMP('2025-12-17 17:03:01','YYYY-MM-DD HH24:MI:SS'),100,TO_TIMESTAMP('2025-12-17 17:03:01','YYYY-MM-DD HH24:MI:SS'),100,1299,'Y','N','LBRA','N','N','N','Y','7a84925e-dbd4-4e46-9b80-75a24ffd2459','Y',0,'N','N','N')
;

-- 17 de dez de 2025 17:03:03 BRT
ALTER TABLE LBR_NFSeProviderURL ADD COLUMN Classname VARCHAR(90) NOT NULL
;

-- 17 de dez de 2025 17:03:11 BRT
INSERT INTO AD_Column (AD_Column_ID,Version,Name,AD_Table_ID,ColumnName,FieldLength,IsKey,IsParent,IsMandatory,IsTranslated,IsIdentifier,SeqNo,IsEncrypted,AD_Reference_ID,AD_Client_ID,AD_Org_ID,IsActive,Created,CreatedBy,Updated,UpdatedBy,AD_Element_ID,IsUpdateable,IsSelectionColumn,EntityType,IsSyncDatabase,IsAlwaysUpdateable,IsAutocomplete,IsAllowLogging,AD_Column_UU,IsAllowCopy,SeqNoSelection,IsToolbarButton,IsSecure,IsHtml) VALUES (1134457,0,'User Name',1120793,'UserName',60,'N','N','N','N','N',0,'N',10,0,0,'Y',TO_TIMESTAMP('2025-12-17 17:03:10','YYYY-MM-DD HH24:MI:SS'),100,TO_TIMESTAMP('2025-12-17 17:03:10','YYYY-MM-DD HH24:MI:SS'),100,1903,'Y','Y','LBRA','N','N','N','Y','a646233f-0b11-487d-a5b1-4dfb7c126ac9','Y',20,'N','N','N')
;

-- 17 de dez de 2025 17:03:16 BRT
ALTER TABLE LBR_NFSeProviderURL ADD COLUMN UserName VARCHAR(60) DEFAULT NULL 
;

-- 17 de dez de 2025 17:03:28 BRT
INSERT INTO AD_Column (AD_Column_ID,Version,Name,Description,Help,AD_Table_ID,ColumnName,FieldLength,IsKey,IsParent,IsMandatory,IsTranslated,IsIdentifier,SeqNo,IsEncrypted,AD_Reference_ID,AD_Client_ID,AD_Org_ID,IsActive,Created,CreatedBy,Updated,UpdatedBy,AD_Element_ID,IsUpdateable,IsSelectionColumn,EntityType,IsSyncDatabase,IsAlwaysUpdateable,IsAutocomplete,IsAllowLogging,AD_Column_UU,IsAllowCopy,SeqNoSelection,IsToolbarButton,IsSecure,IsHtml) VALUES (1134458,0,'Password','Password of any length (case sensitive)','The Password for this User.  Passwords are required to identify authorized users.  For iDempiere Users, you can change the password via the Process "Reset Password".',1120793,'Password',60,'N','N','N','N','N',0,'N',10,0,0,'Y',TO_TIMESTAMP('2025-12-17 17:03:28','YYYY-MM-DD HH24:MI:SS'),100,TO_TIMESTAMP('2025-12-17 17:03:28','YYYY-MM-DD HH24:MI:SS'),100,498,'Y','N','LBRA','N','N','N','Y','929eb3ed-8d71-4927-b292-2977709c768f','Y',0,'N','N','N')
;

-- 17 de dez de 2025 17:03:30 BRT
ALTER TABLE LBR_NFSeProviderURL ADD COLUMN Password VARCHAR(60) DEFAULT NULL 
;

-- 17 de dez de 2025 17:03:43 BRT
UPDATE AD_Table SET Name='NFS-e Provider',Updated=TO_TIMESTAMP('2025-12-17 17:03:43','YYYY-MM-DD HH24:MI:SS'),UpdatedBy=100 WHERE AD_Table_ID=1120793
;

-- 17 de dez de 2025 17:04:09 BRT
INSERT INTO AD_Window (AD_Window_ID,Name,AD_Client_ID,AD_Org_ID,IsActive,Created,CreatedBy,Updated,UpdatedBy,WindowType,Processing,EntityType,IsSOTrx,IsDefault,WinHeight,WinWidth,IsBetaFunctionality,AD_Window_UU) VALUES (1120191,'NFS-e Provider',0,0,'Y',TO_TIMESTAMP('2025-12-17 17:04:09','YYYY-MM-DD HH24:MI:SS'),100,TO_TIMESTAMP('2025-12-17 17:04:09','YYYY-MM-DD HH24:MI:SS'),100,'M','N','LBRA','Y','N',0,0,'N','68b83660-5deb-48e3-b4d0-0075dd26f792')
;

-- 17 de dez de 2025 17:04:25 BRT
INSERT INTO AD_Tab (AD_Tab_ID,Name,AD_Window_ID,SeqNo,IsSingleRow,AD_Table_ID,AD_Client_ID,AD_Org_ID,IsActive,Created,CreatedBy,Updated,UpdatedBy,HasTree,IsInfoTab,IsTranslationTab,IsReadOnly,Processing,ImportFields,TabLevel,IsSortTab,EntityType,IsInsertRecord,IsAdvancedTab,AD_Tab_UU,TreeDisplayedOn) VALUES (1120546,'Provider',1120191,10,'Y',1120793,0,0,'Y',TO_TIMESTAMP('2025-12-17 17:04:24','YYYY-MM-DD HH24:MI:SS'),100,TO_TIMESTAMP('2025-12-17 17:04:24','YYYY-MM-DD HH24:MI:SS'),100,'N','N','N','N','N','N',0,'N','LBRA','Y','N','e3f01caf-8a0d-4c74-8eb1-0793d1f7f12c','B')
;

-- 17 de dez de 2025 17:04:32 BRT
INSERT INTO AD_Field (AD_Field_ID,Name,Description,Help,AD_Tab_ID,AD_Column_ID,IsDisplayed,DisplayLength,SeqNo,IsSameLine,IsHeading,IsFieldOnly,IsEncrypted,AD_Client_ID,AD_Org_ID,IsActive,Created,CreatedBy,Updated,UpdatedBy,IsReadOnly,IsCentrallyMaintained,EntityType,AD_Field_UU,IsDisplayedGrid,SeqNoGrid,ColumnSpan) VALUES (1132330,'Client','Client/Tenant for this installation.','A Client is a company or a legal entity. You cannot share data between Clients. Tenant is a synonym for Client.',1120546,1134444,'Y',10,10,'N','N','N','N',0,0,'Y',TO_TIMESTAMP('2025-12-17 17:04:32','YYYY-MM-DD HH24:MI:SS'),100,TO_TIMESTAMP('2025-12-17 17:04:32','YYYY-MM-DD HH24:MI:SS'),100,'N','Y','LBRA','30826050-101b-435a-9292-b16e94ce75ee','Y',10,2)
;

-- 17 de dez de 2025 17:04:33 BRT
INSERT INTO AD_Field (AD_Field_ID,Name,Description,Help,AD_Tab_ID,AD_Column_ID,IsDisplayed,DisplayLength,SeqNo,IsSameLine,IsHeading,IsFieldOnly,IsEncrypted,AD_Client_ID,AD_Org_ID,IsActive,Created,CreatedBy,Updated,UpdatedBy,IsReadOnly,IsCentrallyMaintained,EntityType,AD_Field_UU,IsAllowCopy,IsDisplayedGrid,XPosition,ColumnSpan) VALUES (1132331,'Organization','Organizational entity within client','An organization is a unit of your client or legal entity - examples are store, department. You can share data between organizations.',1120546,1134445,'Y',10,20,'N','N','N','N',0,0,'Y',TO_TIMESTAMP('2025-12-17 17:04:32','YYYY-MM-DD HH24:MI:SS'),100,TO_TIMESTAMP('2025-12-17 17:04:32','YYYY-MM-DD HH24:MI:SS'),100,'N','Y','LBRA','dba5b35a-113b-47d4-9ae3-c57842cf59d5','Y','N',4,2)
;

-- 17 de dez de 2025 17:04:33 BRT
INSERT INTO AD_Field (AD_Field_ID,Name,Description,Help,AD_Tab_ID,AD_Column_ID,IsDisplayed,DisplayLength,SeqNo,IsSameLine,IsHeading,IsFieldOnly,IsEncrypted,AD_Client_ID,AD_Org_ID,IsActive,Created,CreatedBy,Updated,UpdatedBy,IsReadOnly,IsCentrallyMaintained,EntityType,AD_Field_UU,IsDisplayedGrid,SeqNoGrid,ColumnSpan) VALUES (1132332,'Name','Alphanumeric identifier of the entity','The name of an entity (record) is used as an default search option in addition to the search key. The name is up to 60 characters in length.',1120546,1134451,'Y',255,30,'N','N','N','N',0,0,'Y',TO_TIMESTAMP('2025-12-17 17:04:33','YYYY-MM-DD HH24:MI:SS'),100,TO_TIMESTAMP('2025-12-17 17:04:33','YYYY-MM-DD HH24:MI:SS'),100,'N','Y','LBRA','d8c7bdf2-871b-4c4c-a601-338f79855dd6','Y',20,5)
;

-- 17 de dez de 2025 17:04:34 BRT
INSERT INTO AD_Field (AD_Field_ID,Name,AD_Tab_ID,AD_Column_ID,IsDisplayed,DisplayLength,IsSameLine,IsHeading,IsFieldOnly,IsEncrypted,AD_Client_ID,AD_Org_ID,IsActive,Created,CreatedBy,Updated,UpdatedBy,IsReadOnly,IsCentrallyMaintained,EntityType,AD_Field_UU,IsDisplayedGrid,ColumnSpan) VALUES (1132333,'NFSe Provider',1120546,1134442,'N',10,'N','N','N','N',0,0,'Y',TO_TIMESTAMP('2025-12-17 17:04:33','YYYY-MM-DD HH24:MI:SS'),100,TO_TIMESTAMP('2025-12-17 17:04:33','YYYY-MM-DD HH24:MI:SS'),100,'N','Y','LBRA','e21fb9aa-2a5d-4048-a28b-138f5886b29b','N',2)
;

-- 17 de dez de 2025 17:04:34 BRT
INSERT INTO AD_Field (AD_Field_ID,Name,AD_Tab_ID,AD_Column_ID,IsDisplayed,DisplayLength,IsSameLine,IsHeading,IsFieldOnly,IsEncrypted,AD_Client_ID,AD_Org_ID,IsActive,Created,CreatedBy,Updated,UpdatedBy,IsReadOnly,IsCentrallyMaintained,EntityType,AD_Field_UU,IsDisplayedGrid,ColumnSpan) VALUES (1132334,'LBR_NFSeProviderURL_UU',1120546,1134443,'N',36,'N','N','N','N',0,0,'Y',TO_TIMESTAMP('2025-12-17 17:04:34','YYYY-MM-DD HH24:MI:SS'),100,TO_TIMESTAMP('2025-12-17 17:04:34','YYYY-MM-DD HH24:MI:SS'),100,'N','Y','LBRA','945d37af-5727-4eb9-bef0-9b1e7035aaf5','N',2)
;

-- 17 de dez de 2025 17:04:34 BRT
INSERT INTO AD_Field (AD_Field_ID,Name,Description,Help,AD_Tab_ID,AD_Column_ID,IsDisplayed,DisplayLength,SeqNo,IsSameLine,IsHeading,IsFieldOnly,IsEncrypted,AD_Client_ID,AD_Org_ID,IsActive,Created,CreatedBy,Updated,UpdatedBy,IsReadOnly,IsCentrallyMaintained,EntityType,AD_Field_UU,IsDisplayedGrid,SeqNoGrid,ColumnSpan) VALUES (1132335,'URL','Full URL address - e.g. http://www.idempiere.org','The URL defines an fully qualified web address like http://www.idempiere.org',1120546,1134452,'Y',120,40,'N','N','N','N',0,0,'Y',TO_TIMESTAMP('2025-12-17 17:04:34','YYYY-MM-DD HH24:MI:SS'),100,TO_TIMESTAMP('2025-12-17 17:04:34','YYYY-MM-DD HH24:MI:SS'),100,'N','Y','LBRA','eb208a5d-9e8a-4ff5-a692-43e01ae57626','Y',30,5)
;

-- 17 de dez de 2025 17:04:35 BRT
INSERT INTO AD_Field (AD_Field_ID,Name,AD_Tab_ID,AD_Column_ID,IsDisplayed,DisplayLength,SeqNo,IsSameLine,IsHeading,IsFieldOnly,IsEncrypted,AD_Client_ID,AD_Org_ID,IsActive,Created,CreatedBy,Updated,UpdatedBy,IsReadOnly,IsCentrallyMaintained,EntityType,AD_Field_UU,IsDisplayedGrid,SeqNoGrid,ColumnSpan) VALUES (1132336,'DANFS-e URL',1120546,1134453,'Y',256,50,'N','N','N','N',0,0,'Y',TO_TIMESTAMP('2025-12-17 17:04:34','YYYY-MM-DD HH24:MI:SS'),100,TO_TIMESTAMP('2025-12-17 17:04:34','YYYY-MM-DD HH24:MI:SS'),100,'N','Y','LBRA','799b2d26-346c-444c-bdd2-e81b110841ca','Y',40,5)
;

-- 17 de dez de 2025 17:04:35 BRT
INSERT INTO AD_Field (AD_Field_ID,Name,AD_Tab_ID,AD_Column_ID,IsDisplayed,DisplayLength,SeqNo,IsSameLine,IsHeading,IsFieldOnly,IsEncrypted,AD_Client_ID,AD_Org_ID,IsActive,Created,CreatedBy,Updated,UpdatedBy,IsReadOnly,IsCentrallyMaintained,EntityType,AD_Field_UU,IsDisplayedGrid,SeqNoGrid,ColumnSpan) VALUES (1132337,'CDC URL',1120546,1134454,'Y',256,60,'N','N','N','N',0,0,'Y',TO_TIMESTAMP('2025-12-17 17:04:35','YYYY-MM-DD HH24:MI:SS'),100,TO_TIMESTAMP('2025-12-17 17:04:35','YYYY-MM-DD HH24:MI:SS'),100,'N','Y','LBRA','e6122811-a412-466e-b697-b94fb1aee744','Y',50,5)
;

-- 17 de dez de 2025 17:04:36 BRT
INSERT INTO AD_Field (AD_Field_ID,Name,AD_Tab_ID,AD_Column_ID,IsDisplayed,DisplayLength,SeqNo,IsSameLine,IsHeading,IsFieldOnly,IsEncrypted,AD_Client_ID,AD_Org_ID,IsActive,Created,CreatedBy,Updated,UpdatedBy,IsReadOnly,IsCentrallyMaintained,EntityType,AD_Field_UU,IsDisplayedGrid,SeqNoGrid,ColumnSpan) VALUES (1132338,'ADN URL',1120546,1134455,'Y',256,70,'N','N','N','N',0,0,'Y',TO_TIMESTAMP('2025-12-17 17:04:35','YYYY-MM-DD HH24:MI:SS'),100,TO_TIMESTAMP('2025-12-17 17:04:35','YYYY-MM-DD HH24:MI:SS'),100,'N','Y','LBRA','9ab2ab8b-3a87-4208-926b-0ccf5fea17b1','Y',60,5)
;

-- 17 de dez de 2025 17:04:36 BRT
INSERT INTO AD_Field (AD_Field_ID,Name,Description,Help,AD_Tab_ID,AD_Column_ID,IsDisplayed,DisplayLength,SeqNo,IsSameLine,IsHeading,IsFieldOnly,IsEncrypted,AD_Client_ID,AD_Org_ID,IsActive,Created,CreatedBy,Updated,UpdatedBy,IsReadOnly,IsCentrallyMaintained,EntityType,AD_Field_UU,IsDisplayedGrid,SeqNoGrid,ColumnSpan) VALUES (1132339,'Classname','Java Classname','The Classname identifies the Java classname used by this report or process.',1120546,1134456,'Y',90,80,'N','N','N','N',0,0,'Y',TO_TIMESTAMP('2025-12-17 17:04:36','YYYY-MM-DD HH24:MI:SS'),100,TO_TIMESTAMP('2025-12-17 17:04:36','YYYY-MM-DD HH24:MI:SS'),100,'N','Y','LBRA','08ac44f4-8aa9-4991-bae2-08cd00c2f87e','Y',70,5)
;

-- 17 de dez de 2025 17:04:37 BRT
INSERT INTO AD_Field (AD_Field_ID,Name,AD_Tab_ID,AD_Column_ID,IsDisplayed,DisplayLength,SeqNo,IsSameLine,IsHeading,IsFieldOnly,IsEncrypted,AD_Client_ID,AD_Org_ID,IsActive,Created,CreatedBy,Updated,UpdatedBy,IsReadOnly,IsCentrallyMaintained,EntityType,AD_Field_UU,IsDisplayedGrid,SeqNoGrid,ColumnSpan) VALUES (1132340,'User Name',1120546,1134457,'Y',60,90,'N','N','N','N',0,0,'Y',TO_TIMESTAMP('2025-12-17 17:04:36','YYYY-MM-DD HH24:MI:SS'),100,TO_TIMESTAMP('2025-12-17 17:04:36','YYYY-MM-DD HH24:MI:SS'),100,'N','Y','LBRA','c1119995-4207-48c2-837f-439ee62b50de','Y',80,5)
;

-- 17 de dez de 2025 17:04:37 BRT
INSERT INTO AD_Field (AD_Field_ID,Name,Description,Help,AD_Tab_ID,AD_Column_ID,IsDisplayed,DisplayLength,SeqNo,IsSameLine,IsHeading,IsFieldOnly,IsEncrypted,AD_Client_ID,AD_Org_ID,IsActive,Created,CreatedBy,Updated,UpdatedBy,IsReadOnly,IsCentrallyMaintained,EntityType,AD_Field_UU,IsDisplayedGrid,SeqNoGrid,ColumnSpan) VALUES (1132341,'Password','Password of any length (case sensitive)','The Password for this User.  Passwords are required to identify authorized users.  For iDempiere Users, you can change the password via the Process "Reset Password".',1120546,1134458,'Y',60,100,'N','N','N','N',0,0,'Y',TO_TIMESTAMP('2025-12-17 17:04:37','YYYY-MM-DD HH24:MI:SS'),100,TO_TIMESTAMP('2025-12-17 17:04:37','YYYY-MM-DD HH24:MI:SS'),100,'N','Y','LBRA','19046083-2a5f-4fa0-98dd-9b725b53c45e','Y',90,5)
;

-- 17 de dez de 2025 17:04:37 BRT
INSERT INTO AD_Field (AD_Field_ID,Name,Description,Help,AD_Tab_ID,AD_Column_ID,IsDisplayed,DisplayLength,SeqNo,IsSameLine,IsHeading,IsFieldOnly,IsEncrypted,AD_Client_ID,AD_Org_ID,IsActive,Created,CreatedBy,Updated,UpdatedBy,IsReadOnly,IsCentrallyMaintained,EntityType,AD_Field_UU,IsDisplayedGrid,SeqNoGrid,XPosition,ColumnSpan) VALUES (1132342,'Active','The record is active in the system','There are two methods of making records unavailable in the system: One is to delete the record, the other is to de-activate the record. A de-activated record is not available for selection, but available for reports.
There are two reasons for de-activating and not deleting records:
(1) The system requires the record for audit purposes.
(2) The record is referenced by other records. E.g., you cannot delete a Business Partner, if there are invoices for this partner record existing. You de-activate the Business Partner and prevent that this record is used for future entries.',1120546,1134446,'Y',1,110,'N','N','N','N',0,0,'Y',TO_TIMESTAMP('2025-12-17 17:04:37','YYYY-MM-DD HH24:MI:SS'),100,TO_TIMESTAMP('2025-12-17 17:04:37','YYYY-MM-DD HH24:MI:SS'),100,'N','Y','LBRA','aeaa4ebb-e55f-4b85-80ae-c973f103e523','Y',100,2,2)
;

-- 17 de dez de 2025 17:05:30 BRT
UPDATE AD_Field SET SeqNo=40, AD_Reference_Value_ID=NULL, AD_Val_Rule_ID=NULL, ColumnSpan=2, IsToolbarButton=NULL,Updated=TO_TIMESTAMP('2025-12-17 17:05:30','YYYY-MM-DD HH24:MI:SS'),UpdatedBy=100 WHERE AD_Field_ID=1132335
;

-- 17 de dez de 2025 17:05:30 BRT
UPDATE AD_Field SET IsDisplayed='Y', SeqNo=50, AD_Reference_Value_ID=NULL, AD_Val_Rule_ID=NULL, XPosition=4, ColumnSpan=2, IsToolbarButton=NULL,Updated=TO_TIMESTAMP('2025-12-17 17:05:30','YYYY-MM-DD HH24:MI:SS'),UpdatedBy=100 WHERE AD_Field_ID=1132336
;

-- 17 de dez de 2025 17:05:30 BRT
UPDATE AD_Field SET SeqNo=60, AD_Reference_Value_ID=NULL, AD_Val_Rule_ID=NULL, ColumnSpan=2, IsToolbarButton=NULL,Updated=TO_TIMESTAMP('2025-12-17 17:05:30','YYYY-MM-DD HH24:MI:SS'),UpdatedBy=100 WHERE AD_Field_ID=1132338
;

-- 17 de dez de 2025 17:05:30 BRT
UPDATE AD_Field SET IsDisplayed='Y', SeqNo=70, AD_Reference_Value_ID=NULL, AD_Val_Rule_ID=NULL, XPosition=4, ColumnSpan=2, IsToolbarButton=NULL,Updated=TO_TIMESTAMP('2025-12-17 17:05:30','YYYY-MM-DD HH24:MI:SS'),UpdatedBy=100 WHERE AD_Field_ID=1132337
;

-- 17 de dez de 2025 17:05:30 BRT
UPDATE AD_Field SET SeqNo=90, AD_Reference_Value_ID=NULL, AD_Val_Rule_ID=NULL, ColumnSpan=2, IsToolbarButton=NULL,Updated=TO_TIMESTAMP('2025-12-17 17:05:30','YYYY-MM-DD HH24:MI:SS'),UpdatedBy=100 WHERE AD_Field_ID=1132340
;

-- 17 de dez de 2025 17:05:30 BRT
UPDATE AD_Field SET IsDisplayed='Y', SeqNo=100, AD_Reference_Value_ID=NULL, AD_Val_Rule_ID=NULL, XPosition=4, ColumnSpan=2, IsToolbarButton=NULL,Updated=TO_TIMESTAMP('2025-12-17 17:05:30','YYYY-MM-DD HH24:MI:SS'),UpdatedBy=100 WHERE AD_Field_ID=1132341
;

-- 17 de dez de 2025 17:05:30 BRT
UPDATE AD_Field SET SeqNo=0, AD_Reference_Value_ID=NULL, AD_Val_Rule_ID=NULL, IsToolbarButton=NULL,Updated=TO_TIMESTAMP('2025-12-17 17:05:30','YYYY-MM-DD HH24:MI:SS'),UpdatedBy=100 WHERE AD_Field_ID=1132334
;

-- 17 de dez de 2025 17:05:30 BRT
UPDATE AD_Field SET SeqNo=0, AD_Reference_Value_ID=NULL, AD_Val_Rule_ID=NULL, IsToolbarButton=NULL,Updated=TO_TIMESTAMP('2025-12-17 17:05:30','YYYY-MM-DD HH24:MI:SS'),UpdatedBy=100 WHERE AD_Field_ID=1132333
;

-- 17 de dez de 2025 17:06:10 BRT
INSERT INTO AD_Menu (AD_Menu_ID,Name,"action",AD_Window_ID,AD_Client_ID,AD_Org_ID,IsActive,Created,CreatedBy,Updated,UpdatedBy,IsSummary,IsSOTrx,IsReadOnly,EntityType,IsCentrallyMaintained,AD_Menu_UU) VALUES (1120446,'NFS-e Provider','W',1120191,0,0,'Y',TO_TIMESTAMP('2025-12-17 17:06:09','YYYY-MM-DD HH24:MI:SS'),100,TO_TIMESTAMP('2025-12-17 17:06:09','YYYY-MM-DD HH24:MI:SS'),100,'N','Y','N','LBRA','Y','9614e891-eee8-4491-a9d3-c1397e3b9df1')
;

-- 17 de dez de 2025 17:06:10 BRT
INSERT INTO AD_TreeNodeMM (AD_Client_ID,AD_Org_ID, IsActive,Created,CreatedBy,Updated,UpdatedBy, AD_Tree_ID, Node_ID, Parent_ID, SeqNo, AD_TreeNodeMM_UU) SELECT t.AD_Client_ID, 0, 'Y', statement_timestamp(), 100, statement_timestamp(), 100,t.AD_Tree_ID, 1120446, 0, 999, Generate_UUID() FROM AD_Tree t WHERE t.AD_Client_ID=0 AND t.IsActive='Y' AND t.IsAllNodes='Y' AND t.TreeType='MM' AND NOT EXISTS (SELECT * FROM AD_TreeNodeMM e WHERE e.AD_Tree_ID=t.AD_Tree_ID AND Node_ID=1120446)
;

-- 17 de dez de 2025 17:06:37 BRT
UPDATE AD_TreeNodeMM SET Parent_ID=0, SeqNo=0, Updated=statement_timestamp() WHERE AD_Tree_ID=10 AND Node_ID=218
;

-- 17 de dez de 2025 17:06:37 BRT
UPDATE AD_TreeNodeMM SET Parent_ID=0, SeqNo=1, Updated=statement_timestamp() WHERE AD_Tree_ID=10 AND Node_ID=153
;

-- 17 de dez de 2025 17:06:37 BRT
UPDATE AD_TreeNodeMM SET Parent_ID=0, SeqNo=2, Updated=statement_timestamp() WHERE AD_Tree_ID=10 AND Node_ID=263
;

-- 17 de dez de 2025 17:06:37 BRT
UPDATE AD_TreeNodeMM SET Parent_ID=0, SeqNo=3, Updated=statement_timestamp() WHERE AD_Tree_ID=10 AND Node_ID=166
;

-- 17 de dez de 2025 17:06:37 BRT
UPDATE AD_TreeNodeMM SET Parent_ID=0, SeqNo=4, Updated=statement_timestamp() WHERE AD_Tree_ID=10 AND Node_ID=203
;

-- 17 de dez de 2025 17:06:37 BRT
UPDATE AD_TreeNodeMM SET Parent_ID=0, SeqNo=5, Updated=statement_timestamp() WHERE AD_Tree_ID=10 AND Node_ID=53242
;

-- 17 de dez de 2025 17:06:37 BRT
UPDATE AD_TreeNodeMM SET Parent_ID=0, SeqNo=6, Updated=statement_timestamp() WHERE AD_Tree_ID=10 AND Node_ID=1120359
;

-- 17 de dez de 2025 17:06:37 BRT
UPDATE AD_TreeNodeMM SET Parent_ID=0, SeqNo=7, Updated=statement_timestamp() WHERE AD_Tree_ID=10 AND Node_ID=236
;

-- 17 de dez de 2025 17:06:37 BRT
UPDATE AD_TreeNodeMM SET Parent_ID=0, SeqNo=8, Updated=statement_timestamp() WHERE AD_Tree_ID=10 AND Node_ID=183
;

-- 17 de dez de 2025 17:06:37 BRT
UPDATE AD_TreeNodeMM SET Parent_ID=0, SeqNo=9, Updated=statement_timestamp() WHERE AD_Tree_ID=10 AND Node_ID=160
;

-- 17 de dez de 2025 17:06:37 BRT
UPDATE AD_TreeNodeMM SET Parent_ID=0, SeqNo=10, Updated=statement_timestamp() WHERE AD_Tree_ID=10 AND Node_ID=278
;

-- 17 de dez de 2025 17:06:37 BRT
UPDATE AD_TreeNodeMM SET Parent_ID=0, SeqNo=11, Updated=statement_timestamp() WHERE AD_Tree_ID=10 AND Node_ID=345
;

-- 17 de dez de 2025 17:06:37 BRT
UPDATE AD_TreeNodeMM SET Parent_ID=0, SeqNo=12, Updated=statement_timestamp() WHERE AD_Tree_ID=10 AND Node_ID=53296
;

-- 17 de dez de 2025 17:06:37 BRT
UPDATE AD_TreeNodeMM SET Parent_ID=0, SeqNo=13, Updated=statement_timestamp() WHERE AD_Tree_ID=10 AND Node_ID=53014
;

-- 17 de dez de 2025 17:06:37 BRT
UPDATE AD_TreeNodeMM SET Parent_ID=0, SeqNo=14, Updated=statement_timestamp() WHERE AD_Tree_ID=10 AND Node_ID=53108
;

-- 17 de dez de 2025 17:06:37 BRT
UPDATE AD_TreeNodeMM SET Parent_ID=0, SeqNo=15, Updated=statement_timestamp() WHERE AD_Tree_ID=10 AND Node_ID=1000000
;

-- 17 de dez de 2025 17:06:37 BRT
UPDATE AD_TreeNodeMM SET Parent_ID=1000023, SeqNo=0, Updated=statement_timestamp() WHERE AD_Tree_ID=10 AND Node_ID=1120000
;

-- 17 de dez de 2025 17:06:37 BRT
UPDATE AD_TreeNodeMM SET Parent_ID=1000023, SeqNo=1, Updated=statement_timestamp() WHERE AD_Tree_ID=10 AND Node_ID=1120257
;

-- 17 de dez de 2025 17:06:38 BRT
UPDATE AD_TreeNodeMM SET Parent_ID=1000023, SeqNo=2, Updated=statement_timestamp() WHERE AD_Tree_ID=10 AND Node_ID=1100001
;

-- 17 de dez de 2025 17:06:38 BRT
UPDATE AD_TreeNodeMM SET Parent_ID=1000023, SeqNo=3, Updated=statement_timestamp() WHERE AD_Tree_ID=10 AND Node_ID=1120051
;

-- 17 de dez de 2025 17:06:38 BRT
UPDATE AD_TreeNodeMM SET Parent_ID=1000023, SeqNo=4, Updated=statement_timestamp() WHERE AD_Tree_ID=10 AND Node_ID=1120253
;

-- 17 de dez de 2025 17:06:38 BRT
UPDATE AD_TreeNodeMM SET Parent_ID=1000023, SeqNo=5, Updated=statement_timestamp() WHERE AD_Tree_ID=10 AND Node_ID=1120299
;

-- 17 de dez de 2025 17:06:38 BRT
UPDATE AD_TreeNodeMM SET Parent_ID=1000023, SeqNo=6, Updated=statement_timestamp() WHERE AD_Tree_ID=10 AND Node_ID=1000020
;

-- 17 de dez de 2025 17:06:38 BRT
UPDATE AD_TreeNodeMM SET Parent_ID=1000023, SeqNo=7, Updated=statement_timestamp() WHERE AD_Tree_ID=10 AND Node_ID=1000026
;

-- 17 de dez de 2025 17:06:38 BRT
UPDATE AD_TreeNodeMM SET Parent_ID=1000023, SeqNo=8, Updated=statement_timestamp() WHERE AD_Tree_ID=10 AND Node_ID=1120229
;

-- 17 de dez de 2025 17:06:38 BRT
UPDATE AD_TreeNodeMM SET Parent_ID=1000023, SeqNo=9, Updated=statement_timestamp() WHERE AD_Tree_ID=10 AND Node_ID=1120248
;

-- 17 de dez de 2025 17:06:38 BRT
UPDATE AD_TreeNodeMM SET Parent_ID=1000023, SeqNo=10, Updated=statement_timestamp() WHERE AD_Tree_ID=10 AND Node_ID=1120277
;

-- 17 de dez de 2025 17:06:38 BRT
UPDATE AD_TreeNodeMM SET Parent_ID=1000023, SeqNo=11, Updated=statement_timestamp() WHERE AD_Tree_ID=10 AND Node_ID=1000024
;

-- 17 de dez de 2025 17:06:38 BRT
UPDATE AD_TreeNodeMM SET Parent_ID=1000023, SeqNo=12, Updated=statement_timestamp() WHERE AD_Tree_ID=10 AND Node_ID=1000025
;

-- 17 de dez de 2025 17:06:38 BRT
UPDATE AD_TreeNodeMM SET Parent_ID=1000023, SeqNo=13, Updated=statement_timestamp() WHERE AD_Tree_ID=10 AND Node_ID=1120246
;

-- 17 de dez de 2025 17:06:38 BRT
UPDATE AD_TreeNodeMM SET Parent_ID=1000023, SeqNo=14, Updated=statement_timestamp() WHERE AD_Tree_ID=10 AND Node_ID=1120310
;

-- 17 de dez de 2025 17:06:38 BRT
UPDATE AD_TreeNodeMM SET Parent_ID=1000023, SeqNo=15, Updated=statement_timestamp() WHERE AD_Tree_ID=10 AND Node_ID=1120244
;

-- 17 de dez de 2025 17:06:38 BRT
UPDATE AD_TreeNodeMM SET Parent_ID=1000023, SeqNo=16, Updated=statement_timestamp() WHERE AD_Tree_ID=10 AND Node_ID=1120403
;

-- 17 de dez de 2025 17:06:38 BRT
UPDATE AD_TreeNodeMM SET Parent_ID=1000023, SeqNo=17, Updated=statement_timestamp() WHERE AD_Tree_ID=10 AND Node_ID=1120294
;

-- 17 de dez de 2025 17:06:38 BRT
UPDATE AD_TreeNodeMM SET Parent_ID=1000023, SeqNo=18, Updated=statement_timestamp() WHERE AD_Tree_ID=10 AND Node_ID=1120348
;

-- 17 de dez de 2025 17:06:38 BRT
UPDATE AD_TreeNodeMM SET Parent_ID=1000023, SeqNo=19, Updated=statement_timestamp() WHERE AD_Tree_ID=10 AND Node_ID=1000038
;

-- 17 de dez de 2025 17:06:38 BRT
UPDATE AD_TreeNodeMM SET Parent_ID=1000023, SeqNo=20, Updated=statement_timestamp() WHERE AD_Tree_ID=10 AND Node_ID=1120293
;

-- 17 de dez de 2025 17:06:38 BRT
UPDATE AD_TreeNodeMM SET Parent_ID=1000023, SeqNo=21, Updated=statement_timestamp() WHERE AD_Tree_ID=10 AND Node_ID=1120002
;

-- 17 de dez de 2025 17:06:38 BRT
UPDATE AD_TreeNodeMM SET Parent_ID=1000023, SeqNo=22, Updated=statement_timestamp() WHERE AD_Tree_ID=10 AND Node_ID=1120001
;

-- 17 de dez de 2025 17:06:38 BRT
UPDATE AD_TreeNodeMM SET Parent_ID=1000023, SeqNo=23, Updated=statement_timestamp() WHERE AD_Tree_ID=10 AND Node_ID=1120428
;

-- 17 de dez de 2025 17:06:38 BRT
UPDATE AD_TreeNodeMM SET Parent_ID=1000023, SeqNo=24, Updated=statement_timestamp() WHERE AD_Tree_ID=10 AND Node_ID=1120444
;

-- 17 de dez de 2025 17:06:38 BRT
UPDATE AD_TreeNodeMM SET Parent_ID=1000023, SeqNo=25, Updated=statement_timestamp() WHERE AD_Tree_ID=10 AND Node_ID=1120446
;

-- 17 de dez de 2025 17:09:02 BRT
INSERT INTO AD_Column (AD_Column_ID,Version,Name,AD_Table_ID,ColumnName,FieldLength,IsKey,IsParent,IsMandatory,IsTranslated,IsIdentifier,SeqNo,IsEncrypted,AD_Reference_ID,AD_Client_ID,AD_Org_ID,IsActive,Created,CreatedBy,Updated,UpdatedBy,AD_Element_ID,IsUpdateable,IsSelectionColumn,EntityType,IsSyncDatabase,IsAlwaysUpdateable,IsAutocomplete,IsAllowLogging,AD_Column_UU,IsAllowCopy,SeqNoSelection,IsToolbarButton,IsSecure,FKConstraintType,IsHtml) VALUES (1134459,0,'NFSe Provider',1120547,'LBR_NFSeProvider_ID',10,'N','N','N','N','N',0,'N',19,0,0,'Y',TO_TIMESTAMP('2025-12-17 17:09:02','YYYY-MM-DD HH24:MI:SS'),100,TO_TIMESTAMP('2025-12-17 17:09:02','YYYY-MM-DD HH24:MI:SS'),100,1123529,'Y','N','LBRA','N','N','N','Y','bb448315-7820-4b45-adcc-34f01a4c981e','Y',0,'N','N','N','N')
;

-- 17 de dez de 2025 17:09:05 BRT
UPDATE AD_Column SET FKConstraintName='LBRNFSeProvider_LBRNFConfig', FKConstraintType='N',Updated=TO_TIMESTAMP('2025-12-17 17:09:05','YYYY-MM-DD HH24:MI:SS'),UpdatedBy=100 WHERE AD_Column_ID=1134459
;

-- 17 de dez de 2025 17:09:05 BRT
ALTER TABLE LBR_NFConfig ADD COLUMN LBR_NFSeProvider_ID NUMERIC(10) DEFAULT NULL 
;

-- 17 de dez de 2025 17:09:05 BRT
ALTER TABLE LBR_NFConfig ADD CONSTRAINT LBRNFSeProvider_LBRNFConfig FOREIGN KEY (LBR_NFSeProvider_ID) REFERENCES LBR_NFSeProvider(LBR_NFSeProvider_ID) DEFERRABLE INITIALLY DEFERRED
;

-- 17 de dez de 2025 17:09:24 BRT
INSERT INTO AD_Field (AD_Field_ID,Name,AD_Tab_ID,AD_Column_ID,IsDisplayed,DisplayLength,SeqNo,IsSameLine,IsHeading,IsFieldOnly,IsEncrypted,AD_Client_ID,AD_Org_ID,IsActive,Created,CreatedBy,Updated,UpdatedBy,IsReadOnly,IsCentrallyMaintained,EntityType,AD_Field_UU,IsDisplayedGrid,SeqNoGrid,ColumnSpan) VALUES (1132343,'NFSe Provider',1120216,1134459,'Y',10,300,'N','N','N','N',0,0,'Y',TO_TIMESTAMP('2025-12-17 17:09:24','YYYY-MM-DD HH24:MI:SS'),100,TO_TIMESTAMP('2025-12-17 17:09:24','YYYY-MM-DD HH24:MI:SS'),100,'N','Y','LBRA','906d7e86-93ff-49e4-bca7-33e234fae64b','Y',261,2)
;

-- 17 de dez de 2025 17:09:44 BRT
UPDATE AD_Field SET IsDisplayed='Y', SeqNo=120, AD_Reference_Value_ID=NULL, AD_Val_Rule_ID=NULL, XPosition=1, IsToolbarButton=NULL,Updated=TO_TIMESTAMP('2025-12-17 17:09:44','YYYY-MM-DD HH24:MI:SS'),UpdatedBy=100 WHERE AD_Field_ID=1132343
;

-- 17 de dez de 2025 17:09:44 BRT
UPDATE AD_Field SET SeqNo=130, AD_Reference_Value_ID=NULL, AD_Val_Rule_ID=NULL, IsToolbarButton=NULL,Updated=TO_TIMESTAMP('2025-12-17 17:09:44','YYYY-MM-DD HH24:MI:SS'),UpdatedBy=100 WHERE AD_Field_ID=1128231
;

-- 17 de dez de 2025 17:09:44 BRT
UPDATE AD_Field SET SeqNo=140, AD_Reference_Value_ID=NULL, AD_Val_Rule_ID=NULL, IsToolbarButton=NULL,Updated=TO_TIMESTAMP('2025-12-17 17:09:44','YYYY-MM-DD HH24:MI:SS'),UpdatedBy=100 WHERE AD_Field_ID=1125817
;

-- 17 de dez de 2025 17:09:44 BRT
UPDATE AD_Field SET SeqNo=150, AD_Reference_Value_ID=NULL, AD_Val_Rule_ID=NULL, IsToolbarButton=NULL,Updated=TO_TIMESTAMP('2025-12-17 17:09:44','YYYY-MM-DD HH24:MI:SS'),UpdatedBy=100 WHERE AD_Field_ID=1125810
;

-- 17 de dez de 2025 17:09:44 BRT
UPDATE AD_Field SET SeqNo=160, AD_Reference_Value_ID=NULL, AD_Val_Rule_ID=NULL, IsToolbarButton=NULL,Updated=TO_TIMESTAMP('2025-12-17 17:09:44','YYYY-MM-DD HH24:MI:SS'),UpdatedBy=100 WHERE AD_Field_ID=1131389
;

-- 17 de dez de 2025 17:09:44 BRT
UPDATE AD_Field SET SeqNo=170, AD_Reference_Value_ID=NULL, AD_Val_Rule_ID=NULL, IsToolbarButton=NULL,Updated=TO_TIMESTAMP('2025-12-17 17:09:44','YYYY-MM-DD HH24:MI:SS'),UpdatedBy=100 WHERE AD_Field_ID=1131390
;

-- 17 de dez de 2025 17:09:44 BRT
UPDATE AD_Field SET SeqNo=180, AD_Reference_Value_ID=NULL, AD_Val_Rule_ID=NULL, IsToolbarButton=NULL,Updated=TO_TIMESTAMP('2025-12-17 17:09:44','YYYY-MM-DD HH24:MI:SS'),UpdatedBy=100 WHERE AD_Field_ID=1131765
;

-- 17 de dez de 2025 17:09:44 BRT
UPDATE AD_Field SET SeqNo=190, AD_Reference_Value_ID=NULL, AD_Val_Rule_ID=NULL, IsToolbarButton=NULL,Updated=TO_TIMESTAMP('2025-12-17 17:09:44','YYYY-MM-DD HH24:MI:SS'),UpdatedBy=100 WHERE AD_Field_ID=1131766
;

-- 17 de dez de 2025 17:09:44 BRT
UPDATE AD_Field SET SeqNo=200, AD_Reference_Value_ID=NULL, AD_Val_Rule_ID=NULL, IsToolbarButton=NULL,Updated=TO_TIMESTAMP('2025-12-17 17:09:44','YYYY-MM-DD HH24:MI:SS'),UpdatedBy=100 WHERE AD_Field_ID=1131699
;

-- 17 de dez de 2025 17:09:44 BRT
UPDATE AD_Field SET SeqNo=210, AD_Reference_Value_ID=NULL, AD_Val_Rule_ID=NULL, IsToolbarButton=NULL,Updated=TO_TIMESTAMP('2025-12-17 17:09:44','YYYY-MM-DD HH24:MI:SS'),UpdatedBy=100 WHERE AD_Field_ID=1131700
;

-- 17 de dez de 2025 17:09:44 BRT
UPDATE AD_Field SET SeqNo=220, AD_Reference_Value_ID=NULL, AD_Val_Rule_ID=NULL, IsToolbarButton=NULL,Updated=TO_TIMESTAMP('2025-12-17 17:09:44','YYYY-MM-DD HH24:MI:SS'),UpdatedBy=100 WHERE AD_Field_ID=1131701
;

-- 17 de dez de 2025 17:09:44 BRT
UPDATE AD_Field SET SeqNo=230, AD_Reference_Value_ID=NULL, AD_Val_Rule_ID=NULL, IsToolbarButton=NULL,Updated=TO_TIMESTAMP('2025-12-17 17:09:44','YYYY-MM-DD HH24:MI:SS'),UpdatedBy=100 WHERE AD_Field_ID=1131703
;

-- 17 de dez de 2025 17:09:44 BRT
UPDATE AD_Field SET SeqNo=240, AD_Reference_Value_ID=NULL, AD_Val_Rule_ID=NULL, IsToolbarButton=NULL,Updated=TO_TIMESTAMP('2025-12-17 17:09:44','YYYY-MM-DD HH24:MI:SS'),UpdatedBy=100 WHERE AD_Field_ID=1131702
;

-- 17 de dez de 2025 17:09:44 BRT
UPDATE AD_Field SET SeqNo=250, AD_Reference_Value_ID=NULL, AD_Val_Rule_ID=NULL, IsToolbarButton=NULL,Updated=TO_TIMESTAMP('2025-12-17 17:09:44','YYYY-MM-DD HH24:MI:SS'),UpdatedBy=100 WHERE AD_Field_ID=1127345
;

-- 17 de dez de 2025 17:09:44 BRT
UPDATE AD_Field SET SeqNo=260, AD_Reference_Value_ID=NULL, AD_Val_Rule_ID=NULL, IsToolbarButton=NULL,Updated=TO_TIMESTAMP('2025-12-17 17:09:44','YYYY-MM-DD HH24:MI:SS'),UpdatedBy=100 WHERE AD_Field_ID=1127362
;

-- 17 de dez de 2025 17:09:44 BRT
UPDATE AD_Field SET SeqNo=270, AD_Reference_Value_ID=NULL, AD_Val_Rule_ID=NULL, IsToolbarButton=NULL,Updated=TO_TIMESTAMP('2025-12-17 17:09:44','YYYY-MM-DD HH24:MI:SS'),UpdatedBy=100 WHERE AD_Field_ID=1128192
;

-- 17 de dez de 2025 17:09:44 BRT
UPDATE AD_Field SET SeqNo=280, AD_Reference_Value_ID=NULL, AD_Val_Rule_ID=NULL, IsToolbarButton=NULL,Updated=TO_TIMESTAMP('2025-12-17 17:09:44','YYYY-MM-DD HH24:MI:SS'),UpdatedBy=100 WHERE AD_Field_ID=1128172
;

-- 17 de dez de 2025 17:09:44 BRT
UPDATE AD_Field SET SeqNo=290, AD_Reference_Value_ID=NULL, AD_Val_Rule_ID=NULL, IsToolbarButton=NULL,Updated=TO_TIMESTAMP('2025-12-17 17:09:44','YYYY-MM-DD HH24:MI:SS'),UpdatedBy=100 WHERE AD_Field_ID=1128171
;

-- 17 de dez de 2025 17:09:44 BRT
UPDATE AD_Field SET SeqNo=300, AD_Reference_Value_ID=NULL, AD_Val_Rule_ID=NULL, IsToolbarButton=NULL,Updated=TO_TIMESTAMP('2025-12-17 17:09:44','YYYY-MM-DD HH24:MI:SS'),UpdatedBy=100 WHERE AD_Field_ID=1125811
;

-- 17 de dez de 2025 17:26:33 BRT
UPDATE AD_Field SET DisplayLogic='@lbr_NFModel@=S1', AD_Reference_Value_ID=NULL, AD_Val_Rule_ID=NULL, IsToolbarButton=NULL,Updated=TO_TIMESTAMP('2025-12-17 17:26:33','YYYY-MM-DD HH24:MI:SS'),UpdatedBy=100 WHERE AD_Field_ID=1132343
;

-- 17 de dez de 2025 17:26:47 BRT
UPDATE AD_Field SET IsActive='N', AD_Reference_Value_ID=NULL, AD_Val_Rule_ID=NULL, IsToolbarButton=NULL,Updated=TO_TIMESTAMP('2025-12-17 17:26:47','YYYY-MM-DD HH24:MI:SS'),UpdatedBy=100 WHERE AD_Field_ID=1128231
;

-- 17 de dez de 2025 19:15:06 BRT
UPDATE AD_Table SET Name='NFS-e Provider URL',Updated=TO_TIMESTAMP('2025-12-17 19:15:06','YYYY-MM-DD HH24:MI:SS'),UpdatedBy=100 WHERE AD_Table_ID=1120793
;

-- 17 de dez de 2025 19:15:17 BRT
INSERT INTO AD_Table (AD_Table_ID,Name,TableName,LoadSeq,AccessLevel,AD_Client_ID,AD_Org_ID,IsActive,Created,CreatedBy,Updated,UpdatedBy,IsSecurityEnabled,IsDeleteable,IsHighVolume,IsView,EntityType,ImportTable,IsChangeLog,ReplicationType,CopyColumnsFromTable,IsCentrallyMaintained,AD_Table_UU,Processing,DatabaseViewDrop,CopyComponentsFromView,IsSystemLanguage) VALUES (1120794,'NFS-e Provider','LBR_NFSeProvider',0,'6',0,0,'Y',TO_TIMESTAMP('2025-12-17 19:15:16','YYYY-MM-DD HH24:MI:SS'),100,TO_TIMESTAMP('2025-12-17 19:15:16','YYYY-MM-DD HH24:MI:SS'),100,'N','Y','N','N','U','N','Y','L','N','Y','0a3d73b6-0460-4b9f-8f76-1251eae32ff4','N','N','N','N')
;

-- 17 de dez de 2025 19:15:18 BRT
INSERT INTO AD_Sequence (Name,CurrentNext,IsAudited,StartNewYear,Description,IsActive,IsTableID,AD_Client_ID,AD_Org_ID,Created,CreatedBy,Updated,UpdatedBy,AD_Sequence_ID,IsAutoSequence,StartNo,IncrementNo,CurrentNextSys,AD_Sequence_UU) VALUES ('LBR_NFSeProvider',1000000,'N','N','Table LBR_NFSeProvider','Y','Y',0,0,TO_TIMESTAMP('2025-12-17 19:15:17','YYYY-MM-DD HH24:MI:SS'),100,TO_TIMESTAMP('2025-12-17 19:15:17','YYYY-MM-DD HH24:MI:SS'),100,1154104,'Y',1000000,1,200000,'4975ab75-0471-4ec4-9d73-2c594c412c4f')
;

-- 17 de dez de 2025 19:15:25 BRT
INSERT INTO AD_Element (AD_Element_ID,AD_Client_ID,AD_Org_ID,IsActive,Created,CreatedBy,Updated,UpdatedBy,ColumnName,Name,PrintName,EntityType,AD_Element_UU) VALUES (1123534,0,0,'Y',TO_TIMESTAMP('2025-12-17 19:15:25','YYYY-MM-DD HH24:MI:SS'),100,TO_TIMESTAMP('2025-12-17 19:15:25','YYYY-MM-DD HH24:MI:SS'),100,'LBR_NFSeProvider_ID','NFS-e Provider','NFS-e Provider','LBRA','2cd466bb-a073-4ce8-be6b-e1dc174653b7')
;

-- 17 de dez de 2025 19:15:26 BRT
INSERT INTO AD_Column (AD_Column_ID,Version,Name,AD_Table_ID,ColumnName,FieldLength,IsKey,IsParent,IsMandatory,IsTranslated,IsIdentifier,IsEncrypted,AD_Reference_ID,AD_Client_ID,AD_Org_ID,IsActive,Created,CreatedBy,Updated,UpdatedBy,AD_Element_ID,IsUpdateable,IsSelectionColumn,EntityType,IsAlwaysUpdateable,AD_Column_UU,IsToolbarButton) VALUES (1134460,0.0,'NFS-e Provider',1120794,'LBR_NFSeProvider_ID',10,'Y','N','Y','N','N','N',13,0,0,'Y',TO_TIMESTAMP('2025-12-17 19:15:25','YYYY-MM-DD HH24:MI:SS'),100,TO_TIMESTAMP('2025-12-17 19:15:25','YYYY-MM-DD HH24:MI:SS'),100,1123534,'N','N','LBRA','N','e9d7264e-92b1-4a50-b2ad-8c41c4c247a6','N')
;

-- 17 de dez de 2025 19:15:26 BRT
INSERT INTO AD_Element (AD_Element_ID,AD_Client_ID,AD_Org_ID,IsActive,Created,CreatedBy,Updated,UpdatedBy,ColumnName,Name,PrintName,EntityType,AD_Element_UU) VALUES (1123535,0,0,'Y',TO_TIMESTAMP('2025-12-17 19:15:26','YYYY-MM-DD HH24:MI:SS'),100,TO_TIMESTAMP('2025-12-17 19:15:26','YYYY-MM-DD HH24:MI:SS'),100,'LBR_NFSeProvider_UU','LBR_NFSeProvider_UU','LBR_NFSeProvider_UU','LBRA','8487a7e5-9086-4858-aa48-58471d335661')
;

-- 17 de dez de 2025 19:15:26 BRT
INSERT INTO AD_Column (AD_Column_ID,Version,Name,AD_Table_ID,ColumnName,FieldLength,IsKey,IsParent,IsMandatory,IsTranslated,IsIdentifier,IsEncrypted,AD_Reference_ID,AD_Client_ID,AD_Org_ID,IsActive,Created,CreatedBy,Updated,UpdatedBy,AD_Element_ID,IsUpdateable,IsSelectionColumn,EntityType,IsAlwaysUpdateable,AD_Column_UU,IsToolbarButton) VALUES (1134461,0.0,'LBR_NFSeProvider_UU',1120794,'LBR_NFSeProvider_UU',36,'N','N','N','N','N','N',10,0,0,'Y',TO_TIMESTAMP('2025-12-17 19:15:26','YYYY-MM-DD HH24:MI:SS'),100,TO_TIMESTAMP('2025-12-17 19:15:26','YYYY-MM-DD HH24:MI:SS'),100,1123535,'N','N','LBRA','N','db1f6e79-ba32-4999-90c8-b73c3b79a750','N')
;

-- 17 de dez de 2025 19:15:27 BRT
INSERT INTO AD_Column (AD_Column_ID,Version,Name,Description,Help,AD_Table_ID,AD_Val_Rule_ID,ColumnName,DefaultValue,FieldLength,IsKey,IsParent,IsMandatory,IsTranslated,IsIdentifier,IsEncrypted,AD_Reference_ID,AD_Client_ID,AD_Org_ID,IsActive,Created,CreatedBy,Updated,UpdatedBy,AD_Element_ID,IsUpdateable,IsSelectionColumn,EntityType,IsAlwaysUpdateable,AD_Column_UU,IsToolbarButton,FKConstraintType) VALUES (1134462,0.0,'Client','Client/Tenant for this installation.','A Client is a company or a legal entity. You cannot share data between Clients. Tenant is a synonym for Client.',1120794,129,'AD_Client_ID','@#AD_Client_ID@',10,'N','N','Y','N','N','N',19,0,0,'Y',TO_TIMESTAMP('2025-12-17 19:15:26','YYYY-MM-DD HH24:MI:SS'),100,TO_TIMESTAMP('2025-12-17 19:15:26','YYYY-MM-DD HH24:MI:SS'),100,102,'N','N','LBRA','N','d68a5d3d-4dbf-473f-8670-0f1e0ab6fa26','N','D')
;

-- 17 de dez de 2025 19:15:27 BRT
INSERT INTO AD_Column (AD_Column_ID,Version,Name,Description,Help,AD_Table_ID,AD_Val_Rule_ID,ColumnName,DefaultValue,FieldLength,IsKey,IsParent,IsMandatory,IsTranslated,IsIdentifier,IsEncrypted,AD_Reference_ID,AD_Client_ID,AD_Org_ID,IsActive,Created,CreatedBy,Updated,UpdatedBy,AD_Element_ID,IsUpdateable,IsSelectionColumn,EntityType,IsAlwaysUpdateable,AD_Column_UU,IsToolbarButton,FKConstraintType) VALUES (1134463,0.0,'Organization','Organizational entity within client','An organization is a unit of your client or legal entity - examples are store, department. You can share data between organizations.',1120794,104,'AD_Org_ID','@#AD_Org_ID@',10,'N','N','Y','N','N','N',19,0,0,'Y',TO_TIMESTAMP('2025-12-17 19:15:27','YYYY-MM-DD HH24:MI:SS'),100,TO_TIMESTAMP('2025-12-17 19:15:27','YYYY-MM-DD HH24:MI:SS'),100,113,'N','N','LBRA','N','0405d2fd-a8cc-4698-9ac4-f80d1e3b0cac','N','D')
;

-- 17 de dez de 2025 19:15:28 BRT
INSERT INTO AD_Column (AD_Column_ID,Version,Name,Description,Help,AD_Table_ID,ColumnName,DefaultValue,FieldLength,IsKey,IsParent,IsMandatory,IsTranslated,IsIdentifier,IsEncrypted,AD_Reference_ID,AD_Client_ID,AD_Org_ID,IsActive,Created,CreatedBy,Updated,UpdatedBy,AD_Element_ID,IsUpdateable,IsSelectionColumn,EntityType,IsAlwaysUpdateable,AD_Column_UU,IsToolbarButton) VALUES (1134464,0.0,'Active','The record is active in the system','There are two methods of making records unavailable in the system: One is to delete the record, the other is to de-activate the record. A de-activated record is not available for selection, but available for reports.
There are two reasons for de-activating and not deleting records:
(1) The system requires the record for audit purposes.
(2) The record is referenced by other records. E.g., you cannot delete a Business Partner, if there are invoices for this partner record existing. You de-activate the Business Partner and prevent that this record is used for future entries.',1120794,'IsActive','Y',1,'N','N','Y','N','N','N',20,0,0,'Y',TO_TIMESTAMP('2025-12-17 19:15:27','YYYY-MM-DD HH24:MI:SS'),100,TO_TIMESTAMP('2025-12-17 19:15:27','YYYY-MM-DD HH24:MI:SS'),100,348,'Y','N','LBRA','N','feedefca-3e27-412f-803a-aad433216593','N')
;

-- 17 de dez de 2025 19:15:28 BRT
INSERT INTO AD_Column (AD_Column_ID,Version,Name,Description,Help,AD_Table_ID,ColumnName,DefaultValue,FieldLength,IsKey,IsParent,IsMandatory,IsTranslated,IsIdentifier,IsEncrypted,AD_Reference_ID,AD_Client_ID,AD_Org_ID,IsActive,Created,CreatedBy,Updated,UpdatedBy,AD_Element_ID,IsUpdateable,IsSelectionColumn,EntityType,IsAlwaysUpdateable,AD_Column_UU,IsToolbarButton) VALUES (1134465,0.0,'Created','Date this record was created','The Created field indicates the date that this record was created.',1120794,'Created','SYSDATE',29,'N','N','Y','N','N','N',16,0,0,'Y',TO_TIMESTAMP('2025-12-17 19:15:28','YYYY-MM-DD HH24:MI:SS'),100,TO_TIMESTAMP('2025-12-17 19:15:28','YYYY-MM-DD HH24:MI:SS'),100,245,'N','N','LBRA','N','5ad979b6-ace7-491a-bfa4-f1e80dc69f95','N')
;

-- 17 de dez de 2025 19:15:29 BRT
INSERT INTO AD_Column (AD_Column_ID,Version,Name,Description,Help,AD_Table_ID,ColumnName,FieldLength,IsKey,IsParent,IsMandatory,IsTranslated,IsIdentifier,IsEncrypted,AD_Reference_ID,AD_Reference_Value_ID,AD_Client_ID,AD_Org_ID,IsActive,Created,CreatedBy,Updated,UpdatedBy,AD_Element_ID,IsUpdateable,IsSelectionColumn,EntityType,IsAlwaysUpdateable,AD_Column_UU,IsToolbarButton,FKConstraintType) VALUES (1134466,0.0,'Created By','User who created this records','The Created By field indicates the user who created this record.',1120794,'CreatedBy',10,'N','N','Y','N','N','N',18,110,0,0,'Y',TO_TIMESTAMP('2025-12-17 19:15:28','YYYY-MM-DD HH24:MI:SS'),100,TO_TIMESTAMP('2025-12-17 19:15:28','YYYY-MM-DD HH24:MI:SS'),100,246,'N','N','LBRA','N','bf789b86-58db-4d94-8a8f-98c627b53f9b','N','D')
;

-- 17 de dez de 2025 19:15:29 BRT
INSERT INTO AD_Column (AD_Column_ID,Version,Name,Description,Help,AD_Table_ID,ColumnName,DefaultValue,FieldLength,IsKey,IsParent,IsMandatory,IsTranslated,IsIdentifier,IsEncrypted,AD_Reference_ID,AD_Client_ID,AD_Org_ID,IsActive,Created,CreatedBy,Updated,UpdatedBy,AD_Element_ID,IsUpdateable,IsSelectionColumn,EntityType,IsAlwaysUpdateable,AD_Column_UU,IsToolbarButton) VALUES (1134467,0.0,'Updated','Date this record was updated','The Updated field indicates the date that this record was updated.',1120794,'Updated','SYSDATE',29,'N','N','Y','N','N','N',16,0,0,'Y',TO_TIMESTAMP('2025-12-17 19:15:29','YYYY-MM-DD HH24:MI:SS'),100,TO_TIMESTAMP('2025-12-17 19:15:29','YYYY-MM-DD HH24:MI:SS'),100,607,'N','N','LBRA','N','32368290-9eb3-495e-8271-eb2b0c749138','N')
;

-- 17 de dez de 2025 19:15:29 BRT
INSERT INTO AD_Column (AD_Column_ID,Version,Name,Description,Help,AD_Table_ID,ColumnName,FieldLength,IsKey,IsParent,IsMandatory,IsTranslated,IsIdentifier,IsEncrypted,AD_Reference_ID,AD_Reference_Value_ID,AD_Client_ID,AD_Org_ID,IsActive,Created,CreatedBy,Updated,UpdatedBy,AD_Element_ID,IsUpdateable,IsSelectionColumn,EntityType,IsAlwaysUpdateable,AD_Column_UU,IsToolbarButton,FKConstraintType) VALUES (1134468,0.0,'Updated By','User who updated this records','The Updated By field indicates the user who updated this record.',1120794,'UpdatedBy',10,'N','N','Y','N','N','N',18,110,0,0,'Y',TO_TIMESTAMP('2025-12-17 19:15:29','YYYY-MM-DD HH24:MI:SS'),100,TO_TIMESTAMP('2025-12-17 19:15:29','YYYY-MM-DD HH24:MI:SS'),100,608,'N','N','LBRA','N','ce4e0db5-b953-43e1-b249-a7f263023052','N','D')
;

-- 17 de dez de 2025 19:15:30 BRT
INSERT INTO AD_Column (AD_Column_ID,Version,Name,Description,Help,AD_Table_ID,ColumnName,FieldLength,IsKey,IsParent,IsMandatory,IsTranslated,IsIdentifier,IsEncrypted,AD_Reference_ID,AD_Client_ID,AD_Org_ID,IsActive,Created,CreatedBy,Updated,UpdatedBy,AD_Element_ID,IsUpdateable,IsSelectionColumn,EntityType,IsAlwaysUpdateable,AD_Column_UU,SeqNoSelection,IsToolbarButton) VALUES (1134469,0.0,'Name','Alphanumeric identifier of the entity','The name of an entity (record) is used as an default search option in addition to the search key. The name is up to 60 characters in length.',1120794,'Name',255,'N','N','Y','N','Y','N',10,0,0,'Y',TO_TIMESTAMP('2025-12-17 19:15:29','YYYY-MM-DD HH24:MI:SS'),100,TO_TIMESTAMP('2025-12-17 19:15:29','YYYY-MM-DD HH24:MI:SS'),100,469,'Y','Y','LBRA','N','2c9f4d45-7b9c-40c7-97d2-c9cd80f628ee',10,'N')
;

-- 17 de dez de 2025 19:15:53 BRT
INSERT INTO AD_Column (AD_Column_ID,Version,Name,Description,Help,AD_Table_ID,ColumnName,FieldLength,IsKey,IsParent,IsMandatory,IsTranslated,IsIdentifier,SeqNo,IsEncrypted,AD_Reference_ID,AD_Client_ID,AD_Org_ID,IsActive,Created,CreatedBy,Updated,UpdatedBy,AD_Element_ID,IsUpdateable,IsSelectionColumn,EntityType,IsSyncDatabase,IsAlwaysUpdateable,IsAutocomplete,IsAllowLogging,AD_Column_UU,IsAllowCopy,SeqNoSelection,IsToolbarButton,IsSecure,IsHtml) VALUES (1134470,0,'Description','Optional short description of the record','A description is limited to 255 characters.',1120794,'Description',255,'N','N','N','N','N',0,'N',10,0,0,'Y',TO_TIMESTAMP('2025-12-17 19:15:53','YYYY-MM-DD HH24:MI:SS'),100,TO_TIMESTAMP('2025-12-17 19:15:53','YYYY-MM-DD HH24:MI:SS'),100,275,'Y','Y','LBRA','N','N','N','Y','692ea8cb-430b-4eb5-bed9-c657028c21ba','Y',20,'N','N','N')
;

-- 17 de dez de 2025 19:15:56 BRT
ALTER TABLE LBR_NFSeProvider ADD COLUMN Description VARCHAR(255) DEFAULT NULL 
;

-- 17 de dez de 2025 19:16:36 BRT
INSERT INTO AD_Column (AD_Column_ID,Version,Name,Description,Help,AD_Table_ID,ColumnName,FieldLength,IsKey,IsParent,IsMandatory,IsTranslated,IsIdentifier,SeqNo,IsEncrypted,AD_Reference_ID,AD_Client_ID,AD_Org_ID,IsActive,Created,CreatedBy,Updated,UpdatedBy,AD_Element_ID,IsUpdateable,IsSelectionColumn,EntityType,IsSyncDatabase,IsAlwaysUpdateable,IsAutocomplete,IsAllowLogging,AD_Column_UU,IsAllowCopy,SeqNoSelection,IsToolbarButton,IsSecure,IsHtml) VALUES (1134471,0,'Valid from','Valid from including this date (first day)','The Valid From date indicates the first day of a date range',1120793,'ValidFrom',7,'N','N','Y','N','N',0,'N',15,0,0,'Y',TO_TIMESTAMP('2025-12-17 19:16:36','YYYY-MM-DD HH24:MI:SS'),100,TO_TIMESTAMP('2025-12-17 19:16:36','YYYY-MM-DD HH24:MI:SS'),100,617,'Y','N','LBRA','N','N','N','Y','5a02f5f7-4b45-40ba-b09f-6d5d566864d7','Y',0,'N','N','N')
;

-- 17 de dez de 2025 19:16:39 BRT
ALTER TABLE LBR_NFSeProviderURL ADD COLUMN ValidFrom TIMESTAMP NOT NULL
;

-- 17 de dez de 2025 19:16:57 BRT
INSERT INTO AD_Column (AD_Column_ID,Version,Name,AD_Table_ID,ColumnName,FieldLength,IsKey,IsParent,IsMandatory,IsTranslated,IsIdentifier,SeqNo,IsEncrypted,AD_Reference_ID,AD_Reference_Value_ID,AD_Client_ID,AD_Org_ID,IsActive,Created,CreatedBy,Updated,UpdatedBy,AD_Element_ID,IsUpdateable,IsSelectionColumn,EntityType,IsSyncDatabase,IsAlwaysUpdateable,IsAutocomplete,IsAllowLogging,AD_Column_UU,IsAllowCopy,SeqNoSelection,IsToolbarButton,IsSecure,FKConstraintType,IsHtml) VALUES (1134472,0,'NFe Environment',1120793,'lbr_NFeEnv',1,'N','N','Y','N','N',0,'N',17,1100001,0,0,'Y',TO_TIMESTAMP('2025-12-17 19:16:57','YYYY-MM-DD HH24:MI:SS'),100,TO_TIMESTAMP('2025-12-17 19:16:57','YYYY-MM-DD HH24:MI:SS'),100,1100011,'Y','N','LBRA','N','N','N','Y','1516af47-9259-43a9-b9d3-9edb1238aec8','Y',0,'N','N','N','N')
;

-- 17 de dez de 2025 19:16:59 BRT
ALTER TABLE LBR_NFSeProviderURL ADD COLUMN lbr_NFeEnv CHAR(1) NOT NULL
;

-- 17 de dez de 2025 19:17:42 BRT
INSERT INTO AD_TableIndex (AD_Client_ID,AD_Org_ID,AD_TableIndex_ID,AD_TableIndex_UU,Created,CreatedBy,EntityType,IsActive,Name,Updated,UpdatedBy,AD_Table_ID,IsCreateConstraint,IsUnique,Processing,TableIndexDrop,IsKey) VALUES (0,0,1120020,'1d3333d1-0340-421a-b2c7-5a2712478247',TO_TIMESTAMP('2025-12-17 19:17:41','YYYY-MM-DD HH24:MI:SS'),100,'LBRA','Y','NFSeURL_Uniq',TO_TIMESTAMP('2025-12-17 19:17:41','YYYY-MM-DD HH24:MI:SS'),100,1120793,'N','Y','N','N','N')
;

-- 17 de dez de 2025 19:17:54 BRT
INSERT INTO AD_IndexColumn (AD_Client_ID,AD_Org_ID,AD_IndexColumn_ID,AD_IndexColumn_UU,Created,CreatedBy,EntityType,IsActive,Updated,UpdatedBy,AD_Column_ID,AD_TableIndex_ID,SeqNo) VALUES (0,0,1120035,'e9c5115d-9293-4cc3-bcd4-0c0ad6ea41ad',TO_TIMESTAMP('2025-12-17 19:17:54','YYYY-MM-DD HH24:MI:SS'),100,'LBRA','Y',TO_TIMESTAMP('2025-12-17 19:17:54','YYYY-MM-DD HH24:MI:SS'),100,1134444,1120020,10)
;

-- 17 de dez de 2025 19:18:08 BRT
INSERT INTO AD_IndexColumn (AD_Client_ID,AD_Org_ID,AD_IndexColumn_ID,AD_IndexColumn_UU,Created,CreatedBy,EntityType,IsActive,Updated,UpdatedBy,AD_Column_ID,AD_TableIndex_ID,SeqNo) VALUES (0,0,1120036,'0f23ae82-8ad4-4191-914b-60e21bc39478',TO_TIMESTAMP('2025-12-17 19:18:08','YYYY-MM-DD HH24:MI:SS'),100,'LBRA','Y',TO_TIMESTAMP('2025-12-17 19:18:08','YYYY-MM-DD HH24:MI:SS'),100,1134471,1120020,20)
;

-- 17 de dez de 2025 19:18:26 BRT
INSERT INTO AD_IndexColumn (AD_Client_ID,AD_Org_ID,AD_IndexColumn_ID,AD_IndexColumn_UU,Created,CreatedBy,EntityType,IsActive,Updated,UpdatedBy,AD_Column_ID,AD_TableIndex_ID,SeqNo) VALUES (0,0,1120037,'b68ade12-b8c8-4ff0-bb4b-4a7b6c95ece5',TO_TIMESTAMP('2025-12-17 19:18:26','YYYY-MM-DD HH24:MI:SS'),100,'LBRA','Y',TO_TIMESTAMP('2025-12-17 19:18:26','YYYY-MM-DD HH24:MI:SS'),100,1134472,1120020,30)
;

-- 17 de dez de 2025 19:18:29 BRT
CREATE UNIQUE INDEX NFSeURL_Uniq ON LBR_NFSeProviderURL (AD_Client_ID,ValidFrom,lbr_NFeEnv)
;

-- 17 de dez de 2025 19:18:42 BRT
UPDATE AD_Table SET AD_Window_ID=1120191,Updated=TO_TIMESTAMP('2025-12-17 19:18:42','YYYY-MM-DD HH24:MI:SS'),UpdatedBy=100 WHERE AD_Table_ID=1120793
;

-- 17 de dez de 2025 19:18:50 BRT
UPDATE AD_Table SET AD_Window_ID=1120191, EntityType='LBRA',Updated=TO_TIMESTAMP('2025-12-17 19:18:50','YYYY-MM-DD HH24:MI:SS'),UpdatedBy=100 WHERE AD_Table_ID=1120794
;

-- 17 de dez de 2025 19:19:01 BRT
UPDATE AD_Tab SET SeqNo=20, TabLevel=1,Updated=TO_TIMESTAMP('2025-12-17 19:19:01','YYYY-MM-DD HH24:MI:SS'),UpdatedBy=100 WHERE AD_Tab_ID=1120546
;

-- 17 de dez de 2025 19:19:07 BRT
UPDATE AD_Tab SET Name='URL',Updated=TO_TIMESTAMP('2025-12-17 19:19:07','YYYY-MM-DD HH24:MI:SS'),UpdatedBy=100 WHERE AD_Tab_ID=1120546
;

-- 17 de dez de 2025 19:19:23 BRT
INSERT INTO AD_Tab (AD_Tab_ID,Name,AD_Window_ID,SeqNo,IsSingleRow,AD_Table_ID,AD_Client_ID,AD_Org_ID,IsActive,Created,CreatedBy,Updated,UpdatedBy,HasTree,IsInfoTab,IsTranslationTab,IsReadOnly,Processing,ImportFields,TabLevel,IsSortTab,EntityType,IsInsertRecord,IsAdvancedTab,AD_Tab_UU,TreeDisplayedOn) VALUES (1120547,'Provider',1120191,10,'Y',1120793,0,0,'Y',TO_TIMESTAMP('2025-12-17 19:19:23','YYYY-MM-DD HH24:MI:SS'),100,TO_TIMESTAMP('2025-12-17 19:19:23','YYYY-MM-DD HH24:MI:SS'),100,'N','N','N','N','N','N',0,'N','LBRA','Y','N','6f1c98a3-39bc-4a02-8c9f-c27b0aa52fdd','B')
;

-- 17 de dez de 2025 19:19:29 BRT
INSERT INTO AD_Field (AD_Field_ID,Name,Description,Help,AD_Tab_ID,AD_Column_ID,IsDisplayed,DisplayLength,SeqNo,IsSameLine,IsHeading,IsFieldOnly,IsEncrypted,AD_Client_ID,AD_Org_ID,IsActive,Created,CreatedBy,Updated,UpdatedBy,IsReadOnly,IsCentrallyMaintained,EntityType,AD_Field_UU,IsDisplayedGrid,SeqNoGrid,ColumnSpan) VALUES (1132344,'Client','Client/Tenant for this installation.','A Client is a company or a legal entity. You cannot share data between Clients. Tenant is a synonym for Client.',1120547,1134444,'Y',10,10,'N','N','N','N',0,0,'Y',TO_TIMESTAMP('2025-12-17 19:19:28','YYYY-MM-DD HH24:MI:SS'),100,TO_TIMESTAMP('2025-12-17 19:19:28','YYYY-MM-DD HH24:MI:SS'),100,'N','Y','LBRA','568679bb-2465-4738-9e8c-3cee8d5d66fe','Y',10,2)
;

-- 17 de dez de 2025 19:19:29 BRT
INSERT INTO AD_Field (AD_Field_ID,Name,Description,Help,AD_Tab_ID,AD_Column_ID,IsDisplayed,DisplayLength,SeqNo,IsSameLine,IsHeading,IsFieldOnly,IsEncrypted,AD_Client_ID,AD_Org_ID,IsActive,Created,CreatedBy,Updated,UpdatedBy,IsReadOnly,IsCentrallyMaintained,EntityType,AD_Field_UU,IsAllowCopy,IsDisplayedGrid,XPosition,ColumnSpan) VALUES (1132345,'Organization','Organizational entity within client','An organization is a unit of your client or legal entity - examples are store, department. You can share data between organizations.',1120547,1134445,'Y',10,20,'N','N','N','N',0,0,'Y',TO_TIMESTAMP('2025-12-17 19:19:29','YYYY-MM-DD HH24:MI:SS'),100,TO_TIMESTAMP('2025-12-17 19:19:29','YYYY-MM-DD HH24:MI:SS'),100,'N','Y','LBRA','082b82a3-b91c-4a8b-b640-9387ffaa897e','Y','N',4,2)
;

-- 17 de dez de 2025 19:19:30 BRT
INSERT INTO AD_Field (AD_Field_ID,Name,Description,Help,AD_Tab_ID,AD_Column_ID,IsDisplayed,DisplayLength,SeqNo,IsSameLine,IsHeading,IsFieldOnly,IsEncrypted,AD_Client_ID,AD_Org_ID,IsActive,Created,CreatedBy,Updated,UpdatedBy,IsReadOnly,IsCentrallyMaintained,EntityType,AD_Field_UU,IsDisplayedGrid,SeqNoGrid,ColumnSpan) VALUES (1132346,'Name','Alphanumeric identifier of the entity','The name of an entity (record) is used as an default search option in addition to the search key. The name is up to 60 characters in length.',1120547,1134451,'Y',255,30,'N','N','N','N',0,0,'Y',TO_TIMESTAMP('2025-12-17 19:19:29','YYYY-MM-DD HH24:MI:SS'),100,TO_TIMESTAMP('2025-12-17 19:19:29','YYYY-MM-DD HH24:MI:SS'),100,'N','Y','LBRA','7ad6245f-2ac6-4926-aff7-3ffd7e520eb3','Y',20,5)
;

-- 17 de dez de 2025 19:19:30 BRT
INSERT INTO AD_Field (AD_Field_ID,Name,AD_Tab_ID,AD_Column_ID,IsDisplayed,DisplayLength,IsSameLine,IsHeading,IsFieldOnly,IsEncrypted,AD_Client_ID,AD_Org_ID,IsActive,Created,CreatedBy,Updated,UpdatedBy,IsReadOnly,IsCentrallyMaintained,EntityType,AD_Field_UU,IsDisplayedGrid,ColumnSpan) VALUES (1132347,'NFSe Provider',1120547,1134442,'N',10,'N','N','N','N',0,0,'Y',TO_TIMESTAMP('2025-12-17 19:19:30','YYYY-MM-DD HH24:MI:SS'),100,TO_TIMESTAMP('2025-12-17 19:19:30','YYYY-MM-DD HH24:MI:SS'),100,'N','Y','LBRA','11cb6deb-c957-4c03-83d4-eb278a5bf3ba','N',2)
;

-- 17 de dez de 2025 19:19:30 BRT
INSERT INTO AD_Field (AD_Field_ID,Name,AD_Tab_ID,AD_Column_ID,IsDisplayed,DisplayLength,IsSameLine,IsHeading,IsFieldOnly,IsEncrypted,AD_Client_ID,AD_Org_ID,IsActive,Created,CreatedBy,Updated,UpdatedBy,IsReadOnly,IsCentrallyMaintained,EntityType,AD_Field_UU,IsDisplayedGrid,ColumnSpan) VALUES (1132348,'LBR_NFSeProviderURL_UU',1120547,1134443,'N',36,'N','N','N','N',0,0,'Y',TO_TIMESTAMP('2025-12-17 19:19:30','YYYY-MM-DD HH24:MI:SS'),100,TO_TIMESTAMP('2025-12-17 19:19:30','YYYY-MM-DD HH24:MI:SS'),100,'N','Y','LBRA','78a440a3-7873-45f7-80c5-d0b48c9dfa6d','N',2)
;

-- 17 de dez de 2025 19:19:31 BRT
INSERT INTO AD_Field (AD_Field_ID,Name,Description,Help,AD_Tab_ID,AD_Column_ID,IsDisplayed,DisplayLength,SeqNo,IsSameLine,IsHeading,IsFieldOnly,IsEncrypted,AD_Client_ID,AD_Org_ID,IsActive,Created,CreatedBy,Updated,UpdatedBy,IsReadOnly,IsCentrallyMaintained,EntityType,AD_Field_UU,IsDisplayedGrid,SeqNoGrid,ColumnSpan) VALUES (1132349,'URL','Full URL address - e.g. http://www.idempiere.org','The URL defines an fully qualified web address like http://www.idempiere.org',1120547,1134452,'Y',120,40,'N','N','N','N',0,0,'Y',TO_TIMESTAMP('2025-12-17 19:19:30','YYYY-MM-DD HH24:MI:SS'),100,TO_TIMESTAMP('2025-12-17 19:19:30','YYYY-MM-DD HH24:MI:SS'),100,'N','Y','LBRA','2355ff7e-a4fc-42f1-90c8-f1edb75d4ada','Y',30,5)
;

-- 17 de dez de 2025 19:19:31 BRT
INSERT INTO AD_Field (AD_Field_ID,Name,AD_Tab_ID,AD_Column_ID,IsDisplayed,DisplayLength,SeqNo,IsSameLine,IsHeading,IsFieldOnly,IsEncrypted,AD_Client_ID,AD_Org_ID,IsActive,Created,CreatedBy,Updated,UpdatedBy,IsReadOnly,IsCentrallyMaintained,EntityType,AD_Field_UU,IsDisplayedGrid,SeqNoGrid,ColumnSpan) VALUES (1132350,'DANFS-e URL',1120547,1134453,'Y',256,50,'N','N','N','N',0,0,'Y',TO_TIMESTAMP('2025-12-17 19:19:31','YYYY-MM-DD HH24:MI:SS'),100,TO_TIMESTAMP('2025-12-17 19:19:31','YYYY-MM-DD HH24:MI:SS'),100,'N','Y','LBRA','1a0d51da-5ac0-4180-9446-b3db36b4754a','Y',40,5)
;

-- 17 de dez de 2025 19:19:31 BRT
INSERT INTO AD_Field (AD_Field_ID,Name,AD_Tab_ID,AD_Column_ID,IsDisplayed,DisplayLength,SeqNo,IsSameLine,IsHeading,IsFieldOnly,IsEncrypted,AD_Client_ID,AD_Org_ID,IsActive,Created,CreatedBy,Updated,UpdatedBy,IsReadOnly,IsCentrallyMaintained,EntityType,AD_Field_UU,IsDisplayedGrid,SeqNoGrid,ColumnSpan) VALUES (1132351,'CDC URL',1120547,1134454,'Y',256,60,'N','N','N','N',0,0,'Y',TO_TIMESTAMP('2025-12-17 19:19:31','YYYY-MM-DD HH24:MI:SS'),100,TO_TIMESTAMP('2025-12-17 19:19:31','YYYY-MM-DD HH24:MI:SS'),100,'N','Y','LBRA','ace19a09-b95b-48b4-bf0a-d41976611ec3','Y',50,5)
;

-- 17 de dez de 2025 19:19:32 BRT
INSERT INTO AD_Field (AD_Field_ID,Name,AD_Tab_ID,AD_Column_ID,IsDisplayed,DisplayLength,SeqNo,IsSameLine,IsHeading,IsFieldOnly,IsEncrypted,AD_Client_ID,AD_Org_ID,IsActive,Created,CreatedBy,Updated,UpdatedBy,IsReadOnly,IsCentrallyMaintained,EntityType,AD_Field_UU,IsDisplayedGrid,SeqNoGrid,ColumnSpan) VALUES (1132352,'ADN URL',1120547,1134455,'Y',256,70,'N','N','N','N',0,0,'Y',TO_TIMESTAMP('2025-12-17 19:19:32','YYYY-MM-DD HH24:MI:SS'),100,TO_TIMESTAMP('2025-12-17 19:19:32','YYYY-MM-DD HH24:MI:SS'),100,'N','Y','LBRA','fcac8c5a-ba3e-45d8-88f2-b30d7dd2099d','Y',60,5)
;

-- 17 de dez de 2025 19:19:32 BRT
INSERT INTO AD_Field (AD_Field_ID,Name,Description,Help,AD_Tab_ID,AD_Column_ID,IsDisplayed,DisplayLength,SeqNo,IsSameLine,IsHeading,IsFieldOnly,IsEncrypted,AD_Client_ID,AD_Org_ID,IsActive,Created,CreatedBy,Updated,UpdatedBy,IsReadOnly,IsCentrallyMaintained,EntityType,AD_Field_UU,IsDisplayedGrid,SeqNoGrid,ColumnSpan) VALUES (1132353,'Classname','Java Classname','The Classname identifies the Java classname used by this report or process.',1120547,1134456,'Y',90,80,'N','N','N','N',0,0,'Y',TO_TIMESTAMP('2025-12-17 19:19:32','YYYY-MM-DD HH24:MI:SS'),100,TO_TIMESTAMP('2025-12-17 19:19:32','YYYY-MM-DD HH24:MI:SS'),100,'N','Y','LBRA','248a3cf2-3c24-4b8b-a8ef-e7858507e120','Y',70,5)
;

-- 17 de dez de 2025 19:19:33 BRT
INSERT INTO AD_Field (AD_Field_ID,Name,AD_Tab_ID,AD_Column_ID,IsDisplayed,DisplayLength,SeqNo,IsSameLine,IsHeading,IsFieldOnly,IsEncrypted,AD_Client_ID,AD_Org_ID,IsActive,Created,CreatedBy,Updated,UpdatedBy,IsReadOnly,IsCentrallyMaintained,EntityType,AD_Field_UU,IsDisplayedGrid,SeqNoGrid,ColumnSpan) VALUES (1132354,'User Name',1120547,1134457,'Y',60,90,'N','N','N','N',0,0,'Y',TO_TIMESTAMP('2025-12-17 19:19:32','YYYY-MM-DD HH24:MI:SS'),100,TO_TIMESTAMP('2025-12-17 19:19:32','YYYY-MM-DD HH24:MI:SS'),100,'N','Y','LBRA','2067b769-98fc-4fde-8e94-33e1f6b19b3d','Y',80,5)
;

-- 17 de dez de 2025 19:19:33 BRT
INSERT INTO AD_Field (AD_Field_ID,Name,Description,Help,AD_Tab_ID,AD_Column_ID,IsDisplayed,DisplayLength,SeqNo,IsSameLine,IsHeading,IsFieldOnly,IsEncrypted,AD_Client_ID,AD_Org_ID,IsActive,Created,CreatedBy,Updated,UpdatedBy,IsReadOnly,IsCentrallyMaintained,EntityType,AD_Field_UU,IsDisplayedGrid,SeqNoGrid,ColumnSpan) VALUES (1132355,'Password','Password of any length (case sensitive)','The Password for this User.  Passwords are required to identify authorized users.  For iDempiere Users, you can change the password via the Process "Reset Password".',1120547,1134458,'Y',60,100,'N','N','N','N',0,0,'Y',TO_TIMESTAMP('2025-12-17 19:19:33','YYYY-MM-DD HH24:MI:SS'),100,TO_TIMESTAMP('2025-12-17 19:19:33','YYYY-MM-DD HH24:MI:SS'),100,'N','Y','LBRA','c112dd24-b4ab-40c4-ab88-55150c187812','Y',90,5)
;

-- 17 de dez de 2025 19:19:33 BRT
INSERT INTO AD_Field (AD_Field_ID,Name,Description,Help,AD_Tab_ID,AD_Column_ID,IsDisplayed,DisplayLength,SeqNo,IsSameLine,IsHeading,IsFieldOnly,IsEncrypted,AD_Client_ID,AD_Org_ID,IsActive,Created,CreatedBy,Updated,UpdatedBy,IsReadOnly,IsCentrallyMaintained,EntityType,AD_Field_UU,IsDisplayedGrid,SeqNoGrid,ColumnSpan) VALUES (1132356,'Valid from','Valid from including this date (first day)','The Valid From date indicates the first day of a date range',1120547,1134471,'Y',7,110,'N','N','N','N',0,0,'Y',TO_TIMESTAMP('2025-12-17 19:19:33','YYYY-MM-DD HH24:MI:SS'),100,TO_TIMESTAMP('2025-12-17 19:19:33','YYYY-MM-DD HH24:MI:SS'),100,'N','Y','LBRA','3660fb35-f406-4f11-bc56-072b0ce31c05','Y',100,2)
;

-- 17 de dez de 2025 19:19:34 BRT
INSERT INTO AD_Field (AD_Field_ID,Name,AD_Tab_ID,AD_Column_ID,IsDisplayed,DisplayLength,SeqNo,IsSameLine,IsHeading,IsFieldOnly,IsEncrypted,AD_Client_ID,AD_Org_ID,IsActive,Created,CreatedBy,Updated,UpdatedBy,IsReadOnly,IsCentrallyMaintained,EntityType,AD_Field_UU,IsDisplayedGrid,SeqNoGrid,ColumnSpan) VALUES (1132357,'NFe Environment',1120547,1134472,'Y',1,120,'N','N','N','N',0,0,'Y',TO_TIMESTAMP('2025-12-17 19:19:33','YYYY-MM-DD HH24:MI:SS'),100,TO_TIMESTAMP('2025-12-17 19:19:33','YYYY-MM-DD HH24:MI:SS'),100,'N','Y','LBRA','509a7fd2-1a34-46fe-877f-025fd8ad5180','Y',110,2)
;

-- 17 de dez de 2025 19:19:34 BRT
INSERT INTO AD_Field (AD_Field_ID,Name,Description,Help,AD_Tab_ID,AD_Column_ID,IsDisplayed,DisplayLength,SeqNo,IsSameLine,IsHeading,IsFieldOnly,IsEncrypted,AD_Client_ID,AD_Org_ID,IsActive,Created,CreatedBy,Updated,UpdatedBy,IsReadOnly,IsCentrallyMaintained,EntityType,AD_Field_UU,IsDisplayedGrid,SeqNoGrid,XPosition,ColumnSpan) VALUES (1132358,'Active','The record is active in the system','There are two methods of making records unavailable in the system: One is to delete the record, the other is to de-activate the record. A de-activated record is not available for selection, but available for reports.
There are two reasons for de-activating and not deleting records:
(1) The system requires the record for audit purposes.
(2) The record is referenced by other records. E.g., you cannot delete a Business Partner, if there are invoices for this partner record existing. You de-activate the Business Partner and prevent that this record is used for future entries.',1120547,1134446,'Y',1,130,'N','N','N','N',0,0,'Y',TO_TIMESTAMP('2025-12-17 19:19:34','YYYY-MM-DD HH24:MI:SS'),100,TO_TIMESTAMP('2025-12-17 19:19:34','YYYY-MM-DD HH24:MI:SS'),100,'N','Y','LBRA','70e80909-a3e8-4aa8-8b4d-c811ad30ce8b','Y',120,2,2)
;

-- 17 de dez de 2025 19:19:48 BRT
DELETE FROM AD_Field_Trl WHERE AD_Field_ID=1132344
;

-- 17 de dez de 2025 19:19:48 BRT
DELETE FROM AD_Field WHERE AD_Field_ID=1132344
;

-- 17 de dez de 2025 19:19:49 BRT
DELETE FROM AD_Field_Trl WHERE AD_Field_ID=1132345
;

-- 17 de dez de 2025 19:19:49 BRT
DELETE FROM AD_Field WHERE AD_Field_ID=1132345
;

-- 17 de dez de 2025 19:19:49 BRT
DELETE FROM AD_Field_Trl WHERE AD_Field_ID=1132346
;

-- 17 de dez de 2025 19:19:49 BRT
DELETE FROM AD_Field WHERE AD_Field_ID=1132346
;

-- 17 de dez de 2025 19:19:49 BRT
DELETE FROM AD_Field_Trl WHERE AD_Field_ID=1132349
;

-- 17 de dez de 2025 19:19:49 BRT
DELETE FROM AD_Field WHERE AD_Field_ID=1132349
;

-- 17 de dez de 2025 19:19:50 BRT
DELETE FROM AD_Field_Trl WHERE AD_Field_ID=1132350
;

-- 17 de dez de 2025 19:19:50 BRT
DELETE FROM AD_Field WHERE AD_Field_ID=1132350
;

-- 17 de dez de 2025 19:19:50 BRT
DELETE FROM AD_Field_Trl WHERE AD_Field_ID=1132351
;

-- 17 de dez de 2025 19:19:50 BRT
DELETE FROM AD_Field WHERE AD_Field_ID=1132351
;

-- 17 de dez de 2025 19:19:50 BRT
DELETE FROM AD_Field_Trl WHERE AD_Field_ID=1132352
;

-- 17 de dez de 2025 19:19:50 BRT
DELETE FROM AD_Field WHERE AD_Field_ID=1132352
;

-- 17 de dez de 2025 19:19:50 BRT
DELETE FROM AD_Field_Trl WHERE AD_Field_ID=1132353
;

-- 17 de dez de 2025 19:19:50 BRT
DELETE FROM AD_Field WHERE AD_Field_ID=1132353
;

-- 17 de dez de 2025 19:19:51 BRT
DELETE FROM AD_Field_Trl WHERE AD_Field_ID=1132354
;

-- 17 de dez de 2025 19:19:51 BRT
DELETE FROM AD_Field WHERE AD_Field_ID=1132354
;

-- 17 de dez de 2025 19:19:51 BRT
DELETE FROM AD_Field_Trl WHERE AD_Field_ID=1132355
;

-- 17 de dez de 2025 19:19:51 BRT
DELETE FROM AD_Field WHERE AD_Field_ID=1132355
;

-- 17 de dez de 2025 19:19:51 BRT
DELETE FROM AD_Field_Trl WHERE AD_Field_ID=1132356
;

-- 17 de dez de 2025 19:19:51 BRT
DELETE FROM AD_Field WHERE AD_Field_ID=1132356
;

-- 17 de dez de 2025 19:19:51 BRT
DELETE FROM AD_Field_Trl WHERE AD_Field_ID=1132357
;

-- 17 de dez de 2025 19:19:51 BRT
DELETE FROM AD_Field WHERE AD_Field_ID=1132357
;

-- 17 de dez de 2025 19:19:51 BRT
DELETE FROM AD_Field_Trl WHERE AD_Field_ID=1132358
;

-- 17 de dez de 2025 19:19:51 BRT
DELETE FROM AD_Field WHERE AD_Field_ID=1132358
;

-- 17 de dez de 2025 19:20:01 BRT
UPDATE AD_Field SET SeqNo=10,IsDisplayed='Y', Updated=statement_timestamp(), UpdatedBy=100 WHERE AD_Field_ID=1132347
;

-- 17 de dez de 2025 19:20:01 BRT
UPDATE AD_Field SET SeqNo=20,IsDisplayed='Y', Updated=statement_timestamp(), UpdatedBy=100 WHERE AD_Field_ID=1132348
;

-- 17 de dez de 2025 19:20:11 BRT
DELETE FROM AD_Field_Trl WHERE AD_Field_ID=1132347
;

-- 17 de dez de 2025 19:20:11 BRT
DELETE FROM AD_Field WHERE AD_Field_ID=1132347
;

-- 17 de dez de 2025 19:20:11 BRT
DELETE FROM AD_Field_Trl WHERE AD_Field_ID=1132348
;

-- 17 de dez de 2025 19:20:11 BRT
DELETE FROM AD_Field WHERE AD_Field_ID=1132348
;

-- 17 de dez de 2025 19:20:19 BRT
UPDATE AD_Tab SET AD_Table_ID=1120794,Updated=TO_TIMESTAMP('2025-12-17 19:20:19','YYYY-MM-DD HH24:MI:SS'),UpdatedBy=100 WHERE AD_Tab_ID=1120547
;

-- 17 de dez de 2025 19:20:27 BRT
INSERT INTO AD_Field (AD_Field_ID,Name,Description,Help,AD_Tab_ID,AD_Column_ID,IsDisplayed,DisplayLength,SeqNo,IsSameLine,IsHeading,IsFieldOnly,IsEncrypted,AD_Client_ID,AD_Org_ID,IsActive,Created,CreatedBy,Updated,UpdatedBy,IsReadOnly,IsCentrallyMaintained,EntityType,AD_Field_UU,IsDisplayedGrid,SeqNoGrid,ColumnSpan) VALUES (1132359,'Client','Client/Tenant for this installation.','A Client is a company or a legal entity. You cannot share data between Clients. Tenant is a synonym for Client.',1120547,1134462,'Y',10,10,'N','N','N','N',0,0,'Y',TO_TIMESTAMP('2025-12-17 19:20:27','YYYY-MM-DD HH24:MI:SS'),100,TO_TIMESTAMP('2025-12-17 19:20:27','YYYY-MM-DD HH24:MI:SS'),100,'N','Y','LBRA','158bfbe3-0362-4ac3-9d11-63dcb928abec','Y',10,2)
;

-- 17 de dez de 2025 19:20:28 BRT
INSERT INTO AD_Field (AD_Field_ID,Name,Description,Help,AD_Tab_ID,AD_Column_ID,IsDisplayed,DisplayLength,SeqNo,IsSameLine,IsHeading,IsFieldOnly,IsEncrypted,AD_Client_ID,AD_Org_ID,IsActive,Created,CreatedBy,Updated,UpdatedBy,IsReadOnly,IsCentrallyMaintained,EntityType,AD_Field_UU,IsAllowCopy,IsDisplayedGrid,XPosition,ColumnSpan) VALUES (1132360,'Organization','Organizational entity within client','An organization is a unit of your client or legal entity - examples are store, department. You can share data between organizations.',1120547,1134463,'Y',10,20,'N','N','N','N',0,0,'Y',TO_TIMESTAMP('2025-12-17 19:20:27','YYYY-MM-DD HH24:MI:SS'),100,TO_TIMESTAMP('2025-12-17 19:20:27','YYYY-MM-DD HH24:MI:SS'),100,'N','Y','LBRA','52286701-2230-4609-b839-d11c9d44c88c','Y','N',4,2)
;

-- 17 de dez de 2025 19:20:28 BRT
INSERT INTO AD_Field (AD_Field_ID,Name,Description,Help,AD_Tab_ID,AD_Column_ID,IsDisplayed,DisplayLength,SeqNo,IsSameLine,IsHeading,IsFieldOnly,IsEncrypted,AD_Client_ID,AD_Org_ID,IsActive,Created,CreatedBy,Updated,UpdatedBy,IsReadOnly,IsCentrallyMaintained,EntityType,AD_Field_UU,IsDisplayedGrid,SeqNoGrid,ColumnSpan) VALUES (1132361,'Name','Alphanumeric identifier of the entity','The name of an entity (record) is used as an default search option in addition to the search key. The name is up to 60 characters in length.',1120547,1134469,'Y',255,30,'N','N','N','N',0,0,'Y',TO_TIMESTAMP('2025-12-17 19:20:28','YYYY-MM-DD HH24:MI:SS'),100,TO_TIMESTAMP('2025-12-17 19:20:28','YYYY-MM-DD HH24:MI:SS'),100,'N','Y','LBRA','8bad05f4-94a0-4418-9498-e0bbc6fcc44f','Y',20,5)
;

-- 17 de dez de 2025 19:20:28 BRT
INSERT INTO AD_Field (AD_Field_ID,Name,Description,Help,AD_Tab_ID,AD_Column_ID,IsDisplayed,DisplayLength,SeqNo,IsSameLine,IsHeading,IsFieldOnly,IsEncrypted,AD_Client_ID,AD_Org_ID,IsActive,Created,CreatedBy,Updated,UpdatedBy,IsReadOnly,IsCentrallyMaintained,EntityType,AD_Field_UU,IsDisplayedGrid,SeqNoGrid,ColumnSpan) VALUES (1132362,'Description','Optional short description of the record','A description is limited to 255 characters.',1120547,1134470,'Y',255,40,'N','N','N','N',0,0,'Y',TO_TIMESTAMP('2025-12-17 19:20:28','YYYY-MM-DD HH24:MI:SS'),100,TO_TIMESTAMP('2025-12-17 19:20:28','YYYY-MM-DD HH24:MI:SS'),100,'N','Y','LBRA','89f02295-2717-4cbe-b113-eb47f7a485f9','Y',30,5)
;

-- 17 de dez de 2025 19:20:29 BRT
INSERT INTO AD_Field (AD_Field_ID,Name,AD_Tab_ID,AD_Column_ID,IsDisplayed,DisplayLength,IsSameLine,IsHeading,IsFieldOnly,IsEncrypted,AD_Client_ID,AD_Org_ID,IsActive,Created,CreatedBy,Updated,UpdatedBy,IsReadOnly,IsCentrallyMaintained,EntityType,AD_Field_UU,IsDisplayedGrid,ColumnSpan) VALUES (1132363,'NFS-e Provider',1120547,1134460,'N',10,'N','N','N','N',0,0,'Y',TO_TIMESTAMP('2025-12-17 19:20:28','YYYY-MM-DD HH24:MI:SS'),100,TO_TIMESTAMP('2025-12-17 19:20:28','YYYY-MM-DD HH24:MI:SS'),100,'N','Y','LBRA','6c760f17-c213-4b5e-95fc-70d501e168cc','N',2)
;

-- 17 de dez de 2025 19:20:29 BRT
INSERT INTO AD_Field (AD_Field_ID,Name,AD_Tab_ID,AD_Column_ID,IsDisplayed,DisplayLength,IsSameLine,IsHeading,IsFieldOnly,IsEncrypted,AD_Client_ID,AD_Org_ID,IsActive,Created,CreatedBy,Updated,UpdatedBy,IsReadOnly,IsCentrallyMaintained,EntityType,AD_Field_UU,IsDisplayedGrid,ColumnSpan) VALUES (1132364,'LBR_NFSeProvider_UU',1120547,1134461,'N',36,'N','N','N','N',0,0,'Y',TO_TIMESTAMP('2025-12-17 19:20:29','YYYY-MM-DD HH24:MI:SS'),100,TO_TIMESTAMP('2025-12-17 19:20:29','YYYY-MM-DD HH24:MI:SS'),100,'N','Y','LBRA','597df247-9f4a-4c99-9ba4-a31ee57c1493','N',2)
;

-- 17 de dez de 2025 19:20:29 BRT
INSERT INTO AD_Field (AD_Field_ID,Name,Description,Help,AD_Tab_ID,AD_Column_ID,IsDisplayed,DisplayLength,SeqNo,IsSameLine,IsHeading,IsFieldOnly,IsEncrypted,AD_Client_ID,AD_Org_ID,IsActive,Created,CreatedBy,Updated,UpdatedBy,IsReadOnly,IsCentrallyMaintained,EntityType,AD_Field_UU,IsDisplayedGrid,SeqNoGrid,XPosition,ColumnSpan) VALUES (1132365,'Active','The record is active in the system','There are two methods of making records unavailable in the system: One is to delete the record, the other is to de-activate the record. A de-activated record is not available for selection, but available for reports.
There are two reasons for de-activating and not deleting records:
(1) The system requires the record for audit purposes.
(2) The record is referenced by other records. E.g., you cannot delete a Business Partner, if there are invoices for this partner record existing. You de-activate the Business Partner and prevent that this record is used for future entries.',1120547,1134464,'Y',1,50,'N','N','N','N',0,0,'Y',TO_TIMESTAMP('2025-12-17 19:20:29','YYYY-MM-DD HH24:MI:SS'),100,TO_TIMESTAMP('2025-12-17 19:20:29','YYYY-MM-DD HH24:MI:SS'),100,'N','Y','LBRA','5e2f0f59-7dd6-4572-a2b5-f10606e0da40','Y',40,2,2)
;

-- 17 de dez de 2025 19:20:40 BRT
UPDATE AD_Field SET SeqNo=40, AD_Reference_Value_ID=NULL, AD_Val_Rule_ID=NULL, NumLines=5, IsToolbarButton=NULL,Updated=TO_TIMESTAMP('2025-12-17 19:20:40','YYYY-MM-DD HH24:MI:SS'),UpdatedBy=100 WHERE AD_Field_ID=1132362
;

-- 17 de dez de 2025 19:20:40 BRT
UPDATE AD_Field SET SeqNo=0, AD_Reference_Value_ID=NULL, AD_Val_Rule_ID=NULL, IsToolbarButton=NULL,Updated=TO_TIMESTAMP('2025-12-17 19:20:40','YYYY-MM-DD HH24:MI:SS'),UpdatedBy=100 WHERE AD_Field_ID=1132364
;

-- 17 de dez de 2025 19:20:40 BRT
UPDATE AD_Field SET SeqNo=0, AD_Reference_Value_ID=NULL, AD_Val_Rule_ID=NULL, IsToolbarButton=NULL,Updated=TO_TIMESTAMP('2025-12-17 19:20:40','YYYY-MM-DD HH24:MI:SS'),UpdatedBy=100 WHERE AD_Field_ID=1132363
;

-- 17 de dez de 2025 19:21:56 BRT
INSERT INTO LBR_NFSeProvider (LBR_NFSeProvider_ID,LBR_NFSeProvider_UU,AD_Client_ID,AD_Org_ID,IsActive,Created,CreatedBy,Updated,UpdatedBy,Name) VALUES (1120000,'e4285b80-121a-476d-bbb7-67beed6d266a',0,0,'Y',TO_TIMESTAMP('2025-12-17 19:21:55','YYYY-MM-DD HH24:MI:SS'),100,TO_TIMESTAMP('2025-12-17 19:21:55','YYYY-MM-DD HH24:MI:SS'),100,'NFS-e Nacional')
;

-- 17 de dez de 2025 19:22:42 BRT
INSERT INTO AD_Column (AD_Column_ID,Version,Name,AD_Table_ID,ColumnName,FieldLength,IsKey,IsParent,IsMandatory,IsTranslated,IsIdentifier,SeqNo,IsEncrypted,AD_Reference_ID,AD_Client_ID,AD_Org_ID,IsActive,Created,CreatedBy,Updated,UpdatedBy,AD_Element_ID,IsUpdateable,IsSelectionColumn,EntityType,IsSyncDatabase,IsAlwaysUpdateable,IsAutocomplete,IsAllowLogging,AD_Column_UU,IsAllowCopy,SeqNoSelection,IsToolbarButton,IsSecure,FKConstraintType,IsHtml) VALUES (1134473,0,'NFS-e Provider',1120793,'LBR_NFSeProvider_ID',10,'N','Y','Y','N','N',0,'N',19,0,0,'Y',TO_TIMESTAMP('2025-12-17 19:22:41','YYYY-MM-DD HH24:MI:SS'),100,TO_TIMESTAMP('2025-12-17 19:22:41','YYYY-MM-DD HH24:MI:SS'),100,1123534,'N','N','LBRA','N','N','N','Y','c24efe58-29be-40e2-8a44-78d077cdd8de','Y',0,'N','N','N','N')
;

-- 17 de dez de 2025 19:22:44 BRT
UPDATE AD_Column SET IsUpdateable='N', FKConstraintName='LBRNFSeProvider_LBRNFSeProvide', FKConstraintType='N',Updated=TO_TIMESTAMP('2025-12-17 19:22:43','YYYY-MM-DD HH24:MI:SS'),UpdatedBy=100 WHERE AD_Column_ID=1134473
;

-- 17 de dez de 2025 19:22:44 BRT
ALTER TABLE LBR_NFSeProviderURL ADD COLUMN LBR_NFSeProvider_ID NUMERIC(10) NOT NULL
;

-- 17 de dez de 2025 19:22:44 BRT
ALTER TABLE LBR_NFSeProviderURL ADD CONSTRAINT LBRNFSeProvider_LBRNFSeProvide FOREIGN KEY (LBR_NFSeProvider_ID) REFERENCES lbr_nfseprovider(lbr_nfseprovider_id) DEFERRABLE INITIALLY DEFERRED
;

-- 17 de dez de 2025 19:22:54 BRT
INSERT INTO AD_Field (AD_Field_ID,Name,Description,Help,AD_Tab_ID,AD_Column_ID,IsDisplayed,DisplayLength,SeqNo,IsSameLine,IsHeading,IsFieldOnly,IsEncrypted,AD_Client_ID,AD_Org_ID,IsActive,Created,CreatedBy,Updated,UpdatedBy,IsReadOnly,IsCentrallyMaintained,EntityType,AD_Field_UU,IsDisplayedGrid,SeqNoGrid,ColumnSpan) VALUES (1132366,'Valid from','Valid from including this date (first day)','The Valid From date indicates the first day of a date range',1120546,1134471,'Y',7,120,'N','N','N','N',0,0,'Y',TO_TIMESTAMP('2025-12-17 19:22:53','YYYY-MM-DD HH24:MI:SS'),100,TO_TIMESTAMP('2025-12-17 19:22:53','YYYY-MM-DD HH24:MI:SS'),100,'N','Y','LBRA','b24332d5-bd1a-479c-a6a1-7da11b121d63','Y',110,2)
;

-- 17 de dez de 2025 19:22:54 BRT
INSERT INTO AD_Field (AD_Field_ID,Name,AD_Tab_ID,AD_Column_ID,IsDisplayed,DisplayLength,SeqNo,IsSameLine,IsHeading,IsFieldOnly,IsEncrypted,AD_Client_ID,AD_Org_ID,IsActive,Created,CreatedBy,Updated,UpdatedBy,IsReadOnly,IsCentrallyMaintained,EntityType,AD_Field_UU,IsDisplayedGrid,SeqNoGrid,ColumnSpan) VALUES (1132367,'NFe Environment',1120546,1134472,'Y',1,130,'N','N','N','N',0,0,'Y',TO_TIMESTAMP('2025-12-17 19:22:54','YYYY-MM-DD HH24:MI:SS'),100,TO_TIMESTAMP('2025-12-17 19:22:54','YYYY-MM-DD HH24:MI:SS'),100,'N','Y','LBRA','96ec74f2-d3b9-4106-8642-f40efc8b1f0b','Y',120,2)
;

-- 17 de dez de 2025 19:22:54 BRT
INSERT INTO AD_Field (AD_Field_ID,Name,AD_Tab_ID,AD_Column_ID,IsDisplayed,DisplayLength,SeqNo,IsSameLine,IsHeading,IsFieldOnly,IsEncrypted,AD_Client_ID,AD_Org_ID,IsActive,Created,CreatedBy,Updated,UpdatedBy,IsReadOnly,IsCentrallyMaintained,EntityType,AD_Field_UU,IsDisplayedGrid,SeqNoGrid,ColumnSpan) VALUES (1132368,'NFS-e Provider',1120546,1134473,'Y',10,140,'N','N','N','N',0,0,'Y',TO_TIMESTAMP('2025-12-17 19:22:54','YYYY-MM-DD HH24:MI:SS'),100,TO_TIMESTAMP('2025-12-17 19:22:54','YYYY-MM-DD HH24:MI:SS'),100,'N','Y','LBRA','e600ff4e-16bf-4216-8581-549f825e5292','Y',130,2)
;

-- 17 de dez de 2025 19:23:20 BRT
UPDATE AD_Field SET IsDisplayed='Y', SeqNo=30, AD_Reference_Value_ID=NULL, AD_Val_Rule_ID=NULL, XPosition=1, IsToolbarButton=NULL,Updated=TO_TIMESTAMP('2025-12-17 19:23:20','YYYY-MM-DD HH24:MI:SS'),UpdatedBy=100 WHERE AD_Field_ID=1132368
;

-- 17 de dez de 2025 19:23:20 BRT
UPDATE AD_Field SET IsDisplayed='Y', SeqNo=40, AD_Reference_Value_ID=NULL, AD_Val_Rule_ID=NULL, XPosition=4, IsToolbarButton=NULL,Updated=TO_TIMESTAMP('2025-12-17 19:23:20','YYYY-MM-DD HH24:MI:SS'),UpdatedBy=100 WHERE AD_Field_ID=1132366
;

-- 17 de dez de 2025 19:23:20 BRT
UPDATE AD_Field SET SeqNo=50, AD_Reference_Value_ID=NULL, AD_Val_Rule_ID=NULL, IsToolbarButton=NULL,Updated=TO_TIMESTAMP('2025-12-17 19:23:20','YYYY-MM-DD HH24:MI:SS'),UpdatedBy=100 WHERE AD_Field_ID=1132332
;

-- 17 de dez de 2025 19:23:20 BRT
UPDATE AD_Field SET SeqNo=60, AD_Reference_Value_ID=NULL, AD_Val_Rule_ID=NULL, IsToolbarButton=NULL,Updated=TO_TIMESTAMP('2025-12-17 19:23:20','YYYY-MM-DD HH24:MI:SS'),UpdatedBy=100 WHERE AD_Field_ID=1132335
;

-- 17 de dez de 2025 19:23:20 BRT
UPDATE AD_Field SET SeqNo=70, AD_Reference_Value_ID=NULL, AD_Val_Rule_ID=NULL, IsToolbarButton=NULL,Updated=TO_TIMESTAMP('2025-12-17 19:23:20','YYYY-MM-DD HH24:MI:SS'),UpdatedBy=100 WHERE AD_Field_ID=1132336
;

-- 17 de dez de 2025 19:23:20 BRT
UPDATE AD_Field SET SeqNo=80, AD_Reference_Value_ID=NULL, AD_Val_Rule_ID=NULL, IsToolbarButton=NULL,Updated=TO_TIMESTAMP('2025-12-17 19:23:20','YYYY-MM-DD HH24:MI:SS'),UpdatedBy=100 WHERE AD_Field_ID=1132338
;

-- 17 de dez de 2025 19:23:20 BRT
UPDATE AD_Field SET SeqNo=90, AD_Reference_Value_ID=NULL, AD_Val_Rule_ID=NULL, IsToolbarButton=NULL,Updated=TO_TIMESTAMP('2025-12-17 19:23:20','YYYY-MM-DD HH24:MI:SS'),UpdatedBy=100 WHERE AD_Field_ID=1132337
;

-- 17 de dez de 2025 19:23:20 BRT
UPDATE AD_Field SET SeqNo=100, AD_Reference_Value_ID=NULL, AD_Val_Rule_ID=NULL, IsToolbarButton=NULL,Updated=TO_TIMESTAMP('2025-12-17 19:23:20','YYYY-MM-DD HH24:MI:SS'),UpdatedBy=100 WHERE AD_Field_ID=1132339
;

-- 17 de dez de 2025 19:23:20 BRT
UPDATE AD_Field SET SeqNo=110, AD_Reference_Value_ID=NULL, AD_Val_Rule_ID=NULL, IsToolbarButton=NULL,Updated=TO_TIMESTAMP('2025-12-17 19:23:20','YYYY-MM-DD HH24:MI:SS'),UpdatedBy=100 WHERE AD_Field_ID=1132340
;

-- 17 de dez de 2025 19:23:20 BRT
UPDATE AD_Field SET SeqNo=120, AD_Reference_Value_ID=NULL, AD_Val_Rule_ID=NULL, IsToolbarButton=NULL,Updated=TO_TIMESTAMP('2025-12-17 19:23:20','YYYY-MM-DD HH24:MI:SS'),UpdatedBy=100 WHERE AD_Field_ID=1132341
;

-- 17 de dez de 2025 19:23:20 BRT
UPDATE AD_Field SET IsDisplayed='Y', SeqNo=140, AD_Reference_Value_ID=NULL, AD_Val_Rule_ID=NULL, XPosition=5, IsToolbarButton=NULL,Updated=TO_TIMESTAMP('2025-12-17 19:23:20','YYYY-MM-DD HH24:MI:SS'),UpdatedBy=100 WHERE AD_Field_ID=1132342
;

-- 17 de dez de 2025 19:23:55 BRT
UPDATE AD_Field SET SeqNoGrid=0,IsDisplayedGrid='N', Updated=statement_timestamp(), UpdatedBy=100 WHERE AD_Field_ID=1132368
;

-- 17 de dez de 2025 19:23:55 BRT
UPDATE AD_Field SET SeqNoGrid=0,IsDisplayedGrid='N', Updated=statement_timestamp(), UpdatedBy=100 WHERE AD_Field_ID=1132341
;

-- 17 de dez de 2025 19:23:55 BRT
UPDATE AD_Field SET SeqNoGrid=0,IsDisplayedGrid='N', Updated=statement_timestamp(), UpdatedBy=100 WHERE AD_Field_ID=1132340
;

-- 17 de dez de 2025 19:23:55 BRT
UPDATE AD_Field SET SeqNoGrid=0,IsDisplayedGrid='N', Updated=statement_timestamp(), UpdatedBy=100 WHERE AD_Field_ID=1132330
;

-- 17 de dez de 2025 19:23:55 BRT
UPDATE AD_Field SET SeqNoGrid=10,IsDisplayedGrid='Y', Updated=statement_timestamp(), UpdatedBy=100 WHERE AD_Field_ID=1132332
;

-- 17 de dez de 2025 19:23:55 BRT
UPDATE AD_Field SET SeqNoGrid=20,IsDisplayedGrid='Y', Updated=statement_timestamp(), UpdatedBy=100 WHERE AD_Field_ID=1132367
;

-- 17 de dez de 2025 19:23:55 BRT
UPDATE AD_Field SET SeqNoGrid=80,IsDisplayedGrid='Y', Updated=statement_timestamp(), UpdatedBy=100 WHERE AD_Field_ID=1132342
;

-- 17 de dez de 2025 19:23:55 BRT
UPDATE AD_Field SET SeqNoGrid=90,IsDisplayedGrid='Y', Updated=statement_timestamp(), UpdatedBy=100 WHERE AD_Field_ID=1132366
;

-- 17 de dez de 2025 19:24:04 BRT
UPDATE AD_Field SET SeqNoGrid=0,IsDisplayedGrid='N', Updated=statement_timestamp(), UpdatedBy=100 WHERE AD_Field_ID=1132362
;

-- 17 de dez de 2025 19:24:04 BRT
UPDATE AD_Field SET SeqNoGrid=0,IsDisplayedGrid='N', Updated=statement_timestamp(), UpdatedBy=100 WHERE AD_Field_ID=1132359
;

-- 17 de dez de 2025 19:24:04 BRT
UPDATE AD_Field SET SeqNoGrid=10,IsDisplayedGrid='Y', Updated=statement_timestamp(), UpdatedBy=100 WHERE AD_Field_ID=1132361
;

-- 17 de dez de 2025 19:24:04 BRT
UPDATE AD_Field SET SeqNoGrid=20,IsDisplayedGrid='Y', Updated=statement_timestamp(), UpdatedBy=100 WHERE AD_Field_ID=1132365
;

-- 17 de dez de 2025 19:24:04 BRT
ALTER TABLE LBR_NFSeProviderURL DROP COLUMN Name;

-- 17 de dez de 2025 19:29:12 BRT
UPDATE AD_Column SET Name='Description', Description='Optional short description of the record', Help='A description is limited to 255 characters.', ColumnName='Description', IsMandatory='N', IsIdentifier='N', AD_Element_ID=275, FKConstraintType=NULL,Updated=TO_TIMESTAMP('2025-12-17 19:29:12','YYYY-MM-DD HH24:MI:SS'),UpdatedBy=100 WHERE AD_Column_ID=1134451
;

-- 17 de dez de 2025 19:29:17 BRT
ALTER TABLE LBR_NFSeProviderURL ADD COLUMN Description VARCHAR(255) DEFAULT NULL 
;

-- 17 de dez de 2025 19:29:37 BRT
UPDATE AD_Field SET SeqNo=50, AD_Reference_Value_ID=NULL, AD_Val_Rule_ID=NULL, IsToolbarButton=NULL,Updated=TO_TIMESTAMP('2025-12-17 19:29:37','YYYY-MM-DD HH24:MI:SS'),UpdatedBy=100 WHERE AD_Field_ID=1132335
;

-- 17 de dez de 2025 19:29:37 BRT
UPDATE AD_Field SET SeqNo=60, AD_Reference_Value_ID=NULL, AD_Val_Rule_ID=NULL, IsToolbarButton=NULL,Updated=TO_TIMESTAMP('2025-12-17 19:29:37','YYYY-MM-DD HH24:MI:SS'),UpdatedBy=100 WHERE AD_Field_ID=1132336
;

-- 17 de dez de 2025 19:29:37 BRT
UPDATE AD_Field SET SeqNo=70, AD_Reference_Value_ID=NULL, AD_Val_Rule_ID=NULL, IsToolbarButton=NULL,Updated=TO_TIMESTAMP('2025-12-17 19:29:37','YYYY-MM-DD HH24:MI:SS'),UpdatedBy=100 WHERE AD_Field_ID=1132338
;

-- 17 de dez de 2025 19:29:37 BRT
UPDATE AD_Field SET SeqNo=80, AD_Reference_Value_ID=NULL, AD_Val_Rule_ID=NULL, IsToolbarButton=NULL,Updated=TO_TIMESTAMP('2025-12-17 19:29:37','YYYY-MM-DD HH24:MI:SS'),UpdatedBy=100 WHERE AD_Field_ID=1132337
;

-- 17 de dez de 2025 19:29:37 BRT
UPDATE AD_Field SET SeqNo=90, AD_Reference_Value_ID=NULL, AD_Val_Rule_ID=NULL, IsToolbarButton=NULL,Updated=TO_TIMESTAMP('2025-12-17 19:29:37','YYYY-MM-DD HH24:MI:SS'),UpdatedBy=100 WHERE AD_Field_ID=1132339
;

-- 17 de dez de 2025 19:29:37 BRT
UPDATE AD_Field SET SeqNo=100, AD_Reference_Value_ID=NULL, AD_Val_Rule_ID=NULL, IsToolbarButton=NULL,Updated=TO_TIMESTAMP('2025-12-17 19:29:37','YYYY-MM-DD HH24:MI:SS'),UpdatedBy=100 WHERE AD_Field_ID=1132340
;

-- 17 de dez de 2025 19:29:37 BRT
UPDATE AD_Field SET SeqNo=110, AD_Reference_Value_ID=NULL, AD_Val_Rule_ID=NULL, IsToolbarButton=NULL,Updated=TO_TIMESTAMP('2025-12-17 19:29:37','YYYY-MM-DD HH24:MI:SS'),UpdatedBy=100 WHERE AD_Field_ID=1132341
;

-- 17 de dez de 2025 19:29:37 BRT
UPDATE AD_Field SET IsDisplayed='Y', SeqNo=120, AD_Reference_Value_ID=NULL, AD_Val_Rule_ID=NULL, XPosition=1, IsToolbarButton=NULL,Updated=TO_TIMESTAMP('2025-12-17 19:29:37','YYYY-MM-DD HH24:MI:SS'),UpdatedBy=100 WHERE AD_Field_ID=1132367
;

-- 17 de dez de 2025 19:29:37 BRT
UPDATE AD_Field SET IsDisplayed='Y', SeqNo=130, AD_Reference_Value_ID=NULL, AD_Val_Rule_ID=NULL, XPosition=5, IsToolbarButton=NULL,Updated=TO_TIMESTAMP('2025-12-17 19:29:37','YYYY-MM-DD HH24:MI:SS'),UpdatedBy=100 WHERE AD_Field_ID=1132342
;

-- 17 de dez de 2025 19:29:37 BRT
UPDATE AD_Field SET IsDisplayed='Y', SeqNo=140, AD_Reference_Value_ID=NULL, AD_Val_Rule_ID=NULL, XPosition=1, NumLines=4, IsToolbarButton=NULL,Updated=TO_TIMESTAMP('2025-12-17 19:29:37','YYYY-MM-DD HH24:MI:SS'),UpdatedBy=100 WHERE AD_Field_ID=1132332
;

-- 17 de dez de 2025 19:29:49 BRT
UPDATE AD_Field SET Name='Description', AD_Reference_Value_ID=NULL, AD_Val_Rule_ID=NULL, IsToolbarButton=NULL,Updated=TO_TIMESTAMP('2025-12-17 19:29:49','YYYY-MM-DD HH24:MI:SS'),UpdatedBy=100 WHERE AD_Field_ID=1132332
;

-- 17 de dez de 2025 19:41:11 BRT
INSERT INTO LBR_NFSeProviderURL (LBR_NFSeProviderURL_ID,LBR_NFSeProviderURL_UU,AD_Client_ID,AD_Org_ID,IsActive,Created,CreatedBy,Updated,UpdatedBy,URL,LBR_DANFSe_URL,LBR_CDC_URL,LBR_ADN_URL,Classname,ValidFrom,lbr_NFeEnv,LBR_NFSeProvider_ID) VALUES (1120000,'22b444a8-8569-434a-9dfd-cce3b39e9344',0,0,'Y',TO_TIMESTAMP('2025-12-17 19:41:10','YYYY-MM-DD HH24:MI:SS'),100,TO_TIMESTAMP('2025-12-17 19:41:10','YYYY-MM-DD HH24:MI:SS'),100,'https://sefin.producaorestrita.nfse.gov.br','https://adn.producaorestrita.nfse.gov.br','https://adn.producaorestrita.nfse.gov.br','https://adn.producaorestrita.nfse.gov.br','org.kenos.idempiere.lbr.nfse.NFSeNacionalV101',TO_TIMESTAMP('2000-01-01','YYYY-MM-DD'),'2',1120000)
;

-- 17 de dez de 2025 19:41:19 BRT
UPDATE LBR_NFSeProviderURL SET ValidFrom=TO_TIMESTAMP('2000-01-02','YYYY-MM-DD'),Updated=TO_TIMESTAMP('2025-12-17 19:41:19','YYYY-MM-DD HH24:MI:SS'),UpdatedBy=100 WHERE LBR_NFSeProviderURL_ID=1120000
;

-- 17 de dez de 2025 19:41:36 BRT
INSERT INTO LBR_NFSeProviderURL (LBR_NFSeProviderURL_ID,LBR_NFSeProviderURL_UU,AD_Client_ID,AD_Org_ID,IsActive,Created,CreatedBy,Updated,UpdatedBy,URL,LBR_DANFSe_URL,LBR_CDC_URL,LBR_ADN_URL,Classname,ValidFrom,lbr_NFeEnv,LBR_NFSeProvider_ID) VALUES (1120001,'be7a5648-8ac2-4352-ae1d-46bb70ab6583',0,0,'Y',TO_TIMESTAMP('2025-12-17 19:41:35','YYYY-MM-DD HH24:MI:SS'),100,TO_TIMESTAMP('2025-12-17 19:41:35','YYYY-MM-DD HH24:MI:SS'),100,'https://sefin.nfse.gov.br','https://adn.nfse.gov.br','https://adn.nfse.gov.br','https://adn.nfse.gov.br','org.kenos.idempiere.lbr.nfse.NFSeNacionalV101',TO_TIMESTAMP('2000-01-02','YYYY-MM-DD'),'1',1120000)
;

-- 17 de dez de 2025 19:42:13 BRT
UPDATE AD_Field SET SeqNoGrid=0,IsDisplayedGrid='N', Updated=statement_timestamp(), UpdatedBy=100 WHERE AD_Field_ID=1132332
;

-- 17 de dez de 2025 19:42:13 BRT
UPDATE AD_Field SET SeqNoGrid=10,IsDisplayedGrid='Y', Updated=statement_timestamp(), UpdatedBy=100 WHERE AD_Field_ID=1132335
;

-- 17 de dez de 2025 19:42:13 BRT
UPDATE AD_Field SET SeqNoGrid=20,IsDisplayedGrid='Y', Updated=statement_timestamp(), UpdatedBy=100 WHERE AD_Field_ID=1132339
;

-- 17 de dez de 2025 19:42:13 BRT
UPDATE AD_Field SET SeqNoGrid=30,IsDisplayedGrid='Y', Updated=statement_timestamp(), UpdatedBy=100 WHERE AD_Field_ID=1132367
;

-- 17 de dez de 2025 19:42:13 BRT
UPDATE AD_Field SET SeqNoGrid=70,IsDisplayedGrid='Y', Updated=statement_timestamp(), UpdatedBy=100 WHERE AD_Field_ID=1132342
;

-- 17 de dez de 2025 19:42:13 BRT
UPDATE AD_Field SET SeqNoGrid=80,IsDisplayedGrid='Y', Updated=statement_timestamp(), UpdatedBy=100 WHERE AD_Field_ID=1132366
;

-- 17 de dez de 2025 19:44:19 BRT
INSERT INTO LBR_NFSeProvider (LBR_NFSeProvider_ID,LBR_NFSeProvider_UU,AD_Client_ID,AD_Org_ID,IsActive,Created,CreatedBy,Updated,UpdatedBy,Name) VALUES (1120001,'3358bd60-c2df-4d61-a31c-7c947b66b6a1',0,0,'Y',TO_TIMESTAMP('2025-12-17 19:44:19','YYYY-MM-DD HH24:MI:SS'),100,TO_TIMESTAMP('2025-12-17 19:44:19','YYYY-MM-DD HH24:MI:SS'),100,'NFS-e São Paulo')
;

-- 17 de dez de 2025 19:45:35 BRT
INSERT INTO LBR_NFSeProviderURL (LBR_NFSeProviderURL_ID,LBR_NFSeProviderURL_UU,AD_Client_ID,AD_Org_ID,IsActive,Created,CreatedBy,Updated,UpdatedBy,URL,Classname,ValidFrom,lbr_NFeEnv,LBR_NFSeProvider_ID) VALUES (1120002,'ee2204a8-48a9-43ac-ac7c-a8dc97a44bc5',0,0,'Y',TO_TIMESTAMP('2025-12-17 19:45:34','YYYY-MM-DD HH24:MI:SS'),100,TO_TIMESTAMP('2025-12-17 19:45:34','YYYY-MM-DD HH24:MI:SS'),100,'https://nfews.prefeitura.sp.gov.br','org.kenos.idempiere.lbr.nfse.NFSeSaoPauloV02',TO_TIMESTAMP('2000-01-01','YYYY-MM-DD'),'1',1120001)
;

-- 17 de dez de 2025 19:45:41 BRT
INSERT INTO LBR_NFSeProviderURL (LBR_NFSeProviderURL_ID,LBR_NFSeProviderURL_UU,AD_Client_ID,AD_Org_ID,IsActive,Created,CreatedBy,Updated,UpdatedBy,URL,Classname,ValidFrom,lbr_NFeEnv,LBR_NFSeProvider_ID) VALUES (1120003,'a943cba1-a568-46c7-ba2b-f76db9d4876b',0,0,'Y',TO_TIMESTAMP('2025-12-17 19:45:40','YYYY-MM-DD HH24:MI:SS'),100,TO_TIMESTAMP('2025-12-17 19:45:40','YYYY-MM-DD HH24:MI:SS'),100,'https://nfews.prefeitura.sp.gov.br','org.kenos.idempiere.lbr.nfse.NFSeSaoPauloV02',TO_TIMESTAMP('2000-01-01','YYYY-MM-DD'),'2',1120001)
;

-- 17 de dez de 2025 19:46:50 BRT
INSERT INTO AD_IndexColumn (AD_Client_ID,AD_Org_ID,AD_IndexColumn_ID,AD_IndexColumn_UU,Created,CreatedBy,EntityType,IsActive,Updated,UpdatedBy,AD_Column_ID,AD_TableIndex_ID,SeqNo) VALUES (0,0,1120038,'53c1f1d8-aa0b-46bf-b7f1-e94ca941391c',TO_TIMESTAMP('2025-12-17 19:46:50','YYYY-MM-DD HH24:MI:SS'),100,'LBRA','Y',TO_TIMESTAMP('2025-12-17 19:46:50','YYYY-MM-DD HH24:MI:SS'),100,1134473,1120020,1)
;

-- 17 de dez de 2025 19:46:53 BRT
DROP INDEX NFSeURL_Uniq
;

-- 17 de dez de 2025 19:46:53 BRT
CREATE UNIQUE INDEX NFSeURL_Uniq ON LBR_NFSeProviderURL (LBR_NFSeProvider_ID,AD_Client_ID,ValidFrom,lbr_NFeEnv)
;

-- 17 de dez de 2025 19:45:45 BRT
UPDATE LBR_NFSeProviderURL SET ValidFrom=TO_TIMESTAMP('2000-01-02','YYYY-MM-DD'),Updated=TO_TIMESTAMP('2025-12-17 19:45:45','YYYY-MM-DD HH24:MI:SS'),UpdatedBy=100 WHERE LBR_NFSeProviderURL_ID=1120003
;

-- 18 de dez de 2025 16:06:39 BRT
INSERT INTO AD_Table (AD_Table_ID,Name,TableName,LoadSeq,AccessLevel,AD_Client_ID,AD_Org_ID,IsActive,Created,CreatedBy,Updated,UpdatedBy,IsSecurityEnabled,IsDeleteable,IsHighVolume,IsView,EntityType,ImportTable,IsChangeLog,ReplicationType,CopyColumnsFromTable,IsCentrallyMaintained,AD_Table_UU,Processing,DatabaseViewDrop,CopyComponentsFromView,IsSystemLanguage) VALUES (1120795,'Service Code','LBR_NFSeServiceCode',0,'6',0,0,'Y',TO_TIMESTAMP('2025-12-18 16:06:38','YYYY-MM-DD HH24:MI:SS'),100,TO_TIMESTAMP('2025-12-18 16:06:38','YYYY-MM-DD HH24:MI:SS'),100,'N','Y','N','N','LBRA','N','Y','L','N','Y','1a9dd05f-20ec-4fb9-bbda-fd609787152f','N','N','N','N')
;

-- 18 de dez de 2025 16:06:39 BRT
INSERT INTO AD_Sequence (Name,CurrentNext,IsAudited,StartNewYear,Description,IsActive,IsTableID,AD_Client_ID,AD_Org_ID,Created,CreatedBy,Updated,UpdatedBy,AD_Sequence_ID,IsAutoSequence,StartNo,IncrementNo,CurrentNextSys,AD_Sequence_UU) VALUES ('LBR_NFSeServiceCode',1000000,'N','N','Table LBR_NFSeServiceCode','Y','Y',0,0,TO_TIMESTAMP('2025-12-18 16:06:39','YYYY-MM-DD HH24:MI:SS'),100,TO_TIMESTAMP('2025-12-18 16:06:39','YYYY-MM-DD HH24:MI:SS'),100,1154105,'Y',1000000,1,200000,'149f6adf-4f49-4744-950b-d0fb15fbea83')
;

-- 18 de dez de 2025 16:06:47 BRT
INSERT INTO AD_Element (AD_Element_ID,AD_Client_ID,AD_Org_ID,IsActive,Created,CreatedBy,Updated,UpdatedBy,ColumnName,Name,PrintName,EntityType,AD_Element_UU) VALUES (1123536,0,0,'Y',TO_TIMESTAMP('2025-12-18 16:06:46','YYYY-MM-DD HH24:MI:SS'),100,TO_TIMESTAMP('2025-12-18 16:06:46','YYYY-MM-DD HH24:MI:SS'),100,'LBR_NFSeServiceCode_ID','Service Code','Service Code','LBRA','6f2428d8-8a87-424a-ae13-1c32032ebc81')
;

-- 18 de dez de 2025 16:06:47 BRT
INSERT INTO AD_Column (AD_Column_ID,Version,Name,AD_Table_ID,ColumnName,FieldLength,IsKey,IsParent,IsMandatory,IsTranslated,IsIdentifier,IsEncrypted,AD_Reference_ID,AD_Client_ID,AD_Org_ID,IsActive,Created,CreatedBy,Updated,UpdatedBy,AD_Element_ID,IsUpdateable,IsSelectionColumn,EntityType,IsAlwaysUpdateable,AD_Column_UU,IsToolbarButton) VALUES (1134474,0.0,'Service Code',1120795,'LBR_NFSeServiceCode_ID',10,'Y','N','Y','N','N','N',13,0,0,'Y',TO_TIMESTAMP('2025-12-18 16:06:46','YYYY-MM-DD HH24:MI:SS'),100,TO_TIMESTAMP('2025-12-18 16:06:46','YYYY-MM-DD HH24:MI:SS'),100,1123536,'N','N','LBRA','N','2bfdac94-83c6-4d6e-99cb-7f991286577d','N')
;

-- 18 de dez de 2025 16:06:47 BRT
INSERT INTO AD_Element (AD_Element_ID,AD_Client_ID,AD_Org_ID,IsActive,Created,CreatedBy,Updated,UpdatedBy,ColumnName,Name,PrintName,EntityType,AD_Element_UU) VALUES (1123537,0,0,'Y',TO_TIMESTAMP('2025-12-18 16:06:47','YYYY-MM-DD HH24:MI:SS'),100,TO_TIMESTAMP('2025-12-18 16:06:47','YYYY-MM-DD HH24:MI:SS'),100,'LBR_NFSeServiceCode_UU','LBR_NFSeServiceCode_UU','LBR_NFSeServiceCode_UU','LBRA','2a9d8271-f6dc-42eb-b943-d3705fb7b631')
;

-- 18 de dez de 2025 16:06:48 BRT
INSERT INTO AD_Column (AD_Column_ID,Version,Name,AD_Table_ID,ColumnName,FieldLength,IsKey,IsParent,IsMandatory,IsTranslated,IsIdentifier,IsEncrypted,AD_Reference_ID,AD_Client_ID,AD_Org_ID,IsActive,Created,CreatedBy,Updated,UpdatedBy,AD_Element_ID,IsUpdateable,IsSelectionColumn,EntityType,IsAlwaysUpdateable,AD_Column_UU,IsToolbarButton) VALUES (1134475,0.0,'LBR_NFSeServiceCode_UU',1120795,'LBR_NFSeServiceCode_UU',36,'N','N','N','N','N','N',10,0,0,'Y',TO_TIMESTAMP('2025-12-18 16:06:47','YYYY-MM-DD HH24:MI:SS'),100,TO_TIMESTAMP('2025-12-18 16:06:47','YYYY-MM-DD HH24:MI:SS'),100,1123537,'N','N','LBRA','N','0f8e78db-a33e-459b-93ec-62b1532d82af','N')
;

-- 18 de dez de 2025 16:06:48 BRT
INSERT INTO AD_Column (AD_Column_ID,Version,Name,Description,Help,AD_Table_ID,AD_Val_Rule_ID,ColumnName,DefaultValue,FieldLength,IsKey,IsParent,IsMandatory,IsTranslated,IsIdentifier,IsEncrypted,AD_Reference_ID,AD_Client_ID,AD_Org_ID,IsActive,Created,CreatedBy,Updated,UpdatedBy,AD_Element_ID,IsUpdateable,IsSelectionColumn,EntityType,IsAlwaysUpdateable,AD_Column_UU,IsToolbarButton,FKConstraintType) VALUES (1134476,0.0,'Client','Client/Tenant for this installation.','A Client is a company or a legal entity. You cannot share data between Clients. Tenant is a synonym for Client.',1120795,129,'AD_Client_ID','@#AD_Client_ID@',10,'N','N','Y','N','N','N',19,0,0,'Y',TO_TIMESTAMP('2025-12-18 16:06:48','YYYY-MM-DD HH24:MI:SS'),100,TO_TIMESTAMP('2025-12-18 16:06:48','YYYY-MM-DD HH24:MI:SS'),100,102,'N','N','LBRA','N','01bd987f-8c4c-4cc9-88e9-d7d29dac399c','N','D')
;

-- 18 de dez de 2025 16:06:49 BRT
INSERT INTO AD_Column (AD_Column_ID,Version,Name,Description,Help,AD_Table_ID,AD_Val_Rule_ID,ColumnName,DefaultValue,FieldLength,IsKey,IsParent,IsMandatory,IsTranslated,IsIdentifier,IsEncrypted,AD_Reference_ID,AD_Client_ID,AD_Org_ID,IsActive,Created,CreatedBy,Updated,UpdatedBy,AD_Element_ID,IsUpdateable,IsSelectionColumn,EntityType,IsAlwaysUpdateable,AD_Column_UU,IsToolbarButton,FKConstraintType) VALUES (1134477,0.0,'Organization','Organizational entity within client','An organization is a unit of your client or legal entity - examples are store, department. You can share data between organizations.',1120795,104,'AD_Org_ID','@#AD_Org_ID@',10,'N','N','Y','N','N','N',19,0,0,'Y',TO_TIMESTAMP('2025-12-18 16:06:48','YYYY-MM-DD HH24:MI:SS'),100,TO_TIMESTAMP('2025-12-18 16:06:48','YYYY-MM-DD HH24:MI:SS'),100,113,'N','N','LBRA','N','a1181769-2bb9-4de3-851e-954a49d4695a','N','D')
;

-- 18 de dez de 2025 16:06:49 BRT
INSERT INTO AD_Column (AD_Column_ID,Version,Name,Description,Help,AD_Table_ID,ColumnName,DefaultValue,FieldLength,IsKey,IsParent,IsMandatory,IsTranslated,IsIdentifier,IsEncrypted,AD_Reference_ID,AD_Client_ID,AD_Org_ID,IsActive,Created,CreatedBy,Updated,UpdatedBy,AD_Element_ID,IsUpdateable,IsSelectionColumn,EntityType,IsAlwaysUpdateable,AD_Column_UU,IsToolbarButton) VALUES (1134478,0.0,'Active','The record is active in the system','There are two methods of making records unavailable in the system: One is to delete the record, the other is to de-activate the record. A de-activated record is not available for selection, but available for reports.
There are two reasons for de-activating and not deleting records:
(1) The system requires the record for audit purposes.
(2) The record is referenced by other records. E.g., you cannot delete a Business Partner, if there are invoices for this partner record existing. You de-activate the Business Partner and prevent that this record is used for future entries.',1120795,'IsActive','Y',1,'N','N','Y','N','N','N',20,0,0,'Y',TO_TIMESTAMP('2025-12-18 16:06:49','YYYY-MM-DD HH24:MI:SS'),100,TO_TIMESTAMP('2025-12-18 16:06:49','YYYY-MM-DD HH24:MI:SS'),100,348,'Y','N','LBRA','N','e0756710-006b-4124-84db-b888c85971a5','N')
;

-- 18 de dez de 2025 16:06:49 BRT
INSERT INTO AD_Column (AD_Column_ID,Version,Name,Description,Help,AD_Table_ID,ColumnName,DefaultValue,FieldLength,IsKey,IsParent,IsMandatory,IsTranslated,IsIdentifier,IsEncrypted,AD_Reference_ID,AD_Client_ID,AD_Org_ID,IsActive,Created,CreatedBy,Updated,UpdatedBy,AD_Element_ID,IsUpdateable,IsSelectionColumn,EntityType,IsAlwaysUpdateable,AD_Column_UU,IsToolbarButton) VALUES (1134479,0.0,'Created','Date this record was created','The Created field indicates the date that this record was created.',1120795,'Created','SYSDATE',29,'N','N','Y','N','N','N',16,0,0,'Y',TO_TIMESTAMP('2025-12-18 16:06:49','YYYY-MM-DD HH24:MI:SS'),100,TO_TIMESTAMP('2025-12-18 16:06:49','YYYY-MM-DD HH24:MI:SS'),100,245,'N','N','LBRA','N','b264bcd5-aacf-4257-86fb-dfa9b088dec9','N')
;

-- 18 de dez de 2025 16:06:50 BRT
INSERT INTO AD_Column (AD_Column_ID,Version,Name,Description,Help,AD_Table_ID,ColumnName,FieldLength,IsKey,IsParent,IsMandatory,IsTranslated,IsIdentifier,IsEncrypted,AD_Reference_ID,AD_Reference_Value_ID,AD_Client_ID,AD_Org_ID,IsActive,Created,CreatedBy,Updated,UpdatedBy,AD_Element_ID,IsUpdateable,IsSelectionColumn,EntityType,IsAlwaysUpdateable,AD_Column_UU,IsToolbarButton,FKConstraintType) VALUES (1134480,0.0,'Created By','User who created this records','The Created By field indicates the user who created this record.',1120795,'CreatedBy',10,'N','N','Y','N','N','N',18,110,0,0,'Y',TO_TIMESTAMP('2025-12-18 16:06:50','YYYY-MM-DD HH24:MI:SS'),100,TO_TIMESTAMP('2025-12-18 16:06:50','YYYY-MM-DD HH24:MI:SS'),100,246,'N','N','LBRA','N','ef166489-b8b7-4129-a5c1-9a5bc5241625','N','D')
;

-- 18 de dez de 2025 16:06:50 BRT
INSERT INTO AD_Column (AD_Column_ID,Version,Name,Description,Help,AD_Table_ID,ColumnName,DefaultValue,FieldLength,IsKey,IsParent,IsMandatory,IsTranslated,IsIdentifier,IsEncrypted,AD_Reference_ID,AD_Client_ID,AD_Org_ID,IsActive,Created,CreatedBy,Updated,UpdatedBy,AD_Element_ID,IsUpdateable,IsSelectionColumn,EntityType,IsAlwaysUpdateable,AD_Column_UU,IsToolbarButton) VALUES (1134481,0.0,'Updated','Date this record was updated','The Updated field indicates the date that this record was updated.',1120795,'Updated','SYSDATE',29,'N','N','Y','N','N','N',16,0,0,'Y',TO_TIMESTAMP('2025-12-18 16:06:50','YYYY-MM-DD HH24:MI:SS'),100,TO_TIMESTAMP('2025-12-18 16:06:50','YYYY-MM-DD HH24:MI:SS'),100,607,'N','N','LBRA','N','7365d19e-f007-4080-bd61-e8e74018f678','N')
;

-- 18 de dez de 2025 16:06:51 BRT
INSERT INTO AD_Column (AD_Column_ID,Version,Name,Description,Help,AD_Table_ID,ColumnName,FieldLength,IsKey,IsParent,IsMandatory,IsTranslated,IsIdentifier,IsEncrypted,AD_Reference_ID,AD_Reference_Value_ID,AD_Client_ID,AD_Org_ID,IsActive,Created,CreatedBy,Updated,UpdatedBy,AD_Element_ID,IsUpdateable,IsSelectionColumn,EntityType,IsAlwaysUpdateable,AD_Column_UU,IsToolbarButton,FKConstraintType) VALUES (1134482,0.0,'Updated By','User who updated this records','The Updated By field indicates the user who updated this record.',1120795,'UpdatedBy',10,'N','N','Y','N','N','N',18,110,0,0,'Y',TO_TIMESTAMP('2025-12-18 16:06:50','YYYY-MM-DD HH24:MI:SS'),100,TO_TIMESTAMP('2025-12-18 16:06:50','YYYY-MM-DD HH24:MI:SS'),100,608,'N','N','LBRA','N','87ad4835-6741-4cde-9e66-c56f6d62092a','N','D')
;

-- 18 de dez de 2025 16:06:51 BRT
INSERT INTO AD_Column (AD_Column_ID,Version,Name,Description,Help,AD_Table_ID,ColumnName,FieldLength,IsKey,IsParent,IsMandatory,IsTranslated,IsIdentifier,IsEncrypted,AD_Reference_ID,AD_Client_ID,AD_Org_ID,IsActive,Created,CreatedBy,Updated,UpdatedBy,AD_Element_ID,IsUpdateable,IsSelectionColumn,EntityType,IsAlwaysUpdateable,AD_Column_UU,SeqNoSelection,IsToolbarButton) VALUES (1134483,0.0,'Search Key','Search key for the record in the format required - must be unique','A search key allows you a fast method of finding a particular record.
If you leave the search key empty, the system automatically creates a numeric number.  The document sequence used for this fallback number is defined in the "Maintain Sequence" window with the name "DocumentNo_<TableName>", where TableName is the actual name of the table (e.g. C_Order).',1120795,'Value',6,'N','N','Y','N','N','N',10,0,0,'Y',TO_TIMESTAMP('2025-12-18 16:06:51','YYYY-MM-DD HH24:MI:SS'),100,TO_TIMESTAMP('2025-12-18 16:06:51','YYYY-MM-DD HH24:MI:SS'),100,620,'Y','Y','LBRA','N','75af0722-a730-4493-a5d6-a85be2c005bd',10,'N')
;

-- 18 de dez de 2025 16:06:52 BRT
INSERT INTO AD_Column (AD_Column_ID,Version,Name,Description,Help,AD_Table_ID,ColumnName,FieldLength,IsKey,IsParent,IsMandatory,IsTranslated,IsIdentifier,IsEncrypted,AD_Reference_ID,AD_Client_ID,AD_Org_ID,IsActive,Created,CreatedBy,Updated,UpdatedBy,AD_Element_ID,IsUpdateable,IsSelectionColumn,EntityType,IsAlwaysUpdateable,AD_Column_UU,SeqNoSelection,IsToolbarButton) VALUES (1134484,0.0,'Name','Alphanumeric identifier of the entity','The name of an entity (record) is used as an default search option in addition to the search key. The name is up to 60 characters in length.',1120795,'Name',255,'N','N','Y','N','Y','N',10,0,0,'Y',TO_TIMESTAMP('2025-12-18 16:06:51','YYYY-MM-DD HH24:MI:SS'),100,TO_TIMESTAMP('2025-12-18 16:06:51','YYYY-MM-DD HH24:MI:SS'),100,469,'Y','Y','LBRA','N','482a6bab-74d0-4d73-beca-fd61ce2c1546',20,'N')
;

-- 18 de dez de 2025 16:06:52 BRT
INSERT INTO AD_Column (AD_Column_ID,Version,Name,Description,Help,AD_Table_ID,ColumnName,FieldLength,IsKey,IsParent,IsMandatory,IsTranslated,IsIdentifier,IsEncrypted,AD_Reference_ID,AD_Client_ID,AD_Org_ID,IsActive,Created,CreatedBy,Updated,UpdatedBy,AD_Element_ID,IsUpdateable,IsSelectionColumn,EntityType,IsAlwaysUpdateable,AD_Column_UU,SeqNoSelection,IsToolbarButton) VALUES (1134485,0.0,'Description','Optional short description of the record','A description is limited to 255 characters.',1120795,'Description',1024,'N','N','N','N','N','N',10,0,0,'Y',TO_TIMESTAMP('2025-12-18 16:06:52','YYYY-MM-DD HH24:MI:SS'),100,TO_TIMESTAMP('2025-12-18 16:06:52','YYYY-MM-DD HH24:MI:SS'),100,275,'Y','Y','LBRA','N','52270026-c641-48ec-8194-59fa48b13bed',30,'N')
;

-- 18 de dez de 2025 16:07:08 BRT
UPDATE AD_Column SET IsIdentifier='Y', SeqNo=1,Updated=TO_TIMESTAMP('2025-12-18 16:07:08','YYYY-MM-DD HH24:MI:SS'),UpdatedBy=100 WHERE AD_Column_ID=1134483
;

-- 18 de dez de 2025 16:07:17 BRT
UPDATE AD_Column SET SeqNo=2,Updated=TO_TIMESTAMP('2025-12-18 16:07:17','YYYY-MM-DD HH24:MI:SS'),UpdatedBy=100 WHERE AD_Column_ID=1134484
;

-- 18 de dez de 2025 16:07:45 BRT
INSERT INTO AD_Table (AD_Table_ID,Name,TableName,LoadSeq,AccessLevel,AD_Client_ID,AD_Org_ID,IsActive,Created,CreatedBy,Updated,UpdatedBy,IsSecurityEnabled,IsDeleteable,IsHighVolume,IsView,EntityType,ImportTable,IsChangeLog,ReplicationType,CopyColumnsFromTable,IsCentrallyMaintained,AD_Table_UU,Processing,DatabaseViewDrop,CopyComponentsFromView,IsSystemLanguage) VALUES (1120796,'NFS-e Operation','LBR_NFSeOperation',0,'6',0,0,'Y',TO_TIMESTAMP('2025-12-18 16:07:44','YYYY-MM-DD HH24:MI:SS'),100,TO_TIMESTAMP('2025-12-18 16:07:44','YYYY-MM-DD HH24:MI:SS'),100,'N','Y','N','N','LBRA','N','Y','L','N','Y','75b30963-ced4-457c-a37b-534a6dbc6cf0','N','N','N','N')
;

-- 18 de dez de 2025 16:07:45 BRT
INSERT INTO AD_Sequence (Name,CurrentNext,IsAudited,StartNewYear,Description,IsActive,IsTableID,AD_Client_ID,AD_Org_ID,Created,CreatedBy,Updated,UpdatedBy,AD_Sequence_ID,IsAutoSequence,StartNo,IncrementNo,CurrentNextSys,AD_Sequence_UU) VALUES ('LBR_NFSeOperation',1000000,'N','N','Table LBR_NFSeOperation','Y','Y',0,0,TO_TIMESTAMP('2025-12-18 16:07:45','YYYY-MM-DD HH24:MI:SS'),100,TO_TIMESTAMP('2025-12-18 16:07:45','YYYY-MM-DD HH24:MI:SS'),100,1154106,'Y',1000000,1,200000,'94911287-b0cd-40bc-b4ba-c6c2ed097762')
;

-- 18 de dez de 2025 16:07:50 BRT
INSERT INTO AD_Element (AD_Element_ID,AD_Client_ID,AD_Org_ID,IsActive,Created,CreatedBy,Updated,UpdatedBy,ColumnName,Name,PrintName,EntityType,AD_Element_UU) VALUES (1123538,0,0,'Y',TO_TIMESTAMP('2025-12-18 16:07:50','YYYY-MM-DD HH24:MI:SS'),100,TO_TIMESTAMP('2025-12-18 16:07:50','YYYY-MM-DD HH24:MI:SS'),100,'LBR_NFSeOperation_ID','NFS-e Operation','NFS-e Operation','LBRA','9ec4b2dc-91bc-4082-bad4-80472140a85c')
;

-- 18 de dez de 2025 16:07:51 BRT
INSERT INTO AD_Column (AD_Column_ID,Version,Name,AD_Table_ID,ColumnName,FieldLength,IsKey,IsParent,IsMandatory,IsTranslated,IsIdentifier,IsEncrypted,AD_Reference_ID,AD_Client_ID,AD_Org_ID,IsActive,Created,CreatedBy,Updated,UpdatedBy,AD_Element_ID,IsUpdateable,IsSelectionColumn,EntityType,IsAlwaysUpdateable,AD_Column_UU,IsToolbarButton) VALUES (1134486,0.0,'NFS-e Operation',1120796,'LBR_NFSeOperation_ID',10,'Y','N','Y','N','N','N',13,0,0,'Y',TO_TIMESTAMP('2025-12-18 16:07:50','YYYY-MM-DD HH24:MI:SS'),100,TO_TIMESTAMP('2025-12-18 16:07:50','YYYY-MM-DD HH24:MI:SS'),100,1123538,'N','N','LBRA','N','e6f56252-bd4c-42f3-ac46-0cc11bf1ba5b','N')
;

-- 18 de dez de 2025 16:07:51 BRT
INSERT INTO AD_Element (AD_Element_ID,AD_Client_ID,AD_Org_ID,IsActive,Created,CreatedBy,Updated,UpdatedBy,ColumnName,Name,PrintName,EntityType,AD_Element_UU) VALUES (1123539,0,0,'Y',TO_TIMESTAMP('2025-12-18 16:07:51','YYYY-MM-DD HH24:MI:SS'),100,TO_TIMESTAMP('2025-12-18 16:07:51','YYYY-MM-DD HH24:MI:SS'),100,'LBR_NFSeOperation_UU','LBR_NFSeOperation_UU','LBR_NFSeOperation_UU','LBRA','403304a2-0d6b-4cdf-9370-3eb03a2a961d')
;

-- 18 de dez de 2025 16:07:51 BRT
INSERT INTO AD_Column (AD_Column_ID,Version,Name,AD_Table_ID,ColumnName,FieldLength,IsKey,IsParent,IsMandatory,IsTranslated,IsIdentifier,IsEncrypted,AD_Reference_ID,AD_Client_ID,AD_Org_ID,IsActive,Created,CreatedBy,Updated,UpdatedBy,AD_Element_ID,IsUpdateable,IsSelectionColumn,EntityType,IsAlwaysUpdateable,AD_Column_UU,IsToolbarButton) VALUES (1134487,0.0,'LBR_NFSeOperation_UU',1120796,'LBR_NFSeOperation_UU',36,'N','N','N','N','N','N',10,0,0,'Y',TO_TIMESTAMP('2025-12-18 16:07:51','YYYY-MM-DD HH24:MI:SS'),100,TO_TIMESTAMP('2025-12-18 16:07:51','YYYY-MM-DD HH24:MI:SS'),100,1123539,'N','N','LBRA','N','abef30fa-91aa-4d27-8b7d-3f9250dae5e7','N')
;

-- 18 de dez de 2025 16:07:52 BRT
INSERT INTO AD_Column (AD_Column_ID,Version,Name,Description,Help,AD_Table_ID,AD_Val_Rule_ID,ColumnName,DefaultValue,FieldLength,IsKey,IsParent,IsMandatory,IsTranslated,IsIdentifier,IsEncrypted,AD_Reference_ID,AD_Client_ID,AD_Org_ID,IsActive,Created,CreatedBy,Updated,UpdatedBy,AD_Element_ID,IsUpdateable,IsSelectionColumn,EntityType,IsAlwaysUpdateable,AD_Column_UU,IsToolbarButton,FKConstraintType) VALUES (1134488,0.0,'Client','Client/Tenant for this installation.','A Client is a company or a legal entity. You cannot share data between Clients. Tenant is a synonym for Client.',1120796,129,'AD_Client_ID','@#AD_Client_ID@',10,'N','N','Y','N','N','N',19,0,0,'Y',TO_TIMESTAMP('2025-12-18 16:07:51','YYYY-MM-DD HH24:MI:SS'),100,TO_TIMESTAMP('2025-12-18 16:07:51','YYYY-MM-DD HH24:MI:SS'),100,102,'N','N','LBRA','N','9df5519c-47ad-4d9d-804d-5745e91e49e1','N','D')
;

-- 18 de dez de 2025 16:07:52 BRT
INSERT INTO AD_Column (AD_Column_ID,Version,Name,Description,Help,AD_Table_ID,AD_Val_Rule_ID,ColumnName,DefaultValue,FieldLength,IsKey,IsParent,IsMandatory,IsTranslated,IsIdentifier,IsEncrypted,AD_Reference_ID,AD_Client_ID,AD_Org_ID,IsActive,Created,CreatedBy,Updated,UpdatedBy,AD_Element_ID,IsUpdateable,IsSelectionColumn,EntityType,IsAlwaysUpdateable,AD_Column_UU,IsToolbarButton,FKConstraintType) VALUES (1134489,0.0,'Organization','Organizational entity within client','An organization is a unit of your client or legal entity - examples are store, department. You can share data between organizations.',1120796,104,'AD_Org_ID','@#AD_Org_ID@',10,'N','N','Y','N','N','N',19,0,0,'Y',TO_TIMESTAMP('2025-12-18 16:07:52','YYYY-MM-DD HH24:MI:SS'),100,TO_TIMESTAMP('2025-12-18 16:07:52','YYYY-MM-DD HH24:MI:SS'),100,113,'N','N','LBRA','N','54a42110-be42-4a63-ab06-dae834a9aead','N','D')
;

-- 18 de dez de 2025 16:07:53 BRT
INSERT INTO AD_Column (AD_Column_ID,Version,Name,Description,Help,AD_Table_ID,ColumnName,DefaultValue,FieldLength,IsKey,IsParent,IsMandatory,IsTranslated,IsIdentifier,IsEncrypted,AD_Reference_ID,AD_Client_ID,AD_Org_ID,IsActive,Created,CreatedBy,Updated,UpdatedBy,AD_Element_ID,IsUpdateable,IsSelectionColumn,EntityType,IsAlwaysUpdateable,AD_Column_UU,IsToolbarButton) VALUES (1134490,0.0,'Active','The record is active in the system','There are two methods of making records unavailable in the system: One is to delete the record, the other is to de-activate the record. A de-activated record is not available for selection, but available for reports.
There are two reasons for de-activating and not deleting records:
(1) The system requires the record for audit purposes.
(2) The record is referenced by other records. E.g., you cannot delete a Business Partner, if there are invoices for this partner record existing. You de-activate the Business Partner and prevent that this record is used for future entries.',1120796,'IsActive','Y',1,'N','N','Y','N','N','N',20,0,0,'Y',TO_TIMESTAMP('2025-12-18 16:07:52','YYYY-MM-DD HH24:MI:SS'),100,TO_TIMESTAMP('2025-12-18 16:07:52','YYYY-MM-DD HH24:MI:SS'),100,348,'Y','N','LBRA','N','648afff3-b55a-4e77-911f-4db61cb9bddd','N')
;

-- 18 de dez de 2025 16:07:53 BRT
INSERT INTO AD_Column (AD_Column_ID,Version,Name,Description,Help,AD_Table_ID,ColumnName,DefaultValue,FieldLength,IsKey,IsParent,IsMandatory,IsTranslated,IsIdentifier,IsEncrypted,AD_Reference_ID,AD_Client_ID,AD_Org_ID,IsActive,Created,CreatedBy,Updated,UpdatedBy,AD_Element_ID,IsUpdateable,IsSelectionColumn,EntityType,IsAlwaysUpdateable,AD_Column_UU,IsToolbarButton) VALUES (1134491,0.0,'Created','Date this record was created','The Created field indicates the date that this record was created.',1120796,'Created','SYSDATE',29,'N','N','Y','N','N','N',16,0,0,'Y',TO_TIMESTAMP('2025-12-18 16:07:53','YYYY-MM-DD HH24:MI:SS'),100,TO_TIMESTAMP('2025-12-18 16:07:53','YYYY-MM-DD HH24:MI:SS'),100,245,'N','N','LBRA','N','cf78562e-d4d9-4d95-9c0b-36b01922c2c6','N')
;

-- 18 de dez de 2025 16:07:54 BRT
INSERT INTO AD_Column (AD_Column_ID,Version,Name,Description,Help,AD_Table_ID,ColumnName,FieldLength,IsKey,IsParent,IsMandatory,IsTranslated,IsIdentifier,IsEncrypted,AD_Reference_ID,AD_Reference_Value_ID,AD_Client_ID,AD_Org_ID,IsActive,Created,CreatedBy,Updated,UpdatedBy,AD_Element_ID,IsUpdateable,IsSelectionColumn,EntityType,IsAlwaysUpdateable,AD_Column_UU,IsToolbarButton,FKConstraintType) VALUES (1134492,0.0,'Created By','User who created this records','The Created By field indicates the user who created this record.',1120796,'CreatedBy',10,'N','N','Y','N','N','N',18,110,0,0,'Y',TO_TIMESTAMP('2025-12-18 16:07:53','YYYY-MM-DD HH24:MI:SS'),100,TO_TIMESTAMP('2025-12-18 16:07:53','YYYY-MM-DD HH24:MI:SS'),100,246,'N','N','LBRA','N','b9336d0d-a85d-4a40-88f9-1ffdab84812e','N','D')
;

-- 18 de dez de 2025 16:07:54 BRT
INSERT INTO AD_Column (AD_Column_ID,Version,Name,Description,Help,AD_Table_ID,ColumnName,DefaultValue,FieldLength,IsKey,IsParent,IsMandatory,IsTranslated,IsIdentifier,IsEncrypted,AD_Reference_ID,AD_Client_ID,AD_Org_ID,IsActive,Created,CreatedBy,Updated,UpdatedBy,AD_Element_ID,IsUpdateable,IsSelectionColumn,EntityType,IsAlwaysUpdateable,AD_Column_UU,IsToolbarButton) VALUES (1134493,0.0,'Updated','Date this record was updated','The Updated field indicates the date that this record was updated.',1120796,'Updated','SYSDATE',29,'N','N','Y','N','N','N',16,0,0,'Y',TO_TIMESTAMP('2025-12-18 16:07:54','YYYY-MM-DD HH24:MI:SS'),100,TO_TIMESTAMP('2025-12-18 16:07:54','YYYY-MM-DD HH24:MI:SS'),100,607,'N','N','LBRA','N','cffc93cd-13a6-4266-a27e-2beb33cc52e8','N')
;

-- 18 de dez de 2025 16:07:54 BRT
INSERT INTO AD_Column (AD_Column_ID,Version,Name,Description,Help,AD_Table_ID,ColumnName,FieldLength,IsKey,IsParent,IsMandatory,IsTranslated,IsIdentifier,IsEncrypted,AD_Reference_ID,AD_Reference_Value_ID,AD_Client_ID,AD_Org_ID,IsActive,Created,CreatedBy,Updated,UpdatedBy,AD_Element_ID,IsUpdateable,IsSelectionColumn,EntityType,IsAlwaysUpdateable,AD_Column_UU,IsToolbarButton,FKConstraintType) VALUES (1134494,0.0,'Updated By','User who updated this records','The Updated By field indicates the user who updated this record.',1120796,'UpdatedBy',10,'N','N','Y','N','N','N',18,110,0,0,'Y',TO_TIMESTAMP('2025-12-18 16:07:54','YYYY-MM-DD HH24:MI:SS'),100,TO_TIMESTAMP('2025-12-18 16:07:54','YYYY-MM-DD HH24:MI:SS'),100,608,'N','N','LBRA','N','9a86c61d-b38f-468f-8726-311b84837cbd','N','D')
;

-- 18 de dez de 2025 16:07:55 BRT
INSERT INTO AD_Column (AD_Column_ID,Version,Name,Description,Help,AD_Table_ID,ColumnName,FieldLength,IsKey,IsParent,IsMandatory,IsTranslated,IsIdentifier,IsEncrypted,AD_Reference_ID,AD_Client_ID,AD_Org_ID,IsActive,Created,CreatedBy,Updated,UpdatedBy,AD_Element_ID,IsUpdateable,IsSelectionColumn,EntityType,IsAlwaysUpdateable,AD_Column_UU,SeqNoSelection,IsToolbarButton) VALUES (1134495,0.0,'Search Key','Search key for the record in the format required - must be unique','A search key allows you a fast method of finding a particular record.
If you leave the search key empty, the system automatically creates a numeric number.  The document sequence used for this fallback number is defined in the "Maintain Sequence" window with the name "DocumentNo_<TableName>", where TableName is the actual name of the table (e.g. C_Order).',1120796,'Value',12,'N','N','Y','N','N','N',10,0,0,'Y',TO_TIMESTAMP('2025-12-18 16:07:54','YYYY-MM-DD HH24:MI:SS'),100,TO_TIMESTAMP('2025-12-18 16:07:54','YYYY-MM-DD HH24:MI:SS'),100,620,'Y','Y','LBRA','N','c58bba29-99eb-4440-8891-981366a65778',10,'N')
;

-- 18 de dez de 2025 16:07:55 BRT
INSERT INTO AD_Column (AD_Column_ID,Version,Name,Description,Help,AD_Table_ID,ColumnName,FieldLength,IsKey,IsParent,IsMandatory,IsTranslated,IsIdentifier,IsEncrypted,AD_Reference_ID,AD_Client_ID,AD_Org_ID,IsActive,Created,CreatedBy,Updated,UpdatedBy,AD_Element_ID,IsUpdateable,IsSelectionColumn,EntityType,IsAlwaysUpdateable,AD_Column_UU,SeqNoSelection,IsToolbarButton) VALUES (1134496,0.0,'Name','Alphanumeric identifier of the entity','The name of an entity (record) is used as an default search option in addition to the search key. The name is up to 60 characters in length.',1120796,'Name',255,'N','N','Y','N','Y','N',10,0,0,'Y',TO_TIMESTAMP('2025-12-18 16:07:55','YYYY-MM-DD HH24:MI:SS'),100,TO_TIMESTAMP('2025-12-18 16:07:55','YYYY-MM-DD HH24:MI:SS'),100,469,'Y','Y','LBRA','N','ce95f89a-f1f8-49d5-aaa9-8ecf2b1926b8',20,'N')
;

-- 18 de dez de 2025 16:07:56 BRT
INSERT INTO AD_Column (AD_Column_ID,Version,Name,Description,Help,AD_Table_ID,ColumnName,FieldLength,IsKey,IsParent,IsMandatory,IsTranslated,IsIdentifier,IsEncrypted,AD_Reference_ID,AD_Client_ID,AD_Org_ID,IsActive,Created,CreatedBy,Updated,UpdatedBy,AD_Element_ID,IsUpdateable,IsSelectionColumn,EntityType,IsAlwaysUpdateable,AD_Column_UU,SeqNoSelection,IsToolbarButton) VALUES (1134497,0.0,'Description','Optional short description of the record','A description is limited to 255 characters.',1120796,'Description',1024,'N','N','N','N','N','N',10,0,0,'Y',TO_TIMESTAMP('2025-12-18 16:07:55','YYYY-MM-DD HH24:MI:SS'),100,TO_TIMESTAMP('2025-12-18 16:07:55','YYYY-MM-DD HH24:MI:SS'),100,275,'Y','Y','LBRA','N','425d554f-c7e8-40d1-abb4-9f0a632bf206',30,'N')
;

-- 18 de dez de 2025 16:08:08 BRT
UPDATE AD_Column SET IsIdentifier='Y', SeqNo=1,Updated=TO_TIMESTAMP('2025-12-18 16:08:08','YYYY-MM-DD HH24:MI:SS'),UpdatedBy=100 WHERE AD_Column_ID=1134495
;

-- 18 de dez de 2025 16:08:15 BRT
UPDATE AD_Column SET SeqNo=2,Updated=TO_TIMESTAMP('2025-12-18 16:08:15','YYYY-MM-DD HH24:MI:SS'),UpdatedBy=100 WHERE AD_Column_ID=1134496
;

-- 18 de dez de 2025 16:09:25 BRT
INSERT INTO AD_Window (AD_Window_ID,Name,AD_Client_ID,AD_Org_ID,IsActive,Created,CreatedBy,Updated,UpdatedBy,WindowType,Processing,EntityType,IsSOTrx,IsDefault,WinHeight,WinWidth,IsBetaFunctionality,AD_Window_UU) VALUES (1120192,'Service Code',0,0,'Y',TO_TIMESTAMP('2025-12-18 16:09:25','YYYY-MM-DD HH24:MI:SS'),100,TO_TIMESTAMP('2025-12-18 16:09:25','YYYY-MM-DD HH24:MI:SS'),100,'M','N','LBRA','Y','N',0,0,'N','15b0251e-5c94-48db-b61c-d65844ba0c4f')
;

-- 18 de dez de 2025 16:09:43 BRT
INSERT INTO AD_Tab (AD_Tab_ID,Name,AD_Window_ID,SeqNo,IsSingleRow,AD_Table_ID,AD_Client_ID,AD_Org_ID,IsActive,Created,CreatedBy,Updated,UpdatedBy,HasTree,IsInfoTab,IsTranslationTab,IsReadOnly,Processing,ImportFields,TabLevel,IsSortTab,EntityType,IsInsertRecord,IsAdvancedTab,AD_Tab_UU,TreeDisplayedOn) VALUES (1120548,'Codes',1120192,10,'Y',1120795,0,0,'Y',TO_TIMESTAMP('2025-12-18 16:09:42','YYYY-MM-DD HH24:MI:SS'),100,TO_TIMESTAMP('2025-12-18 16:09:42','YYYY-MM-DD HH24:MI:SS'),100,'N','N','N','N','N','N',0,'N','LBRA','Y','N','71f3537e-6605-4ccb-9da9-46fd031f2e48','B')
;

-- 18 de dez de 2025 16:09:48 BRT
INSERT INTO AD_Field (AD_Field_ID,Name,Description,Help,AD_Tab_ID,AD_Column_ID,IsDisplayed,DisplayLength,SeqNo,IsSameLine,IsHeading,IsFieldOnly,IsEncrypted,AD_Client_ID,AD_Org_ID,IsActive,Created,CreatedBy,Updated,UpdatedBy,IsReadOnly,IsCentrallyMaintained,EntityType,AD_Field_UU,IsDisplayedGrid,SeqNoGrid,ColumnSpan) VALUES (1132369,'Client','Client/Tenant for this installation.','A Client is a company or a legal entity. You cannot share data between Clients. Tenant is a synonym for Client.',1120548,1134476,'Y',10,10,'N','N','N','N',0,0,'Y',TO_TIMESTAMP('2025-12-18 16:09:48','YYYY-MM-DD HH24:MI:SS'),100,TO_TIMESTAMP('2025-12-18 16:09:48','YYYY-MM-DD HH24:MI:SS'),100,'N','Y','LBRA','b6750635-05be-407e-8a4f-79fa95eca55d','Y',10,2)
;

-- 18 de dez de 2025 16:09:49 BRT
INSERT INTO AD_Field (AD_Field_ID,Name,Description,Help,AD_Tab_ID,AD_Column_ID,IsDisplayed,DisplayLength,SeqNo,IsSameLine,IsHeading,IsFieldOnly,IsEncrypted,AD_Client_ID,AD_Org_ID,IsActive,Created,CreatedBy,Updated,UpdatedBy,IsReadOnly,IsCentrallyMaintained,EntityType,AD_Field_UU,IsAllowCopy,IsDisplayedGrid,XPosition,ColumnSpan) VALUES (1132370,'Organization','Organizational entity within client','An organization is a unit of your client or legal entity - examples are store, department. You can share data between organizations.',1120548,1134477,'Y',10,20,'N','N','N','N',0,0,'Y',TO_TIMESTAMP('2025-12-18 16:09:49','YYYY-MM-DD HH24:MI:SS'),100,TO_TIMESTAMP('2025-12-18 16:09:49','YYYY-MM-DD HH24:MI:SS'),100,'N','Y','LBRA','eb3ce431-4d27-46fe-86ae-556e14674a58','Y','N',4,2)
;

-- 18 de dez de 2025 16:09:49 BRT
INSERT INTO AD_Field (AD_Field_ID,Name,Description,Help,AD_Tab_ID,AD_Column_ID,IsDisplayed,DisplayLength,SeqNo,IsSameLine,IsHeading,IsFieldOnly,IsEncrypted,AD_Client_ID,AD_Org_ID,IsActive,Created,CreatedBy,Updated,UpdatedBy,IsReadOnly,IsCentrallyMaintained,EntityType,AD_Field_UU,IsDisplayedGrid,SeqNoGrid,ColumnSpan) VALUES (1132371,'Search Key','Search key for the record in the format required - must be unique','A search key allows you a fast method of finding a particular record.
If you leave the search key empty, the system automatically creates a numeric number.  The document sequence used for this fallback number is defined in the "Maintain Sequence" window with the name "DocumentNo_<TableName>", where TableName is the actual name of the table (e.g. C_Order).',1120548,1134483,'Y',6,30,'N','N','N','N',0,0,'Y',TO_TIMESTAMP('2025-12-18 16:09:49','YYYY-MM-DD HH24:MI:SS'),100,TO_TIMESTAMP('2025-12-18 16:09:49','YYYY-MM-DD HH24:MI:SS'),100,'N','Y','LBRA','5e4a1b27-6e31-4b25-a444-eaee42c0acee','Y',20,2)
;

-- 18 de dez de 2025 16:09:50 BRT
INSERT INTO AD_Field (AD_Field_ID,Name,Description,Help,AD_Tab_ID,AD_Column_ID,IsDisplayed,DisplayLength,SeqNo,IsSameLine,IsHeading,IsFieldOnly,IsEncrypted,AD_Client_ID,AD_Org_ID,IsActive,Created,CreatedBy,Updated,UpdatedBy,IsReadOnly,IsCentrallyMaintained,EntityType,AD_Field_UU,IsDisplayedGrid,SeqNoGrid,ColumnSpan) VALUES (1132372,'Name','Alphanumeric identifier of the entity','The name of an entity (record) is used as an default search option in addition to the search key. The name is up to 60 characters in length.',1120548,1134484,'Y',255,40,'N','N','N','N',0,0,'Y',TO_TIMESTAMP('2025-12-18 16:09:49','YYYY-MM-DD HH24:MI:SS'),100,TO_TIMESTAMP('2025-12-18 16:09:49','YYYY-MM-DD HH24:MI:SS'),100,'N','Y','LBRA','01cdbcb6-9c86-4ad7-9a98-817cbd614519','Y',30,5)
;

-- 18 de dez de 2025 16:09:50 BRT
INSERT INTO AD_Field (AD_Field_ID,Name,Description,Help,AD_Tab_ID,AD_Column_ID,IsDisplayed,DisplayLength,SeqNo,IsSameLine,IsHeading,IsFieldOnly,IsEncrypted,AD_Client_ID,AD_Org_ID,IsActive,Created,CreatedBy,Updated,UpdatedBy,IsReadOnly,IsCentrallyMaintained,EntityType,AD_Field_UU,IsDisplayedGrid,SeqNoGrid,ColumnSpan) VALUES (1132373,'Description','Optional short description of the record','A description is limited to 255 characters.',1120548,1134485,'Y',1024,50,'N','N','N','N',0,0,'Y',TO_TIMESTAMP('2025-12-18 16:09:50','YYYY-MM-DD HH24:MI:SS'),100,TO_TIMESTAMP('2025-12-18 16:09:50','YYYY-MM-DD HH24:MI:SS'),100,'N','Y','LBRA','74cf4e60-2518-48a3-8f71-88b9b5c67889','Y',40,5)
;

-- 18 de dez de 2025 16:09:51 BRT
INSERT INTO AD_Field (AD_Field_ID,Name,AD_Tab_ID,AD_Column_ID,IsDisplayed,DisplayLength,IsSameLine,IsHeading,IsFieldOnly,IsEncrypted,AD_Client_ID,AD_Org_ID,IsActive,Created,CreatedBy,Updated,UpdatedBy,IsReadOnly,IsCentrallyMaintained,EntityType,AD_Field_UU,IsDisplayedGrid,ColumnSpan) VALUES (1132374,'Service Code',1120548,1134474,'N',10,'N','N','N','N',0,0,'Y',TO_TIMESTAMP('2025-12-18 16:09:50','YYYY-MM-DD HH24:MI:SS'),100,TO_TIMESTAMP('2025-12-18 16:09:50','YYYY-MM-DD HH24:MI:SS'),100,'N','Y','LBRA','3fad4ab8-29bb-4038-b99f-cb22b115a951','N',2)
;

-- 18 de dez de 2025 16:09:51 BRT
INSERT INTO AD_Field (AD_Field_ID,Name,AD_Tab_ID,AD_Column_ID,IsDisplayed,DisplayLength,IsSameLine,IsHeading,IsFieldOnly,IsEncrypted,AD_Client_ID,AD_Org_ID,IsActive,Created,CreatedBy,Updated,UpdatedBy,IsReadOnly,IsCentrallyMaintained,EntityType,AD_Field_UU,IsDisplayedGrid,ColumnSpan) VALUES (1132375,'LBR_NFSeServiceCode_UU',1120548,1134475,'N',36,'N','N','N','N',0,0,'Y',TO_TIMESTAMP('2025-12-18 16:09:51','YYYY-MM-DD HH24:MI:SS'),100,TO_TIMESTAMP('2025-12-18 16:09:51','YYYY-MM-DD HH24:MI:SS'),100,'N','Y','LBRA','c8914eb5-f4b7-4064-b881-8d81aff0ce85','N',2)
;

-- 18 de dez de 2025 16:09:51 BRT
INSERT INTO AD_Field (AD_Field_ID,Name,Description,Help,AD_Tab_ID,AD_Column_ID,IsDisplayed,DisplayLength,SeqNo,IsSameLine,IsHeading,IsFieldOnly,IsEncrypted,AD_Client_ID,AD_Org_ID,IsActive,Created,CreatedBy,Updated,UpdatedBy,IsReadOnly,IsCentrallyMaintained,EntityType,AD_Field_UU,IsDisplayedGrid,SeqNoGrid,XPosition,ColumnSpan) VALUES (1132376,'Active','The record is active in the system','There are two methods of making records unavailable in the system: One is to delete the record, the other is to de-activate the record. A de-activated record is not available for selection, but available for reports.
There are two reasons for de-activating and not deleting records:
(1) The system requires the record for audit purposes.
(2) The record is referenced by other records. E.g., you cannot delete a Business Partner, if there are invoices for this partner record existing. You de-activate the Business Partner and prevent that this record is used for future entries.',1120548,1134478,'Y',1,60,'N','N','N','N',0,0,'Y',TO_TIMESTAMP('2025-12-18 16:09:51','YYYY-MM-DD HH24:MI:SS'),100,TO_TIMESTAMP('2025-12-18 16:09:51','YYYY-MM-DD HH24:MI:SS'),100,'N','Y','LBRA','2db5ee5e-f46e-453d-8a1b-22ac162bd99f','Y',50,2,2)
;

-- 18 de dez de 2025 16:10:04 BRT
UPDATE AD_Field SET IsDisplayed='Y', SeqNo=40, AD_Reference_Value_ID=NULL, AD_Val_Rule_ID=NULL, XPosition=5, IsToolbarButton=NULL,Updated=TO_TIMESTAMP('2025-12-18 16:10:04','YYYY-MM-DD HH24:MI:SS'),UpdatedBy=100 WHERE AD_Field_ID=1132376
;

-- 18 de dez de 2025 16:10:04 BRT
UPDATE AD_Field SET SeqNo=50, AD_Reference_Value_ID=NULL, AD_Val_Rule_ID=NULL, IsToolbarButton=NULL,Updated=TO_TIMESTAMP('2025-12-18 16:10:04','YYYY-MM-DD HH24:MI:SS'),UpdatedBy=100 WHERE AD_Field_ID=1132372
;

-- 18 de dez de 2025 16:10:04 BRT
UPDATE AD_Field SET SeqNo=60, AD_Reference_Value_ID=NULL, AD_Val_Rule_ID=NULL, NumLines=5, IsToolbarButton=NULL,Updated=TO_TIMESTAMP('2025-12-18 16:10:04','YYYY-MM-DD HH24:MI:SS'),UpdatedBy=100 WHERE AD_Field_ID=1132373
;

-- 18 de dez de 2025 16:10:04 BRT
UPDATE AD_Field SET SeqNo=0, AD_Reference_Value_ID=NULL, AD_Val_Rule_ID=NULL, IsToolbarButton=NULL,Updated=TO_TIMESTAMP('2025-12-18 16:10:04','YYYY-MM-DD HH24:MI:SS'),UpdatedBy=100 WHERE AD_Field_ID=1132375
;

-- 18 de dez de 2025 16:10:04 BRT
UPDATE AD_Field SET SeqNo=0, AD_Reference_Value_ID=NULL, AD_Val_Rule_ID=NULL, IsToolbarButton=NULL,Updated=TO_TIMESTAMP('2025-12-18 16:10:04','YYYY-MM-DD HH24:MI:SS'),UpdatedBy=100 WHERE AD_Field_ID=1132374
;

-- 18 de dez de 2025 16:10:20 BRT
INSERT INTO AD_Window (AD_Window_ID,Name,AD_Client_ID,AD_Org_ID,IsActive,Created,CreatedBy,Updated,UpdatedBy,WindowType,Processing,EntityType,IsSOTrx,IsDefault,WinHeight,WinWidth,IsBetaFunctionality,AD_Window_UU) VALUES (1120193,'NFS-e Operation',0,0,'Y',TO_TIMESTAMP('2025-12-18 16:10:20','YYYY-MM-DD HH24:MI:SS'),100,TO_TIMESTAMP('2025-12-18 16:10:20','YYYY-MM-DD HH24:MI:SS'),100,'M','N','LBRA','Y','N',0,0,'N','a5de5a16-e636-4d9d-a129-150a5efd5821')
;

-- 18 de dez de 2025 16:10:39 BRT
INSERT INTO AD_Tab (AD_Tab_ID,Name,AD_Window_ID,SeqNo,IsSingleRow,AD_Table_ID,AD_Client_ID,AD_Org_ID,IsActive,Created,CreatedBy,Updated,UpdatedBy,HasTree,IsInfoTab,IsTranslationTab,IsReadOnly,Processing,ImportFields,TabLevel,IsSortTab,EntityType,IsInsertRecord,IsAdvancedTab,AD_Tab_UU,TreeDisplayedOn) VALUES (1120549,'Operation',1120193,10,'Y',1120796,0,0,'Y',TO_TIMESTAMP('2025-12-18 16:10:39','YYYY-MM-DD HH24:MI:SS'),100,TO_TIMESTAMP('2025-12-18 16:10:39','YYYY-MM-DD HH24:MI:SS'),100,'N','N','N','N','N','N',0,'N','LBRA','Y','N','2ad2ff7a-b807-4253-aa28-12dd3515e80e','B')
;

-- 18 de dez de 2025 16:10:47 BRT
INSERT INTO AD_Field (AD_Field_ID,Name,Description,Help,AD_Tab_ID,AD_Column_ID,IsDisplayed,DisplayLength,SeqNo,IsSameLine,IsHeading,IsFieldOnly,IsEncrypted,AD_Client_ID,AD_Org_ID,IsActive,Created,CreatedBy,Updated,UpdatedBy,IsReadOnly,IsCentrallyMaintained,EntityType,AD_Field_UU,IsDisplayedGrid,SeqNoGrid,ColumnSpan) VALUES (1132377,'Client','Client/Tenant for this installation.','A Client is a company or a legal entity. You cannot share data between Clients. Tenant is a synonym for Client.',1120549,1134488,'Y',10,10,'N','N','N','N',0,0,'Y',TO_TIMESTAMP('2025-12-18 16:10:47','YYYY-MM-DD HH24:MI:SS'),100,TO_TIMESTAMP('2025-12-18 16:10:47','YYYY-MM-DD HH24:MI:SS'),100,'N','Y','LBRA','30cf5fc4-3552-4155-8354-b12256af0361','Y',10,2)
;

-- 18 de dez de 2025 16:10:48 BRT
INSERT INTO AD_Field (AD_Field_ID,Name,Description,Help,AD_Tab_ID,AD_Column_ID,IsDisplayed,DisplayLength,SeqNo,IsSameLine,IsHeading,IsFieldOnly,IsEncrypted,AD_Client_ID,AD_Org_ID,IsActive,Created,CreatedBy,Updated,UpdatedBy,IsReadOnly,IsCentrallyMaintained,EntityType,AD_Field_UU,IsAllowCopy,IsDisplayedGrid,XPosition,ColumnSpan) VALUES (1132378,'Organization','Organizational entity within client','An organization is a unit of your client or legal entity - examples are store, department. You can share data between organizations.',1120549,1134489,'Y',10,20,'N','N','N','N',0,0,'Y',TO_TIMESTAMP('2025-12-18 16:10:47','YYYY-MM-DD HH24:MI:SS'),100,TO_TIMESTAMP('2025-12-18 16:10:47','YYYY-MM-DD HH24:MI:SS'),100,'N','Y','LBRA','6ef104f9-1476-48c1-9f1d-66d907be070e','Y','N',4,2)
;

-- 18 de dez de 2025 16:10:48 BRT
INSERT INTO AD_Field (AD_Field_ID,Name,Description,Help,AD_Tab_ID,AD_Column_ID,IsDisplayed,DisplayLength,SeqNo,IsSameLine,IsHeading,IsFieldOnly,IsEncrypted,AD_Client_ID,AD_Org_ID,IsActive,Created,CreatedBy,Updated,UpdatedBy,IsReadOnly,IsCentrallyMaintained,EntityType,AD_Field_UU,IsDisplayedGrid,SeqNoGrid,ColumnSpan) VALUES (1132379,'Search Key','Search key for the record in the format required - must be unique','A search key allows you a fast method of finding a particular record.
If you leave the search key empty, the system automatically creates a numeric number.  The document sequence used for this fallback number is defined in the "Maintain Sequence" window with the name "DocumentNo_<TableName>", where TableName is the actual name of the table (e.g. C_Order).',1120549,1134495,'Y',12,30,'N','N','N','N',0,0,'Y',TO_TIMESTAMP('2025-12-18 16:10:48','YYYY-MM-DD HH24:MI:SS'),100,TO_TIMESTAMP('2025-12-18 16:10:48','YYYY-MM-DD HH24:MI:SS'),100,'N','Y','LBRA','54b7b413-1703-42fd-906e-a61913278f4f','Y',20,2)
;

-- 18 de dez de 2025 16:10:49 BRT
INSERT INTO AD_Field (AD_Field_ID,Name,Description,Help,AD_Tab_ID,AD_Column_ID,IsDisplayed,DisplayLength,SeqNo,IsSameLine,IsHeading,IsFieldOnly,IsEncrypted,AD_Client_ID,AD_Org_ID,IsActive,Created,CreatedBy,Updated,UpdatedBy,IsReadOnly,IsCentrallyMaintained,EntityType,AD_Field_UU,IsDisplayedGrid,SeqNoGrid,ColumnSpan) VALUES (1132380,'Name','Alphanumeric identifier of the entity','The name of an entity (record) is used as an default search option in addition to the search key. The name is up to 60 characters in length.',1120549,1134496,'Y',255,40,'N','N','N','N',0,0,'Y',TO_TIMESTAMP('2025-12-18 16:10:48','YYYY-MM-DD HH24:MI:SS'),100,TO_TIMESTAMP('2025-12-18 16:10:48','YYYY-MM-DD HH24:MI:SS'),100,'N','Y','LBRA','2ea7692e-3941-44f5-add4-2a8fef21cd1d','Y',30,5)
;

-- 18 de dez de 2025 16:10:49 BRT
INSERT INTO AD_Field (AD_Field_ID,Name,Description,Help,AD_Tab_ID,AD_Column_ID,IsDisplayed,DisplayLength,SeqNo,IsSameLine,IsHeading,IsFieldOnly,IsEncrypted,AD_Client_ID,AD_Org_ID,IsActive,Created,CreatedBy,Updated,UpdatedBy,IsReadOnly,IsCentrallyMaintained,EntityType,AD_Field_UU,IsDisplayedGrid,SeqNoGrid,ColumnSpan) VALUES (1132381,'Description','Optional short description of the record','A description is limited to 255 characters.',1120549,1134497,'Y',1024,50,'N','N','N','N',0,0,'Y',TO_TIMESTAMP('2025-12-18 16:10:49','YYYY-MM-DD HH24:MI:SS'),100,TO_TIMESTAMP('2025-12-18 16:10:49','YYYY-MM-DD HH24:MI:SS'),100,'N','Y','LBRA','4b8006e1-2f2f-4a9c-816e-b31b8191d63a','Y',40,5)
;

-- 18 de dez de 2025 16:10:49 BRT
INSERT INTO AD_Field (AD_Field_ID,Name,AD_Tab_ID,AD_Column_ID,IsDisplayed,DisplayLength,IsSameLine,IsHeading,IsFieldOnly,IsEncrypted,AD_Client_ID,AD_Org_ID,IsActive,Created,CreatedBy,Updated,UpdatedBy,IsReadOnly,IsCentrallyMaintained,EntityType,AD_Field_UU,IsDisplayedGrid,ColumnSpan) VALUES (1132382,'NFS-e Operation',1120549,1134486,'N',10,'N','N','N','N',0,0,'Y',TO_TIMESTAMP('2025-12-18 16:10:49','YYYY-MM-DD HH24:MI:SS'),100,TO_TIMESTAMP('2025-12-18 16:10:49','YYYY-MM-DD HH24:MI:SS'),100,'N','Y','LBRA','d35cb26d-cd57-4842-a2a2-018c31863940','N',2)
;

-- 18 de dez de 2025 16:10:50 BRT
INSERT INTO AD_Field (AD_Field_ID,Name,AD_Tab_ID,AD_Column_ID,IsDisplayed,DisplayLength,IsSameLine,IsHeading,IsFieldOnly,IsEncrypted,AD_Client_ID,AD_Org_ID,IsActive,Created,CreatedBy,Updated,UpdatedBy,IsReadOnly,IsCentrallyMaintained,EntityType,AD_Field_UU,IsDisplayedGrid,ColumnSpan) VALUES (1132383,'LBR_NFSeOperation_UU',1120549,1134487,'N',36,'N','N','N','N',0,0,'Y',TO_TIMESTAMP('2025-12-18 16:10:49','YYYY-MM-DD HH24:MI:SS'),100,TO_TIMESTAMP('2025-12-18 16:10:49','YYYY-MM-DD HH24:MI:SS'),100,'N','Y','LBRA','e7ca28b0-a404-4e67-bbb3-4fd650ba5f90','N',2)
;

-- 18 de dez de 2025 16:10:50 BRT
INSERT INTO AD_Field (AD_Field_ID,Name,Description,Help,AD_Tab_ID,AD_Column_ID,IsDisplayed,DisplayLength,SeqNo,IsSameLine,IsHeading,IsFieldOnly,IsEncrypted,AD_Client_ID,AD_Org_ID,IsActive,Created,CreatedBy,Updated,UpdatedBy,IsReadOnly,IsCentrallyMaintained,EntityType,AD_Field_UU,IsDisplayedGrid,SeqNoGrid,XPosition,ColumnSpan) VALUES (1132384,'Active','The record is active in the system','There are two methods of making records unavailable in the system: One is to delete the record, the other is to de-activate the record. A de-activated record is not available for selection, but available for reports.
There are two reasons for de-activating and not deleting records:
(1) The system requires the record for audit purposes.
(2) The record is referenced by other records. E.g., you cannot delete a Business Partner, if there are invoices for this partner record existing. You de-activate the Business Partner and prevent that this record is used for future entries.',1120549,1134490,'Y',1,60,'N','N','N','N',0,0,'Y',TO_TIMESTAMP('2025-12-18 16:10:50','YYYY-MM-DD HH24:MI:SS'),100,TO_TIMESTAMP('2025-12-18 16:10:50','YYYY-MM-DD HH24:MI:SS'),100,'N','Y','LBRA','67ecc08c-6a9d-4239-8bea-2b25c065cd7b','Y',50,2,2)
;

-- 18 de dez de 2025 16:11:01 BRT
UPDATE AD_Field SET IsDisplayed='Y', SeqNo=40, AD_Reference_Value_ID=NULL, AD_Val_Rule_ID=NULL, XPosition=5, IsToolbarButton=NULL,Updated=TO_TIMESTAMP('2025-12-18 16:11:01','YYYY-MM-DD HH24:MI:SS'),UpdatedBy=100 WHERE AD_Field_ID=1132384
;

-- 18 de dez de 2025 16:11:01 BRT
UPDATE AD_Field SET SeqNo=50, AD_Reference_Value_ID=NULL, AD_Val_Rule_ID=NULL, IsToolbarButton=NULL,Updated=TO_TIMESTAMP('2025-12-18 16:11:01','YYYY-MM-DD HH24:MI:SS'),UpdatedBy=100 WHERE AD_Field_ID=1132380
;

-- 18 de dez de 2025 16:11:01 BRT
UPDATE AD_Field SET SeqNo=60, AD_Reference_Value_ID=NULL, AD_Val_Rule_ID=NULL, NumLines=5, IsToolbarButton=NULL,Updated=TO_TIMESTAMP('2025-12-18 16:11:01','YYYY-MM-DD HH24:MI:SS'),UpdatedBy=100 WHERE AD_Field_ID=1132381
;

-- 18 de dez de 2025 16:11:01 BRT
UPDATE AD_Field SET SeqNo=0, AD_Reference_Value_ID=NULL, AD_Val_Rule_ID=NULL, IsToolbarButton=NULL,Updated=TO_TIMESTAMP('2025-12-18 16:11:01','YYYY-MM-DD HH24:MI:SS'),UpdatedBy=100 WHERE AD_Field_ID=1132383
;

-- 18 de dez de 2025 16:11:01 BRT
UPDATE AD_Field SET SeqNo=0, AD_Reference_Value_ID=NULL, AD_Val_Rule_ID=NULL, IsToolbarButton=NULL,Updated=TO_TIMESTAMP('2025-12-18 16:11:01','YYYY-MM-DD HH24:MI:SS'),UpdatedBy=100 WHERE AD_Field_ID=1132382
;

-- 18 de dez de 2025 16:11:31 BRT
INSERT INTO AD_Menu (AD_Menu_ID,Name,"action",AD_Window_ID,AD_Client_ID,AD_Org_ID,IsActive,Created,CreatedBy,Updated,UpdatedBy,IsSummary,IsSOTrx,IsReadOnly,EntityType,IsCentrallyMaintained,AD_Menu_UU) VALUES (1120449,'NFS-e Operation','W',1120193,0,0,'Y',TO_TIMESTAMP('2025-12-18 16:11:31','YYYY-MM-DD HH24:MI:SS'),100,TO_TIMESTAMP('2025-12-18 16:11:31','YYYY-MM-DD HH24:MI:SS'),100,'N','Y','N','LBRA','Y','bc8c1ee8-c0de-4e03-bb86-8a8bc78470b6')
;

-- 18 de dez de 2025 16:11:31 BRT
INSERT INTO AD_TreeNodeMM (AD_Client_ID,AD_Org_ID, IsActive,Created,CreatedBy,Updated,UpdatedBy, AD_Tree_ID, Node_ID, Parent_ID, SeqNo, AD_TreeNodeMM_UU) SELECT t.AD_Client_ID, 0, 'Y', statement_timestamp(), 100, statement_timestamp(), 100,t.AD_Tree_ID, 1120449, 0, 999, Generate_UUID() FROM AD_Tree t WHERE t.AD_Client_ID=0 AND t.IsActive='Y' AND t.IsAllNodes='Y' AND t.TreeType='MM' AND NOT EXISTS (SELECT * FROM AD_TreeNodeMM e WHERE e.AD_Tree_ID=t.AD_Tree_ID AND Node_ID=1120449)
;

-- 18 de dez de 2025 16:11:51 BRT
INSERT INTO AD_Menu (AD_Menu_ID,Name,"action",AD_Window_ID,AD_Client_ID,AD_Org_ID,IsActive,Created,CreatedBy,Updated,UpdatedBy,IsSummary,IsSOTrx,IsReadOnly,EntityType,IsCentrallyMaintained,AD_Menu_UU) VALUES (1120450,'Service Code','W',1120192,0,0,'Y',TO_TIMESTAMP('2025-12-18 16:11:50','YYYY-MM-DD HH24:MI:SS'),100,TO_TIMESTAMP('2025-12-18 16:11:50','YYYY-MM-DD HH24:MI:SS'),100,'N','Y','N','LBRA','Y','de91b20f-c606-4c8b-97fe-114efd774a8c')
;

-- 18 de dez de 2025 16:11:51 BRT
INSERT INTO AD_TreeNodeMM (AD_Client_ID,AD_Org_ID, IsActive,Created,CreatedBy,Updated,UpdatedBy, AD_Tree_ID, Node_ID, Parent_ID, SeqNo, AD_TreeNodeMM_UU) SELECT t.AD_Client_ID, 0, 'Y', statement_timestamp(), 100, statement_timestamp(), 100,t.AD_Tree_ID, 1120450, 0, 999, Generate_UUID() FROM AD_Tree t WHERE t.AD_Client_ID=0 AND t.IsActive='Y' AND t.IsAllNodes='Y' AND t.TreeType='MM' AND NOT EXISTS (SELECT * FROM AD_TreeNodeMM e WHERE e.AD_Tree_ID=t.AD_Tree_ID AND Node_ID=1120450)
;

-- 18 de dez de 2025 16:13:30 BRT
INSERT INTO AD_Menu (AD_Menu_ID,Name,AD_Client_ID,AD_Org_ID,IsActive,Created,CreatedBy,Updated,UpdatedBy,IsSummary,IsSOTrx,IsReadOnly,EntityType,IsCentrallyMaintained,AD_Menu_UU) VALUES (1120451,'Services',0,0,'Y',TO_TIMESTAMP('2025-12-18 16:13:29','YYYY-MM-DD HH24:MI:SS'),100,TO_TIMESTAMP('2025-12-18 16:13:29','YYYY-MM-DD HH24:MI:SS'),100,'Y','Y','N','LBRA','N','feefea45-37e1-4eb3-93cb-0e9fce3f9f57')
;

-- 18 de dez de 2025 16:13:30 BRT
INSERT INTO AD_TreeNodeMM (AD_Client_ID,AD_Org_ID, IsActive,Created,CreatedBy,Updated,UpdatedBy, AD_Tree_ID, Node_ID, Parent_ID, SeqNo, AD_TreeNodeMM_UU) SELECT t.AD_Client_ID, 0, 'Y', statement_timestamp(), 100, statement_timestamp(), 100,t.AD_Tree_ID, 1120451, 0, 999, Generate_UUID() FROM AD_Tree t WHERE t.AD_Client_ID=0 AND t.IsActive='Y' AND t.IsAllNodes='Y' AND t.TreeType='MM' AND NOT EXISTS (SELECT * FROM AD_TreeNodeMM e WHERE e.AD_Tree_ID=t.AD_Tree_ID AND Node_ID=1120451)
;

-- 18 de dez de 2025 16:13:36 BRT
UPDATE AD_TreeNodeMM SET Parent_ID=0, SeqNo=0, Updated=statement_timestamp() WHERE AD_Tree_ID=10 AND Node_ID=218
;

-- 18 de dez de 2025 16:13:36 BRT
UPDATE AD_TreeNodeMM SET Parent_ID=0, SeqNo=1, Updated=statement_timestamp() WHERE AD_Tree_ID=10 AND Node_ID=153
;

-- 18 de dez de 2025 16:13:36 BRT
UPDATE AD_TreeNodeMM SET Parent_ID=0, SeqNo=2, Updated=statement_timestamp() WHERE AD_Tree_ID=10 AND Node_ID=263
;

-- 18 de dez de 2025 16:13:36 BRT
UPDATE AD_TreeNodeMM SET Parent_ID=0, SeqNo=3, Updated=statement_timestamp() WHERE AD_Tree_ID=10 AND Node_ID=166
;

-- 18 de dez de 2025 16:13:36 BRT
UPDATE AD_TreeNodeMM SET Parent_ID=0, SeqNo=4, Updated=statement_timestamp() WHERE AD_Tree_ID=10 AND Node_ID=203
;

-- 18 de dez de 2025 16:13:36 BRT
UPDATE AD_TreeNodeMM SET Parent_ID=0, SeqNo=5, Updated=statement_timestamp() WHERE AD_Tree_ID=10 AND Node_ID=53242
;

-- 18 de dez de 2025 16:13:36 BRT
UPDATE AD_TreeNodeMM SET Parent_ID=0, SeqNo=6, Updated=statement_timestamp() WHERE AD_Tree_ID=10 AND Node_ID=1120359
;

-- 18 de dez de 2025 16:13:37 BRT
UPDATE AD_TreeNodeMM SET Parent_ID=0, SeqNo=7, Updated=statement_timestamp() WHERE AD_Tree_ID=10 AND Node_ID=236
;

-- 18 de dez de 2025 16:13:37 BRT
UPDATE AD_TreeNodeMM SET Parent_ID=0, SeqNo=8, Updated=statement_timestamp() WHERE AD_Tree_ID=10 AND Node_ID=183
;

-- 18 de dez de 2025 16:13:37 BRT
UPDATE AD_TreeNodeMM SET Parent_ID=0, SeqNo=9, Updated=statement_timestamp() WHERE AD_Tree_ID=10 AND Node_ID=160
;

-- 18 de dez de 2025 16:13:37 BRT
UPDATE AD_TreeNodeMM SET Parent_ID=0, SeqNo=10, Updated=statement_timestamp() WHERE AD_Tree_ID=10 AND Node_ID=278
;

-- 18 de dez de 2025 16:13:37 BRT
UPDATE AD_TreeNodeMM SET Parent_ID=0, SeqNo=11, Updated=statement_timestamp() WHERE AD_Tree_ID=10 AND Node_ID=345
;

-- 18 de dez de 2025 16:13:37 BRT
UPDATE AD_TreeNodeMM SET Parent_ID=0, SeqNo=12, Updated=statement_timestamp() WHERE AD_Tree_ID=10 AND Node_ID=53296
;

-- 18 de dez de 2025 16:13:37 BRT
UPDATE AD_TreeNodeMM SET Parent_ID=0, SeqNo=13, Updated=statement_timestamp() WHERE AD_Tree_ID=10 AND Node_ID=53014
;

-- 18 de dez de 2025 16:13:37 BRT
UPDATE AD_TreeNodeMM SET Parent_ID=0, SeqNo=14, Updated=statement_timestamp() WHERE AD_Tree_ID=10 AND Node_ID=53108
;

-- 18 de dez de 2025 16:13:37 BRT
UPDATE AD_TreeNodeMM SET Parent_ID=0, SeqNo=15, Updated=statement_timestamp() WHERE AD_Tree_ID=10 AND Node_ID=1000000
;

-- 18 de dez de 2025 16:13:37 BRT
UPDATE AD_TreeNodeMM SET Parent_ID=0, SeqNo=16, Updated=statement_timestamp() WHERE AD_Tree_ID=10 AND Node_ID=1120451
;

-- 18 de dez de 2025 16:13:37 BRT
UPDATE AD_TreeNodeMM SET Parent_ID=0, SeqNo=17, Updated=statement_timestamp() WHERE AD_Tree_ID=10 AND Node_ID=1120449
;

-- 18 de dez de 2025 16:13:37 BRT
UPDATE AD_TreeNodeMM SET Parent_ID=1120451, SeqNo=0, Updated=statement_timestamp() WHERE AD_Tree_ID=10 AND Node_ID=1120450
;

-- 18 de dez de 2025 16:13:40 BRT
UPDATE AD_TreeNodeMM SET Parent_ID=0, SeqNo=0, Updated=statement_timestamp() WHERE AD_Tree_ID=10 AND Node_ID=218
;

-- 18 de dez de 2025 16:13:40 BRT
UPDATE AD_TreeNodeMM SET Parent_ID=0, SeqNo=1, Updated=statement_timestamp() WHERE AD_Tree_ID=10 AND Node_ID=153
;

-- 18 de dez de 2025 16:13:40 BRT
UPDATE AD_TreeNodeMM SET Parent_ID=0, SeqNo=2, Updated=statement_timestamp() WHERE AD_Tree_ID=10 AND Node_ID=263
;

-- 18 de dez de 2025 16:13:40 BRT
UPDATE AD_TreeNodeMM SET Parent_ID=0, SeqNo=3, Updated=statement_timestamp() WHERE AD_Tree_ID=10 AND Node_ID=166
;

-- 18 de dez de 2025 16:13:40 BRT
UPDATE AD_TreeNodeMM SET Parent_ID=0, SeqNo=4, Updated=statement_timestamp() WHERE AD_Tree_ID=10 AND Node_ID=203
;

-- 18 de dez de 2025 16:13:40 BRT
UPDATE AD_TreeNodeMM SET Parent_ID=0, SeqNo=5, Updated=statement_timestamp() WHERE AD_Tree_ID=10 AND Node_ID=53242
;

-- 18 de dez de 2025 16:13:40 BRT
UPDATE AD_TreeNodeMM SET Parent_ID=0, SeqNo=6, Updated=statement_timestamp() WHERE AD_Tree_ID=10 AND Node_ID=1120359
;

-- 18 de dez de 2025 16:13:40 BRT
UPDATE AD_TreeNodeMM SET Parent_ID=0, SeqNo=7, Updated=statement_timestamp() WHERE AD_Tree_ID=10 AND Node_ID=236
;

-- 18 de dez de 2025 16:13:40 BRT
UPDATE AD_TreeNodeMM SET Parent_ID=0, SeqNo=8, Updated=statement_timestamp() WHERE AD_Tree_ID=10 AND Node_ID=183
;

-- 18 de dez de 2025 16:13:40 BRT
UPDATE AD_TreeNodeMM SET Parent_ID=0, SeqNo=9, Updated=statement_timestamp() WHERE AD_Tree_ID=10 AND Node_ID=160
;

-- 18 de dez de 2025 16:13:40 BRT
UPDATE AD_TreeNodeMM SET Parent_ID=0, SeqNo=10, Updated=statement_timestamp() WHERE AD_Tree_ID=10 AND Node_ID=278
;

-- 18 de dez de 2025 16:13:40 BRT
UPDATE AD_TreeNodeMM SET Parent_ID=0, SeqNo=11, Updated=statement_timestamp() WHERE AD_Tree_ID=10 AND Node_ID=345
;

-- 18 de dez de 2025 16:13:40 BRT
UPDATE AD_TreeNodeMM SET Parent_ID=0, SeqNo=12, Updated=statement_timestamp() WHERE AD_Tree_ID=10 AND Node_ID=53296
;

-- 18 de dez de 2025 16:13:40 BRT
UPDATE AD_TreeNodeMM SET Parent_ID=0, SeqNo=13, Updated=statement_timestamp() WHERE AD_Tree_ID=10 AND Node_ID=53014
;

-- 18 de dez de 2025 16:13:40 BRT
UPDATE AD_TreeNodeMM SET Parent_ID=0, SeqNo=14, Updated=statement_timestamp() WHERE AD_Tree_ID=10 AND Node_ID=53108
;

-- 18 de dez de 2025 16:13:40 BRT
UPDATE AD_TreeNodeMM SET Parent_ID=0, SeqNo=15, Updated=statement_timestamp() WHERE AD_Tree_ID=10 AND Node_ID=1000000
;

-- 18 de dez de 2025 16:13:40 BRT
UPDATE AD_TreeNodeMM SET Parent_ID=0, SeqNo=16, Updated=statement_timestamp() WHERE AD_Tree_ID=10 AND Node_ID=1120451
;

-- 18 de dez de 2025 16:13:40 BRT
UPDATE AD_TreeNodeMM SET Parent_ID=1120451, SeqNo=0, Updated=statement_timestamp() WHERE AD_Tree_ID=10 AND Node_ID=1120449
;

-- 18 de dez de 2025 16:13:40 BRT
UPDATE AD_TreeNodeMM SET Parent_ID=1120451, SeqNo=1, Updated=statement_timestamp() WHERE AD_Tree_ID=10 AND Node_ID=1120450
;

-- 18 de dez de 2025 16:13:53 BRT
UPDATE AD_TreeNodeMM SET Parent_ID=0, SeqNo=0, Updated=statement_timestamp() WHERE AD_Tree_ID=10 AND Node_ID=218
;

-- 18 de dez de 2025 16:13:53 BRT
UPDATE AD_TreeNodeMM SET Parent_ID=0, SeqNo=1, Updated=statement_timestamp() WHERE AD_Tree_ID=10 AND Node_ID=153
;

-- 18 de dez de 2025 16:13:53 BRT
UPDATE AD_TreeNodeMM SET Parent_ID=0, SeqNo=2, Updated=statement_timestamp() WHERE AD_Tree_ID=10 AND Node_ID=263
;

-- 18 de dez de 2025 16:13:53 BRT
UPDATE AD_TreeNodeMM SET Parent_ID=0, SeqNo=3, Updated=statement_timestamp() WHERE AD_Tree_ID=10 AND Node_ID=166
;

-- 18 de dez de 2025 16:13:53 BRT
UPDATE AD_TreeNodeMM SET Parent_ID=0, SeqNo=4, Updated=statement_timestamp() WHERE AD_Tree_ID=10 AND Node_ID=203
;

-- 18 de dez de 2025 16:13:53 BRT
UPDATE AD_TreeNodeMM SET Parent_ID=0, SeqNo=5, Updated=statement_timestamp() WHERE AD_Tree_ID=10 AND Node_ID=53242
;

-- 18 de dez de 2025 16:13:53 BRT
UPDATE AD_TreeNodeMM SET Parent_ID=0, SeqNo=6, Updated=statement_timestamp() WHERE AD_Tree_ID=10 AND Node_ID=1120359
;

-- 18 de dez de 2025 16:13:53 BRT
UPDATE AD_TreeNodeMM SET Parent_ID=0, SeqNo=7, Updated=statement_timestamp() WHERE AD_Tree_ID=10 AND Node_ID=236
;

-- 18 de dez de 2025 16:13:53 BRT
UPDATE AD_TreeNodeMM SET Parent_ID=0, SeqNo=8, Updated=statement_timestamp() WHERE AD_Tree_ID=10 AND Node_ID=183
;

-- 18 de dez de 2025 16:13:53 BRT
UPDATE AD_TreeNodeMM SET Parent_ID=0, SeqNo=9, Updated=statement_timestamp() WHERE AD_Tree_ID=10 AND Node_ID=160
;

-- 18 de dez de 2025 16:13:53 BRT
UPDATE AD_TreeNodeMM SET Parent_ID=0, SeqNo=10, Updated=statement_timestamp() WHERE AD_Tree_ID=10 AND Node_ID=278
;

-- 18 de dez de 2025 16:13:53 BRT
UPDATE AD_TreeNodeMM SET Parent_ID=0, SeqNo=11, Updated=statement_timestamp() WHERE AD_Tree_ID=10 AND Node_ID=345
;

-- 18 de dez de 2025 16:13:53 BRT
UPDATE AD_TreeNodeMM SET Parent_ID=0, SeqNo=12, Updated=statement_timestamp() WHERE AD_Tree_ID=10 AND Node_ID=53296
;

-- 18 de dez de 2025 16:13:53 BRT
UPDATE AD_TreeNodeMM SET Parent_ID=0, SeqNo=13, Updated=statement_timestamp() WHERE AD_Tree_ID=10 AND Node_ID=53014
;

-- 18 de dez de 2025 16:13:53 BRT
UPDATE AD_TreeNodeMM SET Parent_ID=0, SeqNo=14, Updated=statement_timestamp() WHERE AD_Tree_ID=10 AND Node_ID=53108
;

-- 18 de dez de 2025 16:13:53 BRT
UPDATE AD_TreeNodeMM SET Parent_ID=0, SeqNo=15, Updated=statement_timestamp() WHERE AD_Tree_ID=10 AND Node_ID=1000000
;

-- 18 de dez de 2025 16:13:53 BRT
UPDATE AD_TreeNodeMM SET Parent_ID=1000008, SeqNo=0, Updated=statement_timestamp() WHERE AD_Tree_ID=10 AND Node_ID=1000014
;

-- 18 de dez de 2025 16:13:53 BRT
UPDATE AD_TreeNodeMM SET Parent_ID=1000008, SeqNo=1, Updated=statement_timestamp() WHERE AD_Tree_ID=10 AND Node_ID=1120368
;

-- 18 de dez de 2025 16:13:53 BRT
UPDATE AD_TreeNodeMM SET Parent_ID=1000008, SeqNo=2, Updated=statement_timestamp() WHERE AD_Tree_ID=10 AND Node_ID=1120430
;

-- 18 de dez de 2025 16:13:53 BRT
UPDATE AD_TreeNodeMM SET Parent_ID=1000008, SeqNo=3, Updated=statement_timestamp() WHERE AD_Tree_ID=10 AND Node_ID=1120423
;

-- 18 de dez de 2025 16:13:53 BRT
UPDATE AD_TreeNodeMM SET Parent_ID=1000008, SeqNo=4, Updated=statement_timestamp() WHERE AD_Tree_ID=10 AND Node_ID=1120196
;

-- 18 de dez de 2025 16:13:53 BRT
UPDATE AD_TreeNodeMM SET Parent_ID=1000008, SeqNo=5, Updated=statement_timestamp() WHERE AD_Tree_ID=10 AND Node_ID=1000015
;

-- 18 de dez de 2025 16:13:53 BRT
UPDATE AD_TreeNodeMM SET Parent_ID=1000008, SeqNo=6, Updated=statement_timestamp() WHERE AD_Tree_ID=10 AND Node_ID=1120202
;

-- 18 de dez de 2025 16:13:53 BRT
UPDATE AD_TreeNodeMM SET Parent_ID=1000008, SeqNo=7, Updated=statement_timestamp() WHERE AD_Tree_ID=10 AND Node_ID=1000023
;

-- 18 de dez de 2025 16:13:53 BRT
UPDATE AD_TreeNodeMM SET Parent_ID=1000008, SeqNo=8, Updated=statement_timestamp() WHERE AD_Tree_ID=10 AND Node_ID=1120451
;

-- 18 de dez de 2025 16:13:53 BRT
UPDATE AD_TreeNodeMM SET Parent_ID=1000008, SeqNo=9, Updated=statement_timestamp() WHERE AD_Tree_ID=10 AND Node_ID=1120179
;

-- 18 de dez de 2025 16:13:53 BRT
UPDATE AD_TreeNodeMM SET Parent_ID=1000008, SeqNo=10, Updated=statement_timestamp() WHERE AD_Tree_ID=10 AND Node_ID=1120016
;

-- 18 de dez de 2025 16:13:53 BRT
UPDATE AD_TreeNodeMM SET Parent_ID=1000008, SeqNo=11, Updated=statement_timestamp() WHERE AD_Tree_ID=10 AND Node_ID=1120019
;

-- 18 de dez de 2025 16:13:53 BRT
UPDATE AD_TreeNodeMM SET Parent_ID=1000008, SeqNo=12, Updated=statement_timestamp() WHERE AD_Tree_ID=10 AND Node_ID=1120014
;

-- 18 de dez de 2025 16:13:53 BRT
UPDATE AD_TreeNodeMM SET Parent_ID=1000008, SeqNo=13, Updated=statement_timestamp() WHERE AD_Tree_ID=10 AND Node_ID=1120245
;

-- 18 de dez de 2025 16:13:53 BRT
UPDATE AD_TreeNodeMM SET Parent_ID=1000008, SeqNo=14, Updated=statement_timestamp() WHERE AD_Tree_ID=10 AND Node_ID=1120412
;

-- 18 de dez de 2025 16:13:53 BRT
UPDATE AD_TreeNodeMM SET Parent_ID=1000008, SeqNo=15, Updated=statement_timestamp() WHERE AD_Tree_ID=10 AND Node_ID=1120429
;

-- 18 de dez de 2025 16:32:00 BRT
INSERT INTO AD_Reference (AD_Reference_ID,Name,ValidationType,AD_Client_ID,AD_Org_ID,IsActive,Created,CreatedBy,Updated,UpdatedBy,EntityType,IsOrderByValue,AD_Reference_UU) VALUES (1120424,'LBR_ServiceLocType','L',0,0,'Y',TO_TIMESTAMP('2025-12-18 16:32:00','YYYY-MM-DD HH24:MI:SS'),100,TO_TIMESTAMP('2025-12-18 16:32:00','YYYY-MM-DD HH24:MI:SS'),100,'LBRA','N','218aec94-b204-4474-84ce-17188db9ca74')
;

-- 18 de dez de 2025 16:32:35 BRT
INSERT INTO AD_Ref_List (AD_Ref_List_ID,Name,AD_Reference_ID,Value,AD_Client_ID,AD_Org_ID,IsActive,Created,CreatedBy,Updated,UpdatedBy,EntityType,AD_Ref_List_UU) VALUES (1123151,'Customer Location',1120424,'C',0,0,'Y',TO_TIMESTAMP('2025-12-18 16:32:34','YYYY-MM-DD HH24:MI:SS'),100,TO_TIMESTAMP('2025-12-18 16:32:34','YYYY-MM-DD HH24:MI:SS'),100,'LBRA','2b3e9811-6572-407a-a6ec-de7b6fab6fcc')
;

-- 18 de dez de 2025 16:33:09 BRT
INSERT INTO AD_Ref_List (AD_Ref_List_ID,Name,AD_Reference_ID,Value,AD_Client_ID,AD_Org_ID,IsActive,Created,CreatedBy,Updated,UpdatedBy,EntityType,AD_Ref_List_UU) VALUES (1123152,'Company Location',1120424,'E',0,0,'Y',TO_TIMESTAMP('2025-12-18 16:33:08','YYYY-MM-DD HH24:MI:SS'),100,TO_TIMESTAMP('2025-12-18 16:33:08','YYYY-MM-DD HH24:MI:SS'),100,'LBRA','2a9daa05-0823-4baf-9d9e-496c1b7f45e1')
;

-- 18 de dez de 2025 16:33:34 BRT
INSERT INTO AD_Ref_List (AD_Ref_List_ID,Name,AD_Reference_ID,Value,AD_Client_ID,AD_Org_ID,IsActive,Created,CreatedBy,Updated,UpdatedBy,EntityType,AD_Ref_List_UU) VALUES (1123153,'Fixed',1120424,'F',0,0,'Y',TO_TIMESTAMP('2025-12-18 16:33:33','YYYY-MM-DD HH24:MI:SS'),100,TO_TIMESTAMP('2025-12-18 16:33:33','YYYY-MM-DD HH24:MI:SS'),100,'LBRA','7f8a7f0c-7d16-40ff-beaa-0e3e868bb750')
;

-- 18 de dez de 2025 16:34:29 BRT
INSERT INTO AD_Element (AD_Element_ID,AD_Client_ID,AD_Org_ID,IsActive,Created,CreatedBy,Updated,UpdatedBy,ColumnName,Name,Description,Help,PrintName,EntityType,AD_Element_UU) VALUES (1123540,0,0,'Y',TO_TIMESTAMP('2025-12-18 16:34:15','YYYY-MM-DD HH24:MI:SS'),100,TO_TIMESTAMP('2025-12-18 16:34:15','YYYY-MM-DD HH24:MI:SS'),100,'LBR_ServiceLocType','Service Location',NULL,NULL,'Service Location','LBRA','ad5139f1-e371-4539-a9c9-27095eebb6ce')
;

-- 18 de dez de 2025 16:34:44 BRT
INSERT INTO AD_Column (AD_Column_ID,Version,Name,AD_Table_ID,ColumnName,FieldLength,IsKey,IsParent,IsMandatory,IsTranslated,IsIdentifier,SeqNo,IsEncrypted,AD_Reference_ID,AD_Reference_Value_ID,AD_Client_ID,AD_Org_ID,IsActive,Created,CreatedBy,Updated,UpdatedBy,AD_Element_ID,IsUpdateable,IsSelectionColumn,EntityType,IsSyncDatabase,IsAlwaysUpdateable,IsAutocomplete,IsAllowLogging,AD_Column_UU,IsAllowCopy,SeqNoSelection,IsToolbarButton,IsSecure,IsHtml) VALUES (1134498,0,'Service Location',208,'LBR_ServiceLocType',1,'N','N','N','N','N',0,'N',17,1120424,0,0,'Y',TO_TIMESTAMP('2025-12-18 16:34:44','YYYY-MM-DD HH24:MI:SS'),100,TO_TIMESTAMP('2025-12-18 16:34:44','YYYY-MM-DD HH24:MI:SS'),100,1123540,'Y','N','LBRA','N','N','N','Y','b22e434b-6d45-432d-ab33-9055d1ac87a4','Y',0,'N','N','N')
;

-- 18 de dez de 2025 16:34:47 BRT
ALTER TABLE M_Product ADD COLUMN LBR_ServiceLocType CHAR(1) DEFAULT NULL 
;

-- 18 de dez de 2025 16:36:30 BRT
INSERT INTO AD_Column (AD_Column_ID,Version,Name,Description,Help,AD_Table_ID,ColumnName,FieldLength,IsKey,IsParent,IsMandatory,IsTranslated,IsIdentifier,SeqNo,IsEncrypted,AD_Reference_ID,AD_Client_ID,AD_Org_ID,IsActive,Created,CreatedBy,Updated,UpdatedBy,AD_Element_ID,IsUpdateable,IsSelectionColumn,EntityType,IsSyncDatabase,IsAlwaysUpdateable,IsAutocomplete,IsAllowLogging,AD_Column_UU,IsAllowCopy,SeqNoSelection,IsToolbarButton,IsSecure,IsHtml) VALUES (1134499,0,'Country','Country ','The Country defines a Country.  Each Country must be defined before it can be used in any document.',208,'C_Country_ID',10,'N','N','N','N','N',0,'N',19,0,0,'Y',TO_TIMESTAMP('2025-12-18 16:36:30','YYYY-MM-DD HH24:MI:SS'),100,TO_TIMESTAMP('2025-12-18 16:36:30','YYYY-MM-DD HH24:MI:SS'),100,192,'Y','N','LBRA','N','N','N','Y','8c6fd632-92c3-4579-a2ac-13a4befd7095','Y',0,'N','N','N')
;

-- 18 de dez de 2025 16:36:34 BRT
UPDATE AD_Column SET FKConstraintName='CCountry_MProduct', FKConstraintType='N',Updated=TO_TIMESTAMP('2025-12-18 16:36:34','YYYY-MM-DD HH24:MI:SS'),UpdatedBy=100 WHERE AD_Column_ID=1134499
;

-- 18 de dez de 2025 16:36:34 BRT
ALTER TABLE M_Product ADD COLUMN C_Country_ID NUMERIC(10) DEFAULT NULL 
;

-- 18 de dez de 2025 16:36:34 BRT
ALTER TABLE M_Product ADD CONSTRAINT CCountry_MProduct FOREIGN KEY (C_Country_ID) REFERENCES c_country(c_country_id) DEFERRABLE INITIALLY DEFERRED
;

-- 18 de dez de 2025 16:37:17 BRT
UPDATE AD_Column SET Name='Address', Description='Location or Address', Help='The Location / Address field defines the location of an entity.', ColumnName='C_Location_ID', FieldLength=22, AD_Reference_ID=21, AD_Element_ID=202, FKConstraintName=NULL,Updated=TO_TIMESTAMP('2025-12-18 16:37:17','YYYY-MM-DD HH24:MI:SS'),UpdatedBy=100 WHERE AD_Column_ID=1134499
;

-- 18 de dez de 2025 16:37:26 BRT
UPDATE AD_Column SET FKConstraintName='CLocation_MProduct', FKConstraintType='N',Updated=TO_TIMESTAMP('2025-12-18 16:37:26','YYYY-MM-DD HH24:MI:SS'),UpdatedBy=100 WHERE AD_Column_ID=1134499
;

-- 18 de dez de 2025 16:37:26 BRT
ALTER TABLE M_Product ADD COLUMN C_Location_ID NUMERIC(10) DEFAULT NULL 
;

-- 18 de dez de 2025 16:37:26 BRT
ALTER TABLE M_Product ADD CONSTRAINT CLocation_MProduct FOREIGN KEY (C_Location_ID) REFERENCES c_location(c_location_id) DEFERRABLE INITIALLY DEFERRED
;

-- 18 de dez de 2025 16:37:53 BRT
INSERT INTO AD_Field (AD_Field_ID,Name,AD_Tab_ID,AD_Column_ID,IsDisplayed,DisplayLength,SeqNo,IsSameLine,IsHeading,IsFieldOnly,IsEncrypted,AD_Client_ID,AD_Org_ID,IsActive,Created,CreatedBy,Updated,UpdatedBy,IsReadOnly,IsCentrallyMaintained,EntityType,AD_Field_UU,IsDisplayedGrid,SeqNoGrid,ColumnSpan) VALUES (1132385,'Service Location',180,1134498,'Y',1,740,'N','N','N','N',0,0,'Y',TO_TIMESTAMP('2025-12-18 16:37:53','YYYY-MM-DD HH24:MI:SS'),100,TO_TIMESTAMP('2025-12-18 16:37:53','YYYY-MM-DD HH24:MI:SS'),100,'N','Y','LBRA','c375843d-fdb1-4234-b4a5-4d7505c32509','Y',710,2)
;

-- 18 de dez de 2025 16:37:54 BRT
INSERT INTO AD_Field (AD_Field_ID,Name,Description,Help,AD_Tab_ID,AD_Column_ID,IsDisplayed,DisplayLength,SeqNo,IsSameLine,IsHeading,IsFieldOnly,IsEncrypted,AD_Client_ID,AD_Org_ID,IsActive,Created,CreatedBy,Updated,UpdatedBy,IsReadOnly,IsCentrallyMaintained,EntityType,AD_Field_UU,IsDisplayedGrid,SeqNoGrid,ColumnSpan) VALUES (1132386,'Address','Location or Address','The Location / Address field defines the location of an entity.',180,1134499,'Y',22,750,'N','N','N','N',0,0,'Y',TO_TIMESTAMP('2025-12-18 16:37:53','YYYY-MM-DD HH24:MI:SS'),100,TO_TIMESTAMP('2025-12-18 16:37:53','YYYY-MM-DD HH24:MI:SS'),100,'N','Y','LBRA','e7d13aca-16a0-4f47-91f5-6b05ac007799','Y',720,2)
;

-- 18 de dez de 2025 16:39:23 BRT
INSERT INTO AD_Column (AD_Column_ID,Version,Name,AD_Table_ID,ColumnName,FieldLength,IsKey,IsParent,IsMandatory,IsTranslated,IsIdentifier,SeqNo,IsEncrypted,AD_Reference_ID,AD_Client_ID,AD_Org_ID,IsActive,Created,CreatedBy,Updated,UpdatedBy,AD_Element_ID,IsUpdateable,IsSelectionColumn,EntityType,IsSyncDatabase,IsAlwaysUpdateable,IsAutocomplete,IsAllowLogging,AD_Column_UU,IsAllowCopy,SeqNoSelection,IsToolbarButton,IsSecure,FKConstraintType,IsHtml) VALUES (1134500,0,'Service Code',208,'LBR_NFSeServiceCode_ID',10,'N','N','N','N','N',0,'N',19,0,0,'Y',TO_TIMESTAMP('2025-12-18 16:39:23','YYYY-MM-DD HH24:MI:SS'),100,TO_TIMESTAMP('2025-12-18 16:39:23','YYYY-MM-DD HH24:MI:SS'),100,1123536,'Y','N','LBRA','N','N','N','Y','7e6c5b2a-1366-40e3-b7e4-e0cd1a46f3b8','Y',0,'N','N','N','N')
;

-- 18 de dez de 2025 16:39:26 BRT
UPDATE AD_Column SET FKConstraintName='LBRNFSeServiceCode_MProduct', FKConstraintType='N',Updated=TO_TIMESTAMP('2025-12-18 16:39:26','YYYY-MM-DD HH24:MI:SS'),UpdatedBy=100 WHERE AD_Column_ID=1134500
;

-- 18 de dez de 2025 16:39:26 BRT
ALTER TABLE M_Product ADD COLUMN LBR_NFSeServiceCode_ID NUMERIC(10) DEFAULT NULL 
;

-- 18 de dez de 2025 16:39:26 BRT
ALTER TABLE M_Product ADD CONSTRAINT LBRNFSeServiceCode_MProduct FOREIGN KEY (LBR_NFSeServiceCode_ID) REFERENCES lbr_nfseservicecode(lbr_nfseservicecode_id) DEFERRABLE INITIALLY DEFERRED
;

-- 18 de dez de 2025 16:39:41 BRT
INSERT INTO AD_Field (AD_Field_ID,Name,AD_Tab_ID,AD_Column_ID,IsDisplayed,DisplayLength,SeqNo,IsSameLine,IsHeading,IsFieldOnly,IsEncrypted,AD_Client_ID,AD_Org_ID,IsActive,Created,CreatedBy,Updated,UpdatedBy,IsReadOnly,IsCentrallyMaintained,EntityType,AD_Field_UU,IsDisplayedGrid,SeqNoGrid,ColumnSpan) VALUES (1132387,'Service Code',180,1134500,'Y',10,760,'N','N','N','N',0,0,'Y',TO_TIMESTAMP('2025-12-18 16:39:40','YYYY-MM-DD HH24:MI:SS'),100,TO_TIMESTAMP('2025-12-18 16:39:40','YYYY-MM-DD HH24:MI:SS'),100,'N','Y','LBRA','c5ffe385-a130-445d-8aa8-55bf11d6c0ac','Y',730,2)
;

-- 18 de dez de 2025 16:40:45 BRT
UPDATE AD_Field SET IsDisplayed='Y', SeqNo=720, AD_Reference_Value_ID=NULL, AD_Val_Rule_ID=NULL, XPosition=1, IsToolbarButton=NULL,Updated=TO_TIMESTAMP('2025-12-18 16:40:45','YYYY-MM-DD HH24:MI:SS'),UpdatedBy=100 WHERE AD_Field_ID=1132387
;

-- 18 de dez de 2025 16:40:46 BRT
UPDATE AD_Field SET IsDisplayed='Y', SeqNo=730, AD_Reference_Value_ID=NULL, AD_Val_Rule_ID=NULL, XPosition=4, IsToolbarButton=NULL,Updated=TO_TIMESTAMP('2025-12-18 16:40:46','YYYY-MM-DD HH24:MI:SS'),UpdatedBy=100 WHERE AD_Field_ID=1132385
;

-- 18 de dez de 2025 16:40:46 BRT
UPDATE AD_Field SET SeqNo=740, AD_Reference_Value_ID=NULL, AD_Val_Rule_ID=NULL, IsToolbarButton=NULL,Updated=TO_TIMESTAMP('2025-12-18 16:40:46','YYYY-MM-DD HH24:MI:SS'),UpdatedBy=100 WHERE AD_Field_ID=1131760
;

-- 18 de dez de 2025 16:40:46 BRT
UPDATE AD_Field SET IsDisplayed='Y', SeqNo=750, AD_Reference_Value_ID=NULL, AD_Val_Rule_ID=NULL, XPosition=4, IsToolbarButton=NULL,Updated=TO_TIMESTAMP('2025-12-18 16:40:46','YYYY-MM-DD HH24:MI:SS'),UpdatedBy=100 WHERE AD_Field_ID=1132386
;

-- 18 de dez de 2025 16:40:46 BRT
UPDATE AD_Field SET SeqNo=760, AD_Reference_Value_ID=NULL, AD_Val_Rule_ID=NULL, IsToolbarButton=NULL,Updated=TO_TIMESTAMP('2025-12-18 16:40:46','YYYY-MM-DD HH24:MI:SS'),UpdatedBy=100 WHERE AD_Field_ID=206035
;

-- 18 de dez de 2025 16:41:05 BRT
UPDATE AD_Field SET DisplayLogic='@ProductType@=S', AD_Reference_Value_ID=NULL, AD_Val_Rule_ID=NULL, IsToolbarButton=NULL,Updated=TO_TIMESTAMP('2025-12-18 16:41:05','YYYY-MM-DD HH24:MI:SS'),UpdatedBy=100 WHERE AD_Field_ID=1132387
;

-- 18 de dez de 2025 16:41:19 BRT
UPDATE AD_Field SET DisplayLogic='@ProductType@=S', AD_Reference_Value_ID=NULL, AD_Val_Rule_ID=NULL, IsToolbarButton=NULL,Updated=TO_TIMESTAMP('2025-12-18 16:41:18','YYYY-MM-DD HH24:MI:SS'),UpdatedBy=100 WHERE AD_Field_ID=1132385
;

-- 18 de dez de 2025 16:41:38 BRT
UPDATE AD_Field SET DisplayLogic='@LBR_ServiceLocType@=F', AD_Reference_Value_ID=NULL, AD_Val_Rule_ID=NULL, IsToolbarButton=NULL,Updated=TO_TIMESTAMP('2025-12-18 16:41:38','YYYY-MM-DD HH24:MI:SS'),UpdatedBy=100 WHERE AD_Field_ID=1132386
;

-- 18 de dez de 2025 17:02:33 BRT
INSERT INTO AD_Column (AD_Column_ID,Version,Name,AD_Table_ID,ColumnName,FieldLength,IsKey,IsParent,IsMandatory,IsTranslated,IsIdentifier,SeqNo,IsEncrypted,AD_Reference_ID,AD_Reference_Value_ID,AD_Client_ID,AD_Org_ID,IsActive,Created,CreatedBy,Updated,UpdatedBy,AD_Element_ID,IsUpdateable,IsSelectionColumn,EntityType,IsSyncDatabase,IsAlwaysUpdateable,IsAutocomplete,IsAllowLogging,AD_Column_UU,IsAllowCopy,SeqNoSelection,IsToolbarButton,IsSecure,FKConstraintType,IsHtml) VALUES (1134501,0,'Service Location',1120796,'LBR_ServiceLocType',1,'N','N','N','N','N',0,'N',17,1120424,0,0,'Y',TO_TIMESTAMP('2025-12-18 17:02:33','YYYY-MM-DD HH24:MI:SS'),100,TO_TIMESTAMP('2025-12-18 17:02:33','YYYY-MM-DD HH24:MI:SS'),100,1123540,'Y','N','LBRA','N','N','N','Y','5f56b16a-66c7-4bbf-bac7-86df4434105b','Y',0,'N','N','N','N')
;

-- 18 de dez de 2025 17:02:36 BRT
ALTER TABLE LBR_NFSeOperation ADD COLUMN LBR_ServiceLocType CHAR(1) DEFAULT NULL 
;

-- 18 de dez de 2025 17:02:59 BRT
INSERT INTO AD_Ref_List (AD_Ref_List_ID,Name,AD_Reference_ID,Value,AD_Client_ID,AD_Org_ID,IsActive,Created,CreatedBy,Updated,UpdatedBy,EntityType,AD_Ref_List_UU) VALUES (1123154,'Delivery Location',1120424,'D',0,0,'Y',TO_TIMESTAMP('2025-12-18 17:02:59','YYYY-MM-DD HH24:MI:SS'),100,TO_TIMESTAMP('2025-12-18 17:02:59','YYYY-MM-DD HH24:MI:SS'),100,'LBRA','6ec043b1-04cc-483d-a801-6fbf4dec6efa')
;

-- 18 de dez de 2025 17:03:17 BRT
INSERT INTO AD_Field (AD_Field_ID,Name,AD_Tab_ID,AD_Column_ID,IsDisplayed,DisplayLength,SeqNo,IsSameLine,IsHeading,IsFieldOnly,IsEncrypted,AD_Client_ID,AD_Org_ID,IsActive,Created,CreatedBy,Updated,UpdatedBy,IsReadOnly,IsCentrallyMaintained,EntityType,AD_Field_UU,IsDisplayedGrid,SeqNoGrid,ColumnSpan) VALUES (1132388,'Service Location',1120549,1134501,'Y',1,70,'N','N','N','N',0,0,'Y',TO_TIMESTAMP('2025-12-18 17:03:17','YYYY-MM-DD HH24:MI:SS'),100,TO_TIMESTAMP('2025-12-18 17:03:17','YYYY-MM-DD HH24:MI:SS'),100,'N','Y','LBRA','3e581eaa-200e-46fc-980b-5e9154eeca4d','Y',60,2)
;

-- 18 de dez de 2025 17:03:47 BRT
UPDATE AD_Field SET IsDisplayed='Y', SeqNo=40, AD_Reference_Value_ID=NULL, AD_Val_Rule_ID=NULL, XPosition=1, IsToolbarButton=NULL,Updated=TO_TIMESTAMP('2025-12-18 17:03:47','YYYY-MM-DD HH24:MI:SS'),UpdatedBy=100 WHERE AD_Field_ID=1132388
;

-- 18 de dez de 2025 17:03:47 BRT
UPDATE AD_Field SET SeqNo=50, AD_Reference_Value_ID=NULL, AD_Val_Rule_ID=NULL, IsToolbarButton=NULL,Updated=TO_TIMESTAMP('2025-12-18 17:03:47','YYYY-MM-DD HH24:MI:SS'),UpdatedBy=100 WHERE AD_Field_ID=1132384
;

-- 18 de dez de 2025 17:03:47 BRT
UPDATE AD_Field SET SeqNo=60, AD_Reference_Value_ID=NULL, AD_Val_Rule_ID=NULL, IsToolbarButton=NULL,Updated=TO_TIMESTAMP('2025-12-18 17:03:47','YYYY-MM-DD HH24:MI:SS'),UpdatedBy=100 WHERE AD_Field_ID=1132380
;

-- 18 de dez de 2025 17:03:47 BRT
UPDATE AD_Field SET SeqNo=70, AD_Reference_Value_ID=NULL, AD_Val_Rule_ID=NULL, IsToolbarButton=NULL,Updated=TO_TIMESTAMP('2025-12-18 17:03:47','YYYY-MM-DD HH24:MI:SS'),UpdatedBy=100 WHERE AD_Field_ID=1132381
;

UPDATE AD_Column SET AD_Element_ID=1123534, ColumnName='LBR_NFSeProvider_ID', IsUpdateable='Y' WHERE AD_Column_ID=1134459
;

-- 22 de dez de 2025 15:11:35 BRT
INSERT INTO AD_Column (AD_Column_ID,Version,Name,AD_Table_ID,ColumnName,FieldLength,IsKey,IsParent,IsMandatory,IsTranslated,IsIdentifier,SeqNo,IsEncrypted,AD_Reference_ID,AD_Client_ID,AD_Org_ID,IsActive,Created,CreatedBy,Updated,UpdatedBy,AD_Element_ID,IsUpdateable,IsSelectionColumn,EntityType,IsSyncDatabase,IsAlwaysUpdateable,IsAutocomplete,IsAllowLogging,AD_Column_UU,IsAllowCopy,SeqNoSelection,IsToolbarButton,IsSecure,FKConstraintType,IsHtml) VALUES (1134502,0,'NFS-e Operation',208,'LBR_NFSeOperation_ID',10,'N','N','N','N','N',0,'N',19,0,0,'Y',TO_TIMESTAMP('2025-12-22 15:11:33','YYYY-MM-DD HH24:MI:SS'),100,TO_TIMESTAMP('2025-12-22 15:11:33','YYYY-MM-DD HH24:MI:SS'),100,1123538,'Y','N','LBRA','N','N','N','Y','67d609c2-e29a-444b-b19f-f1d94f2cce46','Y',0,'N','N','N','N')
;

-- 22 de dez de 2025 15:11:40 BRT
UPDATE AD_Column SET FKConstraintName='LBRNFSeOperation_MProduct', FKConstraintType='N',Updated=TO_TIMESTAMP('2025-12-22 15:11:40','YYYY-MM-DD HH24:MI:SS'),UpdatedBy=100 WHERE AD_Column_ID=1134502
;

-- 22 de dez de 2025 15:11:40 BRT
ALTER TABLE M_Product ADD COLUMN LBR_NFSeOperation_ID NUMERIC(10) DEFAULT NULL 
;

-- 22 de dez de 2025 15:11:40 BRT
ALTER TABLE M_Product ADD CONSTRAINT LBRNFSeOperation_MProduct FOREIGN KEY (LBR_NFSeOperation_ID) REFERENCES lbr_nfseoperation(lbr_nfseoperation_id) DEFERRABLE INITIALLY DEFERRED
;

-- 22 de dez de 2025 15:12:05 BRT
INSERT INTO AD_Field (AD_Field_ID,Name,AD_Tab_ID,AD_Column_ID,IsDisplayed,DisplayLength,SeqNo,IsSameLine,IsHeading,IsFieldOnly,IsEncrypted,AD_Client_ID,AD_Org_ID,IsActive,Created,CreatedBy,Updated,UpdatedBy,IsReadOnly,IsCentrallyMaintained,EntityType,AD_Field_UU,IsDisplayedGrid,SeqNoGrid,ColumnSpan) VALUES (1132389,'NFS-e Operation',180,1134502,'Y',10,770,'N','N','N','N',0,0,'Y',TO_TIMESTAMP('2025-12-22 15:12:05','YYYY-MM-DD HH24:MI:SS'),100,TO_TIMESTAMP('2025-12-22 15:12:05','YYYY-MM-DD HH24:MI:SS'),100,'N','Y','LBRA','a3a690bd-bcfb-4520-b302-d3b8523ca9ce','Y',740,2)
;

-- 22 de dez de 2025 15:12:29 BRT
UPDATE AD_Field SET IsDisplayed='Y', SeqNo=740, AD_Reference_Value_ID=NULL, AD_Val_Rule_ID=NULL, XPosition=1, IsToolbarButton=NULL,Updated=TO_TIMESTAMP('2025-12-22 15:12:29','YYYY-MM-DD HH24:MI:SS'),UpdatedBy=100 WHERE AD_Field_ID=1132389
;

-- 22 de dez de 2025 15:12:29 BRT
UPDATE AD_Field SET SeqNo=760, AD_Reference_Value_ID=NULL, AD_Val_Rule_ID=NULL, IsToolbarButton=NULL,Updated=TO_TIMESTAMP('2025-12-22 15:12:29','YYYY-MM-DD HH24:MI:SS'),UpdatedBy=100 WHERE AD_Field_ID=1131760
;

-- 22 de dez de 2025 15:12:29 BRT
UPDATE AD_Field SET SeqNo=770, AD_Reference_Value_ID=NULL, AD_Val_Rule_ID=NULL, IsToolbarButton=NULL,Updated=TO_TIMESTAMP('2025-12-22 15:12:29','YYYY-MM-DD HH24:MI:SS'),UpdatedBy=100 WHERE AD_Field_ID=206035
;

-- 22 de dez de 2025 15:13:11 BRT
INSERT INTO AD_Column (AD_Column_ID,Version,Name,AD_Table_ID,ColumnName,FieldLength,IsKey,IsParent,IsMandatory,IsTranslated,IsIdentifier,SeqNo,IsEncrypted,AD_Reference_ID,AD_Client_ID,AD_Org_ID,IsActive,Created,CreatedBy,Updated,UpdatedBy,AD_Element_ID,IsUpdateable,IsSelectionColumn,EntityType,IsSyncDatabase,IsAlwaysUpdateable,IsAutocomplete,IsAllowLogging,AD_Column_UU,IsAllowCopy,SeqNoSelection,IsToolbarButton,IsSecure,FKConstraintType,IsHtml) VALUES (1134503,0,'NFS-e Operation',1000028,'LBR_NFSeOperation_ID',10,'N','N','N','N','N',0,'N',19,0,0,'Y',TO_TIMESTAMP('2025-12-22 15:13:10','YYYY-MM-DD HH24:MI:SS'),100,TO_TIMESTAMP('2025-12-22 15:13:10','YYYY-MM-DD HH24:MI:SS'),100,1123538,'Y','N','LBRA','N','N','N','Y','cf959951-a98f-4131-96b5-f2289a33d768','Y',0,'N','N','N','N')
;

-- 22 de dez de 2025 15:13:14 BRT
UPDATE AD_Column SET FKConstraintName='LBRNFSeOperation_LBRNotaFiscal', FKConstraintType='N',Updated=TO_TIMESTAMP('2025-12-22 15:13:14','YYYY-MM-DD HH24:MI:SS'),UpdatedBy=100 WHERE AD_Column_ID=1134503
;

-- 22 de dez de 2025 15:13:14 BRT
ALTER TABLE LBR_NotaFiscalLine ADD COLUMN LBR_NFSeOperation_ID NUMERIC(10) DEFAULT NULL 
;

-- 22 de dez de 2025 15:13:14 BRT
ALTER TABLE LBR_NotaFiscalLine ADD CONSTRAINT LBRNFSeOperation_LBRNotaFiscal FOREIGN KEY (LBR_NFSeOperation_ID) REFERENCES lbr_nfseoperation(lbr_nfseoperation_id) DEFERRABLE INITIALLY DEFERRED
;

-- 22 de dez de 2025 15:13:36 BRT
INSERT INTO AD_Field (AD_Field_ID,Name,AD_Tab_ID,AD_Column_ID,IsDisplayed,DisplayLength,SeqNo,IsSameLine,IsHeading,IsFieldOnly,IsEncrypted,AD_Client_ID,AD_Org_ID,IsActive,Created,CreatedBy,Updated,UpdatedBy,IsReadOnly,IsCentrallyMaintained,EntityType,AD_Field_UU,IsDisplayedGrid,SeqNoGrid,ColumnSpan) VALUES (1132390,'NFS-e Operation',1000021,1134503,'Y',10,480,'N','N','N','N',0,0,'Y',TO_TIMESTAMP('2025-12-22 15:13:36','YYYY-MM-DD HH24:MI:SS'),100,TO_TIMESTAMP('2025-12-22 15:13:36','YYYY-MM-DD HH24:MI:SS'),100,'N','Y','LBRA','c6876fa2-8bb8-4387-89c5-7697df0e380a','Y',480,2)
;

-- 22 de dez de 2025 15:14:02 BRT
UPDATE AD_Field SET IsDisplayed='Y', SeqNo=200, AD_Reference_Value_ID=NULL, AD_Val_Rule_ID=NULL, XPosition=7, IsToolbarButton=NULL,Updated=TO_TIMESTAMP('2025-12-22 15:14:02','YYYY-MM-DD HH24:MI:SS'),UpdatedBy=100 WHERE AD_Field_ID=1132325
;

-- 22 de dez de 2025 15:14:02 BRT
UPDATE AD_Field SET IsDisplayed='Y', SeqNo=210, AD_Reference_Value_ID=NULL, AD_Val_Rule_ID=NULL, XPosition=10, IsToolbarButton=NULL,Updated=TO_TIMESTAMP('2025-12-22 15:14:02','YYYY-MM-DD HH24:MI:SS'),UpdatedBy=100 WHERE AD_Field_ID=1132390
;

-- 22 de dez de 2025 15:14:02 BRT
UPDATE AD_Field SET SeqNo=220, AD_Reference_Value_ID=NULL, AD_Val_Rule_ID=NULL, IsToolbarButton=NULL,Updated=TO_TIMESTAMP('2025-12-22 15:14:02','YYYY-MM-DD HH24:MI:SS'),UpdatedBy=100 WHERE AD_Field_ID=1127418
;

-- 22 de dez de 2025 15:14:02 BRT
UPDATE AD_Field SET SeqNo=230, AD_Reference_Value_ID=NULL, AD_Val_Rule_ID=NULL, IsToolbarButton=NULL,Updated=TO_TIMESTAMP('2025-12-22 15:14:02','YYYY-MM-DD HH24:MI:SS'),UpdatedBy=100 WHERE AD_Field_ID=1127363
;

-- 22 de dez de 2025 15:14:02 BRT
UPDATE AD_Field SET SeqNo=240, AD_Reference_Value_ID=NULL, AD_Val_Rule_ID=NULL, IsToolbarButton=NULL,Updated=TO_TIMESTAMP('2025-12-22 15:14:02','YYYY-MM-DD HH24:MI:SS'),UpdatedBy=100 WHERE AD_Field_ID=1127364
;

-- 22 de dez de 2025 15:14:02 BRT
UPDATE AD_Field SET SeqNo=250, AD_Reference_Value_ID=NULL, AD_Val_Rule_ID=NULL, IsToolbarButton=NULL,Updated=TO_TIMESTAMP('2025-12-22 15:14:02','YYYY-MM-DD HH24:MI:SS'),UpdatedBy=100 WHERE AD_Field_ID=1127365
;

-- 22 de dez de 2025 15:14:02 BRT
UPDATE AD_Field SET SeqNo=260, AD_Reference_Value_ID=NULL, AD_Val_Rule_ID=NULL, IsToolbarButton=NULL,Updated=TO_TIMESTAMP('2025-12-22 15:14:02','YYYY-MM-DD HH24:MI:SS'),UpdatedBy=100 WHERE AD_Field_ID=1000396
;

-- 22 de dez de 2025 15:14:02 BRT
UPDATE AD_Field SET SeqNo=270, AD_Reference_Value_ID=NULL, AD_Val_Rule_ID=NULL, IsToolbarButton=NULL,Updated=TO_TIMESTAMP('2025-12-22 15:14:02','YYYY-MM-DD HH24:MI:SS'),UpdatedBy=100 WHERE AD_Field_ID=1000393
;

-- 22 de dez de 2025 15:14:02 BRT
UPDATE AD_Field SET SeqNo=280, AD_Reference_Value_ID=NULL, AD_Val_Rule_ID=NULL, IsToolbarButton=NULL,Updated=TO_TIMESTAMP('2025-12-22 15:14:02','YYYY-MM-DD HH24:MI:SS'),UpdatedBy=100 WHERE AD_Field_ID=1127214
;

-- 22 de dez de 2025 15:14:02 BRT
UPDATE AD_Field SET SeqNo=290, AD_Reference_Value_ID=NULL, AD_Val_Rule_ID=NULL, IsToolbarButton=NULL,Updated=TO_TIMESTAMP('2025-12-22 15:14:02','YYYY-MM-DD HH24:MI:SS'),UpdatedBy=100 WHERE AD_Field_ID=1127215
;

-- 22 de dez de 2025 15:14:02 BRT
UPDATE AD_Field SET SeqNo=300, AD_Reference_Value_ID=NULL, AD_Val_Rule_ID=NULL, IsToolbarButton=NULL,Updated=TO_TIMESTAMP('2025-12-22 15:14:02','YYYY-MM-DD HH24:MI:SS'),UpdatedBy=100 WHERE AD_Field_ID=1124989
;

-- 22 de dez de 2025 15:14:02 BRT
UPDATE AD_Field SET SeqNo=310, AD_Reference_Value_ID=NULL, AD_Val_Rule_ID=NULL, IsToolbarButton=NULL,Updated=TO_TIMESTAMP('2025-12-22 15:14:02','YYYY-MM-DD HH24:MI:SS'),UpdatedBy=100 WHERE AD_Field_ID=1124990
;

-- 22 de dez de 2025 15:14:02 BRT
UPDATE AD_Field SET SeqNo=320, AD_Reference_Value_ID=NULL, AD_Val_Rule_ID=NULL, IsToolbarButton=NULL,Updated=TO_TIMESTAMP('2025-12-22 15:14:02','YYYY-MM-DD HH24:MI:SS'),UpdatedBy=100 WHERE AD_Field_ID=1122777
;

-- 22 de dez de 2025 15:14:02 BRT
UPDATE AD_Field SET SeqNo=330, AD_Reference_Value_ID=NULL, AD_Val_Rule_ID=NULL, IsToolbarButton=NULL,Updated=TO_TIMESTAMP('2025-12-22 15:14:02','YYYY-MM-DD HH24:MI:SS'),UpdatedBy=100 WHERE AD_Field_ID=1127366
;

-- 22 de dez de 2025 15:14:02 BRT
UPDATE AD_Field SET SeqNo=340, AD_Reference_Value_ID=NULL, AD_Val_Rule_ID=NULL, IsToolbarButton=NULL,Updated=TO_TIMESTAMP('2025-12-22 15:14:02','YYYY-MM-DD HH24:MI:SS'),UpdatedBy=100 WHERE AD_Field_ID=1127041
;

-- 22 de dez de 2025 15:14:02 BRT
UPDATE AD_Field SET SeqNo=350, AD_Reference_Value_ID=NULL, AD_Val_Rule_ID=NULL, IsToolbarButton=NULL,Updated=TO_TIMESTAMP('2025-12-22 15:14:02','YYYY-MM-DD HH24:MI:SS'),UpdatedBy=100 WHERE AD_Field_ID=1000387
;

-- 22 de dez de 2025 15:14:02 BRT
UPDATE AD_Field SET SeqNo=360, AD_Reference_Value_ID=NULL, AD_Val_Rule_ID=NULL, IsToolbarButton=NULL,Updated=TO_TIMESTAMP('2025-12-22 15:14:02','YYYY-MM-DD HH24:MI:SS'),UpdatedBy=100 WHERE AD_Field_ID=1122353
;

-- 22 de dez de 2025 15:14:02 BRT
UPDATE AD_Field SET SeqNo=370, AD_Reference_Value_ID=NULL, AD_Val_Rule_ID=NULL, IsToolbarButton=NULL,Updated=TO_TIMESTAMP('2025-12-22 15:14:02','YYYY-MM-DD HH24:MI:SS'),UpdatedBy=100 WHERE AD_Field_ID=1128204
;

-- 22 de dez de 2025 15:14:02 BRT
UPDATE AD_Field SET SeqNo=380, AD_Reference_Value_ID=NULL, AD_Val_Rule_ID=NULL, IsToolbarButton=NULL,Updated=TO_TIMESTAMP('2025-12-22 15:14:02','YYYY-MM-DD HH24:MI:SS'),UpdatedBy=100 WHERE AD_Field_ID=1000389
;

-- 22 de dez de 2025 15:14:02 BRT
UPDATE AD_Field SET SeqNo=390, AD_Reference_Value_ID=NULL, AD_Val_Rule_ID=NULL, IsToolbarButton=NULL,Updated=TO_TIMESTAMP('2025-12-22 15:14:02','YYYY-MM-DD HH24:MI:SS'),UpdatedBy=100 WHERE AD_Field_ID=1130578
;

-- 22 de dez de 2025 15:14:02 BRT
UPDATE AD_Field SET SeqNo=400, AD_Reference_Value_ID=NULL, AD_Val_Rule_ID=NULL, IsToolbarButton=NULL,Updated=TO_TIMESTAMP('2025-12-22 15:14:02','YYYY-MM-DD HH24:MI:SS'),UpdatedBy=100 WHERE AD_Field_ID=1130576
;

-- 22 de dez de 2025 15:14:02 BRT
UPDATE AD_Field SET SeqNo=410, AD_Reference_Value_ID=NULL, AD_Val_Rule_ID=NULL, IsToolbarButton=NULL,Updated=TO_TIMESTAMP('2025-12-22 15:14:02','YYYY-MM-DD HH24:MI:SS'),UpdatedBy=100 WHERE AD_Field_ID=1130577
;

-- 22 de dez de 2025 15:14:02 BRT
UPDATE AD_Field SET SeqNo=420, AD_Reference_Value_ID=NULL, AD_Val_Rule_ID=NULL, IsToolbarButton=NULL,Updated=TO_TIMESTAMP('2025-12-22 15:14:02','YYYY-MM-DD HH24:MI:SS'),UpdatedBy=100 WHERE AD_Field_ID=1130575
;

-- 22 de dez de 2025 15:14:02 BRT
UPDATE AD_Field SET SeqNo=430, AD_Reference_Value_ID=NULL, AD_Val_Rule_ID=NULL, IsToolbarButton=NULL,Updated=TO_TIMESTAMP('2025-12-22 15:14:02','YYYY-MM-DD HH24:MI:SS'),UpdatedBy=100 WHERE AD_Field_ID=1130579
;

-- 22 de dez de 2025 15:14:02 BRT
UPDATE AD_Field SET SeqNo=440, AD_Reference_Value_ID=NULL, AD_Val_Rule_ID=NULL, IsToolbarButton=NULL,Updated=TO_TIMESTAMP('2025-12-22 15:14:02','YYYY-MM-DD HH24:MI:SS'),UpdatedBy=100 WHERE AD_Field_ID=1000633
;

-- 22 de dez de 2025 15:14:02 BRT
UPDATE AD_Field SET SeqNo=450, AD_Reference_Value_ID=NULL, AD_Val_Rule_ID=NULL, IsToolbarButton=NULL,Updated=TO_TIMESTAMP('2025-12-22 15:14:02','YYYY-MM-DD HH24:MI:SS'),UpdatedBy=100 WHERE AD_Field_ID=1124953
;

-- 22 de dez de 2025 15:14:02 BRT
UPDATE AD_Field SET SeqNo=460, AD_Reference_Value_ID=NULL, AD_Val_Rule_ID=NULL, IsToolbarButton=NULL,Updated=TO_TIMESTAMP('2025-12-22 15:14:02','YYYY-MM-DD HH24:MI:SS'),UpdatedBy=100 WHERE AD_Field_ID=1124957
;

-- 22 de dez de 2025 15:14:02 BRT
UPDATE AD_Field SET SeqNo=470, AD_Reference_Value_ID=NULL, AD_Val_Rule_ID=NULL, IsToolbarButton=NULL,Updated=TO_TIMESTAMP('2025-12-22 15:14:02','YYYY-MM-DD HH24:MI:SS'),UpdatedBy=100 WHERE AD_Field_ID=1124958
;

-- 22 de dez de 2025 15:14:02 BRT
UPDATE AD_Field SET SeqNo=480, AD_Reference_Value_ID=NULL, AD_Val_Rule_ID=NULL, IsToolbarButton=NULL,Updated=TO_TIMESTAMP('2025-12-22 15:14:02','YYYY-MM-DD HH24:MI:SS'),UpdatedBy=100 WHERE AD_Field_ID=1124956
;

-- 22 de dez de 2025 15:14:31 BRT
INSERT INTO AD_Element (AD_Element_ID,AD_Client_ID,AD_Org_ID,IsActive,Created,CreatedBy,Updated,UpdatedBy,ColumnName,Name,Description,Help,PrintName,EntityType,AD_Element_UU) VALUES (1123541,0,0,'Y',TO_TIMESTAMP('2025-12-22 15:14:16','YYYY-MM-DD HH24:MI:SS'),100,TO_TIMESTAMP('2025-12-22 15:14:16','YYYY-MM-DD HH24:MI:SS'),100,'LBR_NFSeOpValue','Operation Value',NULL,NULL,'Operation Value','LBRA','a7f4761e-95cc-47c1-9464-144a85395dfc')
;

-- 22 de dez de 2025 15:16:00 BRT
INSERT INTO AD_Column (AD_Column_ID,Version,Name,AD_Table_ID,ColumnName,FieldLength,IsKey,IsParent,IsMandatory,IsTranslated,IsIdentifier,SeqNo,IsEncrypted,AD_Reference_ID,AD_Client_ID,AD_Org_ID,IsActive,Created,CreatedBy,Updated,UpdatedBy,AD_Element_ID,IsUpdateable,IsSelectionColumn,EntityType,IsSyncDatabase,IsAlwaysUpdateable,IsAutocomplete,IsAllowLogging,AD_Column_UU,IsAllowCopy,SeqNoSelection,IsToolbarButton,IsSecure,FKConstraintType,IsHtml) VALUES (1134504,0,'Operation Value',1000028,'LBR_NFSeOpValue',6,'N','N','N','N','N',0,'N',10,0,0,'Y',TO_TIMESTAMP('2025-12-22 15:16:00','YYYY-MM-DD HH24:MI:SS'),100,TO_TIMESTAMP('2025-12-22 15:16:00','YYYY-MM-DD HH24:MI:SS'),100,1123541,'Y','N','LBRA','N','N','N','Y','dc7653c0-1a2b-4aea-84dc-68880ffdf2c4','Y',0,'N','N','N','N')
;

-- 22 de dez de 2025 15:16:04 BRT
ALTER TABLE LBR_NotaFiscalLine ADD COLUMN LBR_NFSeOpValue VARCHAR(6) DEFAULT NULL 
;

-- 22 de dez de 2025 15:16:23 BRT
INSERT INTO AD_Field (AD_Field_ID,Name,AD_Tab_ID,AD_Column_ID,IsDisplayed,DisplayLength,SeqNo,IsSameLine,IsHeading,IsFieldOnly,IsEncrypted,AD_Client_ID,AD_Org_ID,IsActive,Created,CreatedBy,Updated,UpdatedBy,IsReadOnly,IsCentrallyMaintained,EntityType,AD_Field_UU,IsDisplayedGrid,SeqNoGrid,ColumnSpan) VALUES (1132391,'Operation Value',1000021,1134504,'Y',6,490,'N','N','N','N',0,0,'Y',TO_TIMESTAMP('2025-12-22 15:16:22','YYYY-MM-DD HH24:MI:SS'),100,TO_TIMESTAMP('2025-12-22 15:16:22','YYYY-MM-DD HH24:MI:SS'),100,'N','Y','LBRA','b6adc6d0-06a3-4e75-a074-01c560498641','Y',490,2)
;

-- 22 de dez de 2025 15:16:35 BRT
UPDATE AD_Field SET IsDisplayed='N', AD_Reference_Value_ID=NULL, AD_Val_Rule_ID=NULL, IsDisplayedGrid='N', IsToolbarButton=NULL,Updated=TO_TIMESTAMP('2025-12-22 15:16:35','YYYY-MM-DD HH24:MI:SS'),UpdatedBy=100 WHERE AD_Field_ID=1132391
;

-- 22 de dez de 2025 15:16:40 BRT
UPDATE AD_Field SET AD_Reference_Value_ID=NULL, AD_Val_Rule_ID=NULL, IsDisplayedGrid='N', IsToolbarButton=NULL,Updated=TO_TIMESTAMP('2025-12-22 15:16:40','YYYY-MM-DD HH24:MI:SS'),UpdatedBy=100 WHERE AD_Field_ID=1132326
;

-- 17 de dez de 2025 19:46:53 BRT
SELECT Register_Migration_Script ('202512171912_NFSeNacional.sql') FROM DUAL
;