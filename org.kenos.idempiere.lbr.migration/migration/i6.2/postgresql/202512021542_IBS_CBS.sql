CREATE TABLE LBR_TaxClass (
    LBR_TaxClass_ID        NUMERIC(10,0)    NOT NULL,
    AD_Client_ID           NUMERIC(10,0)    NOT NULL,
    AD_Org_ID              NUMERIC(10,0)    NOT NULL,
    IsActive               CHAR(1)          NOT NULL DEFAULT 'Y',
    Created                TIMESTAMP        NOT NULL DEFAULT NOW(),
    CreatedBy              NUMERIC(10,0)    NOT NULL,
    Updated                TIMESTAMP        NOT NULL DEFAULT NOW(),
    UpdatedBy              NUMERIC(10,0)    NOT NULL,
    -- Mandatory UUID
    LBR_TaxClass_UU        VARCHAR(36)      DEFAULT NULL,
    -- Your custom columns
    Value                  VARCHAR(40)      NOT NULL,
    Name                   VARCHAR(60)      NOT NULL,
    LBR_TaxStatus_ID       NUMERIC(10,0),
    -- PK
    CONSTRAINT LBR_TaxClass_PK PRIMARY KEY (LBR_TaxClass_ID)
);

-- 13 de nov de 2025 21:44:07 BRT
INSERT INTO AD_Ref_List (AD_Ref_List_ID,Name,Description,AD_Reference_ID,Value,AD_Client_ID,AD_Org_ID,IsActive,Created,CreatedBy,Updated,UpdatedBy,EntityType,AD_Ref_List_UU) VALUES (1123150,'IVA','Imposto de Valor Agregado',1000022,'I',0,0,'Y',TO_TIMESTAMP('2025-11-13 21:44:06','YYYY-MM-DD HH24:MI:SS'),100,TO_TIMESTAMP('2025-11-13 21:44:06','YYYY-MM-DD HH24:MI:SS'),100,'LBRA','159edceb-503b-4516-b557-7ade920aa8ad')
;

-- 13 de nov de 2025 21:44:37 BRT
INSERT INTO LBR_TaxName (LBR_TaxName_ID,AD_Org_ID,AD_Client_ID,IsActive,Created,CreatedBy,Updated,UpdatedBy,Name,Description,lbr_TaxType,LBR_HasWithhold,LBR_WithholdThreshold,lbr_WithholdFrequency,LBR_WithholdType,LBR_TaxName_UU) VALUES (1120015,0,0,'Y',TO_TIMESTAMP('2025-11-13 21:44:32','YYYY-MM-DD HH24:MI:SS'),100,TO_TIMESTAMP('2025-11-13 21:44:32','YYYY-MM-DD HH24:MI:SS'),100,'CBS','Contribuição sobre Bens e Serviços','I','N',0,'M','T','d9a88b30-a67e-4e87-af0b-df105fd070db')
;

-- 13 de nov de 2025 21:46:07 BRT
INSERT INTO LBR_TaxName (LBR_TaxName_ID,AD_Org_ID,AD_Client_ID,IsActive,Created,CreatedBy,Updated,UpdatedBy,Name,Description,lbr_TaxType,LBR_HasWithhold,LBR_WithholdThreshold,lbr_WithholdFrequency,LBR_WithholdType,LBR_TaxName_UU) VALUES (1120016,0,0,'Y',TO_TIMESTAMP('2025-11-13 21:46:06','YYYY-MM-DD HH24:MI:SS'),100,TO_TIMESTAMP('2025-11-13 21:46:06','YYYY-MM-DD HH24:MI:SS'),100,'IBSMun','Imposto sobre Bens e Serviços (Municipal)','I','N',0,'M','T','5506b6db-7b4d-4804-99df-31e013cc67e6')
;

-- 13 de nov de 2025 21:46:19 BRT
INSERT INTO LBR_TaxName (LBR_TaxName_ID,AD_Org_ID,AD_Client_ID,IsActive,Created,CreatedBy,Updated,UpdatedBy,Name,Description,lbr_TaxType,LBR_HasWithhold,LBR_WithholdThreshold,lbr_WithholdFrequency,LBR_WithholdType,LBR_TaxName_UU) VALUES (1120017,0,0,'Y',TO_TIMESTAMP('2025-11-13 21:46:18','YYYY-MM-DD HH24:MI:SS'),100,TO_TIMESTAMP('2025-11-13 21:46:18','YYYY-MM-DD HH24:MI:SS'),100,'IBSUF','Imposto sobre Bens e Serviços (Estadual)','I','N',0,'M','T','63ed9ecd-8f4e-4ee4-9645-91b8957ff96c')
;

-- 13 de nov de 2025 21:46:37 BRT
INSERT INTO LBR_TaxName (LBR_TaxName_ID,AD_Org_ID,AD_Client_ID,IsActive,Created,CreatedBy,Updated,UpdatedBy,Name,Description,lbr_TaxType,LBR_HasWithhold,LBR_WithholdThreshold,lbr_WithholdFrequency,LBR_WithholdType,LBR_TaxName_UU) VALUES (1120018,0,0,'Y',TO_TIMESTAMP('2025-11-13 21:46:36','YYYY-MM-DD HH24:MI:SS'),100,TO_TIMESTAMP('2025-11-13 21:46:36','YYYY-MM-DD HH24:MI:SS'),100,'IS','Imposto Seletivo','I','N',0,'M','T','3985f591-50de-4792-93d2-35fe7904e13a')
;

-- 13 de nov de 2025 22:33:16 BRT
INSERT INTO AD_Table (AD_Table_ID,Name,TableName,LoadSeq,AccessLevel,AD_Client_ID,AD_Org_ID,IsActive,Created,CreatedBy,Updated,UpdatedBy,IsSecurityEnabled,IsDeleteable,IsHighVolume,IsView,EntityType,ImportTable,IsChangeLog,ReplicationType,CopyColumnsFromTable,IsCentrallyMaintained,AD_Table_UU,Processing,DatabaseViewDrop,CopyComponentsFromView,IsSystemLanguage) VALUES (1120792,'Tax Class','LBR_TaxClass',0,'3',0,0,'Y',TO_TIMESTAMP('2025-11-13 22:33:14','YYYY-MM-DD HH24:MI:SS'),100,TO_TIMESTAMP('2025-11-13 22:33:14','YYYY-MM-DD HH24:MI:SS'),100,'N','Y','N','N','LBRA','N','Y','L','N','Y','8c533381-6b30-4c4e-8b35-3797a12ed5ef','N','N','N','N')
;

-- 13 de nov de 2025 22:33:17 BRT
INSERT INTO AD_Sequence (Name,CurrentNext,IsAudited,StartNewYear,Description,IsActive,IsTableID,AD_Client_ID,AD_Org_ID,Created,CreatedBy,Updated,UpdatedBy,AD_Sequence_ID,IsAutoSequence,StartNo,IncrementNo,CurrentNextSys,AD_Sequence_UU) VALUES ('LBR_TaxClass',1000000,'N','N','Table LBR_TaxClass','Y','Y',0,0,TO_TIMESTAMP('2025-11-13 22:33:16','YYYY-MM-DD HH24:MI:SS'),100,TO_TIMESTAMP('2025-11-13 22:33:16','YYYY-MM-DD HH24:MI:SS'),100,1154102,'Y',1000000,1,200000,'aed155dd-e8dc-4ee6-a418-453c85ab2221')
;

-- 13 de nov de 2025 22:37:01 BRT
INSERT INTO AD_Element (AD_Element_ID,AD_Client_ID,AD_Org_ID,IsActive,Created,CreatedBy,Updated,UpdatedBy,ColumnName,Name,PrintName,EntityType,AD_Element_UU) VALUES (1123526,0,0,'Y',TO_TIMESTAMP('2025-11-13 22:37:00','YYYY-MM-DD HH24:MI:SS'),100,TO_TIMESTAMP('2025-11-13 22:37:00','YYYY-MM-DD HH24:MI:SS'),100,'LBR_TaxClass_ID','Tax Class','Tax Class','LBRA','d8d242f3-05f5-4713-b0be-97a26a24441f')
;

-- 13 de nov de 2025 22:37:02 BRT
INSERT INTO AD_Column (AD_Column_ID,Version,Name,AD_Table_ID,ColumnName,FieldLength,IsKey,IsParent,IsMandatory,IsTranslated,IsIdentifier,IsEncrypted,AD_Reference_ID,AD_Client_ID,AD_Org_ID,IsActive,Created,CreatedBy,Updated,UpdatedBy,AD_Element_ID,IsUpdateable,IsSelectionColumn,EntityType,IsAlwaysUpdateable,AD_Column_UU,IsToolbarButton) VALUES (1134425,0.0,'Tax Class',1120792,'LBR_TaxClass_ID',10,'Y','N','Y','N','N','N',13,0,0,'Y',TO_TIMESTAMP('2025-11-13 22:37:00','YYYY-MM-DD HH24:MI:SS'),100,TO_TIMESTAMP('2025-11-13 22:37:00','YYYY-MM-DD HH24:MI:SS'),100,1123526,'N','N','LBRA','N','1169f89f-79cd-42e7-85a7-2afbf4919562','N')
;

-- 13 de nov de 2025 22:37:04 BRT
INSERT INTO AD_Column (AD_Column_ID,Version,Name,Description,Help,AD_Table_ID,AD_Val_Rule_ID,ColumnName,DefaultValue,FieldLength,IsKey,IsParent,IsMandatory,IsTranslated,IsIdentifier,IsEncrypted,AD_Reference_ID,AD_Client_ID,AD_Org_ID,IsActive,Created,CreatedBy,Updated,UpdatedBy,AD_Element_ID,IsUpdateable,IsSelectionColumn,EntityType,IsAlwaysUpdateable,AD_Column_UU,IsToolbarButton,FKConstraintType) VALUES (1134426,0.0,'Client','Client/Tenant for this installation.','A Client is a company or a legal entity. You cannot share data between Clients. Tenant is a synonym for Client.',1120792,129,'AD_Client_ID','@#AD_Client_ID@',10,'N','N','Y','N','N','N',19,0,0,'Y',TO_TIMESTAMP('2025-11-13 22:37:02','YYYY-MM-DD HH24:MI:SS'),100,TO_TIMESTAMP('2025-11-13 22:37:02','YYYY-MM-DD HH24:MI:SS'),100,102,'N','N','LBRA','N','0257c2b1-191f-423e-97b3-60a8a775e302','N','D')
;

-- 13 de nov de 2025 22:37:05 BRT
INSERT INTO AD_Column (AD_Column_ID,Version,Name,Description,Help,AD_Table_ID,AD_Val_Rule_ID,ColumnName,DefaultValue,FieldLength,IsKey,IsParent,IsMandatory,IsTranslated,IsIdentifier,IsEncrypted,AD_Reference_ID,AD_Client_ID,AD_Org_ID,IsActive,Created,CreatedBy,Updated,UpdatedBy,AD_Element_ID,IsUpdateable,IsSelectionColumn,EntityType,IsAlwaysUpdateable,AD_Column_UU,IsToolbarButton,FKConstraintType) VALUES (1134427,0.0,'Organization','Organizational entity within client','An organization is a unit of your client or legal entity - examples are store, department. You can share data between organizations.',1120792,104,'AD_Org_ID','@#AD_Org_ID@',10,'N','N','Y','N','N','N',19,0,0,'Y',TO_TIMESTAMP('2025-11-13 22:37:04','YYYY-MM-DD HH24:MI:SS'),100,TO_TIMESTAMP('2025-11-13 22:37:04','YYYY-MM-DD HH24:MI:SS'),100,113,'N','N','LBRA','N','ecb4799a-7f50-4828-8c23-9389bd87384b','N','D')
;

-- 13 de nov de 2025 22:37:06 BRT
INSERT INTO AD_Column (AD_Column_ID,Version,Name,Description,Help,AD_Table_ID,ColumnName,DefaultValue,FieldLength,IsKey,IsParent,IsMandatory,IsTranslated,IsIdentifier,IsEncrypted,AD_Reference_ID,AD_Client_ID,AD_Org_ID,IsActive,Created,CreatedBy,Updated,UpdatedBy,AD_Element_ID,IsUpdateable,IsSelectionColumn,EntityType,IsAlwaysUpdateable,AD_Column_UU,IsToolbarButton) VALUES (1134428,0.0,'Active','The record is active in the system','There are two methods of making records unavailable in the system: One is to delete the record, the other is to de-activate the record. A de-activated record is not available for selection, but available for reports.
There are two reasons for de-activating and not deleting records:
(1) The system requires the record for audit purposes.
(2) The record is referenced by other records. E.g., you cannot delete a Business Partner, if there are invoices for this partner record existing. You de-activate the Business Partner and prevent that this record is used for future entries.',1120792,'IsActive','Y',1,'N','N','Y','N','N','N',20,0,0,'Y',TO_TIMESTAMP('2025-11-13 22:37:05','YYYY-MM-DD HH24:MI:SS'),100,TO_TIMESTAMP('2025-11-13 22:37:05','YYYY-MM-DD HH24:MI:SS'),100,348,'Y','N','LBRA','N','c0ae73dc-0d2a-488f-b242-632309ec2917','N')
;

-- 13 de nov de 2025 22:37:07 BRT
INSERT INTO AD_Column (AD_Column_ID,Version,Name,Description,Help,AD_Table_ID,ColumnName,DefaultValue,FieldLength,IsKey,IsParent,IsMandatory,IsTranslated,IsIdentifier,IsEncrypted,AD_Reference_ID,AD_Client_ID,AD_Org_ID,IsActive,Created,CreatedBy,Updated,UpdatedBy,AD_Element_ID,IsUpdateable,IsSelectionColumn,EntityType,IsAlwaysUpdateable,AD_Column_UU,IsToolbarButton) VALUES (1134429,0.0,'Created','Date this record was created','The Created field indicates the date that this record was created.',1120792,'Created','SYSDATE',29,'N','N','Y','N','N','N',16,0,0,'Y',TO_TIMESTAMP('2025-11-13 22:37:06','YYYY-MM-DD HH24:MI:SS'),100,TO_TIMESTAMP('2025-11-13 22:37:06','YYYY-MM-DD HH24:MI:SS'),100,245,'N','N','LBRA','N','33d02494-f956-463e-8b6d-a7036b752b24','N')
;

-- 13 de nov de 2025 22:37:07 BRT
INSERT INTO AD_Column (AD_Column_ID,Version,Name,Description,Help,AD_Table_ID,ColumnName,FieldLength,IsKey,IsParent,IsMandatory,IsTranslated,IsIdentifier,IsEncrypted,AD_Reference_ID,AD_Reference_Value_ID,AD_Client_ID,AD_Org_ID,IsActive,Created,CreatedBy,Updated,UpdatedBy,AD_Element_ID,IsUpdateable,IsSelectionColumn,EntityType,IsAlwaysUpdateable,AD_Column_UU,IsToolbarButton,FKConstraintType) VALUES (1134430,0.0,'Created By','User who created this records','The Created By field indicates the user who created this record.',1120792,'CreatedBy',10,'N','N','Y','N','N','N',18,110,0,0,'Y',TO_TIMESTAMP('2025-11-13 22:37:07','YYYY-MM-DD HH24:MI:SS'),100,TO_TIMESTAMP('2025-11-13 22:37:07','YYYY-MM-DD HH24:MI:SS'),100,246,'N','N','LBRA','N','50b03c75-6b82-4768-8a62-08e701a1e908','N','D')
;

-- 13 de nov de 2025 22:37:10 BRT
INSERT INTO AD_Column (AD_Column_ID,Version,Name,Description,Help,AD_Table_ID,ColumnName,DefaultValue,FieldLength,IsKey,IsParent,IsMandatory,IsTranslated,IsIdentifier,IsEncrypted,AD_Reference_ID,AD_Client_ID,AD_Org_ID,IsActive,Created,CreatedBy,Updated,UpdatedBy,AD_Element_ID,IsUpdateable,IsSelectionColumn,EntityType,IsAlwaysUpdateable,AD_Column_UU,IsToolbarButton) VALUES (1134431,0.0,'Updated','Date this record was updated','The Updated field indicates the date that this record was updated.',1120792,'Updated','SYSDATE',29,'N','N','Y','N','N','N',16,0,0,'Y',TO_TIMESTAMP('2025-11-13 22:37:07','YYYY-MM-DD HH24:MI:SS'),100,TO_TIMESTAMP('2025-11-13 22:37:07','YYYY-MM-DD HH24:MI:SS'),100,607,'N','N','LBRA','N','22bcacd9-e2d9-4893-b456-772c58ee9dd6','N')
;

-- 13 de nov de 2025 22:37:10 BRT
INSERT INTO AD_Column (AD_Column_ID,Version,Name,Description,Help,AD_Table_ID,ColumnName,FieldLength,IsKey,IsParent,IsMandatory,IsTranslated,IsIdentifier,IsEncrypted,AD_Reference_ID,AD_Reference_Value_ID,AD_Client_ID,AD_Org_ID,IsActive,Created,CreatedBy,Updated,UpdatedBy,AD_Element_ID,IsUpdateable,IsSelectionColumn,EntityType,IsAlwaysUpdateable,AD_Column_UU,IsToolbarButton,FKConstraintType) VALUES (1134432,0.0,'Updated By','User who updated this records','The Updated By field indicates the user who updated this record.',1120792,'UpdatedBy',10,'N','N','Y','N','N','N',18,110,0,0,'Y',TO_TIMESTAMP('2025-11-13 22:37:10','YYYY-MM-DD HH24:MI:SS'),100,TO_TIMESTAMP('2025-11-13 22:37:10','YYYY-MM-DD HH24:MI:SS'),100,608,'N','N','LBRA','N','b443bac1-c658-42bf-b297-99468701e994','N','D')
;

-- 13 de nov de 2025 22:37:11 BRT
INSERT INTO AD_Element (AD_Element_ID,AD_Client_ID,AD_Org_ID,IsActive,Created,CreatedBy,Updated,UpdatedBy,ColumnName,Name,PrintName,EntityType,AD_Element_UU) VALUES (1123527,0,0,'Y',TO_TIMESTAMP('2025-11-13 22:37:11','YYYY-MM-DD HH24:MI:SS'),100,TO_TIMESTAMP('2025-11-13 22:37:11','YYYY-MM-DD HH24:MI:SS'),100,'LBR_TaxClass_UU','LBR_TaxClass_UU','LBR_TaxClass_UU','LBRA','a3728e84-65be-42bd-8d98-aef5eeaf9ac7')
;

-- 13 de nov de 2025 22:37:12 BRT
INSERT INTO AD_Column (AD_Column_ID,Version,Name,AD_Table_ID,ColumnName,FieldLength,IsKey,IsParent,IsMandatory,IsTranslated,IsIdentifier,IsEncrypted,AD_Reference_ID,AD_Client_ID,AD_Org_ID,IsActive,Created,CreatedBy,Updated,UpdatedBy,AD_Element_ID,IsUpdateable,IsSelectionColumn,EntityType,IsAlwaysUpdateable,AD_Column_UU,IsToolbarButton) VALUES (1134433,0.0,'LBR_TaxClass_UU',1120792,'LBR_TaxClass_UU',36,'N','N','N','N','N','N',10,0,0,'Y',TO_TIMESTAMP('2025-11-13 22:37:10','YYYY-MM-DD HH24:MI:SS'),100,TO_TIMESTAMP('2025-11-13 22:37:10','YYYY-MM-DD HH24:MI:SS'),100,1123527,'N','N','LBRA','N','a7fb3b42-1136-4003-b1b9-1ffc5ee16b47','N')
;

-- 13 de nov de 2025 22:37:14 BRT
INSERT INTO AD_Column (AD_Column_ID,Version,Name,Description,Help,AD_Table_ID,ColumnName,FieldLength,IsKey,IsParent,IsMandatory,IsTranslated,IsIdentifier,IsEncrypted,AD_Reference_ID,AD_Client_ID,AD_Org_ID,IsActive,Created,CreatedBy,Updated,UpdatedBy,AD_Element_ID,IsUpdateable,IsSelectionColumn,EntityType,IsAlwaysUpdateable,AD_Column_UU,SeqNoSelection,IsToolbarButton) VALUES (1134434,0.0,'Search Key','Search key for the record in the format required - must be unique','A search key allows you a fast method of finding a particular record.
If you leave the search key empty, the system automatically creates a numeric number.  The document sequence used for this fallback number is defined in the "Maintain Sequence" window with the name "DocumentNo_<TableName>", where TableName is the actual name of the table (e.g. C_Order).',1120792,'Value',40,'N','N','Y','N','N','N',10,0,0,'Y',TO_TIMESTAMP('2025-11-13 22:37:12','YYYY-MM-DD HH24:MI:SS'),100,TO_TIMESTAMP('2025-11-13 22:37:12','YYYY-MM-DD HH24:MI:SS'),100,620,'Y','Y','LBRA','N','38b7d94a-0249-4b7f-9bd2-9e673bc0ed4d',10,'N')
;

-- 13 de nov de 2025 22:37:15 BRT
INSERT INTO AD_Column (AD_Column_ID,Version,Name,Description,Help,AD_Table_ID,ColumnName,FieldLength,IsKey,IsParent,IsMandatory,IsTranslated,IsIdentifier,IsEncrypted,AD_Reference_ID,AD_Client_ID,AD_Org_ID,IsActive,Created,CreatedBy,Updated,UpdatedBy,AD_Element_ID,IsUpdateable,IsSelectionColumn,EntityType,IsAlwaysUpdateable,AD_Column_UU,SeqNoSelection,IsToolbarButton) VALUES (1134435,0.0,'Name','Alphanumeric identifier of the entity','The name of an entity (record) is used as an default search option in addition to the search key. The name is up to 60 characters in length.',1120792,'Name',60,'N','N','Y','N','Y','N',10,0,0,'Y',TO_TIMESTAMP('2025-11-13 22:37:14','YYYY-MM-DD HH24:MI:SS'),100,TO_TIMESTAMP('2025-11-13 22:37:14','YYYY-MM-DD HH24:MI:SS'),100,469,'Y','Y','LBRA','N','7f594fc9-adda-4e81-aae5-f2f55332236d',20,'N')
;

-- 13 de nov de 2025 22:37:16 BRT
INSERT INTO AD_Column (AD_Column_ID,Version,Name,AD_Table_ID,ColumnName,FieldLength,IsKey,IsParent,IsMandatory,IsTranslated,IsIdentifier,IsEncrypted,AD_Reference_ID,AD_Client_ID,AD_Org_ID,IsActive,Created,CreatedBy,Updated,UpdatedBy,AD_Element_ID,IsUpdateable,IsSelectionColumn,EntityType,IsAlwaysUpdateable,AD_Column_UU,IsToolbarButton,FKConstraintType) VALUES (1134436,0.0,'Tax Status',1120792,'LBR_TaxStatus_ID',10,'N','N','N','N','N','N',19,0,0,'Y',TO_TIMESTAMP('2025-11-13 22:37:15','YYYY-MM-DD HH24:MI:SS'),100,TO_TIMESTAMP('2025-11-13 22:37:15','YYYY-MM-DD HH24:MI:SS'),100,1106004,'N','N','LBRA','N','ca554ca1-e434-40bf-9462-1d47a1fb7959','N','N')
;

-- 13 de nov de 2025 22:37:27 BRT
UPDATE AD_Table SET AD_Window_ID=1000014,Updated=TO_TIMESTAMP('2025-11-13 22:37:27','YYYY-MM-DD HH24:MI:SS'),UpdatedBy=100 WHERE AD_Table_ID=1120792
;

-- 13 de nov de 2025 22:48:11 BRT
INSERT INTO AD_Process (AD_Process_ID,AD_Client_ID,AD_Org_ID,IsActive,Created,CreatedBy,Updated,UpdatedBy,Name,Description,IsReport,Value,IsDirectPrint,Classname,AccessLevel,EntityType,Statistic_Count,Statistic_Seconds,IsBetaFunctionality,IsServerProcess,ShowHelp,CopyFromProcess,AD_Process_UU,AllowMultipleExecution) VALUES (1120341,0,0,'Y',TO_TIMESTAMP('2025-11-13 22:48:10','YYYY-MM-DD HH24:MI:SS'),100,TO_TIMESTAMP('2025-11-13 22:48:10','YYYY-MM-DD HH24:MI:SS'),100,'Tax Class Update','Update the tax classes and status','N','LBR_TaxClass_Update','N','org.kenos.idempiere.lbr.tax.TaxClassUpdate','3','LBRA',0,0,'N','N','Y','N','5e974097-efa8-4bb7-b36d-28cdf5450599','P')
;

-- 13 de nov de 2025 22:48:45 BRT
INSERT INTO AD_Process_Para (AD_Process_Para_ID,AD_Client_ID,AD_Org_ID,IsActive,Created,CreatedBy,Updated,UpdatedBy,Name,Description,Help,AD_Process_ID,SeqNo,AD_Reference_ID,IsRange,FieldLength,IsMandatory,ColumnName,IsCentrallyMaintained,EntityType,AD_Element_ID,AD_Process_Para_UU,IsEncrypted) VALUES (1120670,0,0,'Y',TO_TIMESTAMP('2025-11-13 22:48:44','YYYY-MM-DD HH24:MI:SS'),100,TO_TIMESTAMP('2025-11-13 22:48:44','YYYY-MM-DD HH24:MI:SS'),100,'File Name','Name of the local file or URL','Name of a file in the local directory space - or URL (file://.., http://.., ftp://..)',1120341,10,39,'N',0,'Y','FileName','Y','LBRA',2295,'04feeae1-e261-422f-b7c7-769ae843e8af','N')
;

-- 13 de nov de 2025 22:52:32 BRT
INSERT INTO AD_Tab (AD_Tab_ID,Name,AD_Window_ID,SeqNo,IsSingleRow,AD_Table_ID,AD_Client_ID,AD_Org_ID,IsActive,Created,CreatedBy,Updated,UpdatedBy,HasTree,IsInfoTab,IsTranslationTab,IsReadOnly,Processing,ImportFields,TabLevel,IsSortTab,EntityType,IsInsertRecord,IsAdvancedTab,AD_Tab_UU,TreeDisplayedOn) VALUES (1120545,'Tax Class',1000014,60,'Y',1120792,0,0,'Y',TO_TIMESTAMP('2025-11-13 22:52:31','YYYY-MM-DD HH24:MI:SS'),100,TO_TIMESTAMP('2025-11-13 22:52:31','YYYY-MM-DD HH24:MI:SS'),100,'N','N','N','N','N','N',2,'N','LBRA','Y','N','eb23681a-e50d-4c2b-b074-fb3843537e8b','B')
;

-- 13 de nov de 2025 22:52:42 BRT
UPDATE AD_Column SET IsParent='Y', IsUpdateable='N',Updated=TO_TIMESTAMP('2025-11-13 22:52:42','YYYY-MM-DD HH24:MI:SS'),UpdatedBy=100 WHERE AD_Column_ID=1134436
;

-- 13 de nov de 2025 22:52:45 BRT
UPDATE AD_Column SET IsUpdateable='N', FKConstraintName='LBRTaxStatus_LBRTaxClass', FKConstraintType='N',Updated=TO_TIMESTAMP('2025-11-13 22:52:45','YYYY-MM-DD HH24:MI:SS'),UpdatedBy=100 WHERE AD_Column_ID=1134436
;

-- 13 de nov de 2025 22:52:45 BRT
INSERT INTO t_alter_column values('lbr_taxclass','LBR_TaxStatus_ID','NUMERIC(10)',null,'NULL')
;

-- 13 de nov de 2025 22:52:45 BRT
ALTER TABLE LBR_TaxClass ADD CONSTRAINT LBRTaxStatus_LBRTaxClass FOREIGN KEY (LBR_TaxStatus_ID) REFERENCES lbr_taxstatus(lbr_taxstatus_id) DEFERRABLE INITIALLY DEFERRED
;

-- 13 de nov de 2025 22:53:07 BRT
UPDATE AD_Tab SET SeqNo=45,Updated=TO_TIMESTAMP('2025-11-13 22:53:07','YYYY-MM-DD HH24:MI:SS'),UpdatedBy=100 WHERE AD_Tab_ID=1120545
;

-- 13 de nov de 2025 22:53:12 BRT
INSERT INTO AD_Field (AD_Field_ID,Name,Description,Help,AD_Tab_ID,AD_Column_ID,IsDisplayed,DisplayLength,SeqNo,IsSameLine,IsHeading,IsFieldOnly,IsEncrypted,AD_Client_ID,AD_Org_ID,IsActive,Created,CreatedBy,Updated,UpdatedBy,IsReadOnly,IsCentrallyMaintained,EntityType,AD_Field_UU,IsDisplayedGrid,ColumnSpan) VALUES (1132313,'Client','Client/Tenant for this installation.','A Client is a company or a legal entity. You cannot share data between Clients. Tenant is a synonym for Client.',1120545,1134426,'Y',10,10,'N','N','N','N',0,0,'Y',TO_TIMESTAMP('2025-11-13 22:53:11','YYYY-MM-DD HH24:MI:SS'),100,TO_TIMESTAMP('2025-11-13 22:53:11','YYYY-MM-DD HH24:MI:SS'),100,'N','Y','LBRA','7dda3d5c-bdf2-46e1-b663-ff4ea4781373','N',2)
;

-- 13 de nov de 2025 22:53:13 BRT
INSERT INTO AD_Field (AD_Field_ID,Name,Description,Help,AD_Tab_ID,AD_Column_ID,IsDisplayed,DisplayLength,SeqNo,IsSameLine,IsHeading,IsFieldOnly,IsEncrypted,AD_Client_ID,AD_Org_ID,IsActive,Created,CreatedBy,Updated,UpdatedBy,IsReadOnly,IsCentrallyMaintained,EntityType,AD_Field_UU,IsAllowCopy,IsDisplayedGrid,SeqNoGrid,XPosition,ColumnSpan) VALUES (1132314,'Organization','Organizational entity within client','An organization is a unit of your client or legal entity - examples are store, department. You can share data between organizations.',1120545,1134427,'Y',10,20,'N','N','N','N',0,0,'Y',TO_TIMESTAMP('2025-11-13 22:53:12','YYYY-MM-DD HH24:MI:SS'),100,TO_TIMESTAMP('2025-11-13 22:53:12','YYYY-MM-DD HH24:MI:SS'),100,'N','Y','LBRA','61c692bc-d56d-4c0a-84b1-728bbdc26ab9','Y','Y',10,4,2)
;

-- 13 de nov de 2025 22:53:14 BRT
INSERT INTO AD_Field (AD_Field_ID,Name,Description,Help,AD_Tab_ID,AD_Column_ID,IsDisplayed,DisplayLength,SeqNo,IsSameLine,IsHeading,IsFieldOnly,IsEncrypted,AD_Client_ID,AD_Org_ID,IsActive,Created,CreatedBy,Updated,UpdatedBy,IsReadOnly,IsCentrallyMaintained,EntityType,AD_Field_UU,IsDisplayedGrid,SeqNoGrid,ColumnSpan) VALUES (1132315,'Search Key','Search key for the record in the format required - must be unique','A search key allows you a fast method of finding a particular record.
If you leave the search key empty, the system automatically creates a numeric number.  The document sequence used for this fallback number is defined in the "Maintain Sequence" window with the name "DocumentNo_<TableName>", where TableName is the actual name of the table (e.g. C_Order).',1120545,1134434,'Y',40,30,'N','N','N','N',0,0,'Y',TO_TIMESTAMP('2025-11-13 22:53:13','YYYY-MM-DD HH24:MI:SS'),100,TO_TIMESTAMP('2025-11-13 22:53:13','YYYY-MM-DD HH24:MI:SS'),100,'N','Y','LBRA','3e05ba62-0f3b-4128-a65f-fa59d34f2565','Y',20,2)
;

-- 13 de nov de 2025 22:53:15 BRT
INSERT INTO AD_Field (AD_Field_ID,Name,Description,Help,AD_Tab_ID,AD_Column_ID,IsDisplayed,DisplayLength,SeqNo,IsSameLine,IsHeading,IsFieldOnly,IsEncrypted,AD_Client_ID,AD_Org_ID,IsActive,Created,CreatedBy,Updated,UpdatedBy,IsReadOnly,IsCentrallyMaintained,EntityType,AD_Field_UU,IsDisplayedGrid,SeqNoGrid,ColumnSpan) VALUES (1132316,'Name','Alphanumeric identifier of the entity','The name of an entity (record) is used as an default search option in addition to the search key. The name is up to 60 characters in length.',1120545,1134435,'Y',60,40,'N','N','N','N',0,0,'Y',TO_TIMESTAMP('2025-11-13 22:53:14','YYYY-MM-DD HH24:MI:SS'),100,TO_TIMESTAMP('2025-11-13 22:53:14','YYYY-MM-DD HH24:MI:SS'),100,'N','Y','LBRA','3479e477-c59f-42b3-b012-2f09f019cb98','Y',30,5)
;

-- 13 de nov de 2025 22:53:16 BRT
INSERT INTO AD_Field (AD_Field_ID,Name,AD_Tab_ID,AD_Column_ID,IsDisplayed,DisplayLength,IsSameLine,IsHeading,IsFieldOnly,IsEncrypted,AD_Client_ID,AD_Org_ID,IsActive,Created,CreatedBy,Updated,UpdatedBy,IsReadOnly,IsCentrallyMaintained,EntityType,AD_Field_UU,IsDisplayedGrid,ColumnSpan) VALUES (1132317,'Tax Class',1120545,1134425,'N',10,'N','N','N','N',0,0,'Y',TO_TIMESTAMP('2025-11-13 22:53:15','YYYY-MM-DD HH24:MI:SS'),100,TO_TIMESTAMP('2025-11-13 22:53:15','YYYY-MM-DD HH24:MI:SS'),100,'N','Y','LBRA','97d69d9a-c85b-4313-a136-3e7ada716c5e','N',2)
;

-- 13 de nov de 2025 22:53:16 BRT
INSERT INTO AD_Field (AD_Field_ID,Name,AD_Tab_ID,AD_Column_ID,IsDisplayed,DisplayLength,IsSameLine,IsHeading,IsFieldOnly,IsEncrypted,AD_Client_ID,AD_Org_ID,IsActive,Created,CreatedBy,Updated,UpdatedBy,IsReadOnly,IsCentrallyMaintained,EntityType,AD_Field_UU,IsDisplayedGrid,ColumnSpan) VALUES (1132318,'LBR_TaxClass_UU',1120545,1134433,'N',36,'N','N','N','N',0,0,'Y',TO_TIMESTAMP('2025-11-13 22:53:16','YYYY-MM-DD HH24:MI:SS'),100,TO_TIMESTAMP('2025-11-13 22:53:16','YYYY-MM-DD HH24:MI:SS'),100,'N','Y','LBRA','45b16f71-6e9b-4ada-bedb-57e5d268f181','N',2)
;

-- 13 de nov de 2025 22:53:17 BRT
INSERT INTO AD_Field (AD_Field_ID,Name,AD_Tab_ID,AD_Column_ID,IsDisplayed,DisplayLength,SeqNo,IsSameLine,IsHeading,IsFieldOnly,IsEncrypted,AD_Client_ID,AD_Org_ID,IsActive,Created,CreatedBy,Updated,UpdatedBy,IsReadOnly,IsCentrallyMaintained,EntityType,AD_Field_UU,IsDisplayedGrid,SeqNoGrid,ColumnSpan) VALUES (1132319,'Tax Status',1120545,1134436,'Y',10,50,'N','N','N','N',0,0,'Y',TO_TIMESTAMP('2025-11-13 22:53:16','YYYY-MM-DD HH24:MI:SS'),100,TO_TIMESTAMP('2025-11-13 22:53:16','YYYY-MM-DD HH24:MI:SS'),100,'N','Y','LBRA','49b42b3e-dd48-46a6-9bf5-7d374b353ee5','Y',40,2)
;

-- 13 de nov de 2025 22:53:18 BRT
INSERT INTO AD_Field (AD_Field_ID,Name,Description,Help,AD_Tab_ID,AD_Column_ID,IsDisplayed,DisplayLength,SeqNo,IsSameLine,IsHeading,IsFieldOnly,IsEncrypted,AD_Client_ID,AD_Org_ID,IsActive,Created,CreatedBy,Updated,UpdatedBy,IsReadOnly,IsCentrallyMaintained,EntityType,AD_Field_UU,IsDisplayedGrid,SeqNoGrid,XPosition,ColumnSpan) VALUES (1132320,'Active','The record is active in the system','There are two methods of making records unavailable in the system: One is to delete the record, the other is to de-activate the record. A de-activated record is not available for selection, but available for reports.
There are two reasons for de-activating and not deleting records:
(1) The system requires the record for audit purposes.
(2) The record is referenced by other records. E.g., you cannot delete a Business Partner, if there are invoices for this partner record existing. You de-activate the Business Partner and prevent that this record is used for future entries.',1120545,1134428,'Y',1,60,'N','N','N','N',0,0,'Y',TO_TIMESTAMP('2025-11-13 22:53:17','YYYY-MM-DD HH24:MI:SS'),100,TO_TIMESTAMP('2025-11-13 22:53:17','YYYY-MM-DD HH24:MI:SS'),100,'N','Y','LBRA','6e40a0cf-d7d7-452e-b23b-50a2848b1163','Y',50,2,2)
;

-- 13 de nov de 2025 23:16:34 BRT
UPDATE AD_Field SET IsDisplayed='Y', SeqNo=40, AD_Reference_Value_ID=NULL, AD_Val_Rule_ID=NULL, XPosition=4, IsToolbarButton=NULL,Updated=TO_TIMESTAMP('2025-11-13 23:16:34','YYYY-MM-DD HH24:MI:SS'),UpdatedBy=100 WHERE AD_Field_ID=1132319
;

-- 13 de nov de 2025 23:16:34 BRT
UPDATE AD_Field SET SeqNo=50, AD_Reference_Value_ID=NULL, AD_Val_Rule_ID=NULL, IsToolbarButton=NULL,Updated=TO_TIMESTAMP('2025-11-13 23:16:34','YYYY-MM-DD HH24:MI:SS'),UpdatedBy=100 WHERE AD_Field_ID=1132316
;

-- 13 de nov de 2025 23:16:34 BRT
UPDATE AD_Field SET SeqNo=0, AD_Reference_Value_ID=NULL, AD_Val_Rule_ID=NULL, IsToolbarButton=NULL,Updated=TO_TIMESTAMP('2025-11-13 23:16:34','YYYY-MM-DD HH24:MI:SS'),UpdatedBy=100 WHERE AD_Field_ID=1132318
;

-- 13 de nov de 2025 23:16:34 BRT
UPDATE AD_Field SET SeqNo=0, AD_Reference_Value_ID=NULL, AD_Val_Rule_ID=NULL, IsToolbarButton=NULL,Updated=TO_TIMESTAMP('2025-11-13 23:16:34','YYYY-MM-DD HH24:MI:SS'),UpdatedBy=100 WHERE AD_Field_ID=1132317
;

-- 13 de nov de 2025 23:16:50 BRT
UPDATE AD_Field SET SeqNoGrid=0,IsDisplayedGrid='N', Updated=statement_timestamp(), UpdatedBy=100 WHERE AD_Field_ID=1132319
;

-- 13 de nov de 2025 23:16:50 BRT
UPDATE AD_Field SET SeqNoGrid=0,IsDisplayedGrid='N', Updated=statement_timestamp(), UpdatedBy=100 WHERE AD_Field_ID=1132314
;

-- 13 de nov de 2025 23:16:50 BRT
UPDATE AD_Field SET SeqNoGrid=10,IsDisplayedGrid='Y', Updated=statement_timestamp(), UpdatedBy=100 WHERE AD_Field_ID=1132315
;

-- 13 de nov de 2025 23:16:50 BRT
UPDATE AD_Field SET SeqNoGrid=20,IsDisplayedGrid='Y', Updated=statement_timestamp(), UpdatedBy=100 WHERE AD_Field_ID=1132316
;

-- 13 de nov de 2025 23:16:50 BRT
UPDATE AD_Field SET SeqNoGrid=30,IsDisplayedGrid='Y', Updated=statement_timestamp(), UpdatedBy=100 WHERE AD_Field_ID=1132320
;

-- 13 de nov de 2025 23:30:48 BRT
INSERT INTO AD_ToolBarButton (AD_Client_ID,AD_Org_ID,Created,CreatedBy,ComponentName,IsActive,AD_ToolBarButton_ID,Name,Updated,UpdatedBy,IsCustomization,AD_ToolBarButton_UU,"action",AD_Tab_ID,AD_Process_ID,DisplayLogic,SeqNo) VALUES (0,0,TO_TIMESTAMP('2025-11-13 23:30:44','YYYY-MM-DD HH24:MI:SS'),100,'LBR_TaxClass_Update','Y',1120033,'LBR_TaxClass_Update',TO_TIMESTAMP('2025-11-13 23:30:44','YYYY-MM-DD HH24:MI:SS'),100,'N','7a3e9a35-af19-4591-bf4c-a4b2f32662cf','W',1000018,1120341,'@lbr_TaxType@=I',10)
;

-- 13 de nov de 2025 23:37:11 BRT
UPDATE AD_Process SET Classname='org.kenos.idempiere.lbr.tax.process.TaxClassUpdate',Updated=TO_TIMESTAMP('2025-11-13 23:37:11','YYYY-MM-DD HH24:MI:SS'),UpdatedBy=100 WHERE AD_Process_ID=1120341
;

-- 13 de nov de 2025 23:37:38 BRT
INSERT INTO LBR_TaxStatus (LBR_TaxStatus_ID,AD_Client_ID,AD_Org_ID,IsActive,Created,CreatedBy,Updated,UpdatedBy,Name,Description,ValidFrom,LBR_TaxName_ID,LBR_TaxStatus_UU) VALUES (20211,0,0,'Y',TO_TIMESTAMP('2025-11-13 23:37:37','YYYY-MM-DD HH24:MI:SS'),100,TO_TIMESTAMP('2025-11-13 23:37:37','YYYY-MM-DD HH24:MI:SS'),100,'000','Tributação integral',TO_TIMESTAMP('2025-11-13','YYYY-MM-DD'),1120015,'583d2795-07cb-4a0b-ab83-6e9a071d97de')
;

-- 13 de nov de 2025 23:37:39 BRT
INSERT INTO LBR_TaxStatus (LBR_TaxStatus_ID,AD_Client_ID,AD_Org_ID,IsActive,Created,CreatedBy,Updated,UpdatedBy,Name,Description,ValidFrom,LBR_TaxName_ID,LBR_TaxStatus_UU) VALUES (20212,0,0,'Y',TO_TIMESTAMP('2025-11-13 23:37:38','YYYY-MM-DD HH24:MI:SS'),100,TO_TIMESTAMP('2025-11-13 23:37:38','YYYY-MM-DD HH24:MI:SS'),100,'010','Tributação com alíquotas uniformes',TO_TIMESTAMP('2025-11-13','YYYY-MM-DD'),1120015,'5a533374-c6a4-4a78-b93c-cfc56d8eec37')
;

-- 13 de nov de 2025 23:37:40 BRT
INSERT INTO LBR_TaxStatus (LBR_TaxStatus_ID,AD_Client_ID,AD_Org_ID,IsActive,Created,CreatedBy,Updated,UpdatedBy,Name,Description,ValidFrom,LBR_TaxName_ID,LBR_TaxStatus_UU) VALUES (20213,0,0,'Y',TO_TIMESTAMP('2025-11-13 23:37:39','YYYY-MM-DD HH24:MI:SS'),100,TO_TIMESTAMP('2025-11-13 23:37:39','YYYY-MM-DD HH24:MI:SS'),100,'011','Tributação com alíquotas uniformes reduzidas',TO_TIMESTAMP('2025-11-13','YYYY-MM-DD'),1120015,'b06313be-67df-4168-8764-2615d1f17a66')
;

-- 13 de nov de 2025 23:37:41 BRT
INSERT INTO LBR_TaxStatus (LBR_TaxStatus_ID,AD_Client_ID,AD_Org_ID,IsActive,Created,CreatedBy,Updated,UpdatedBy,Name,Description,ValidFrom,LBR_TaxName_ID,LBR_TaxStatus_UU) VALUES (20214,0,0,'Y',TO_TIMESTAMP('2025-11-13 23:37:40','YYYY-MM-DD HH24:MI:SS'),100,TO_TIMESTAMP('2025-11-13 23:37:40','YYYY-MM-DD HH24:MI:SS'),100,'200','Alíquota reduzida',TO_TIMESTAMP('2025-11-13','YYYY-MM-DD'),1120015,'afe5199c-c14b-4789-a5a9-f9f3b58c6fce')
;

-- 13 de nov de 2025 23:37:41 BRT
INSERT INTO LBR_TaxStatus (LBR_TaxStatus_ID,AD_Client_ID,AD_Org_ID,IsActive,Created,CreatedBy,Updated,UpdatedBy,Name,Description,ValidFrom,LBR_TaxName_ID,LBR_TaxStatus_UU) VALUES (20215,0,0,'Y',TO_TIMESTAMP('2025-11-13 23:37:41','YYYY-MM-DD HH24:MI:SS'),100,TO_TIMESTAMP('2025-11-13 23:37:41','YYYY-MM-DD HH24:MI:SS'),100,'220','Alíquota fixa',TO_TIMESTAMP('2025-11-13','YYYY-MM-DD'),1120015,'eeadba4c-f8cd-4f3a-bb93-f45c421a248c')
;

-- 13 de nov de 2025 23:37:43 BRT
INSERT INTO LBR_TaxStatus (LBR_TaxStatus_ID,AD_Client_ID,AD_Org_ID,IsActive,Created,CreatedBy,Updated,UpdatedBy,Name,Description,ValidFrom,LBR_TaxName_ID,LBR_TaxStatus_UU) VALUES (20216,0,0,'Y',TO_TIMESTAMP('2025-11-13 23:37:41','YYYY-MM-DD HH24:MI:SS'),100,TO_TIMESTAMP('2025-11-13 23:37:41','YYYY-MM-DD HH24:MI:SS'),100,'221','Alíquota fixa proporcional',TO_TIMESTAMP('2025-11-13','YYYY-MM-DD'),1120015,'f36f24f4-c224-4507-9058-f474cfd3b8b6')
;

-- 13 de nov de 2025 23:37:44 BRT
INSERT INTO LBR_TaxStatus (LBR_TaxStatus_ID,AD_Client_ID,AD_Org_ID,IsActive,Created,CreatedBy,Updated,UpdatedBy,Name,Description,ValidFrom,LBR_TaxName_ID,LBR_TaxStatus_UU) VALUES (20217,0,0,'Y',TO_TIMESTAMP('2025-11-13 23:37:43','YYYY-MM-DD HH24:MI:SS'),100,TO_TIMESTAMP('2025-11-13 23:37:43','YYYY-MM-DD HH24:MI:SS'),100,'222','Redução de Base de Cálculo',TO_TIMESTAMP('2025-11-13','YYYY-MM-DD'),1120015,'ec8fdaa2-08fe-44b2-8f21-5ecb7773a336')
;

-- 13 de nov de 2025 23:37:45 BRT
INSERT INTO LBR_TaxStatus (LBR_TaxStatus_ID,AD_Client_ID,AD_Org_ID,IsActive,Created,CreatedBy,Updated,UpdatedBy,Name,Description,ValidFrom,LBR_TaxName_ID,LBR_TaxStatus_UU) VALUES (20218,0,0,'Y',TO_TIMESTAMP('2025-11-13 23:37:44','YYYY-MM-DD HH24:MI:SS'),100,TO_TIMESTAMP('2025-11-13 23:37:44','YYYY-MM-DD HH24:MI:SS'),100,'400','Isenção',TO_TIMESTAMP('2025-11-13','YYYY-MM-DD'),1120015,'3a077cbf-c2ff-4ae8-8ccb-da18c8ecec0c')
;

-- 13 de nov de 2025 23:37:46 BRT
INSERT INTO LBR_TaxStatus (LBR_TaxStatus_ID,AD_Client_ID,AD_Org_ID,IsActive,Created,CreatedBy,Updated,UpdatedBy,Name,Description,ValidFrom,LBR_TaxName_ID,LBR_TaxStatus_UU) VALUES (20219,0,0,'Y',TO_TIMESTAMP('2025-11-13 23:37:45','YYYY-MM-DD HH24:MI:SS'),100,TO_TIMESTAMP('2025-11-13 23:37:45','YYYY-MM-DD HH24:MI:SS'),100,'410','Imunidade e não incidência',TO_TIMESTAMP('2025-11-13','YYYY-MM-DD'),1120015,'0a0818fc-5baa-458c-85c8-b7c12c363cdc')
;

-- 13 de nov de 2025 23:37:46 BRT
INSERT INTO LBR_TaxStatus (LBR_TaxStatus_ID,AD_Client_ID,AD_Org_ID,IsActive,Created,CreatedBy,Updated,UpdatedBy,Name,Description,ValidFrom,LBR_TaxName_ID,LBR_TaxStatus_UU) VALUES (20220,0,0,'Y',TO_TIMESTAMP('2025-11-13 23:37:46','YYYY-MM-DD HH24:MI:SS'),100,TO_TIMESTAMP('2025-11-13 23:37:46','YYYY-MM-DD HH24:MI:SS'),100,'510','Diferimento',TO_TIMESTAMP('2025-11-13','YYYY-MM-DD'),1120015,'a3468452-9690-442e-a407-04d00317616d')
;

-- 13 de nov de 2025 23:37:47 BRT
INSERT INTO LBR_TaxStatus (LBR_TaxStatus_ID,AD_Client_ID,AD_Org_ID,IsActive,Created,CreatedBy,Updated,UpdatedBy,Name,Description,ValidFrom,LBR_TaxName_ID,LBR_TaxStatus_UU) VALUES (20221,0,0,'Y',TO_TIMESTAMP('2025-11-13 23:37:46','YYYY-MM-DD HH24:MI:SS'),100,TO_TIMESTAMP('2025-11-13 23:37:46','YYYY-MM-DD HH24:MI:SS'),100,'515','Diferimento com redução de alíquota',TO_TIMESTAMP('2025-11-13','YYYY-MM-DD'),1120015,'b9729df3-4eac-41b3-af5f-7c7a164d9883')
;

-- 13 de nov de 2025 23:37:48 BRT
INSERT INTO LBR_TaxStatus (LBR_TaxStatus_ID,AD_Client_ID,AD_Org_ID,IsActive,Created,CreatedBy,Updated,UpdatedBy,Name,Description,ValidFrom,LBR_TaxName_ID,LBR_TaxStatus_UU) VALUES (20222,0,0,'Y',TO_TIMESTAMP('2025-11-13 23:37:47','YYYY-MM-DD HH24:MI:SS'),100,TO_TIMESTAMP('2025-11-13 23:37:47','YYYY-MM-DD HH24:MI:SS'),100,'550','Suspensão',TO_TIMESTAMP('2025-11-13','YYYY-MM-DD'),1120015,'65818f78-43ce-4e15-825a-32567eb2c15a')
;

-- 13 de nov de 2025 23:37:49 BRT
INSERT INTO LBR_TaxStatus (LBR_TaxStatus_ID,AD_Client_ID,AD_Org_ID,IsActive,Created,CreatedBy,Updated,UpdatedBy,Name,Description,ValidFrom,LBR_TaxName_ID,LBR_TaxStatus_UU) VALUES (20223,0,0,'Y',TO_TIMESTAMP('2025-11-13 23:37:48','YYYY-MM-DD HH24:MI:SS'),100,TO_TIMESTAMP('2025-11-13 23:37:48','YYYY-MM-DD HH24:MI:SS'),100,'620','Tributação Monofásica',TO_TIMESTAMP('2025-11-13','YYYY-MM-DD'),1120015,'cd640f88-7d7c-4007-b743-c516be40bd0e')
;

-- 13 de nov de 2025 23:37:50 BRT
INSERT INTO LBR_TaxStatus (LBR_TaxStatus_ID,AD_Client_ID,AD_Org_ID,IsActive,Created,CreatedBy,Updated,UpdatedBy,Name,Description,ValidFrom,LBR_TaxName_ID,LBR_TaxStatus_UU) VALUES (20224,0,0,'Y',TO_TIMESTAMP('2025-11-13 23:37:49','YYYY-MM-DD HH24:MI:SS'),100,TO_TIMESTAMP('2025-11-13 23:37:49','YYYY-MM-DD HH24:MI:SS'),100,'800','Transferência de crédito',TO_TIMESTAMP('2025-11-13','YYYY-MM-DD'),1120015,'79b4ae07-0af2-472c-bfc0-3f7cdc66ce9f')
;

-- 13 de nov de 2025 23:37:51 BRT
INSERT INTO LBR_TaxStatus (LBR_TaxStatus_ID,AD_Client_ID,AD_Org_ID,IsActive,Created,CreatedBy,Updated,UpdatedBy,Name,Description,ValidFrom,LBR_TaxName_ID,LBR_TaxStatus_UU) VALUES (20225,0,0,'Y',TO_TIMESTAMP('2025-11-13 23:37:50','YYYY-MM-DD HH24:MI:SS'),100,TO_TIMESTAMP('2025-11-13 23:37:50','YYYY-MM-DD HH24:MI:SS'),100,'810','Ajuste de IBS na ZFM',TO_TIMESTAMP('2025-11-13','YYYY-MM-DD'),1120015,'e4a943e1-c1f6-4d5f-b2ba-e65323ad54ee')
;

-- 13 de nov de 2025 23:37:51 BRT
INSERT INTO LBR_TaxStatus (LBR_TaxStatus_ID,AD_Client_ID,AD_Org_ID,IsActive,Created,CreatedBy,Updated,UpdatedBy,Name,Description,ValidFrom,LBR_TaxName_ID,LBR_TaxStatus_UU) VALUES (20226,0,0,'Y',TO_TIMESTAMP('2025-11-13 23:37:51','YYYY-MM-DD HH24:MI:SS'),100,TO_TIMESTAMP('2025-11-13 23:37:51','YYYY-MM-DD HH24:MI:SS'),100,'811','Ajustes',TO_TIMESTAMP('2025-11-13','YYYY-MM-DD'),1120015,'b184efa7-0d9a-4aaa-a57e-c11e63e31406')
;

-- 13 de nov de 2025 23:37:52 BRT
INSERT INTO LBR_TaxStatus (LBR_TaxStatus_ID,AD_Client_ID,AD_Org_ID,IsActive,Created,CreatedBy,Updated,UpdatedBy,Name,Description,ValidFrom,LBR_TaxName_ID,LBR_TaxStatus_UU) VALUES (20227,0,0,'Y',TO_TIMESTAMP('2025-11-13 23:37:51','YYYY-MM-DD HH24:MI:SS'),100,TO_TIMESTAMP('2025-11-13 23:37:51','YYYY-MM-DD HH24:MI:SS'),100,'820','Tributação em declaração de regime específico',TO_TIMESTAMP('2025-11-13','YYYY-MM-DD'),1120015,'45645c74-f083-4075-beee-ac7923bdb1bb')
;

-- 13 de nov de 2025 23:37:53 BRT
INSERT INTO LBR_TaxStatus (LBR_TaxStatus_ID,AD_Client_ID,AD_Org_ID,IsActive,Created,CreatedBy,Updated,UpdatedBy,Name,Description,ValidFrom,LBR_TaxName_ID,LBR_TaxStatus_UU) VALUES (20228,0,0,'Y',TO_TIMESTAMP('2025-11-13 23:37:52','YYYY-MM-DD HH24:MI:SS'),100,TO_TIMESTAMP('2025-11-13 23:37:52','YYYY-MM-DD HH24:MI:SS'),100,'830','Exclusão da Base de Cálculo',TO_TIMESTAMP('2025-11-13','YYYY-MM-DD'),1120015,'6954e774-81c0-4ff6-81c2-a32afd926210')
;

-- 14 de nov de 2025 11:02:08 BRT
UPDATE AD_Table SET AccessLevel='6',Updated=TO_TIMESTAMP('2025-11-14 11:02:08','YYYY-MM-DD HH24:MI:SS'),UpdatedBy=100 WHERE AD_Table_ID=1120792
;

-- 14 de nov de 2025 11:05:12 BRT
INSERT INTO LBR_TaxClass (LBR_TaxClass_ID,AD_Client_ID,AD_Org_ID,IsActive,Created,CreatedBy,Updated,UpdatedBy,LBR_TaxClass_UU,Value,Name,LBR_TaxStatus_ID) VALUES (1120000,0,0,'Y',TO_TIMESTAMP('2025-11-14 11:05:10','YYYY-MM-DD HH24:MI:SS'),100,TO_TIMESTAMP('2025-11-14 11:05:10','YYYY-MM-DD HH24:MI:SS'),100,'3ad9d849-56f8-4ecd-af72-0da36a526a8e','000001','Situações tributadas integralmente pelo IBS e CBS.',20211)
;

-- 14 de nov de 2025 11:05:12 BRT
INSERT INTO LBR_TaxClass (LBR_TaxClass_ID,AD_Client_ID,AD_Org_ID,IsActive,Created,CreatedBy,Updated,UpdatedBy,LBR_TaxClass_UU,Value,Name,LBR_TaxStatus_ID) VALUES (1120001,0,0,'Y',TO_TIMESTAMP('2025-11-14 11:05:12','YYYY-MM-DD HH24:MI:SS'),100,TO_TIMESTAMP('2025-11-14 11:05:12','YYYY-MM-DD HH24:MI:SS'),100,'4bd70c61-862b-498c-8bc9-3ac021655d98','000002','Exploração de via, observado o art. 11 da Lei Complementar n',20211)
;

-- 14 de nov de 2025 11:05:12 BRT
INSERT INTO LBR_TaxClass (LBR_TaxClass_ID,AD_Client_ID,AD_Org_ID,IsActive,Created,CreatedBy,Updated,UpdatedBy,LBR_TaxClass_UU,Value,Name,LBR_TaxStatus_ID) VALUES (1120002,0,0,'Y',TO_TIMESTAMP('2025-11-14 11:05:12','YYYY-MM-DD HH24:MI:SS'),100,TO_TIMESTAMP('2025-11-14 11:05:12','YYYY-MM-DD HH24:MI:SS'),100,'9d4e5992-2af7-45d8-b282-6f865fcb2d53','000003','Regime automotivo - projetos incentivados, observado o art. ',20211)
;

-- 14 de nov de 2025 11:05:13 BRT
INSERT INTO LBR_TaxClass (LBR_TaxClass_ID,AD_Client_ID,AD_Org_ID,IsActive,Created,CreatedBy,Updated,UpdatedBy,LBR_TaxClass_UU,Value,Name,LBR_TaxStatus_ID) VALUES (1120003,0,0,'Y',TO_TIMESTAMP('2025-11-14 11:05:12','YYYY-MM-DD HH24:MI:SS'),100,TO_TIMESTAMP('2025-11-14 11:05:12','YYYY-MM-DD HH24:MI:SS'),100,'9b556989-a7f5-4c8e-90e8-1dae7ca41db2','000004','Regime automotivo - projetos incentivados, observado o art. ',20211)
;

-- 14 de nov de 2025 11:05:13 BRT
INSERT INTO LBR_TaxClass (LBR_TaxClass_ID,AD_Client_ID,AD_Org_ID,IsActive,Created,CreatedBy,Updated,UpdatedBy,LBR_TaxClass_UU,Value,Name,LBR_TaxStatus_ID) VALUES (1120004,0,0,'Y',TO_TIMESTAMP('2025-11-14 11:05:13','YYYY-MM-DD HH24:MI:SS'),100,TO_TIMESTAMP('2025-11-14 11:05:13','YYYY-MM-DD HH24:MI:SS'),100,'c99e8cbd-3917-4358-9125-d469d2f49ea8','010001','Operações do FGTS não realizadas pela Caixa Econômica Federa',20212)
;

-- 14 de nov de 2025 11:05:13 BRT
INSERT INTO LBR_TaxClass (LBR_TaxClass_ID,AD_Client_ID,AD_Org_ID,IsActive,Created,CreatedBy,Updated,UpdatedBy,LBR_TaxClass_UU,Value,Name,LBR_TaxStatus_ID) VALUES (1120005,0,0,'Y',TO_TIMESTAMP('2025-11-14 11:05:13','YYYY-MM-DD HH24:MI:SS'),100,TO_TIMESTAMP('2025-11-14 11:05:13','YYYY-MM-DD HH24:MI:SS'),100,'5b431596-10ef-4f0d-a5fc-88776984cded','010002','Operações do serviço financeiro',20212)
;

-- 14 de nov de 2025 11:05:14 BRT
INSERT INTO LBR_TaxClass (LBR_TaxClass_ID,AD_Client_ID,AD_Org_ID,IsActive,Created,CreatedBy,Updated,UpdatedBy,LBR_TaxClass_UU,Value,Name,LBR_TaxStatus_ID) VALUES (1120006,0,0,'Y',TO_TIMESTAMP('2025-11-14 11:05:13','YYYY-MM-DD HH24:MI:SS'),100,TO_TIMESTAMP('2025-11-14 11:05:13','YYYY-MM-DD HH24:MI:SS'),100,'958eab66-efd1-43eb-abd0-02f560af1eea','011001','Planos de assistência funerária, observado o art. 236 da Lei',20213)
;

-- 14 de nov de 2025 11:05:14 BRT
INSERT INTO LBR_TaxClass (LBR_TaxClass_ID,AD_Client_ID,AD_Org_ID,IsActive,Created,CreatedBy,Updated,UpdatedBy,LBR_TaxClass_UU,Value,Name,LBR_TaxStatus_ID) VALUES (1120007,0,0,'Y',TO_TIMESTAMP('2025-11-14 11:05:14','YYYY-MM-DD HH24:MI:SS'),100,TO_TIMESTAMP('2025-11-14 11:05:14','YYYY-MM-DD HH24:MI:SS'),100,'30fca93c-e3e4-4760-979c-77bcbc9bad48','011002','Planos de assistência à saúde, observado o art. 237 da Lei C',20213)
;

-- 14 de nov de 2025 11:05:15 BRT
INSERT INTO LBR_TaxClass (LBR_TaxClass_ID,AD_Client_ID,AD_Org_ID,IsActive,Created,CreatedBy,Updated,UpdatedBy,LBR_TaxClass_UU,Value,Name,LBR_TaxStatus_ID) VALUES (1120008,0,0,'Y',TO_TIMESTAMP('2025-11-14 11:05:14','YYYY-MM-DD HH24:MI:SS'),100,TO_TIMESTAMP('2025-11-14 11:05:14','YYYY-MM-DD HH24:MI:SS'),100,'6d4b6f5e-1b52-4c94-8511-b8ae0a58fe85','011003','Intermediação de planos de assistência à saúde, observado o ',20213)
;

-- 14 de nov de 2025 11:05:15 BRT
INSERT INTO LBR_TaxClass (LBR_TaxClass_ID,AD_Client_ID,AD_Org_ID,IsActive,Created,CreatedBy,Updated,UpdatedBy,LBR_TaxClass_UU,Value,Name,LBR_TaxStatus_ID) VALUES (1120009,0,0,'Y',TO_TIMESTAMP('2025-11-14 11:05:15','YYYY-MM-DD HH24:MI:SS'),100,TO_TIMESTAMP('2025-11-14 11:05:15','YYYY-MM-DD HH24:MI:SS'),100,'b5fe07f8-cce6-42c2-bc1f-85d8ed8ef2f3','011004','Concursos e prognósticos, observado o art. 246 da Lei Comple',20213)
;

-- 14 de nov de 2025 11:05:15 BRT
INSERT INTO LBR_TaxClass (LBR_TaxClass_ID,AD_Client_ID,AD_Org_ID,IsActive,Created,CreatedBy,Updated,UpdatedBy,LBR_TaxClass_UU,Value,Name,LBR_TaxStatus_ID) VALUES (1120010,0,0,'Y',TO_TIMESTAMP('2025-11-14 11:05:15','YYYY-MM-DD HH24:MI:SS'),100,TO_TIMESTAMP('2025-11-14 11:05:15','YYYY-MM-DD HH24:MI:SS'),100,'9e5c6c32-540a-4916-a053-77bd76de7ee3','011005','Planos de assistência à saúde de animais domésticos, observa',20213)
;

-- 14 de nov de 2025 11:05:16 BRT
INSERT INTO LBR_TaxClass (LBR_TaxClass_ID,AD_Client_ID,AD_Org_ID,IsActive,Created,CreatedBy,Updated,UpdatedBy,LBR_TaxClass_UU,Value,Name,LBR_TaxStatus_ID) VALUES (1120011,0,0,'Y',TO_TIMESTAMP('2025-11-14 11:05:15','YYYY-MM-DD HH24:MI:SS'),100,TO_TIMESTAMP('2025-11-14 11:05:15','YYYY-MM-DD HH24:MI:SS'),100,'9d6b5f2f-5e29-4d1e-8933-927434b2c3b8','200001','Aquisições de máquinas, de aparelhos, de instrumentos, de eq',20214)
;

-- 14 de nov de 2025 11:05:16 BRT
INSERT INTO LBR_TaxClass (LBR_TaxClass_ID,AD_Client_ID,AD_Org_ID,IsActive,Created,CreatedBy,Updated,UpdatedBy,LBR_TaxClass_UU,Value,Name,LBR_TaxStatus_ID) VALUES (1120012,0,0,'Y',TO_TIMESTAMP('2025-11-14 11:05:16','YYYY-MM-DD HH24:MI:SS'),100,TO_TIMESTAMP('2025-11-14 11:05:16','YYYY-MM-DD HH24:MI:SS'),100,'772ed08f-8c8f-41a0-934d-2af0f6854aa7','200002','Fornecimento ou importação de tratores, máquinas e implement',20214)
;

-- 14 de nov de 2025 11:05:16 BRT
INSERT INTO LBR_TaxClass (LBR_TaxClass_ID,AD_Client_ID,AD_Org_ID,IsActive,Created,CreatedBy,Updated,UpdatedBy,LBR_TaxClass_UU,Value,Name,LBR_TaxStatus_ID) VALUES (1120013,0,0,'Y',TO_TIMESTAMP('2025-11-14 11:05:16','YYYY-MM-DD HH24:MI:SS'),100,TO_TIMESTAMP('2025-11-14 11:05:16','YYYY-MM-DD HH24:MI:SS'),100,'4012b429-2967-4e24-98e7-af02d1e0cdb8','200003','Vendas de produtos destinados à alimentação humana relaciona',20214)
;

-- 14 de nov de 2025 11:05:17 BRT
INSERT INTO LBR_TaxClass (LBR_TaxClass_ID,AD_Client_ID,AD_Org_ID,IsActive,Created,CreatedBy,Updated,UpdatedBy,LBR_TaxClass_UU,Value,Name,LBR_TaxStatus_ID) VALUES (1120014,0,0,'Y',TO_TIMESTAMP('2025-11-14 11:05:16','YYYY-MM-DD HH24:MI:SS'),100,TO_TIMESTAMP('2025-11-14 11:05:16','YYYY-MM-DD HH24:MI:SS'),100,'dc9aa0f6-0e7c-4192-8ca8-7db9ae2288aa','200004','Venda de dispositivos médicos com a especificação das respec',20214)
;

-- 14 de nov de 2025 11:05:17 BRT
INSERT INTO LBR_TaxClass (LBR_TaxClass_ID,AD_Client_ID,AD_Org_ID,IsActive,Created,CreatedBy,Updated,UpdatedBy,LBR_TaxClass_UU,Value,Name,LBR_TaxStatus_ID) VALUES (1120015,0,0,'Y',TO_TIMESTAMP('2025-11-14 11:05:17','YYYY-MM-DD HH24:MI:SS'),100,TO_TIMESTAMP('2025-11-14 11:05:17','YYYY-MM-DD HH24:MI:SS'),100,'85883fee-9f33-40b7-b2e3-2bb4a8d58e63','200005','Venda de dispositivos médicos com a especificação das respec',20214)
;

-- 14 de nov de 2025 11:05:17 BRT
INSERT INTO LBR_TaxClass (LBR_TaxClass_ID,AD_Client_ID,AD_Org_ID,IsActive,Created,CreatedBy,Updated,UpdatedBy,LBR_TaxClass_UU,Value,Name,LBR_TaxStatus_ID) VALUES (1120016,0,0,'Y',TO_TIMESTAMP('2025-11-14 11:05:17','YYYY-MM-DD HH24:MI:SS'),100,TO_TIMESTAMP('2025-11-14 11:05:17','YYYY-MM-DD HH24:MI:SS'),100,'0988b57d-fee2-4855-bbb8-00a5315cd005','200006','Situação de emergência de saúde pública reconhecida pelo Pod',20214)
;

-- 14 de nov de 2025 11:05:18 BRT
INSERT INTO LBR_TaxClass (LBR_TaxClass_ID,AD_Client_ID,AD_Org_ID,IsActive,Created,CreatedBy,Updated,UpdatedBy,LBR_TaxClass_UU,Value,Name,LBR_TaxStatus_ID) VALUES (1120017,0,0,'Y',TO_TIMESTAMP('2025-11-14 11:05:17','YYYY-MM-DD HH24:MI:SS'),100,TO_TIMESTAMP('2025-11-14 11:05:17','YYYY-MM-DD HH24:MI:SS'),100,'cdcdcff5-d26e-468c-b0cd-759ea0e24043','200007','Fornecimento dos dispositivos de acessibilidade próprios par',20214)
;

-- 14 de nov de 2025 11:05:18 BRT
INSERT INTO LBR_TaxClass (LBR_TaxClass_ID,AD_Client_ID,AD_Org_ID,IsActive,Created,CreatedBy,Updated,UpdatedBy,LBR_TaxClass_UU,Value,Name,LBR_TaxStatus_ID) VALUES (1120018,0,0,'Y',TO_TIMESTAMP('2025-11-14 11:05:18','YYYY-MM-DD HH24:MI:SS'),100,TO_TIMESTAMP('2025-11-14 11:05:18','YYYY-MM-DD HH24:MI:SS'),100,'c4681f84-3316-4fb0-b752-a6605e84f245','200008','Fornecimento dos dispositivos de acessibilidade próprios par',20214)
;

-- 14 de nov de 2025 11:05:18 BRT
INSERT INTO LBR_TaxClass (LBR_TaxClass_ID,AD_Client_ID,AD_Org_ID,IsActive,Created,CreatedBy,Updated,UpdatedBy,LBR_TaxClass_UU,Value,Name,LBR_TaxStatus_ID) VALUES (1120019,0,0,'Y',TO_TIMESTAMP('2025-11-14 11:05:18','YYYY-MM-DD HH24:MI:SS'),100,TO_TIMESTAMP('2025-11-14 11:05:18','YYYY-MM-DD HH24:MI:SS'),100,'de0e1dc9-b5af-4e3c-85d5-38bb6e65975d','200009','Fornecimento dos medicamentos relacionados no Anexo XIV da L',20214)
;

-- 14 de nov de 2025 11:05:19 BRT
INSERT INTO LBR_TaxClass (LBR_TaxClass_ID,AD_Client_ID,AD_Org_ID,IsActive,Created,CreatedBy,Updated,UpdatedBy,LBR_TaxClass_UU,Value,Name,LBR_TaxStatus_ID) VALUES (1120020,0,0,'Y',TO_TIMESTAMP('2025-11-14 11:05:18','YYYY-MM-DD HH24:MI:SS'),100,TO_TIMESTAMP('2025-11-14 11:05:18','YYYY-MM-DD HH24:MI:SS'),100,'3aacd339-aec0-49ed-82fe-20975678004f','200010','Fornecimento dos medicamentos registrados na Anvisa, quando ',20214)
;

-- 14 de nov de 2025 11:05:19 BRT
INSERT INTO LBR_TaxClass (LBR_TaxClass_ID,AD_Client_ID,AD_Org_ID,IsActive,Created,CreatedBy,Updated,UpdatedBy,LBR_TaxClass_UU,Value,Name,LBR_TaxStatus_ID) VALUES (1120021,0,0,'Y',TO_TIMESTAMP('2025-11-14 11:05:19','YYYY-MM-DD HH24:MI:SS'),100,TO_TIMESTAMP('2025-11-14 11:05:19','YYYY-MM-DD HH24:MI:SS'),100,'eb85e2cf-9f37-4ebc-bf6c-45bcb71e6b61','200011','Fornecimento das composições para nutrição enteral e parente',20214)
;

-- 14 de nov de 2025 11:05:19 BRT
INSERT INTO LBR_TaxClass (LBR_TaxClass_ID,AD_Client_ID,AD_Org_ID,IsActive,Created,CreatedBy,Updated,UpdatedBy,LBR_TaxClass_UU,Value,Name,LBR_TaxStatus_ID) VALUES (1120022,0,0,'Y',TO_TIMESTAMP('2025-11-14 11:05:19','YYYY-MM-DD HH24:MI:SS'),100,TO_TIMESTAMP('2025-11-14 11:05:19','YYYY-MM-DD HH24:MI:SS'),100,'574e4ad5-32b5-4ff7-86fa-5fb4f14ad7bc','200012','Situação de emergência de saúde pública reconhecida pelo Pod',20214)
;

-- 14 de nov de 2025 11:05:20 BRT
INSERT INTO LBR_TaxClass (LBR_TaxClass_ID,AD_Client_ID,AD_Org_ID,IsActive,Created,CreatedBy,Updated,UpdatedBy,LBR_TaxClass_UU,Value,Name,LBR_TaxStatus_ID) VALUES (1120023,0,0,'Y',TO_TIMESTAMP('2025-11-14 11:05:19','YYYY-MM-DD HH24:MI:SS'),100,TO_TIMESTAMP('2025-11-14 11:05:19','YYYY-MM-DD HH24:MI:SS'),100,'2483b165-e04e-4167-b01a-20bf5583ede4','200013','Fornecimento de tampões higiênicos, absorventes higiênicos i',20214)
;

-- 14 de nov de 2025 11:05:20 BRT
INSERT INTO LBR_TaxClass (LBR_TaxClass_ID,AD_Client_ID,AD_Org_ID,IsActive,Created,CreatedBy,Updated,UpdatedBy,LBR_TaxClass_UU,Value,Name,LBR_TaxStatus_ID) VALUES (1120024,0,0,'Y',TO_TIMESTAMP('2025-11-14 11:05:20','YYYY-MM-DD HH24:MI:SS'),100,TO_TIMESTAMP('2025-11-14 11:05:20','YYYY-MM-DD HH24:MI:SS'),100,'284b8aa3-892e-4f38-8041-673cd0e27cea','200014','Fornecimento dos produtos hortícolas, frutas e ovos, relacio',20214)
;

-- 14 de nov de 2025 11:05:20 BRT
INSERT INTO LBR_TaxClass (LBR_TaxClass_ID,AD_Client_ID,AD_Org_ID,IsActive,Created,CreatedBy,Updated,UpdatedBy,LBR_TaxClass_UU,Value,Name,LBR_TaxStatus_ID) VALUES (1120025,0,0,'Y',TO_TIMESTAMP('2025-11-14 11:05:20','YYYY-MM-DD HH24:MI:SS'),100,TO_TIMESTAMP('2025-11-14 11:05:20','YYYY-MM-DD HH24:MI:SS'),100,'3acdedee-f490-4ee0-b6be-3a821bd66eb2','200015','Venda de automóveis de passageiros de fabricação nacional de',20214)
;

-- 14 de nov de 2025 11:05:21 BRT
INSERT INTO LBR_TaxClass (LBR_TaxClass_ID,AD_Client_ID,AD_Org_ID,IsActive,Created,CreatedBy,Updated,UpdatedBy,LBR_TaxClass_UU,Value,Name,LBR_TaxStatus_ID) VALUES (1120026,0,0,'Y',TO_TIMESTAMP('2025-11-14 11:05:20','YYYY-MM-DD HH24:MI:SS'),100,TO_TIMESTAMP('2025-11-14 11:05:20','YYYY-MM-DD HH24:MI:SS'),100,'bcd7b54f-ef44-49a2-8b06-b215910d2a5b','200016','Prestação de serviços de pesquisa e desenvolvimento por Inst',20214)
;

-- 14 de nov de 2025 11:05:21 BRT
INSERT INTO LBR_TaxClass (LBR_TaxClass_ID,AD_Client_ID,AD_Org_ID,IsActive,Created,CreatedBy,Updated,UpdatedBy,LBR_TaxClass_UU,Value,Name,LBR_TaxStatus_ID) VALUES (1120027,0,0,'Y',TO_TIMESTAMP('2025-11-14 11:05:21','YYYY-MM-DD HH24:MI:SS'),100,TO_TIMESTAMP('2025-11-14 11:05:21','YYYY-MM-DD HH24:MI:SS'),100,'68bdf5c9-8ead-4a9d-bf24-2f870ca2f62d','200017','Operações relacionadas ao FGTS, considerando aquelas necessá',20214)
;

-- 14 de nov de 2025 11:05:21 BRT
INSERT INTO LBR_TaxClass (LBR_TaxClass_ID,AD_Client_ID,AD_Org_ID,IsActive,Created,CreatedBy,Updated,UpdatedBy,LBR_TaxClass_UU,Value,Name,LBR_TaxStatus_ID) VALUES (1120028,0,0,'Y',TO_TIMESTAMP('2025-11-14 11:05:21','YYYY-MM-DD HH24:MI:SS'),100,TO_TIMESTAMP('2025-11-14 11:05:21','YYYY-MM-DD HH24:MI:SS'),100,'494550f7-05bd-4157-9bdc-64f6ceef8e49','200018','Operações de resseguro e retrocessão ficam sujeitas à incidê',20214)
;

-- 14 de nov de 2025 11:05:22 BRT
INSERT INTO LBR_TaxClass (LBR_TaxClass_ID,AD_Client_ID,AD_Org_ID,IsActive,Created,CreatedBy,Updated,UpdatedBy,LBR_TaxClass_UU,Value,Name,LBR_TaxStatus_ID) VALUES (1120029,0,0,'Y',TO_TIMESTAMP('2025-11-14 11:05:21','YYYY-MM-DD HH24:MI:SS'),100,TO_TIMESTAMP('2025-11-14 11:05:21','YYYY-MM-DD HH24:MI:SS'),100,'0ed47793-26c0-420d-8090-b92728150e29','200019','Importador dos serviços financeiros seja contribuinte que re',20214)
;

-- 14 de nov de 2025 11:05:22 BRT
INSERT INTO LBR_TaxClass (LBR_TaxClass_ID,AD_Client_ID,AD_Org_ID,IsActive,Created,CreatedBy,Updated,UpdatedBy,LBR_TaxClass_UU,Value,Name,LBR_TaxStatus_ID) VALUES (1120030,0,0,'Y',TO_TIMESTAMP('2025-11-14 11:05:22','YYYY-MM-DD HH24:MI:SS'),100,TO_TIMESTAMP('2025-11-14 11:05:22','YYYY-MM-DD HH24:MI:SS'),100,'6e9fde1d-3a9c-40b0-ad8b-db7aa65d400e','200020','Operação praticada por sociedades cooperativas optantes por ',20214)
;

-- 14 de nov de 2025 11:05:22 BRT
INSERT INTO LBR_TaxClass (LBR_TaxClass_ID,AD_Client_ID,AD_Org_ID,IsActive,Created,CreatedBy,Updated,UpdatedBy,LBR_TaxClass_UU,Value,Name,LBR_TaxStatus_ID) VALUES (1120031,0,0,'Y',TO_TIMESTAMP('2025-11-14 11:05:22','YYYY-MM-DD HH24:MI:SS'),100,TO_TIMESTAMP('2025-11-14 11:05:22','YYYY-MM-DD HH24:MI:SS'),100,'f381402f-4c52-4714-a79d-fe8e8796517a','200021','Serviços de transporte público coletivo de passageiros ferro',20214)
;

-- 14 de nov de 2025 11:05:23 BRT
INSERT INTO LBR_TaxClass (LBR_TaxClass_ID,AD_Client_ID,AD_Org_ID,IsActive,Created,CreatedBy,Updated,UpdatedBy,LBR_TaxClass_UU,Value,Name,LBR_TaxStatus_ID) VALUES (1120032,0,0,'Y',TO_TIMESTAMP('2025-11-14 11:05:22','YYYY-MM-DD HH24:MI:SS'),100,TO_TIMESTAMP('2025-11-14 11:05:22','YYYY-MM-DD HH24:MI:SS'),100,'6046a7f3-5e29-4171-ae99-49d42ec8636a','200022','Operação originada fora da Zona Franca de Manaus que destine',20214)
;

-- 14 de nov de 2025 11:05:23 BRT
INSERT INTO LBR_TaxClass (LBR_TaxClass_ID,AD_Client_ID,AD_Org_ID,IsActive,Created,CreatedBy,Updated,UpdatedBy,LBR_TaxClass_UU,Value,Name,LBR_TaxStatus_ID) VALUES (1120033,0,0,'Y',TO_TIMESTAMP('2025-11-14 11:05:23','YYYY-MM-DD HH24:MI:SS'),100,TO_TIMESTAMP('2025-11-14 11:05:23','YYYY-MM-DD HH24:MI:SS'),100,'db50733c-0b17-4677-a7bc-54e6c9871740','200023','Operação realizada por indústria incentivada que destine bem',20214)
;

-- 14 de nov de 2025 11:05:23 BRT
INSERT INTO LBR_TaxClass (LBR_TaxClass_ID,AD_Client_ID,AD_Org_ID,IsActive,Created,CreatedBy,Updated,UpdatedBy,LBR_TaxClass_UU,Value,Name,LBR_TaxStatus_ID) VALUES (1120034,0,0,'Y',TO_TIMESTAMP('2025-11-14 11:05:23','YYYY-MM-DD HH24:MI:SS'),100,TO_TIMESTAMP('2025-11-14 11:05:23','YYYY-MM-DD HH24:MI:SS'),100,'b547b7a8-9c5c-43ca-ab6b-ca26395b8e3a','200024','Operação originada fora das Áreas de Livre Comércio que dest',20214)
;

-- 14 de nov de 2025 11:05:24 BRT
INSERT INTO LBR_TaxClass (LBR_TaxClass_ID,AD_Client_ID,AD_Org_ID,IsActive,Created,CreatedBy,Updated,UpdatedBy,LBR_TaxClass_UU,Value,Name,LBR_TaxStatus_ID) VALUES (1120035,0,0,'Y',TO_TIMESTAMP('2025-11-14 11:05:23','YYYY-MM-DD HH24:MI:SS'),100,TO_TIMESTAMP('2025-11-14 11:05:23','YYYY-MM-DD HH24:MI:SS'),100,'a81dddfb-5f75-4121-b547-08a8f36cb651','200025','Fornecimento dos serviços de educação relacionados ao Progra',20214)
;

-- 14 de nov de 2025 11:05:24 BRT
INSERT INTO LBR_TaxClass (LBR_TaxClass_ID,AD_Client_ID,AD_Org_ID,IsActive,Created,CreatedBy,Updated,UpdatedBy,LBR_TaxClass_UU,Value,Name,LBR_TaxStatus_ID) VALUES (1120036,0,0,'Y',TO_TIMESTAMP('2025-11-14 11:05:24','YYYY-MM-DD HH24:MI:SS'),100,TO_TIMESTAMP('2025-11-14 11:05:24','YYYY-MM-DD HH24:MI:SS'),100,'da5834c7-d086-424b-a124-68955de02c0b','200026','Locação de imóveis localizados nas zonas reabilitadas, pelo ',20214)
;

-- 14 de nov de 2025 11:05:24 BRT
INSERT INTO LBR_TaxClass (LBR_TaxClass_ID,AD_Client_ID,AD_Org_ID,IsActive,Created,CreatedBy,Updated,UpdatedBy,LBR_TaxClass_UU,Value,Name,LBR_TaxStatus_ID) VALUES (1120037,0,0,'Y',TO_TIMESTAMP('2025-11-14 11:05:24','YYYY-MM-DD HH24:MI:SS'),100,TO_TIMESTAMP('2025-11-14 11:05:24','YYYY-MM-DD HH24:MI:SS'),100,'c2fa3db5-056f-4ea0-98fb-86ad8a34e691','200027','Operações de locação, cessão onerosa e arrendamento de bens ',20214)
;

-- 14 de nov de 2025 11:05:25 BRT
INSERT INTO LBR_TaxClass (LBR_TaxClass_ID,AD_Client_ID,AD_Org_ID,IsActive,Created,CreatedBy,Updated,UpdatedBy,LBR_TaxClass_UU,Value,Name,LBR_TaxStatus_ID) VALUES (1120038,0,0,'Y',TO_TIMESTAMP('2025-11-14 11:05:24','YYYY-MM-DD HH24:MI:SS'),100,TO_TIMESTAMP('2025-11-14 11:05:24','YYYY-MM-DD HH24:MI:SS'),100,'89a64718-ca13-4c1d-b169-dd29037060ee','200028','Fornecimento dos serviços de educação relacionados no Anexo ',20214)
;

-- 14 de nov de 2025 11:05:25 BRT
INSERT INTO LBR_TaxClass (LBR_TaxClass_ID,AD_Client_ID,AD_Org_ID,IsActive,Created,CreatedBy,Updated,UpdatedBy,LBR_TaxClass_UU,Value,Name,LBR_TaxStatus_ID) VALUES (1120039,0,0,'Y',TO_TIMESTAMP('2025-11-14 11:05:25','YYYY-MM-DD HH24:MI:SS'),100,TO_TIMESTAMP('2025-11-14 11:05:25','YYYY-MM-DD HH24:MI:SS'),100,'2db9eabe-e775-4ef5-9e83-ed586136ce1b','200029','Fornecimento dos serviços de saúde humana relacionados no An',20214)
;

-- 14 de nov de 2025 11:05:25 BRT
INSERT INTO LBR_TaxClass (LBR_TaxClass_ID,AD_Client_ID,AD_Org_ID,IsActive,Created,CreatedBy,Updated,UpdatedBy,LBR_TaxClass_UU,Value,Name,LBR_TaxStatus_ID) VALUES (1120040,0,0,'Y',TO_TIMESTAMP('2025-11-14 11:05:25','YYYY-MM-DD HH24:MI:SS'),100,TO_TIMESTAMP('2025-11-14 11:05:25','YYYY-MM-DD HH24:MI:SS'),100,'d474a96c-98b0-4981-8723-9e15e0980687','200030','Venda dos dispositivos médicos relacionados no Anexo IV da L',20214)
;

-- 14 de nov de 2025 11:05:26 BRT
INSERT INTO LBR_TaxClass (LBR_TaxClass_ID,AD_Client_ID,AD_Org_ID,IsActive,Created,CreatedBy,Updated,UpdatedBy,LBR_TaxClass_UU,Value,Name,LBR_TaxStatus_ID) VALUES (1120041,0,0,'Y',TO_TIMESTAMP('2025-11-14 11:05:25','YYYY-MM-DD HH24:MI:SS'),100,TO_TIMESTAMP('2025-11-14 11:05:25','YYYY-MM-DD HH24:MI:SS'),100,'93d8cc2e-91fb-4914-a2a4-9966fe878db8','200031','Fornecimento dos dispositivos de acessibilidade próprios par',20214)
;

-- 14 de nov de 2025 11:05:26 BRT
INSERT INTO LBR_TaxClass (LBR_TaxClass_ID,AD_Client_ID,AD_Org_ID,IsActive,Created,CreatedBy,Updated,UpdatedBy,LBR_TaxClass_UU,Value,Name,LBR_TaxStatus_ID) VALUES (1120042,0,0,'Y',TO_TIMESTAMP('2025-11-14 11:05:26','YYYY-MM-DD HH24:MI:SS'),100,TO_TIMESTAMP('2025-11-14 11:05:26','YYYY-MM-DD HH24:MI:SS'),100,'92534553-c419-456e-9da9-db4a42518610','200032','Fornecimento dos medicamentos registrados na Anvisa ou produ',20214)
;

-- 14 de nov de 2025 11:05:26 BRT
INSERT INTO LBR_TaxClass (LBR_TaxClass_ID,AD_Client_ID,AD_Org_ID,IsActive,Created,CreatedBy,Updated,UpdatedBy,LBR_TaxClass_UU,Value,Name,LBR_TaxStatus_ID) VALUES (1120043,0,0,'Y',TO_TIMESTAMP('2025-11-14 11:05:26','YYYY-MM-DD HH24:MI:SS'),100,TO_TIMESTAMP('2025-11-14 11:05:26','YYYY-MM-DD HH24:MI:SS'),100,'4af28106-07f6-49ab-a30f-fd1b27442126','200033','Fornecimento das composições para nutrição enteral e parente',20214)
;

-- 14 de nov de 2025 11:05:27 BRT
INSERT INTO LBR_TaxClass (LBR_TaxClass_ID,AD_Client_ID,AD_Org_ID,IsActive,Created,CreatedBy,Updated,UpdatedBy,LBR_TaxClass_UU,Value,Name,LBR_TaxStatus_ID) VALUES (1120044,0,0,'Y',TO_TIMESTAMP('2025-11-14 11:05:26','YYYY-MM-DD HH24:MI:SS'),100,TO_TIMESTAMP('2025-11-14 11:05:26','YYYY-MM-DD HH24:MI:SS'),100,'50f27da3-b080-41c6-9b89-799d73de0fc1','200034','Fornecimento dos alimentos destinados ao consumo humano rela',20214)
;

-- 14 de nov de 2025 11:05:27 BRT
INSERT INTO LBR_TaxClass (LBR_TaxClass_ID,AD_Client_ID,AD_Org_ID,IsActive,Created,CreatedBy,Updated,UpdatedBy,LBR_TaxClass_UU,Value,Name,LBR_TaxStatus_ID) VALUES (1120045,0,0,'Y',TO_TIMESTAMP('2025-11-14 11:05:27','YYYY-MM-DD HH24:MI:SS'),100,TO_TIMESTAMP('2025-11-14 11:05:27','YYYY-MM-DD HH24:MI:SS'),100,'5cefebaa-8495-4aa4-ad12-ac7298e2d02a','200035','Fornecimento dos produtos de higiene pessoal e limpeza relac',20214)
;

-- 14 de nov de 2025 11:05:27 BRT
INSERT INTO LBR_TaxClass (LBR_TaxClass_ID,AD_Client_ID,AD_Org_ID,IsActive,Created,CreatedBy,Updated,UpdatedBy,LBR_TaxClass_UU,Value,Name,LBR_TaxStatus_ID) VALUES (1120046,0,0,'Y',TO_TIMESTAMP('2025-11-14 11:05:27','YYYY-MM-DD HH24:MI:SS'),100,TO_TIMESTAMP('2025-11-14 11:05:27','YYYY-MM-DD HH24:MI:SS'),100,'1e516364-ae7e-44ed-8233-d21382c89cdc','200036','Fornecimento de produtos agropecuários, aquícolas, pesqueiro',20214)
;

-- 14 de nov de 2025 11:05:28 BRT
INSERT INTO LBR_TaxClass (LBR_TaxClass_ID,AD_Client_ID,AD_Org_ID,IsActive,Created,CreatedBy,Updated,UpdatedBy,LBR_TaxClass_UU,Value,Name,LBR_TaxStatus_ID) VALUES (1120047,0,0,'Y',TO_TIMESTAMP('2025-11-14 11:05:27','YYYY-MM-DD HH24:MI:SS'),100,TO_TIMESTAMP('2025-11-14 11:05:27','YYYY-MM-DD HH24:MI:SS'),100,'124e558b-0d0c-4ec1-a755-9675f4d09a68','200037','Fornecimento de serviços ambientais de conservação ou recupe',20214)
;

-- 14 de nov de 2025 11:05:28 BRT
INSERT INTO LBR_TaxClass (LBR_TaxClass_ID,AD_Client_ID,AD_Org_ID,IsActive,Created,CreatedBy,Updated,UpdatedBy,LBR_TaxClass_UU,Value,Name,LBR_TaxStatus_ID) VALUES (1120048,0,0,'Y',TO_TIMESTAMP('2025-11-14 11:05:28','YYYY-MM-DD HH24:MI:SS'),100,TO_TIMESTAMP('2025-11-14 11:05:28','YYYY-MM-DD HH24:MI:SS'),100,'c49386ba-c8fb-4fd3-83bf-1138e1b57c58','200038','Fornecimento dos insumos agropecuários e aquícolas relaciona',20214)
;

-- 14 de nov de 2025 11:05:28 BRT
INSERT INTO LBR_TaxClass (LBR_TaxClass_ID,AD_Client_ID,AD_Org_ID,IsActive,Created,CreatedBy,Updated,UpdatedBy,LBR_TaxClass_UU,Value,Name,LBR_TaxStatus_ID) VALUES (1120049,0,0,'Y',TO_TIMESTAMP('2025-11-14 11:05:28','YYYY-MM-DD HH24:MI:SS'),100,TO_TIMESTAMP('2025-11-14 11:05:28','YYYY-MM-DD HH24:MI:SS'),100,'5b0548ee-c3a0-4f12-827c-d033a0c4670b','200039','Fornecimento dos serviços e o licenciamento ou cessão dos di',20214)
;

-- 14 de nov de 2025 11:05:29 BRT
INSERT INTO LBR_TaxClass (LBR_TaxClass_ID,AD_Client_ID,AD_Org_ID,IsActive,Created,CreatedBy,Updated,UpdatedBy,LBR_TaxClass_UU,Value,Name,LBR_TaxStatus_ID) VALUES (1120050,0,0,'Y',TO_TIMESTAMP('2025-11-14 11:05:28','YYYY-MM-DD HH24:MI:SS'),100,TO_TIMESTAMP('2025-11-14 11:05:28','YYYY-MM-DD HH24:MI:SS'),100,'9e3270d0-f93e-4d6f-8aa5-96775748bc95','200040','Fornec dos seguintes serv de comunic instit à admin púb dire',20214)
;

-- 14 de nov de 2025 11:05:29 BRT
INSERT INTO LBR_TaxClass (LBR_TaxClass_ID,AD_Client_ID,AD_Org_ID,IsActive,Created,CreatedBy,Updated,UpdatedBy,LBR_TaxClass_UU,Value,Name,LBR_TaxStatus_ID) VALUES (1120051,0,0,'Y',TO_TIMESTAMP('2025-11-14 11:05:29','YYYY-MM-DD HH24:MI:SS'),100,TO_TIMESTAMP('2025-11-14 11:05:29','YYYY-MM-DD HH24:MI:SS'),100,'07052339-035c-4798-9653-0a567baf40ff','200041','Operações relacionadas às seguintes atividades desportivas: ',20214)
;

-- 14 de nov de 2025 11:05:29 BRT
INSERT INTO LBR_TaxClass (LBR_TaxClass_ID,AD_Client_ID,AD_Org_ID,IsActive,Created,CreatedBy,Updated,UpdatedBy,LBR_TaxClass_UU,Value,Name,LBR_TaxStatus_ID) VALUES (1120052,0,0,'Y',TO_TIMESTAMP('2025-11-14 11:05:29','YYYY-MM-DD HH24:MI:SS'),100,TO_TIMESTAMP('2025-11-14 11:05:29','YYYY-MM-DD HH24:MI:SS'),100,'a592944d-afb6-4e96-b9cb-6dc681b9db99','200042','Operações relacionadas ao fornecimento de serviço de educaçã',20214)
;

-- 14 de nov de 2025 11:05:30 BRT
INSERT INTO LBR_TaxClass (LBR_TaxClass_ID,AD_Client_ID,AD_Org_ID,IsActive,Created,CreatedBy,Updated,UpdatedBy,LBR_TaxClass_UU,Value,Name,LBR_TaxStatus_ID) VALUES (1120053,0,0,'Y',TO_TIMESTAMP('2025-11-14 11:05:29','YYYY-MM-DD HH24:MI:SS'),100,TO_TIMESTAMP('2025-11-14 11:05:29','YYYY-MM-DD HH24:MI:SS'),100,'f7a79c40-e70e-4055-80c9-0f3f9f264648','200043','Fornecimento à administração pública direta, autarquias e fu',20214)
;

-- 14 de nov de 2025 11:05:30 BRT
INSERT INTO LBR_TaxClass (LBR_TaxClass_ID,AD_Client_ID,AD_Org_ID,IsActive,Created,CreatedBy,Updated,UpdatedBy,LBR_TaxClass_UU,Value,Name,LBR_TaxStatus_ID) VALUES (1120054,0,0,'Y',TO_TIMESTAMP('2025-11-14 11:05:30','YYYY-MM-DD HH24:MI:SS'),100,TO_TIMESTAMP('2025-11-14 11:05:30','YYYY-MM-DD HH24:MI:SS'),100,'aaef087f-6a49-43fd-bdce-ea3c5a2be139','200044','Operações e prestações de serviços de segurança da informaçã',20214)
;

-- 14 de nov de 2025 11:05:30 BRT
INSERT INTO LBR_TaxClass (LBR_TaxClass_ID,AD_Client_ID,AD_Org_ID,IsActive,Created,CreatedBy,Updated,UpdatedBy,LBR_TaxClass_UU,Value,Name,LBR_TaxStatus_ID) VALUES (1120055,0,0,'Y',TO_TIMESTAMP('2025-11-14 11:05:30','YYYY-MM-DD HH24:MI:SS'),100,TO_TIMESTAMP('2025-11-14 11:05:30','YYYY-MM-DD HH24:MI:SS'),100,'b10244eb-a263-4bac-9859-efecd97a8b69','200045','Operações relacionadas a projetos de reabilitação urbana de ',20214)
;

-- 14 de nov de 2025 11:05:31 BRT
INSERT INTO LBR_TaxClass (LBR_TaxClass_ID,AD_Client_ID,AD_Org_ID,IsActive,Created,CreatedBy,Updated,UpdatedBy,LBR_TaxClass_UU,Value,Name,LBR_TaxStatus_ID) VALUES (1120056,0,0,'Y',TO_TIMESTAMP('2025-11-14 11:05:30','YYYY-MM-DD HH24:MI:SS'),100,TO_TIMESTAMP('2025-11-14 11:05:30','YYYY-MM-DD HH24:MI:SS'),100,'6d7f376b-2ff1-4b10-a7d8-c1094d1bfe8c','200046','Operações com bens imóveis, observado o art. 261 da Lei Comp',20214)
;

-- 14 de nov de 2025 11:05:31 BRT
INSERT INTO LBR_TaxClass (LBR_TaxClass_ID,AD_Client_ID,AD_Org_ID,IsActive,Created,CreatedBy,Updated,UpdatedBy,LBR_TaxClass_UU,Value,Name,LBR_TaxStatus_ID) VALUES (1120057,0,0,'Y',TO_TIMESTAMP('2025-11-14 11:05:31','YYYY-MM-DD HH24:MI:SS'),100,TO_TIMESTAMP('2025-11-14 11:05:31','YYYY-MM-DD HH24:MI:SS'),100,'835b257d-a803-4e05-b83a-d2f801c28e3b','200047','Bares e Restaurantes, observado o art. 275 da Lei Complement',20214)
;

-- 14 de nov de 2025 11:05:31 BRT
INSERT INTO LBR_TaxClass (LBR_TaxClass_ID,AD_Client_ID,AD_Org_ID,IsActive,Created,CreatedBy,Updated,UpdatedBy,LBR_TaxClass_UU,Value,Name,LBR_TaxStatus_ID) VALUES (1120058,0,0,'Y',TO_TIMESTAMP('2025-11-14 11:05:31','YYYY-MM-DD HH24:MI:SS'),100,TO_TIMESTAMP('2025-11-14 11:05:31','YYYY-MM-DD HH24:MI:SS'),100,'e7a94088-ad4b-42f0-a225-f51c6f75396d','200048','Hotelaria, Parques de Diversão e Parques Temáticos, observad',20214)
;

-- 14 de nov de 2025 11:05:32 BRT
INSERT INTO LBR_TaxClass (LBR_TaxClass_ID,AD_Client_ID,AD_Org_ID,IsActive,Created,CreatedBy,Updated,UpdatedBy,LBR_TaxClass_UU,Value,Name,LBR_TaxStatus_ID) VALUES (1120059,0,0,'Y',TO_TIMESTAMP('2025-11-14 11:05:31','YYYY-MM-DD HH24:MI:SS'),100,TO_TIMESTAMP('2025-11-14 11:05:31','YYYY-MM-DD HH24:MI:SS'),100,'1a3ce727-c14a-461c-8357-fcf594b1584f','200049','Transporte coletivo de passageiros rodoviário, ferroviário e',20214)
;

-- 14 de nov de 2025 11:05:32 BRT
INSERT INTO LBR_TaxClass (LBR_TaxClass_ID,AD_Client_ID,AD_Org_ID,IsActive,Created,CreatedBy,Updated,UpdatedBy,LBR_TaxClass_UU,Value,Name,LBR_TaxStatus_ID) VALUES (1120060,0,0,'Y',TO_TIMESTAMP('2025-11-14 11:05:32','YYYY-MM-DD HH24:MI:SS'),100,TO_TIMESTAMP('2025-11-14 11:05:32','YYYY-MM-DD HH24:MI:SS'),100,'380a3d74-be3f-46b7-9ac4-c2711502a84f','200050','Serviços de transporte aéreo regional coletivo de passageiro',20214)
;

-- 14 de nov de 2025 11:05:32 BRT
INSERT INTO LBR_TaxClass (LBR_TaxClass_ID,AD_Client_ID,AD_Org_ID,IsActive,Created,CreatedBy,Updated,UpdatedBy,LBR_TaxClass_UU,Value,Name,LBR_TaxStatus_ID) VALUES (1120061,0,0,'Y',TO_TIMESTAMP('2025-11-14 11:05:32','YYYY-MM-DD HH24:MI:SS'),100,TO_TIMESTAMP('2025-11-14 11:05:32','YYYY-MM-DD HH24:MI:SS'),100,'ae190f68-dada-424c-b11e-efaf799230f3','200051','Agências de Turismo, observado o art. 289 da Lei Complementa',20214)
;

-- 14 de nov de 2025 11:05:33 BRT
INSERT INTO LBR_TaxClass (LBR_TaxClass_ID,AD_Client_ID,AD_Org_ID,IsActive,Created,CreatedBy,Updated,UpdatedBy,LBR_TaxClass_UU,Value,Name,LBR_TaxStatus_ID) VALUES (1120062,0,0,'Y',TO_TIMESTAMP('2025-11-14 11:05:32','YYYY-MM-DD HH24:MI:SS'),100,TO_TIMESTAMP('2025-11-14 11:05:32','YYYY-MM-DD HH24:MI:SS'),100,'5e4ca751-677d-480a-a57f-bedab53869b7','200052','Prestação de serviços das seguintes profissões intelectuais ',20214)
;

-- 14 de nov de 2025 11:05:33 BRT
INSERT INTO LBR_TaxClass (LBR_TaxClass_ID,AD_Client_ID,AD_Org_ID,IsActive,Created,CreatedBy,Updated,UpdatedBy,LBR_TaxClass_UU,Value,Name,LBR_TaxStatus_ID) VALUES (1120063,0,0,'Y',TO_TIMESTAMP('2025-11-14 11:05:33','YYYY-MM-DD HH24:MI:SS'),100,TO_TIMESTAMP('2025-11-14 11:05:33','YYYY-MM-DD HH24:MI:SS'),100,'c8b73892-2de3-4a40-9d44-29060dd04e15','220001','Incorporação imobiliária submetida ao regime especial de tri',20215)
;

-- 14 de nov de 2025 11:05:33 BRT
INSERT INTO LBR_TaxClass (LBR_TaxClass_ID,AD_Client_ID,AD_Org_ID,IsActive,Created,CreatedBy,Updated,UpdatedBy,LBR_TaxClass_UU,Value,Name,LBR_TaxStatus_ID) VALUES (1120064,0,0,'Y',TO_TIMESTAMP('2025-11-14 11:05:33','YYYY-MM-DD HH24:MI:SS'),100,TO_TIMESTAMP('2025-11-14 11:05:33','YYYY-MM-DD HH24:MI:SS'),100,'80604bb7-5c74-43c2-bf87-c65f589186e4','220002','Incorporação imobiliária submetida ao regime especial de tri',20215)
;

-- 14 de nov de 2025 11:05:34 BRT
INSERT INTO LBR_TaxClass (LBR_TaxClass_ID,AD_Client_ID,AD_Org_ID,IsActive,Created,CreatedBy,Updated,UpdatedBy,LBR_TaxClass_UU,Value,Name,LBR_TaxStatus_ID) VALUES (1120065,0,0,'Y',TO_TIMESTAMP('2025-11-14 11:05:33','YYYY-MM-DD HH24:MI:SS'),100,TO_TIMESTAMP('2025-11-14 11:05:33','YYYY-MM-DD HH24:MI:SS'),100,'3315eb96-6734-4fb7-8ec7-1f5fb94ffcd8','220003','Alienação de imóvel decorrente de parcelamento do solo, obse',20215)
;

-- 14 de nov de 2025 11:05:34 BRT
INSERT INTO LBR_TaxClass (LBR_TaxClass_ID,AD_Client_ID,AD_Org_ID,IsActive,Created,CreatedBy,Updated,UpdatedBy,LBR_TaxClass_UU,Value,Name,LBR_TaxStatus_ID) VALUES (1120066,0,0,'Y',TO_TIMESTAMP('2025-11-14 11:05:34','YYYY-MM-DD HH24:MI:SS'),100,TO_TIMESTAMP('2025-11-14 11:05:34','YYYY-MM-DD HH24:MI:SS'),100,'be89a838-f7f2-410a-a864-477e9839a66b','221001','Locação, cessão onerosa ou arrendamento de bem imóvel com al',20216)
;

-- 14 de nov de 2025 11:05:34 BRT
INSERT INTO LBR_TaxClass (LBR_TaxClass_ID,AD_Client_ID,AD_Org_ID,IsActive,Created,CreatedBy,Updated,UpdatedBy,LBR_TaxClass_UU,Value,Name,LBR_TaxStatus_ID) VALUES (1120067,0,0,'Y',TO_TIMESTAMP('2025-11-14 11:05:34','YYYY-MM-DD HH24:MI:SS'),100,TO_TIMESTAMP('2025-11-14 11:05:34','YYYY-MM-DD HH24:MI:SS'),100,'1b3aedc1-30e7-457b-a962-a3a708ceb0c9','222001','Transporte internacional de passageiros, caso os trechos de ',20217)
;

-- 14 de nov de 2025 11:05:35 BRT
INSERT INTO LBR_TaxClass (LBR_TaxClass_ID,AD_Client_ID,AD_Org_ID,IsActive,Created,CreatedBy,Updated,UpdatedBy,LBR_TaxClass_UU,Value,Name,LBR_TaxStatus_ID) VALUES (1120068,0,0,'Y',TO_TIMESTAMP('2025-11-14 11:05:34','YYYY-MM-DD HH24:MI:SS'),100,TO_TIMESTAMP('2025-11-14 11:05:34','YYYY-MM-DD HH24:MI:SS'),100,'64db0331-2477-4abb-90bf-49f2523ea349','400001','Fornecimento de serviços de transporte público coletivo de p',20218)
;

-- 14 de nov de 2025 11:05:35 BRT
INSERT INTO LBR_TaxClass (LBR_TaxClass_ID,AD_Client_ID,AD_Org_ID,IsActive,Created,CreatedBy,Updated,UpdatedBy,LBR_TaxClass_UU,Value,Name,LBR_TaxStatus_ID) VALUES (1120069,0,0,'Y',TO_TIMESTAMP('2025-11-14 11:05:35','YYYY-MM-DD HH24:MI:SS'),100,TO_TIMESTAMP('2025-11-14 11:05:35','YYYY-MM-DD HH24:MI:SS'),100,'9ddce0e7-ab34-41d8-8ac4-679ee05eb021','410001','Fornecimento de bonificações quando constem do respectivo do',20219)
;

-- 14 de nov de 2025 11:05:35 BRT
INSERT INTO LBR_TaxClass (LBR_TaxClass_ID,AD_Client_ID,AD_Org_ID,IsActive,Created,CreatedBy,Updated,UpdatedBy,LBR_TaxClass_UU,Value,Name,LBR_TaxStatus_ID) VALUES (1120070,0,0,'Y',TO_TIMESTAMP('2025-11-14 11:05:35','YYYY-MM-DD HH24:MI:SS'),100,TO_TIMESTAMP('2025-11-14 11:05:35','YYYY-MM-DD HH24:MI:SS'),100,'1e1d72e4-bcc5-44dc-a8c7-c8b09f51fb46','410002','Transferências entre estabelecimentos pertencentes ao mesmo ',20219)
;

-- 14 de nov de 2025 11:05:36 BRT
INSERT INTO LBR_TaxClass (LBR_TaxClass_ID,AD_Client_ID,AD_Org_ID,IsActive,Created,CreatedBy,Updated,UpdatedBy,LBR_TaxClass_UU,Value,Name,LBR_TaxStatus_ID) VALUES (1120071,0,0,'Y',TO_TIMESTAMP('2025-11-14 11:05:35','YYYY-MM-DD HH24:MI:SS'),100,TO_TIMESTAMP('2025-11-14 11:05:35','YYYY-MM-DD HH24:MI:SS'),100,'155f9ce9-cb76-4339-9cc5-db420dcfa6a0','410003','Doações que não tenham por objeto bens ou serviços que tenha',20219)
;

-- 14 de nov de 2025 11:05:36 BRT
INSERT INTO LBR_TaxClass (LBR_TaxClass_ID,AD_Client_ID,AD_Org_ID,IsActive,Created,CreatedBy,Updated,UpdatedBy,LBR_TaxClass_UU,Value,Name,LBR_TaxStatus_ID) VALUES (1120072,0,0,'Y',TO_TIMESTAMP('2025-11-14 11:05:36','YYYY-MM-DD HH24:MI:SS'),100,TO_TIMESTAMP('2025-11-14 11:05:36','YYYY-MM-DD HH24:MI:SS'),100,'dae2b056-0dbd-42a3-bddb-0cf87ff872e6','410004','Exportações de bens e serviços, observado o art. 8º da Lei C',20219)
;

-- 14 de nov de 2025 11:05:36 BRT
INSERT INTO LBR_TaxClass (LBR_TaxClass_ID,AD_Client_ID,AD_Org_ID,IsActive,Created,CreatedBy,Updated,UpdatedBy,LBR_TaxClass_UU,Value,Name,LBR_TaxStatus_ID) VALUES (1120073,0,0,'Y',TO_TIMESTAMP('2025-11-14 11:05:36','YYYY-MM-DD HH24:MI:SS'),100,TO_TIMESTAMP('2025-11-14 11:05:36','YYYY-MM-DD HH24:MI:SS'),100,'50071dd1-2b05-45d9-aade-18120628bd5e','410005','Fornecimentos realizados pela União, pelos Estados, pelo Dis',20219)
;

-- 14 de nov de 2025 11:05:37 BRT
INSERT INTO LBR_TaxClass (LBR_TaxClass_ID,AD_Client_ID,AD_Org_ID,IsActive,Created,CreatedBy,Updated,UpdatedBy,LBR_TaxClass_UU,Value,Name,LBR_TaxStatus_ID) VALUES (1120074,0,0,'Y',TO_TIMESTAMP('2025-11-14 11:05:36','YYYY-MM-DD HH24:MI:SS'),100,TO_TIMESTAMP('2025-11-14 11:05:36','YYYY-MM-DD HH24:MI:SS'),100,'8a55809b-0282-40e2-bee3-26fb4ccd1697','410006','Fornecimentos realizados por entidades religiosas e templos ',20219)
;

-- 14 de nov de 2025 11:05:37 BRT
INSERT INTO LBR_TaxClass (LBR_TaxClass_ID,AD_Client_ID,AD_Org_ID,IsActive,Created,CreatedBy,Updated,UpdatedBy,LBR_TaxClass_UU,Value,Name,LBR_TaxStatus_ID) VALUES (1120075,0,0,'Y',TO_TIMESTAMP('2025-11-14 11:05:37','YYYY-MM-DD HH24:MI:SS'),100,TO_TIMESTAMP('2025-11-14 11:05:37','YYYY-MM-DD HH24:MI:SS'),100,'dcf69d38-4284-4ab2-bc03-20e38620656b','410007','Fornecimentos realizados por partidos políticos, inclusive s',20219)
;

-- 14 de nov de 2025 11:05:38 BRT
INSERT INTO LBR_TaxClass (LBR_TaxClass_ID,AD_Client_ID,AD_Org_ID,IsActive,Created,CreatedBy,Updated,UpdatedBy,LBR_TaxClass_UU,Value,Name,LBR_TaxStatus_ID) VALUES (1120076,0,0,'Y',TO_TIMESTAMP('2025-11-14 11:05:37','YYYY-MM-DD HH24:MI:SS'),100,TO_TIMESTAMP('2025-11-14 11:05:37','YYYY-MM-DD HH24:MI:SS'),100,'09844b7d-bfa9-4d1a-85a9-8c749b5aa38b','410008','Fornecimentos de livros, jornais, periódicos e do papel dest',20219)
;

-- 14 de nov de 2025 11:05:38 BRT
INSERT INTO LBR_TaxClass (LBR_TaxClass_ID,AD_Client_ID,AD_Org_ID,IsActive,Created,CreatedBy,Updated,UpdatedBy,LBR_TaxClass_UU,Value,Name,LBR_TaxStatus_ID) VALUES (1120077,0,0,'Y',TO_TIMESTAMP('2025-11-14 11:05:38','YYYY-MM-DD HH24:MI:SS'),100,TO_TIMESTAMP('2025-11-14 11:05:38','YYYY-MM-DD HH24:MI:SS'),100,'9de4e36b-2928-45dd-aff9-add828225cca','410009','Fornecimentos de fonogramas e videofonogramas musicais produ',20219)
;

-- 14 de nov de 2025 11:05:38 BRT
INSERT INTO LBR_TaxClass (LBR_TaxClass_ID,AD_Client_ID,AD_Org_ID,IsActive,Created,CreatedBy,Updated,UpdatedBy,LBR_TaxClass_UU,Value,Name,LBR_TaxStatus_ID) VALUES (1120078,0,0,'Y',TO_TIMESTAMP('2025-11-14 11:05:38','YYYY-MM-DD HH24:MI:SS'),100,TO_TIMESTAMP('2025-11-14 11:05:38','YYYY-MM-DD HH24:MI:SS'),100,'8ccba23f-b75a-4282-813c-f31fda0a5c6e','410010','Fornecimentos de serviço de comunicação nas modalidades de r',20219)
;

-- 14 de nov de 2025 11:05:39 BRT
INSERT INTO LBR_TaxClass (LBR_TaxClass_ID,AD_Client_ID,AD_Org_ID,IsActive,Created,CreatedBy,Updated,UpdatedBy,LBR_TaxClass_UU,Value,Name,LBR_TaxStatus_ID) VALUES (1120079,0,0,'Y',TO_TIMESTAMP('2025-11-14 11:05:38','YYYY-MM-DD HH24:MI:SS'),100,TO_TIMESTAMP('2025-11-14 11:05:38','YYYY-MM-DD HH24:MI:SS'),100,'ca63deda-61e8-4e76-b2d0-02bc543ea614','410011','Fornecimentos de ouro, quando definido em lei como ativo fin',20219)
;

-- 14 de nov de 2025 11:05:39 BRT
INSERT INTO LBR_TaxClass (LBR_TaxClass_ID,AD_Client_ID,AD_Org_ID,IsActive,Created,CreatedBy,Updated,UpdatedBy,LBR_TaxClass_UU,Value,Name,LBR_TaxStatus_ID) VALUES (1120080,0,0,'Y',TO_TIMESTAMP('2025-11-14 11:05:39','YYYY-MM-DD HH24:MI:SS'),100,TO_TIMESTAMP('2025-11-14 11:05:39','YYYY-MM-DD HH24:MI:SS'),100,'8be99aff-1851-4aba-8fc8-a0877adbdb7b','410012','Fornecimento de condomínio edilício não optante pelo regime ',20219)
;

-- 14 de nov de 2025 11:05:39 BRT
INSERT INTO LBR_TaxClass (LBR_TaxClass_ID,AD_Client_ID,AD_Org_ID,IsActive,Created,CreatedBy,Updated,UpdatedBy,LBR_TaxClass_UU,Value,Name,LBR_TaxStatus_ID) VALUES (1120081,0,0,'Y',TO_TIMESTAMP('2025-11-14 11:05:39','YYYY-MM-DD HH24:MI:SS'),100,TO_TIMESTAMP('2025-11-14 11:05:39','YYYY-MM-DD HH24:MI:SS'),100,'61b45feb-2800-4b34-80ed-fd42de836bde','410013','Exportações de combustíveis, observado o art. 98 da Lei Comp',20219)
;

-- 14 de nov de 2025 11:05:40 BRT
INSERT INTO LBR_TaxClass (LBR_TaxClass_ID,AD_Client_ID,AD_Org_ID,IsActive,Created,CreatedBy,Updated,UpdatedBy,LBR_TaxClass_UU,Value,Name,LBR_TaxStatus_ID) VALUES (1120082,0,0,'Y',TO_TIMESTAMP('2025-11-14 11:05:39','YYYY-MM-DD HH24:MI:SS'),100,TO_TIMESTAMP('2025-11-14 11:05:39','YYYY-MM-DD HH24:MI:SS'),100,'0ecddabd-75a4-407b-9f25-f0625b897e73','410014','Fornecimento de produtor rural não contribuinte, observado o',20219)
;

-- 14 de nov de 2025 11:05:40 BRT
INSERT INTO LBR_TaxClass (LBR_TaxClass_ID,AD_Client_ID,AD_Org_ID,IsActive,Created,CreatedBy,Updated,UpdatedBy,LBR_TaxClass_UU,Value,Name,LBR_TaxStatus_ID) VALUES (1120083,0,0,'Y',TO_TIMESTAMP('2025-11-14 11:05:40','YYYY-MM-DD HH24:MI:SS'),100,TO_TIMESTAMP('2025-11-14 11:05:40','YYYY-MM-DD HH24:MI:SS'),100,'7acdc258-e0e3-49e4-862e-f2b22f773fb2','410015','Fornecimento por transportador autônomo não contribuinte, ob',20219)
;

-- 14 de nov de 2025 11:05:40 BRT
INSERT INTO LBR_TaxClass (LBR_TaxClass_ID,AD_Client_ID,AD_Org_ID,IsActive,Created,CreatedBy,Updated,UpdatedBy,LBR_TaxClass_UU,Value,Name,LBR_TaxStatus_ID) VALUES (1120084,0,0,'Y',TO_TIMESTAMP('2025-11-14 11:05:40','YYYY-MM-DD HH24:MI:SS'),100,TO_TIMESTAMP('2025-11-14 11:05:40','YYYY-MM-DD HH24:MI:SS'),100,'8a0f9436-c212-4468-b635-4912a823f482','410016','Fornecimento ou aquisição de resíduos sólidos, observado o a',20219)
;

-- 14 de nov de 2025 11:05:41 BRT
INSERT INTO LBR_TaxClass (LBR_TaxClass_ID,AD_Client_ID,AD_Org_ID,IsActive,Created,CreatedBy,Updated,UpdatedBy,LBR_TaxClass_UU,Value,Name,LBR_TaxStatus_ID) VALUES (1120085,0,0,'Y',TO_TIMESTAMP('2025-11-14 11:05:40','YYYY-MM-DD HH24:MI:SS'),100,TO_TIMESTAMP('2025-11-14 11:05:40','YYYY-MM-DD HH24:MI:SS'),100,'93903140-57ff-497a-9def-c000e61226a3','410017','Aquisição de bem móvel com crédito presumido sob condição de',20219)
;

-- 14 de nov de 2025 11:05:41 BRT
INSERT INTO LBR_TaxClass (LBR_TaxClass_ID,AD_Client_ID,AD_Org_ID,IsActive,Created,CreatedBy,Updated,UpdatedBy,LBR_TaxClass_UU,Value,Name,LBR_TaxStatus_ID) VALUES (1120086,0,0,'Y',TO_TIMESTAMP('2025-11-14 11:05:41','YYYY-MM-DD HH24:MI:SS'),100,TO_TIMESTAMP('2025-11-14 11:05:41','YYYY-MM-DD HH24:MI:SS'),100,'f13043c6-3b77-4b2c-b1ab-969179a4f03a','410018','Operações relacionadas aos fundos garantidores e executores ',20219)
;

-- 14 de nov de 2025 11:05:41 BRT
INSERT INTO LBR_TaxClass (LBR_TaxClass_ID,AD_Client_ID,AD_Org_ID,IsActive,Created,CreatedBy,Updated,UpdatedBy,LBR_TaxClass_UU,Value,Name,LBR_TaxStatus_ID) VALUES (1120087,0,0,'Y',TO_TIMESTAMP('2025-11-14 11:05:41','YYYY-MM-DD HH24:MI:SS'),100,TO_TIMESTAMP('2025-11-14 11:05:41','YYYY-MM-DD HH24:MI:SS'),100,'4a9cb324-b70a-4534-bf81-eeaa0592c394','410019','Exclusão da gorjeta na base de cálculo no fornecimento de al',20219)
;

-- 14 de nov de 2025 11:05:42 BRT
INSERT INTO LBR_TaxClass (LBR_TaxClass_ID,AD_Client_ID,AD_Org_ID,IsActive,Created,CreatedBy,Updated,UpdatedBy,LBR_TaxClass_UU,Value,Name,LBR_TaxStatus_ID) VALUES (1120088,0,0,'Y',TO_TIMESTAMP('2025-11-14 11:05:41','YYYY-MM-DD HH24:MI:SS'),100,TO_TIMESTAMP('2025-11-14 11:05:41','YYYY-MM-DD HH24:MI:SS'),100,'2a75ef22-e570-4d14-b07c-257d5c2d3c5b','410020','Exclusão do valor de intermediação na base de cálculo no for',20219)
;

-- 14 de nov de 2025 11:05:42 BRT
INSERT INTO LBR_TaxClass (LBR_TaxClass_ID,AD_Client_ID,AD_Org_ID,IsActive,Created,CreatedBy,Updated,UpdatedBy,LBR_TaxClass_UU,Value,Name,LBR_TaxStatus_ID) VALUES (1120089,0,0,'Y',TO_TIMESTAMP('2025-11-14 11:05:42','YYYY-MM-DD HH24:MI:SS'),100,TO_TIMESTAMP('2025-11-14 11:05:42','YYYY-MM-DD HH24:MI:SS'),100,'19bbc98d-4931-405a-9b23-e06bc573ff25','410021','Contribuição de que trata o art. 149-A da Constituição Feder',20219)
;

-- 14 de nov de 2025 11:05:42 BRT
INSERT INTO LBR_TaxClass (LBR_TaxClass_ID,AD_Client_ID,AD_Org_ID,IsActive,Created,CreatedBy,Updated,UpdatedBy,LBR_TaxClass_UU,Value,Name,LBR_TaxStatus_ID) VALUES (1120090,0,0,'Y',TO_TIMESTAMP('2025-11-14 11:05:42','YYYY-MM-DD HH24:MI:SS'),100,TO_TIMESTAMP('2025-11-14 11:05:42','YYYY-MM-DD HH24:MI:SS'),100,'574c4802-486a-4d63-957f-0d293bb80bac','410022','Consolidação da propriedade pelo credor de bens móveis ou im',20219)
;

-- 14 de nov de 2025 11:05:43 BRT
INSERT INTO LBR_TaxClass (LBR_TaxClass_ID,AD_Client_ID,AD_Org_ID,IsActive,Created,CreatedBy,Updated,UpdatedBy,LBR_TaxClass_UU,Value,Name,LBR_TaxStatus_ID) VALUES (1120091,0,0,'Y',TO_TIMESTAMP('2025-11-14 11:05:42','YYYY-MM-DD HH24:MI:SS'),100,TO_TIMESTAMP('2025-11-14 11:05:42','YYYY-MM-DD HH24:MI:SS'),100,'30f48ce0-a825-448b-9a34-e89134f72e45','410023','Alienação de bens móveis ou imóveis que tenham sido objeto d',20219)
;

-- 14 de nov de 2025 11:05:43 BRT
INSERT INTO LBR_TaxClass (LBR_TaxClass_ID,AD_Client_ID,AD_Org_ID,IsActive,Created,CreatedBy,Updated,UpdatedBy,LBR_TaxClass_UU,Value,Name,LBR_TaxStatus_ID) VALUES (1120092,0,0,'Y',TO_TIMESTAMP('2025-11-14 11:05:43','YYYY-MM-DD HH24:MI:SS'),100,TO_TIMESTAMP('2025-11-14 11:05:43','YYYY-MM-DD HH24:MI:SS'),100,'530bcbc1-18a0-4ffd-8db4-38d7ab2329d2','410024','Consolidação da propriedade pelo grupo de consórcio de bem q',20219)
;

-- 14 de nov de 2025 11:05:43 BRT
INSERT INTO LBR_TaxClass (LBR_TaxClass_ID,AD_Client_ID,AD_Org_ID,IsActive,Created,CreatedBy,Updated,UpdatedBy,LBR_TaxClass_UU,Value,Name,LBR_TaxStatus_ID) VALUES (1120093,0,0,'Y',TO_TIMESTAMP('2025-11-14 11:05:43','YYYY-MM-DD HH24:MI:SS'),100,TO_TIMESTAMP('2025-11-14 11:05:43','YYYY-MM-DD HH24:MI:SS'),100,'afebeeeb-ca6b-4978-890f-f96efb368d09','410025','Alienação de bem que tenha sido objeto de garantia constituí',20219)
;

-- 14 de nov de 2025 11:05:44 BRT
INSERT INTO LBR_TaxClass (LBR_TaxClass_ID,AD_Client_ID,AD_Org_ID,IsActive,Created,CreatedBy,Updated,UpdatedBy,LBR_TaxClass_UU,Value,Name,LBR_TaxStatus_ID) VALUES (1120094,0,0,'Y',TO_TIMESTAMP('2025-11-14 11:05:43','YYYY-MM-DD HH24:MI:SS'),100,TO_TIMESTAMP('2025-11-14 11:05:43','YYYY-MM-DD HH24:MI:SS'),100,'a4a994aa-d568-44bf-b366-3eca3ab35614','410026','Doações sem contraprestação em benefício do doador, com anul',20219)
;

-- 14 de nov de 2025 11:05:44 BRT
INSERT INTO LBR_TaxClass (LBR_TaxClass_ID,AD_Client_ID,AD_Org_ID,IsActive,Created,CreatedBy,Updated,UpdatedBy,LBR_TaxClass_UU,Value,Name,LBR_TaxStatus_ID) VALUES (1120095,0,0,'Y',TO_TIMESTAMP('2025-11-14 11:05:44','YYYY-MM-DD HH24:MI:SS'),100,TO_TIMESTAMP('2025-11-14 11:05:44','YYYY-MM-DD HH24:MI:SS'),100,'2dfa8e44-1bd3-4582-bd9e-0be16a418fae','410999','Operações não onerosas sem previsão de tributação, não espec',20219)
;

-- 14 de nov de 2025 11:05:44 BRT
INSERT INTO LBR_TaxClass (LBR_TaxClass_ID,AD_Client_ID,AD_Org_ID,IsActive,Created,CreatedBy,Updated,UpdatedBy,LBR_TaxClass_UU,Value,Name,LBR_TaxStatus_ID) VALUES (1120096,0,0,'Y',TO_TIMESTAMP('2025-11-14 11:05:44','YYYY-MM-DD HH24:MI:SS'),100,TO_TIMESTAMP('2025-11-14 11:05:44','YYYY-MM-DD HH24:MI:SS'),100,'76f9213b-bed6-47a6-8f82-2bf327336195','510001','Operações, sujeitas a diferimento, com energia elétrica ou c',20220)
;

-- 14 de nov de 2025 11:05:45 BRT
INSERT INTO LBR_TaxClass (LBR_TaxClass_ID,AD_Client_ID,AD_Org_ID,IsActive,Created,CreatedBy,Updated,UpdatedBy,LBR_TaxClass_UU,Value,Name,LBR_TaxStatus_ID) VALUES (1120097,0,0,'Y',TO_TIMESTAMP('2025-11-14 11:05:44','YYYY-MM-DD HH24:MI:SS'),100,TO_TIMESTAMP('2025-11-14 11:05:44','YYYY-MM-DD HH24:MI:SS'),100,'0f5100bd-9a06-4b43-8cdc-7d02c67c0412','515001','Operações, sujeitas a diferimento, com insumos agropecuários',20221)
;

-- 14 de nov de 2025 11:05:45 BRT
INSERT INTO LBR_TaxClass (LBR_TaxClass_ID,AD_Client_ID,AD_Org_ID,IsActive,Created,CreatedBy,Updated,UpdatedBy,LBR_TaxClass_UU,Value,Name,LBR_TaxStatus_ID) VALUES (1120098,0,0,'Y',TO_TIMESTAMP('2025-11-14 11:05:45','YYYY-MM-DD HH24:MI:SS'),100,TO_TIMESTAMP('2025-11-14 11:05:45','YYYY-MM-DD HH24:MI:SS'),100,'1c948143-b0d5-42d3-804c-8297409a9dd1','550001','Exportações de bens materiais, observado o art. 82 da Lei Co',20222)
;

-- 14 de nov de 2025 11:05:45 BRT
INSERT INTO LBR_TaxClass (LBR_TaxClass_ID,AD_Client_ID,AD_Org_ID,IsActive,Created,CreatedBy,Updated,UpdatedBy,LBR_TaxClass_UU,Value,Name,LBR_TaxStatus_ID) VALUES (1120099,0,0,'Y',TO_TIMESTAMP('2025-11-14 11:05:45','YYYY-MM-DD HH24:MI:SS'),100,TO_TIMESTAMP('2025-11-14 11:05:45','YYYY-MM-DD HH24:MI:SS'),100,'fdaf195b-b18c-48c2-b17a-c8902dd5c806','550002','Regime de Trânsito, observado o art. 84 da Lei Complementar ',20222)
;

-- 14 de nov de 2025 11:05:46 BRT
INSERT INTO LBR_TaxClass (LBR_TaxClass_ID,AD_Client_ID,AD_Org_ID,IsActive,Created,CreatedBy,Updated,UpdatedBy,LBR_TaxClass_UU,Value,Name,LBR_TaxStatus_ID) VALUES (1120100,0,0,'Y',TO_TIMESTAMP('2025-11-14 11:05:45','YYYY-MM-DD HH24:MI:SS'),100,TO_TIMESTAMP('2025-11-14 11:05:45','YYYY-MM-DD HH24:MI:SS'),100,'4d85f48e-f38a-48c7-8aa2-95bb28f6816a','550003','Regimes de Depósito, observado o art. 85 da Lei Complementar',20222)
;

-- 14 de nov de 2025 11:05:46 BRT
INSERT INTO LBR_TaxClass (LBR_TaxClass_ID,AD_Client_ID,AD_Org_ID,IsActive,Created,CreatedBy,Updated,UpdatedBy,LBR_TaxClass_UU,Value,Name,LBR_TaxStatus_ID) VALUES (1120101,0,0,'Y',TO_TIMESTAMP('2025-11-14 11:05:46','YYYY-MM-DD HH24:MI:SS'),100,TO_TIMESTAMP('2025-11-14 11:05:46','YYYY-MM-DD HH24:MI:SS'),100,'8cc8095b-ca09-4c2b-ad8e-fad4573fb430','550004','Regimes de Depósito, observado o art. 87 da Lei Complementar',20222)
;

-- 14 de nov de 2025 11:05:46 BRT
INSERT INTO LBR_TaxClass (LBR_TaxClass_ID,AD_Client_ID,AD_Org_ID,IsActive,Created,CreatedBy,Updated,UpdatedBy,LBR_TaxClass_UU,Value,Name,LBR_TaxStatus_ID) VALUES (1120102,0,0,'Y',TO_TIMESTAMP('2025-11-14 11:05:46','YYYY-MM-DD HH24:MI:SS'),100,TO_TIMESTAMP('2025-11-14 11:05:46','YYYY-MM-DD HH24:MI:SS'),100,'fdef7c57-69ab-480f-80aa-d866b8dfb15f','550005','Regimes de Depósito, observado o art. 87 da Lei Complementar',20222)
;

-- 14 de nov de 2025 11:05:47 BRT
INSERT INTO LBR_TaxClass (LBR_TaxClass_ID,AD_Client_ID,AD_Org_ID,IsActive,Created,CreatedBy,Updated,UpdatedBy,LBR_TaxClass_UU,Value,Name,LBR_TaxStatus_ID) VALUES (1120103,0,0,'Y',TO_TIMESTAMP('2025-11-14 11:05:46','YYYY-MM-DD HH24:MI:SS'),100,TO_TIMESTAMP('2025-11-14 11:05:46','YYYY-MM-DD HH24:MI:SS'),100,'b562dfd7-96d5-4ad8-9261-011f73682a78','550006','Regimes de Permanência Temporária, observado o art. 88 da Le',20222)
;

-- 14 de nov de 2025 11:05:47 BRT
INSERT INTO LBR_TaxClass (LBR_TaxClass_ID,AD_Client_ID,AD_Org_ID,IsActive,Created,CreatedBy,Updated,UpdatedBy,LBR_TaxClass_UU,Value,Name,LBR_TaxStatus_ID) VALUES (1120104,0,0,'Y',TO_TIMESTAMP('2025-11-14 11:05:47','YYYY-MM-DD HH24:MI:SS'),100,TO_TIMESTAMP('2025-11-14 11:05:47','YYYY-MM-DD HH24:MI:SS'),100,'185d5697-8ae4-40bc-90e7-0b1d7d474bcb','550007','Regimes de Aperfeiçoamento, observado o art. 90 da Lei Compl',20222)
;

-- 14 de nov de 2025 11:05:47 BRT
INSERT INTO LBR_TaxClass (LBR_TaxClass_ID,AD_Client_ID,AD_Org_ID,IsActive,Created,CreatedBy,Updated,UpdatedBy,LBR_TaxClass_UU,Value,Name,LBR_TaxStatus_ID) VALUES (1120105,0,0,'Y',TO_TIMESTAMP('2025-11-14 11:05:47','YYYY-MM-DD HH24:MI:SS'),100,TO_TIMESTAMP('2025-11-14 11:05:47','YYYY-MM-DD HH24:MI:SS'),100,'74e46b42-34da-4836-b873-d9e8c1176785','550008','Importação de bens para o Regime de Repetro-Temporário, de q',20222)
;

-- 14 de nov de 2025 11:05:48 BRT
INSERT INTO LBR_TaxClass (LBR_TaxClass_ID,AD_Client_ID,AD_Org_ID,IsActive,Created,CreatedBy,Updated,UpdatedBy,LBR_TaxClass_UU,Value,Name,LBR_TaxStatus_ID) VALUES (1120106,0,0,'Y',TO_TIMESTAMP('2025-11-14 11:05:47','YYYY-MM-DD HH24:MI:SS'),100,TO_TIMESTAMP('2025-11-14 11:05:47','YYYY-MM-DD HH24:MI:SS'),100,'0e34acb8-5764-4d96-80fc-21f57a76d05e','550009','GNL-Temporário, de que trata o inciso II do art. 93 da Lei C',20222)
;

-- 14 de nov de 2025 11:05:48 BRT
INSERT INTO LBR_TaxClass (LBR_TaxClass_ID,AD_Client_ID,AD_Org_ID,IsActive,Created,CreatedBy,Updated,UpdatedBy,LBR_TaxClass_UU,Value,Name,LBR_TaxStatus_ID) VALUES (1120107,0,0,'Y',TO_TIMESTAMP('2025-11-14 11:05:48','YYYY-MM-DD HH24:MI:SS'),100,TO_TIMESTAMP('2025-11-14 11:05:48','YYYY-MM-DD HH24:MI:SS'),100,'b431f71a-24ae-4b03-ad0d-d1b0093ce678','550010','Repetro-Permanente, de que trata o inciso III do art. 93 da ',20222)
;

-- 14 de nov de 2025 11:05:48 BRT
INSERT INTO LBR_TaxClass (LBR_TaxClass_ID,AD_Client_ID,AD_Org_ID,IsActive,Created,CreatedBy,Updated,UpdatedBy,LBR_TaxClass_UU,Value,Name,LBR_TaxStatus_ID) VALUES (1120108,0,0,'Y',TO_TIMESTAMP('2025-11-14 11:05:48','YYYY-MM-DD HH24:MI:SS'),100,TO_TIMESTAMP('2025-11-14 11:05:48','YYYY-MM-DD HH24:MI:SS'),100,'68f12814-17f9-4e36-8910-1a93f6b36db9','550011','Repetro-Industrialização, de que trata o inciso IV do art. 9',20222)
;

-- 14 de nov de 2025 11:05:49 BRT
INSERT INTO LBR_TaxClass (LBR_TaxClass_ID,AD_Client_ID,AD_Org_ID,IsActive,Created,CreatedBy,Updated,UpdatedBy,LBR_TaxClass_UU,Value,Name,LBR_TaxStatus_ID) VALUES (1120109,0,0,'Y',TO_TIMESTAMP('2025-11-14 11:05:48','YYYY-MM-DD HH24:MI:SS'),100,TO_TIMESTAMP('2025-11-14 11:05:48','YYYY-MM-DD HH24:MI:SS'),100,'dbe7ce42-bd99-48a5-9e2b-68b269e6ffc1','550012','Repetro-Nacional, de que trata o inciso V do art. 93 da Lei ',20222)
;

-- 14 de nov de 2025 11:05:49 BRT
INSERT INTO LBR_TaxClass (LBR_TaxClass_ID,AD_Client_ID,AD_Org_ID,IsActive,Created,CreatedBy,Updated,UpdatedBy,LBR_TaxClass_UU,Value,Name,LBR_TaxStatus_ID) VALUES (1120110,0,0,'Y',TO_TIMESTAMP('2025-11-14 11:05:49','YYYY-MM-DD HH24:MI:SS'),100,TO_TIMESTAMP('2025-11-14 11:05:49','YYYY-MM-DD HH24:MI:SS'),100,'f3d583e7-0c94-4b1c-ad01-8b2ea66f6ddf','550013','Repetro-Entreposto, de que trata o inciso VI do art. 93 da L',20222)
;

-- 14 de nov de 2025 11:05:49 BRT
INSERT INTO LBR_TaxClass (LBR_TaxClass_ID,AD_Client_ID,AD_Org_ID,IsActive,Created,CreatedBy,Updated,UpdatedBy,LBR_TaxClass_UU,Value,Name,LBR_TaxStatus_ID) VALUES (1120111,0,0,'Y',TO_TIMESTAMP('2025-11-14 11:05:49','YYYY-MM-DD HH24:MI:SS'),100,TO_TIMESTAMP('2025-11-14 11:05:49','YYYY-MM-DD HH24:MI:SS'),100,'727b0ab9-8eb7-4d92-8c1c-4006a2235079','550014','Zona de Processamento de Exportação, observado os arts. 99, ',20222)
;

-- 14 de nov de 2025 11:05:50 BRT
INSERT INTO LBR_TaxClass (LBR_TaxClass_ID,AD_Client_ID,AD_Org_ID,IsActive,Created,CreatedBy,Updated,UpdatedBy,LBR_TaxClass_UU,Value,Name,LBR_TaxStatus_ID) VALUES (1120112,0,0,'Y',TO_TIMESTAMP('2025-11-14 11:05:49','YYYY-MM-DD HH24:MI:SS'),100,TO_TIMESTAMP('2025-11-14 11:05:49','YYYY-MM-DD HH24:MI:SS'),100,'4d824020-27b8-4e73-91b2-8d3191a2ec79','550015','Regime Tributário para Incentivo à Modernização e à Ampliaçã',20222)
;

-- 14 de nov de 2025 11:05:50 BRT
INSERT INTO LBR_TaxClass (LBR_TaxClass_ID,AD_Client_ID,AD_Org_ID,IsActive,Created,CreatedBy,Updated,UpdatedBy,LBR_TaxClass_UU,Value,Name,LBR_TaxStatus_ID) VALUES (1120113,0,0,'Y',TO_TIMESTAMP('2025-11-14 11:05:50','YYYY-MM-DD HH24:MI:SS'),100,TO_TIMESTAMP('2025-11-14 11:05:50','YYYY-MM-DD HH24:MI:SS'),100,'d54e81b9-1805-4ebc-b7b4-c526db285db6','550016','Regime Especial de Incentivos para o Desenvolvimento da Infr',20222)
;

-- 14 de nov de 2025 11:05:50 BRT
INSERT INTO LBR_TaxClass (LBR_TaxClass_ID,AD_Client_ID,AD_Org_ID,IsActive,Created,CreatedBy,Updated,UpdatedBy,LBR_TaxClass_UU,Value,Name,LBR_TaxStatus_ID) VALUES (1120114,0,0,'Y',TO_TIMESTAMP('2025-11-14 11:05:50','YYYY-MM-DD HH24:MI:SS'),100,TO_TIMESTAMP('2025-11-14 11:05:50','YYYY-MM-DD HH24:MI:SS'),100,'2389f1cc-959a-4b9c-811e-d0f570ec43b4','550017','Regime Tributário para Incentivo à Atividade Econômica Naval',20222)
;

-- 14 de nov de 2025 11:05:51 BRT
INSERT INTO LBR_TaxClass (LBR_TaxClass_ID,AD_Client_ID,AD_Org_ID,IsActive,Created,CreatedBy,Updated,UpdatedBy,LBR_TaxClass_UU,Value,Name,LBR_TaxStatus_ID) VALUES (1120115,0,0,'Y',TO_TIMESTAMP('2025-11-14 11:05:50','YYYY-MM-DD HH24:MI:SS'),100,TO_TIMESTAMP('2025-11-14 11:05:50','YYYY-MM-DD HH24:MI:SS'),100,'616e6a95-38fa-4ae2-8662-a97c229eefde','550018','Desoneração da aquisição de bens de capital, observado o art',20222)
;

-- 14 de nov de 2025 11:05:51 BRT
INSERT INTO LBR_TaxClass (LBR_TaxClass_ID,AD_Client_ID,AD_Org_ID,IsActive,Created,CreatedBy,Updated,UpdatedBy,LBR_TaxClass_UU,Value,Name,LBR_TaxStatus_ID) VALUES (1120116,0,0,'Y',TO_TIMESTAMP('2025-11-14 11:05:51','YYYY-MM-DD HH24:MI:SS'),100,TO_TIMESTAMP('2025-11-14 11:05:51','YYYY-MM-DD HH24:MI:SS'),100,'026af1af-2c70-4a24-bceb-f4add1623b96','550019','Importação de bem material por indústria incentivada para ut',20222)
;

-- 14 de nov de 2025 11:05:51 BRT
INSERT INTO LBR_TaxClass (LBR_TaxClass_ID,AD_Client_ID,AD_Org_ID,IsActive,Created,CreatedBy,Updated,UpdatedBy,LBR_TaxClass_UU,Value,Name,LBR_TaxStatus_ID) VALUES (1120117,0,0,'Y',TO_TIMESTAMP('2025-11-14 11:05:51','YYYY-MM-DD HH24:MI:SS'),100,TO_TIMESTAMP('2025-11-14 11:05:51','YYYY-MM-DD HH24:MI:SS'),100,'65e72be7-1e0c-45bb-83b4-3b50272477c3','550020','Áreas de livre comércio, observado o art. 461 da Lei Complem',20222)
;

-- 14 de nov de 2025 11:05:52 BRT
INSERT INTO LBR_TaxClass (LBR_TaxClass_ID,AD_Client_ID,AD_Org_ID,IsActive,Created,CreatedBy,Updated,UpdatedBy,LBR_TaxClass_UU,Value,Name,LBR_TaxStatus_ID) VALUES (1120118,0,0,'Y',TO_TIMESTAMP('2025-11-14 11:05:51','YYYY-MM-DD HH24:MI:SS'),100,TO_TIMESTAMP('2025-11-14 11:05:51','YYYY-MM-DD HH24:MI:SS'),100,'e2bd8e5c-a151-41e9-b80b-3461f702b96c','550021','Fornecimento de produtos agropecuários in natura para contri',20222)
;

-- 14 de nov de 2025 11:05:52 BRT
INSERT INTO LBR_TaxClass (LBR_TaxClass_ID,AD_Client_ID,AD_Org_ID,IsActive,Created,CreatedBy,Updated,UpdatedBy,LBR_TaxClass_UU,Value,Name,LBR_TaxStatus_ID) VALUES (1120119,0,0,'Y',TO_TIMESTAMP('2025-11-14 11:05:52','YYYY-MM-DD HH24:MI:SS'),100,TO_TIMESTAMP('2025-11-14 11:05:52','YYYY-MM-DD HH24:MI:SS'),100,'163289b5-4faa-4b5a-a9c0-b3844abe9d87','620001','Tributação monofásica sobre combustíveis, observados os art.',20223)
;

-- 14 de nov de 2025 11:05:52 BRT
INSERT INTO LBR_TaxClass (LBR_TaxClass_ID,AD_Client_ID,AD_Org_ID,IsActive,Created,CreatedBy,Updated,UpdatedBy,LBR_TaxClass_UU,Value,Name,LBR_TaxStatus_ID) VALUES (1120120,0,0,'Y',TO_TIMESTAMP('2025-11-14 11:05:52','YYYY-MM-DD HH24:MI:SS'),100,TO_TIMESTAMP('2025-11-14 11:05:52','YYYY-MM-DD HH24:MI:SS'),100,'c2ad41e7-96c1-4d13-9b7d-9e66fab2161e','620002','Tributação monofásica com responsabilidade pela retenção sob',20223)
;

-- 14 de nov de 2025 11:05:53 BRT
INSERT INTO LBR_TaxClass (LBR_TaxClass_ID,AD_Client_ID,AD_Org_ID,IsActive,Created,CreatedBy,Updated,UpdatedBy,LBR_TaxClass_UU,Value,Name,LBR_TaxStatus_ID) VALUES (1120121,0,0,'Y',TO_TIMESTAMP('2025-11-14 11:05:52','YYYY-MM-DD HH24:MI:SS'),100,TO_TIMESTAMP('2025-11-14 11:05:52','YYYY-MM-DD HH24:MI:SS'),100,'758b807f-11b5-40e0-aaf8-8634288487e9','620003','Tributação monofásica com tributos retidos por responsabilid',20223)
;

-- 14 de nov de 2025 11:05:53 BRT
INSERT INTO LBR_TaxClass (LBR_TaxClass_ID,AD_Client_ID,AD_Org_ID,IsActive,Created,CreatedBy,Updated,UpdatedBy,LBR_TaxClass_UU,Value,Name,LBR_TaxStatus_ID) VALUES (1120122,0,0,'Y',TO_TIMESTAMP('2025-11-14 11:05:53','YYYY-MM-DD HH24:MI:SS'),100,TO_TIMESTAMP('2025-11-14 11:05:53','YYYY-MM-DD HH24:MI:SS'),100,'9129a171-2ac8-4f30-a513-3ee9e33a7ce8','620004','Tributação monofásica sobre mistura de EAC com gasolina A em',20223)
;

-- 14 de nov de 2025 11:05:53 BRT
INSERT INTO LBR_TaxClass (LBR_TaxClass_ID,AD_Client_ID,AD_Org_ID,IsActive,Created,CreatedBy,Updated,UpdatedBy,LBR_TaxClass_UU,Value,Name,LBR_TaxStatus_ID) VALUES (1120123,0,0,'Y',TO_TIMESTAMP('2025-11-14 11:05:53','YYYY-MM-DD HH24:MI:SS'),100,TO_TIMESTAMP('2025-11-14 11:05:53','YYYY-MM-DD HH24:MI:SS'),100,'4b06da15-dc2e-42da-9cb3-400c3ed49859','620005','Tributação monofásica sobre mistura de EAC com gasolina A em',20223)
;

-- 14 de nov de 2025 11:05:54 BRT
INSERT INTO LBR_TaxClass (LBR_TaxClass_ID,AD_Client_ID,AD_Org_ID,IsActive,Created,CreatedBy,Updated,UpdatedBy,LBR_TaxClass_UU,Value,Name,LBR_TaxStatus_ID) VALUES (1120124,0,0,'Y',TO_TIMESTAMP('2025-11-14 11:05:53','YYYY-MM-DD HH24:MI:SS'),100,TO_TIMESTAMP('2025-11-14 11:05:53','YYYY-MM-DD HH24:MI:SS'),100,'41e83a68-4939-4dbb-b974-61df2c8d4b7e','620006','Tributação monofásica sobre combustíveis cobrada anteriormen',20223)
;

-- 14 de nov de 2025 11:05:54 BRT
INSERT INTO LBR_TaxClass (LBR_TaxClass_ID,AD_Client_ID,AD_Org_ID,IsActive,Created,CreatedBy,Updated,UpdatedBy,LBR_TaxClass_UU,Value,Name,LBR_TaxStatus_ID) VALUES (1120125,0,0,'Y',TO_TIMESTAMP('2025-11-14 11:05:54','YYYY-MM-DD HH24:MI:SS'),100,TO_TIMESTAMP('2025-11-14 11:05:54','YYYY-MM-DD HH24:MI:SS'),100,'a46b2d67-1356-48ff-a3e2-6b9227c9dd44','800001','Fusão, cisão ou incorporação, observado o art. 55 da Lei Com',20224)
;

-- 14 de nov de 2025 11:05:54 BRT
INSERT INTO LBR_TaxClass (LBR_TaxClass_ID,AD_Client_ID,AD_Org_ID,IsActive,Created,CreatedBy,Updated,UpdatedBy,LBR_TaxClass_UU,Value,Name,LBR_TaxStatus_ID) VALUES (1120126,0,0,'Y',TO_TIMESTAMP('2025-11-14 11:05:54','YYYY-MM-DD HH24:MI:SS'),100,TO_TIMESTAMP('2025-11-14 11:05:54','YYYY-MM-DD HH24:MI:SS'),100,'a189d97c-4bcb-43dd-8dc8-a90f6454ba1d','800002','Transferência de crédito do associado, inclusive as cooperat',20224)
;

-- 14 de nov de 2025 11:05:55 BRT
INSERT INTO LBR_TaxClass (LBR_TaxClass_ID,AD_Client_ID,AD_Org_ID,IsActive,Created,CreatedBy,Updated,UpdatedBy,LBR_TaxClass_UU,Value,Name,LBR_TaxStatus_ID) VALUES (1120127,0,0,'Y',TO_TIMESTAMP('2025-11-14 11:05:54','YYYY-MM-DD HH24:MI:SS'),100,TO_TIMESTAMP('2025-11-14 11:05:54','YYYY-MM-DD HH24:MI:SS'),100,'7d6f22e2-44ff-4a99-bd6b-b7d9f73bca18','810001','Crédito presumido sobre o valor apurado nos fornecimentos a ',20225)
;

-- 14 de nov de 2025 11:05:55 BRT
INSERT INTO LBR_TaxClass (LBR_TaxClass_ID,AD_Client_ID,AD_Org_ID,IsActive,Created,CreatedBy,Updated,UpdatedBy,LBR_TaxClass_UU,Value,Name,LBR_TaxStatus_ID) VALUES (1120128,0,0,'Y',TO_TIMESTAMP('2025-11-14 11:05:55','YYYY-MM-DD HH24:MI:SS'),100,TO_TIMESTAMP('2025-11-14 11:05:55','YYYY-MM-DD HH24:MI:SS'),100,'95eeb2c4-30f8-4e94-8305-c4976de828d5','811001','Anulação de crédito proporcional ao valor das operações imun',20226)
;

-- 14 de nov de 2025 11:05:55 BRT
INSERT INTO LBR_TaxClass (LBR_TaxClass_ID,AD_Client_ID,AD_Org_ID,IsActive,Created,CreatedBy,Updated,UpdatedBy,LBR_TaxClass_UU,Value,Name,LBR_TaxStatus_ID) VALUES (1120129,0,0,'Y',TO_TIMESTAMP('2025-11-14 11:05:55','YYYY-MM-DD HH24:MI:SS'),100,TO_TIMESTAMP('2025-11-14 11:05:55','YYYY-MM-DD HH24:MI:SS'),100,'6e33d0a3-6310-414e-81f7-3a3b62cf9bf1','811002','Débitos de notas fiscais não processadas na apuração, observ',20226)
;

-- 14 de nov de 2025 11:05:56 BRT
INSERT INTO LBR_TaxClass (LBR_TaxClass_ID,AD_Client_ID,AD_Org_ID,IsActive,Created,CreatedBy,Updated,UpdatedBy,LBR_TaxClass_UU,Value,Name,LBR_TaxStatus_ID) VALUES (1120130,0,0,'Y',TO_TIMESTAMP('2025-11-14 11:05:55','YYYY-MM-DD HH24:MI:SS'),100,TO_TIMESTAMP('2025-11-14 11:05:55','YYYY-MM-DD HH24:MI:SS'),100,'736e963a-aafc-4162-8edc-ce5094f73941','811003','Débitos apurados após o desenquadramento do regime Simples N',20226)
;

-- 14 de nov de 2025 11:05:56 BRT
INSERT INTO LBR_TaxClass (LBR_TaxClass_ID,AD_Client_ID,AD_Org_ID,IsActive,Created,CreatedBy,Updated,UpdatedBy,LBR_TaxClass_UU,Value,Name,LBR_TaxStatus_ID) VALUES (1120131,0,0,'Y',TO_TIMESTAMP('2025-11-14 11:05:56','YYYY-MM-DD HH24:MI:SS'),100,TO_TIMESTAMP('2025-11-14 11:05:56','YYYY-MM-DD HH24:MI:SS'),100,'61c1f65a-f708-47e0-a2f5-5405bc675741','820001','Documento com informações de fornecimento de serviços de pla',20227)
;

-- 14 de nov de 2025 11:05:56 BRT
INSERT INTO LBR_TaxClass (LBR_TaxClass_ID,AD_Client_ID,AD_Org_ID,IsActive,Created,CreatedBy,Updated,UpdatedBy,LBR_TaxClass_UU,Value,Name,LBR_TaxStatus_ID) VALUES (1120132,0,0,'Y',TO_TIMESTAMP('2025-11-14 11:05:56','YYYY-MM-DD HH24:MI:SS'),100,TO_TIMESTAMP('2025-11-14 11:05:56','YYYY-MM-DD HH24:MI:SS'),100,'853d2357-10aa-45f8-9886-ed27b256caca','820002','Documento com informações de fornecimento de serviços de pla',20227)
;

-- 14 de nov de 2025 11:05:57 BRT
INSERT INTO LBR_TaxClass (LBR_TaxClass_ID,AD_Client_ID,AD_Org_ID,IsActive,Created,CreatedBy,Updated,UpdatedBy,LBR_TaxClass_UU,Value,Name,LBR_TaxStatus_ID) VALUES (1120133,0,0,'Y',TO_TIMESTAMP('2025-11-14 11:05:56','YYYY-MM-DD HH24:MI:SS'),100,TO_TIMESTAMP('2025-11-14 11:05:56','YYYY-MM-DD HH24:MI:SS'),100,'2dcf4c26-2bb3-49a8-9103-da82f9fcf23a','820003','Documento com informações de fornecimento de serviços de pla',20227)
;

-- 14 de nov de 2025 11:05:57 BRT
INSERT INTO LBR_TaxClass (LBR_TaxClass_ID,AD_Client_ID,AD_Org_ID,IsActive,Created,CreatedBy,Updated,UpdatedBy,LBR_TaxClass_UU,Value,Name,LBR_TaxStatus_ID) VALUES (1120134,0,0,'Y',TO_TIMESTAMP('2025-11-14 11:05:57','YYYY-MM-DD HH24:MI:SS'),100,TO_TIMESTAMP('2025-11-14 11:05:57','YYYY-MM-DD HH24:MI:SS'),100,'1781443c-dc71-46e5-afb4-cf136b96f0f8','820004','Documento com informações de prestação de serviços de consur',20227)
;

-- 14 de nov de 2025 11:05:57 BRT
INSERT INTO LBR_TaxClass (LBR_TaxClass_ID,AD_Client_ID,AD_Org_ID,IsActive,Created,CreatedBy,Updated,UpdatedBy,LBR_TaxClass_UU,Value,Name,LBR_TaxStatus_ID) VALUES (1120135,0,0,'Y',TO_TIMESTAMP('2025-11-14 11:05:57','YYYY-MM-DD HH24:MI:SS'),100,TO_TIMESTAMP('2025-11-14 11:05:57','YYYY-MM-DD HH24:MI:SS'),100,'3ee21591-eb88-447f-819a-a43269ed2d34','820005','Documento com informações de alienação de bens imóveis, mas ',20227)
;

-- 14 de nov de 2025 11:05:57 BRT
INSERT INTO LBR_TaxClass (LBR_TaxClass_ID,AD_Client_ID,AD_Org_ID,IsActive,Created,CreatedBy,Updated,UpdatedBy,LBR_TaxClass_UU,Value,Name,LBR_TaxStatus_ID) VALUES (1120136,0,0,'Y',TO_TIMESTAMP('2025-11-14 11:05:57','YYYY-MM-DD HH24:MI:SS'),100,TO_TIMESTAMP('2025-11-14 11:05:57','YYYY-MM-DD HH24:MI:SS'),100,'acb2c43d-4413-414d-beff-b5e5ce9c4421','820006','Documento com informações de fornecimento de serviços de exp',20227)
;

-- 14 de nov de 2025 11:05:58 BRT
INSERT INTO LBR_TaxClass (LBR_TaxClass_ID,AD_Client_ID,AD_Org_ID,IsActive,Created,CreatedBy,Updated,UpdatedBy,LBR_TaxClass_UU,Value,Name,LBR_TaxStatus_ID) VALUES (1120137,0,0,'Y',TO_TIMESTAMP('2025-11-14 11:05:57','YYYY-MM-DD HH24:MI:SS'),100,TO_TIMESTAMP('2025-11-14 11:05:57','YYYY-MM-DD HH24:MI:SS'),100,'31c38177-0aa3-4fc2-9dde-af47297ebf4c','830001','Documento com  exclusão da base de cálculo da CBS e do IBS r',20228)
;

-- 14 de nov de 2025 11:07:56 BRT
INSERT INTO AD_Process_Para (AD_Process_Para_ID,AD_Client_ID,AD_Org_ID,IsActive,Created,CreatedBy,Updated,UpdatedBy,Name,Description,Help,AD_Process_ID,SeqNo,AD_Reference_ID,IsRange,FieldLength,IsMandatory,ColumnName,IsCentrallyMaintained,EntityType,AD_Element_ID,AD_Process_Para_UU,IsEncrypted) VALUES (1120671,0,0,'Y',TO_TIMESTAMP('2025-11-14 11:07:55','YYYY-MM-DD HH24:MI:SS'),100,TO_TIMESTAMP('2025-11-14 11:07:55','YYYY-MM-DD HH24:MI:SS'),100,'Valid from','Valid from including this date (first day)','The Valid From date indicates the first day of a date range',1120341,20,15,'N',0,'N','ValidFrom','Y','LBRA',617,'563328b2-112d-4c73-8323-3b5c20a16eb9','N')
;

-- 3 de dez de 2025 16:50:27 BRT
INSERT INTO LBR_TaxGroup (LBR_TaxGroup_ID,AD_Client_ID,AD_Org_ID,IsActive,Created,CreatedBy,Updated,UpdatedBy,Name,LBR_TaxGroup_UU) VALUES (20013,0,0,'Y',TO_TIMESTAMP('2025-12-03 16:50:25','YYYY-MM-DD HH24:MI:SS'),100,TO_TIMESTAMP('2025-12-03 16:50:25','YYYY-MM-DD HH24:MI:SS'),100,'CBS','c1f23d6e-2b58-4cb5-9dca-2a8197514236')
;

-- 3 de dez de 2025 16:50:35 BRT
INSERT INTO LBR_TaxGroup (LBR_TaxGroup_ID,AD_Client_ID,AD_Org_ID,IsActive,Created,CreatedBy,Updated,UpdatedBy,Name,LBR_TaxGroup_UU) VALUES (20014,0,0,'Y',TO_TIMESTAMP('2025-12-03 16:50:34','YYYY-MM-DD HH24:MI:SS'),100,TO_TIMESTAMP('2025-12-03 16:50:34','YYYY-MM-DD HH24:MI:SS'),100,'IBSUF','1b69303c-4c67-4c43-8584-8edb606aea93')
;

-- 3 de dez de 2025 16:50:42 BRT
INSERT INTO LBR_TaxGroup (LBR_TaxGroup_ID,AD_Client_ID,AD_Org_ID,IsActive,Created,CreatedBy,Updated,UpdatedBy,Name,LBR_TaxGroup_UU) VALUES (20015,0,0,'Y',TO_TIMESTAMP('2025-12-03 16:50:41','YYYY-MM-DD HH24:MI:SS'),100,TO_TIMESTAMP('2025-12-03 16:50:41','YYYY-MM-DD HH24:MI:SS'),100,'IBSMun','d22d91fb-b9db-4771-ab34-3b99033f2062')
;

-- 3 de dez de 2025 16:50:48 BRT
INSERT INTO LBR_TaxGroup (LBR_TaxGroup_ID,AD_Client_ID,AD_Org_ID,IsActive,Created,CreatedBy,Updated,UpdatedBy,Name,LBR_TaxGroup_UU) VALUES (20016,0,0,'Y',TO_TIMESTAMP('2025-12-03 16:50:47','YYYY-MM-DD HH24:MI:SS'),100,TO_TIMESTAMP('2025-12-03 16:50:47','YYYY-MM-DD HH24:MI:SS'),100,'IS','918bf810-7cad-4144-af54-b1144e76d1e1')
;

-- 3 de dez de 2025 17:02:03 BRT
INSERT INTO LBR_Tax (LBR_Tax_ID,AD_Org_ID,AD_Client_ID,IsActive,Created,CreatedBy,Updated,UpdatedBy,LBR_Tax_UU) VALUES (1120839,0,0,'Y',TO_TIMESTAMP('2025-12-03 17:02:02','YYYY-MM-DD HH24:MI:SS'),100,TO_TIMESTAMP('2025-12-03 17:02:02','YYYY-MM-DD HH24:MI:SS'),100,'0f335c24-c958-4f6e-a9c2-be4f86bdeca9')
;

-- 3 de dez de 2025 17:08:32 BRT
INSERT INTO AD_Column (AD_Column_ID,Version,Name,AD_Table_ID,ColumnName,FieldLength,IsKey,IsParent,IsMandatory,IsTranslated,IsIdentifier,SeqNo,IsEncrypted,AD_Reference_ID,AD_Client_ID,AD_Org_ID,IsActive,Created,CreatedBy,Updated,UpdatedBy,AD_Element_ID,IsUpdateable,IsSelectionColumn,EntityType,IsSyncDatabase,IsAlwaysUpdateable,IsAutocomplete,IsAllowLogging,AD_Column_UU,IsAllowCopy,SeqNoSelection,IsToolbarButton,IsSecure,FKConstraintType,IsHtml) VALUES (1134437,0,'Tax Class',1000007,'LBR_TaxClass_ID',10,'N','N','N','N','N',0,'N',19,0,0,'Y',TO_TIMESTAMP('2025-12-03 17:08:30','YYYY-MM-DD HH24:MI:SS'),100,TO_TIMESTAMP('2025-12-03 17:08:30','YYYY-MM-DD HH24:MI:SS'),100,1123526,'Y','N','LBRA','N','N','N','Y','e0614418-1ad1-4b44-ac1c-500cde7aed6e','Y',0,'N','N','N','N')
;

-- 3 de dez de 2025 17:08:36 BRT
UPDATE AD_Column SET FKConstraintName='LBRTaxClass_LBRTaxLine', FKConstraintType='N',Updated=TO_TIMESTAMP('2025-12-03 17:08:36','YYYY-MM-DD HH24:MI:SS'),UpdatedBy=100 WHERE AD_Column_ID=1134437
;

-- 3 de dez de 2025 17:08:36 BRT
ALTER TABLE LBR_TaxLine ADD COLUMN LBR_TaxClass_ID NUMERIC(10) DEFAULT NULL 
;

-- 3 de dez de 2025 17:08:36 BRT
ALTER TABLE LBR_TaxLine ADD CONSTRAINT LBRTaxClass_LBRTaxLine FOREIGN KEY (LBR_TaxClass_ID) REFERENCES lbr_taxclass(lbr_taxclass_id) DEFERRABLE INITIALLY DEFERRED
;

-- 3 de dez de 2025 17:09:23 BRT
INSERT INTO AD_Field (AD_Field_ID,Name,AD_Tab_ID,AD_Column_ID,IsDisplayed,DisplayLength,SeqNo,IsSameLine,IsHeading,IsFieldOnly,IsEncrypted,AD_Client_ID,AD_Org_ID,IsActive,Created,CreatedBy,Updated,UpdatedBy,IsReadOnly,IsCentrallyMaintained,EntityType,AD_Field_UU,IsDisplayedGrid,SeqNoGrid,ColumnSpan) VALUES (1132321,'Tax Class',1120280,1134437,'Y',10,70,'N','N','N','N',0,0,'Y',TO_TIMESTAMP('2025-12-03 17:09:22','YYYY-MM-DD HH24:MI:SS'),100,TO_TIMESTAMP('2025-12-03 17:09:22','YYYY-MM-DD HH24:MI:SS'),100,'N','Y','LBRA','a4b83450-c6b0-4536-9668-7e20fbc2e7db','Y',70,2)
;

-- 3 de dez de 2025 17:09:34 BRT
UPDATE AD_Field SET IsDisplayed='Y', SeqNo=70, AD_Reference_Value_ID=NULL, AD_Val_Rule_ID=NULL, XPosition=4, IsToolbarButton=NULL,Updated=TO_TIMESTAMP('2025-12-03 17:09:34','YYYY-MM-DD HH24:MI:SS'),UpdatedBy=100 WHERE AD_Field_ID=1132321
;

-- 3 de dez de 2025 17:09:35 BRT
UPDATE AD_Field SET SeqNo=0, AD_Reference_Value_ID=NULL, AD_Val_Rule_ID=NULL, IsToolbarButton=NULL,Updated=TO_TIMESTAMP('2025-12-03 17:09:35','YYYY-MM-DD HH24:MI:SS'),UpdatedBy=100 WHERE AD_Field_ID=1127207
;

-- 3 de dez de 2025 17:09:44 BRT
UPDATE AD_Field SET SeqNoGrid=60,IsDisplayedGrid='Y', Updated=statement_timestamp(), UpdatedBy=100 WHERE AD_Field_ID=1132321
;

-- 3 de dez de 2025 17:09:44 BRT
UPDATE AD_Field SET SeqNoGrid=70,IsDisplayedGrid='Y', Updated=statement_timestamp(), UpdatedBy=100 WHERE AD_Field_ID=1127200
;

-- 3 de dez de 2025 17:10:41 BRT
UPDATE AD_UserPreference SET IsDetailedZoomAcross='Y', IsUseSimilarTo='Y',Updated=TO_TIMESTAMP('2025-12-03 17:10:41','YYYY-MM-DD HH24:MI:SS'),UpdatedBy=100 WHERE AD_UserPreference_ID=2000001
;

-- 3 de dez de 2025 17:11:56 BRT
INSERT INTO AD_Val_Rule (AD_Val_Rule_ID,Name,Type,Code,AD_Client_ID,AD_Org_ID,IsActive,Created,CreatedBy,Updated,UpdatedBy,EntityType,AD_Val_Rule_UU) VALUES (1120214,'LBR_TaxClass of Tax Status','S','LBR_TaxClass.LBR_TaxStatus_ID=@LBR_TaxStatus_ID@',0,0,'Y',TO_TIMESTAMP('2025-12-03 17:11:55','YYYY-MM-DD HH24:MI:SS'),100,TO_TIMESTAMP('2025-12-03 17:11:55','YYYY-MM-DD HH24:MI:SS'),100,'LBRA','e5e20430-b452-427e-aabf-b919590c1925')
;

-- 3 de dez de 2025 17:12:38 BRT
UPDATE AD_Column SET AD_Val_Rule_ID=1120214,Updated=TO_TIMESTAMP('2025-12-03 17:12:38','YYYY-MM-DD HH24:MI:SS'),UpdatedBy=100 WHERE AD_Column_ID=1134437
;

-- 3 de dez de 2025 17:22:50 BRT
UPDATE AD_Column SET SeqNo=2,Updated=TO_TIMESTAMP('2025-12-03 17:22:50','YYYY-MM-DD HH24:MI:SS'),UpdatedBy=100 WHERE AD_Column_ID=1134435
;

-- 3 de dez de 2025 17:22:59 BRT
UPDATE AD_Column SET IsIdentifier='Y', SeqNo=1,Updated=TO_TIMESTAMP('2025-12-03 17:22:59','YYYY-MM-DD HH24:MI:SS'),UpdatedBy=100 WHERE AD_Column_ID=1134434
;

-- 3 de dez de 2025 17:23:53 BRT
UPDATE AD_Field SET SeqNoGrid=50,IsDisplayedGrid='Y', Updated=statement_timestamp(), UpdatedBy=100 WHERE AD_Field_ID=1132321
;

-- 3 de dez de 2025 17:23:53 BRT
UPDATE AD_Field SET SeqNoGrid=60,IsDisplayedGrid='Y', Updated=statement_timestamp(), UpdatedBy=100 WHERE AD_Field_ID=1127198
;

-- 3 de dez de 2025 17:28:14 BRT
INSERT INTO LBR_Tax (LBR_Tax_ID,AD_Org_ID,AD_Client_ID,IsActive,Created,CreatedBy,Updated,UpdatedBy,LBR_Tax_UU) VALUES (1120840,0,0,'Y',TO_TIMESTAMP('2025-12-03 17:28:12','YYYY-MM-DD HH24:MI:SS'),100,TO_TIMESTAMP('2025-12-03 17:28:12','YYYY-MM-DD HH24:MI:SS'),100,'d42e6306-9247-4b40-b0ef-210145b03fea')
;

-- 3 de dez de 2025 23:56:58 BRT
INSERT INTO AD_Column (AD_Column_ID,Version,Name,AD_Table_ID,AD_Val_Rule_ID,ColumnName,FieldLength,IsKey,IsParent,IsMandatory,IsTranslated,IsIdentifier,SeqNo,IsEncrypted,AD_Reference_ID,AD_Client_ID,AD_Org_ID,IsActive,Created,CreatedBy,Updated,UpdatedBy,AD_Element_ID,IsUpdateable,IsSelectionColumn,EntityType,IsSyncDatabase,IsAlwaysUpdateable,IsAutocomplete,IsAllowLogging,AD_Column_UU,IsAllowCopy,SeqNoSelection,IsToolbarButton,IsSecure,FKConstraintType,IsHtml) VALUES (1134438,0,'Tax Class',1000035,1120214,'LBR_TaxClass_ID',10,'N','N','N','N','N',0,'N',19,0,0,'Y',TO_TIMESTAMP('2025-12-03 23:56:54','YYYY-MM-DD HH24:MI:SS'),100,TO_TIMESTAMP('2025-12-03 23:56:54','YYYY-MM-DD HH24:MI:SS'),100,1123526,'Y','N','LBRA','N','N','N','Y','c7a20d20-a7da-46c9-bc7e-3d8db97d5872','Y',0,'N','N','N','N')
;

-- 3 de dez de 2025 23:57:02 BRT
UPDATE AD_Column SET FKConstraintName='LBRTaxClass_LBRNFLineTax', FKConstraintType='N',Updated=TO_TIMESTAMP('2025-12-03 23:57:02','YYYY-MM-DD HH24:MI:SS'),UpdatedBy=100 WHERE AD_Column_ID=1134438
;

-- 3 de dez de 2025 23:57:02 BRT
ALTER TABLE LBR_NFLineTax ADD COLUMN LBR_TaxClass_ID NUMERIC(10) DEFAULT NULL 
;

-- 3 de dez de 2025 23:57:02 BRT
ALTER TABLE LBR_NFLineTax ADD CONSTRAINT LBRTaxClass_LBRNFLineTax FOREIGN KEY (LBR_TaxClass_ID) REFERENCES lbr_taxclass(lbr_taxclass_id) DEFERRABLE INITIALLY DEFERRED
;

-- 3 de dez de 2025 23:58:51 BRT
INSERT INTO AD_Field (AD_Field_ID,Name,AD_Tab_ID,AD_Column_ID,IsDisplayed,DisplayLength,SeqNo,IsSameLine,IsHeading,IsFieldOnly,IsEncrypted,AD_Client_ID,AD_Org_ID,IsActive,Created,CreatedBy,Updated,UpdatedBy,IsReadOnly,IsCentrallyMaintained,EntityType,AD_Field_UU,IsDisplayedGrid,SeqNoGrid,ColumnSpan) VALUES (1132322,'Tax Class',1000027,1134438,'Y',10,170,'N','N','N','N',0,0,'Y',TO_TIMESTAMP('2025-12-03 23:58:47','YYYY-MM-DD HH24:MI:SS'),100,TO_TIMESTAMP('2025-12-03 23:58:47','YYYY-MM-DD HH24:MI:SS'),100,'N','Y','LBRA','59009f4a-7d09-4a6b-9f40-40310df161b0','Y',70,2)
;

-- 3 de dez de 2025 23:59:04 BRT
INSERT INTO AD_Field (AD_Field_ID,Name,AD_Tab_ID,AD_Column_ID,IsDisplayed,DisplayLength,SeqNo,IsSameLine,IsHeading,IsFieldOnly,IsEncrypted,AD_Client_ID,AD_Org_ID,IsActive,Created,CreatedBy,Updated,UpdatedBy,IsReadOnly,IsCentrallyMaintained,EntityType,AD_Field_UU,IsDisplayedGrid,SeqNoGrid,ColumnSpan) VALUES (1132323,'Tax Class',1000031,1134438,'Y',10,170,'N','N','N','N',0,0,'Y',TO_TIMESTAMP('2025-12-03 23:59:04','YYYY-MM-DD HH24:MI:SS'),100,TO_TIMESTAMP('2025-12-03 23:59:04','YYYY-MM-DD HH24:MI:SS'),100,'N','Y','LBRA','8c3c4feb-3e80-477f-a08a-de896a8712d4','Y',70,2)
;

-- 3 de dez de 2025 23:59:41 BRT
UPDATE AD_Field SET IsDisplayed='Y', SeqNo=120, AD_Reference_Value_ID=NULL, AD_Val_Rule_ID=NULL, XPosition=1, ColumnSpan=2, IsToolbarButton=NULL,Updated=TO_TIMESTAMP('2025-12-03 23:59:41','YYYY-MM-DD HH24:MI:SS'),UpdatedBy=100 WHERE AD_Field_ID=1132323
;

-- 3 de dez de 2025 23:59:41 BRT
UPDATE AD_Field SET SeqNo=130, AD_Reference_Value_ID=NULL, AD_Val_Rule_ID=NULL, IsToolbarButton=NULL,Updated=TO_TIMESTAMP('2025-12-03 23:59:41','YYYY-MM-DD HH24:MI:SS'),UpdatedBy=100 WHERE AD_Field_ID=1125774
;

-- 3 de dez de 2025 23:59:41 BRT
UPDATE AD_Field SET SeqNo=140, AD_Reference_Value_ID=NULL, AD_Val_Rule_ID=NULL, IsToolbarButton=NULL,Updated=TO_TIMESTAMP('2025-12-03 23:59:41','YYYY-MM-DD HH24:MI:SS'),UpdatedBy=100 WHERE AD_Field_ID=1131722
;

-- 3 de dez de 2025 23:59:41 BRT
UPDATE AD_Field SET SeqNo=150, AD_Reference_Value_ID=NULL, AD_Val_Rule_ID=NULL, IsToolbarButton=NULL,Updated=TO_TIMESTAMP('2025-12-03 23:59:41','YYYY-MM-DD HH24:MI:SS'),UpdatedBy=100 WHERE AD_Field_ID=1125773
;

-- 3 de dez de 2025 23:59:41 BRT
UPDATE AD_Field SET SeqNo=160, AD_Reference_Value_ID=NULL, AD_Val_Rule_ID=NULL, IsToolbarButton=NULL,Updated=TO_TIMESTAMP('2025-12-03 23:59:41','YYYY-MM-DD HH24:MI:SS'),UpdatedBy=100 WHERE AD_Field_ID=1125772
;

-- 3 de dez de 2025 23:59:41 BRT
UPDATE AD_Field SET SeqNo=170, AD_Reference_Value_ID=NULL, AD_Val_Rule_ID=NULL, IsToolbarButton=NULL,Updated=TO_TIMESTAMP('2025-12-03 23:59:41','YYYY-MM-DD HH24:MI:SS'),UpdatedBy=100 WHERE AD_Field_ID=1125775
;

-- 4 de dez de 2025 00:00:01 BRT
UPDATE AD_Field SET SeqNoGrid=60,IsDisplayedGrid='Y', Updated=statement_timestamp(), UpdatedBy=100 WHERE AD_Field_ID=1132323
;

-- 4 de dez de 2025 00:00:01 BRT
UPDATE AD_Field SET SeqNoGrid=70,IsDisplayedGrid='Y', Updated=statement_timestamp(), UpdatedBy=100 WHERE AD_Field_ID=1131722
;

-- 4 de dez de 2025 00:00:11 BRT
UPDATE AD_Field SET IsDisplayed='Y', SeqNo=120, AD_Reference_Value_ID=NULL, AD_Val_Rule_ID=NULL, XPosition=1, IsToolbarButton=NULL,Updated=TO_TIMESTAMP('2025-12-04 00:00:11','YYYY-MM-DD HH24:MI:SS'),UpdatedBy=100 WHERE AD_Field_ID=1132322
;

-- 4 de dez de 2025 00:00:11 BRT
UPDATE AD_Field SET SeqNo=130, AD_Reference_Value_ID=NULL, AD_Val_Rule_ID=NULL, IsToolbarButton=NULL,Updated=TO_TIMESTAMP('2025-12-04 00:00:11','YYYY-MM-DD HH24:MI:SS'),UpdatedBy=100 WHERE AD_Field_ID=1125687
;

-- 4 de dez de 2025 00:00:11 BRT
UPDATE AD_Field SET SeqNo=140, AD_Reference_Value_ID=NULL, AD_Val_Rule_ID=NULL, IsToolbarButton=NULL,Updated=TO_TIMESTAMP('2025-12-04 00:00:11','YYYY-MM-DD HH24:MI:SS'),UpdatedBy=100 WHERE AD_Field_ID=1131723
;

-- 4 de dez de 2025 00:00:11 BRT
UPDATE AD_Field SET SeqNo=150, AD_Reference_Value_ID=NULL, AD_Val_Rule_ID=NULL, IsToolbarButton=NULL,Updated=TO_TIMESTAMP('2025-12-04 00:00:11','YYYY-MM-DD HH24:MI:SS'),UpdatedBy=100 WHERE AD_Field_ID=1124960
;

-- 4 de dez de 2025 00:00:12 BRT
UPDATE AD_Field SET SeqNo=160, AD_Reference_Value_ID=NULL, AD_Val_Rule_ID=NULL, IsToolbarButton=NULL,Updated=TO_TIMESTAMP('2025-12-04 00:00:12','YYYY-MM-DD HH24:MI:SS'),UpdatedBy=100 WHERE AD_Field_ID=1124959
;

-- 4 de dez de 2025 00:00:12 BRT
UPDATE AD_Field SET SeqNo=170, AD_Reference_Value_ID=NULL, AD_Val_Rule_ID=NULL, IsToolbarButton=NULL,Updated=TO_TIMESTAMP('2025-12-04 00:00:12','YYYY-MM-DD HH24:MI:SS'),UpdatedBy=100 WHERE AD_Field_ID=1124961
;

-- 4 de dez de 2025 00:00:21 BRT
UPDATE AD_Field SET SeqNoGrid=60,IsDisplayedGrid='Y', Updated=statement_timestamp(), UpdatedBy=100 WHERE AD_Field_ID=1132322
;

-- 4 de dez de 2025 00:00:21 BRT
UPDATE AD_Field SET SeqNoGrid=70,IsDisplayedGrid='Y', Updated=statement_timestamp(), UpdatedBy=100 WHERE AD_Field_ID=1131723
;

-- 4 de dez de 2025 00:00:21 BRT
SELECT Register_Migration_Script ('202512021542_IBS_CBS.sql') FROM DUAL
;

