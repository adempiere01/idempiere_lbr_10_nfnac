CREATE TABLE LBR_BPartnerPIX (
    LBR_BPartnerPIX_ID      NUMERIC(10,0)    NOT NULL,
    AD_Client_ID            NUMERIC(10,0)    NOT NULL,
    AD_Org_ID               NUMERIC(10,0)    NOT NULL,
    IsActive                CHAR(1)          DEFAULT 'Y' CHECK (IsActive IN ('Y','N')) NOT NULL,
    Created                 TIMESTAMP        DEFAULT statement_timestamp() NOT NULL,
    CreatedBy               NUMERIC(10,0)    NOT NULL,
    Updated                 TIMESTAMP        DEFAULT statement_timestamp() NOT NULL,
    UpdatedBy               NUMERIC(10,0)    NOT NULL,
    LBR_BPartnerPIX_UU      VARCHAR(36)      DEFAULT NULL,
    -- Business Partner link
    C_BPartner_ID           NUMERIC(10,0)    NOT NULL,
    -- PIX fields
    LBR_PIXCode             VARCHAR(100)     NOT NULL,
    LBR_PIXType             CHAR(1)          NOT NULL, -- CPF, CNPJ, EMAIL, PHONE, RANDOM
    IsDefault               CHAR(1)          DEFAULT 'N' CHECK (IsDefault IN ('Y','N')) NOT NULL,
    CONSTRAINT LBR_BPartnerPIX_Key PRIMARY KEY (LBR_BPartnerPIX_ID),
    CONSTRAINT LBR_BPartnerPIX_UU_UQ UNIQUE (LBR_BPartnerPIX_UU),
    CONSTRAINT LBR_BPartnerPIX_BP_FK FOREIGN KEY (C_BPartner_ID)
        REFERENCES C_BPartner (C_BPartner_ID) ON DELETE CASCADE
);

-- 29 de ago de 2025 11:13:25 BRT
INSERT INTO AD_Table (AD_Table_ID,Name,TableName,LoadSeq,AccessLevel,AD_Client_ID,AD_Org_ID,IsActive,Created,CreatedBy,Updated,UpdatedBy,IsSecurityEnabled,IsDeleteable,IsHighVolume,IsView,EntityType,ImportTable,IsChangeLog,ReplicationType,CopyColumnsFromTable,IsCentrallyMaintained,AD_Table_UU,Processing,DatabaseViewDrop,CopyComponentsFromView,IsSystemLanguage) VALUES (1120790,'Partner PIX','LBR_BPartnerPIX',0,'3',0,0,'Y',TO_TIMESTAMP('2025-08-29 11:13:25','YYYY-MM-DD HH24:MI:SS'),100,TO_TIMESTAMP('2025-08-29 11:13:25','YYYY-MM-DD HH24:MI:SS'),100,'N','Y','N','N','LBRA','N','Y','L','N','Y','1dbc269d-7161-423e-ba56-9c852a16440d','N','N','N','N')
;

-- 29 de ago de 2025 11:13:54 BRT
INSERT INTO AD_Element (AD_Element_ID,AD_Client_ID,AD_Org_ID,IsActive,Created,CreatedBy,Updated,UpdatedBy,ColumnName,Name,PrintName,EntityType,AD_Element_UU) VALUES (1123520,0,0,'Y',TO_TIMESTAMP('2025-08-29 11:13:53','YYYY-MM-DD HH24:MI:SS'),100,TO_TIMESTAMP('2025-08-29 11:13:53','YYYY-MM-DD HH24:MI:SS'),100,'LBR_BPartnerPIX_ID','Partner PIX','Partner PIX','LBRA','06e43930-d944-4c31-9914-d7f4a223e26f')
;

-- 29 de ago de 2025 11:13:54 BRT
INSERT INTO AD_Column (AD_Column_ID,Version,Name,AD_Table_ID,ColumnName,FieldLength,IsKey,IsParent,IsMandatory,IsTranslated,IsIdentifier,IsEncrypted,AD_Reference_ID,AD_Client_ID,AD_Org_ID,IsActive,Created,CreatedBy,Updated,UpdatedBy,AD_Element_ID,IsUpdateable,IsSelectionColumn,EntityType,IsAlwaysUpdateable,AD_Column_UU,IsToolbarButton) VALUES (1134395,0.0,'Partner PIX',1120790,'LBR_BPartnerPIX_ID',10,'Y','N','Y','N','N','N',13,0,0,'Y',TO_TIMESTAMP('2025-08-29 11:13:53','YYYY-MM-DD HH24:MI:SS'),100,TO_TIMESTAMP('2025-08-29 11:13:53','YYYY-MM-DD HH24:MI:SS'),100,1123520,'N','N','LBRA','N','24b90e79-02d9-4a8b-acbd-7fe9db780746','N')
;

-- 29 de ago de 2025 11:13:54 BRT
INSERT INTO AD_Column (AD_Column_ID,Version,Name,Description,Help,AD_Table_ID,AD_Val_Rule_ID,ColumnName,DefaultValue,FieldLength,IsKey,IsParent,IsMandatory,IsTranslated,IsIdentifier,IsEncrypted,AD_Reference_ID,AD_Client_ID,AD_Org_ID,IsActive,Created,CreatedBy,Updated,UpdatedBy,AD_Element_ID,IsUpdateable,IsSelectionColumn,EntityType,IsAlwaysUpdateable,AD_Column_UU,IsToolbarButton,FKConstraintType) VALUES (1134396,0.0,'Client','Client/Tenant for this installation.','A Client is a company or a legal entity. You cannot share data between Clients. Tenant is a synonym for Client.',1120790,129,'AD_Client_ID','@#AD_Client_ID@',10,'N','N','Y','N','N','N',19,0,0,'Y',TO_TIMESTAMP('2025-08-29 11:13:54','YYYY-MM-DD HH24:MI:SS'),100,TO_TIMESTAMP('2025-08-29 11:13:54','YYYY-MM-DD HH24:MI:SS'),100,102,'N','N','LBRA','N','4dbf9cae-3ceb-4a55-896b-94e8f75c842e','N','D')
;

-- 29 de ago de 2025 11:13:55 BRT
INSERT INTO AD_Column (AD_Column_ID,Version,Name,Description,Help,AD_Table_ID,AD_Val_Rule_ID,ColumnName,DefaultValue,FieldLength,IsKey,IsParent,IsMandatory,IsTranslated,IsIdentifier,IsEncrypted,AD_Reference_ID,AD_Client_ID,AD_Org_ID,IsActive,Created,CreatedBy,Updated,UpdatedBy,AD_Element_ID,IsUpdateable,IsSelectionColumn,EntityType,IsAlwaysUpdateable,AD_Column_UU,IsToolbarButton,FKConstraintType) VALUES (1134397,0.0,'Organization','Organizational entity within client','An organization is a unit of your client or legal entity - examples are store, department. You can share data between organizations.',1120790,104,'AD_Org_ID','@#AD_Org_ID@',10,'N','N','Y','N','N','N',19,0,0,'Y',TO_TIMESTAMP('2025-08-29 11:13:55','YYYY-MM-DD HH24:MI:SS'),100,TO_TIMESTAMP('2025-08-29 11:13:55','YYYY-MM-DD HH24:MI:SS'),100,113,'N','N','LBRA','N','a727ce63-78a9-441e-b31f-a2a52ece12d7','N','D')
;

-- 29 de ago de 2025 11:13:55 BRT
INSERT INTO AD_Column (AD_Column_ID,Version,Name,Description,Help,AD_Table_ID,ColumnName,DefaultValue,FieldLength,IsKey,IsParent,IsMandatory,IsTranslated,IsIdentifier,IsEncrypted,AD_Reference_ID,AD_Client_ID,AD_Org_ID,IsActive,Created,CreatedBy,Updated,UpdatedBy,AD_Element_ID,IsUpdateable,IsSelectionColumn,EntityType,IsAlwaysUpdateable,AD_Column_UU,IsToolbarButton) VALUES (1134398,0.0,'Active','The record is active in the system','There are two methods of making records unavailable in the system: One is to delete the record, the other is to de-activate the record. A de-activated record is not available for selection, but available for reports.
There are two reasons for de-activating and not deleting records:
(1) The system requires the record for audit purposes.
(2) The record is referenced by other records. E.g., you cannot delete a Business Partner, if there are invoices for this partner record existing. You de-activate the Business Partner and prevent that this record is used for future entries.',1120790,'IsActive','Y',1,'N','N','Y','N','N','N',20,0,0,'Y',TO_TIMESTAMP('2025-08-29 11:13:55','YYYY-MM-DD HH24:MI:SS'),100,TO_TIMESTAMP('2025-08-29 11:13:55','YYYY-MM-DD HH24:MI:SS'),100,348,'Y','N','LBRA','N','29f7dee8-095b-430c-9042-6ea77205dbb7','N')
;

-- 29 de ago de 2025 11:13:56 BRT
INSERT INTO AD_Column (AD_Column_ID,Version,Name,Description,Help,AD_Table_ID,ColumnName,DefaultValue,FieldLength,IsKey,IsParent,IsMandatory,IsTranslated,IsIdentifier,IsEncrypted,AD_Reference_ID,AD_Client_ID,AD_Org_ID,IsActive,Created,CreatedBy,Updated,UpdatedBy,AD_Element_ID,IsUpdateable,IsSelectionColumn,EntityType,IsAlwaysUpdateable,AD_Column_UU,IsToolbarButton) VALUES (1134399,0.0,'Created','Date this record was created','The Created field indicates the date that this record was created.',1120790,'Created','SYSDATE',29,'N','N','Y','N','N','N',16,0,0,'Y',TO_TIMESTAMP('2025-08-29 11:13:55','YYYY-MM-DD HH24:MI:SS'),100,TO_TIMESTAMP('2025-08-29 11:13:55','YYYY-MM-DD HH24:MI:SS'),100,245,'N','N','LBRA','N','ed2f3238-81ab-4138-bc13-41fc1c610125','N')
;

-- 29 de ago de 2025 11:13:56 BRT
INSERT INTO AD_Column (AD_Column_ID,Version,Name,Description,Help,AD_Table_ID,ColumnName,FieldLength,IsKey,IsParent,IsMandatory,IsTranslated,IsIdentifier,IsEncrypted,AD_Reference_ID,AD_Reference_Value_ID,AD_Client_ID,AD_Org_ID,IsActive,Created,CreatedBy,Updated,UpdatedBy,AD_Element_ID,IsUpdateable,IsSelectionColumn,EntityType,IsAlwaysUpdateable,AD_Column_UU,IsToolbarButton,FKConstraintType) VALUES (1134400,0.0,'Created By','User who created this records','The Created By field indicates the user who created this record.',1120790,'CreatedBy',10,'N','N','Y','N','N','N',18,110,0,0,'Y',TO_TIMESTAMP('2025-08-29 11:13:56','YYYY-MM-DD HH24:MI:SS'),100,TO_TIMESTAMP('2025-08-29 11:13:56','YYYY-MM-DD HH24:MI:SS'),100,246,'N','N','LBRA','N','e0004a3f-138d-4283-8132-ddd28e2df688','N','D')
;

-- 29 de ago de 2025 11:13:56 BRT
INSERT INTO AD_Column (AD_Column_ID,Version,Name,Description,Help,AD_Table_ID,ColumnName,DefaultValue,FieldLength,IsKey,IsParent,IsMandatory,IsTranslated,IsIdentifier,IsEncrypted,AD_Reference_ID,AD_Client_ID,AD_Org_ID,IsActive,Created,CreatedBy,Updated,UpdatedBy,AD_Element_ID,IsUpdateable,IsSelectionColumn,EntityType,IsAlwaysUpdateable,AD_Column_UU,IsToolbarButton) VALUES (1134401,0.0,'Updated','Date this record was updated','The Updated field indicates the date that this record was updated.',1120790,'Updated','SYSDATE',29,'N','N','Y','N','N','N',16,0,0,'Y',TO_TIMESTAMP('2025-08-29 11:13:56','YYYY-MM-DD HH24:MI:SS'),100,TO_TIMESTAMP('2025-08-29 11:13:56','YYYY-MM-DD HH24:MI:SS'),100,607,'N','N','LBRA','N','a1724e87-4346-40e7-9783-735c99defc15','N')
;

-- 29 de ago de 2025 11:13:57 BRT
INSERT INTO AD_Column (AD_Column_ID,Version,Name,Description,Help,AD_Table_ID,ColumnName,FieldLength,IsKey,IsParent,IsMandatory,IsTranslated,IsIdentifier,IsEncrypted,AD_Reference_ID,AD_Reference_Value_ID,AD_Client_ID,AD_Org_ID,IsActive,Created,CreatedBy,Updated,UpdatedBy,AD_Element_ID,IsUpdateable,IsSelectionColumn,EntityType,IsAlwaysUpdateable,AD_Column_UU,IsToolbarButton,FKConstraintType) VALUES (1134402,0.0,'Updated By','User who updated this records','The Updated By field indicates the user who updated this record.',1120790,'UpdatedBy',10,'N','N','Y','N','N','N',18,110,0,0,'Y',TO_TIMESTAMP('2025-08-29 11:13:56','YYYY-MM-DD HH24:MI:SS'),100,TO_TIMESTAMP('2025-08-29 11:13:56','YYYY-MM-DD HH24:MI:SS'),100,608,'N','N','LBRA','N','2f7c5596-7120-44c9-8ef3-55c18aa920ae','N','D')
;

-- 29 de ago de 2025 11:13:57 BRT
INSERT INTO AD_Element (AD_Element_ID,AD_Client_ID,AD_Org_ID,IsActive,Created,CreatedBy,Updated,UpdatedBy,ColumnName,Name,PrintName,EntityType,AD_Element_UU) VALUES (1123521,0,0,'Y',TO_TIMESTAMP('2025-08-29 11:13:57','YYYY-MM-DD HH24:MI:SS'),100,TO_TIMESTAMP('2025-08-29 11:13:57','YYYY-MM-DD HH24:MI:SS'),100,'LBR_BPartnerPIX_UU','LBR_BPartnerPIX_UU','LBR_BPartnerPIX_UU','LBRA','8ee7ba2e-25c6-4705-9d54-935d9beaf4a1')
;

-- 29 de ago de 2025 11:13:57 BRT
INSERT INTO AD_Column (AD_Column_ID,Version,Name,AD_Table_ID,ColumnName,FieldLength,IsKey,IsParent,IsMandatory,IsTranslated,IsIdentifier,IsEncrypted,AD_Reference_ID,AD_Client_ID,AD_Org_ID,IsActive,Created,CreatedBy,Updated,UpdatedBy,AD_Element_ID,IsUpdateable,IsSelectionColumn,EntityType,IsAlwaysUpdateable,AD_Column_UU,IsToolbarButton) VALUES (1134403,0.0,'LBR_BPartnerPIX_UU',1120790,'LBR_BPartnerPIX_UU',36,'N','N','N','N','N','N',10,0,0,'Y',TO_TIMESTAMP('2025-08-29 11:13:57','YYYY-MM-DD HH24:MI:SS'),100,TO_TIMESTAMP('2025-08-29 11:13:57','YYYY-MM-DD HH24:MI:SS'),100,1123521,'N','N','LBRA','N','9a231e49-792d-40c1-a4e4-5ab34fa06695','N')
;

-- 29 de ago de 2025 11:13:58 BRT
INSERT INTO AD_Column (AD_Column_ID,Version,Name,Description,Help,AD_Table_ID,ColumnName,FieldLength,IsKey,IsParent,IsMandatory,IsTranslated,IsIdentifier,IsEncrypted,AD_Reference_ID,AD_Client_ID,AD_Org_ID,IsActive,Created,CreatedBy,Updated,UpdatedBy,AD_Element_ID,IsUpdateable,IsSelectionColumn,EntityType,IsAlwaysUpdateable,AD_Column_UU,IsToolbarButton) VALUES (1134404,0.0,'Business Partner ','Identifies a Business Partner','A Business Partner is anyone with whom you transact.  This can include Vendor, Customer, Employee or Salesperson',1120790,'C_BPartner_ID',10,'N','N','Y','N','N','N',30,0,0,'Y',TO_TIMESTAMP('2025-08-29 11:13:57','YYYY-MM-DD HH24:MI:SS'),100,TO_TIMESTAMP('2025-08-29 11:13:57','YYYY-MM-DD HH24:MI:SS'),100,187,'N','N','LBRA','N','d1a81b7c-8d33-48c1-9620-d474d645e5f9','N')
;

-- 29 de ago de 2025 11:13:58 BRT
INSERT INTO AD_Element (AD_Element_ID,AD_Client_ID,AD_Org_ID,IsActive,Created,CreatedBy,Updated,UpdatedBy,ColumnName,Name,PrintName,EntityType,AD_Element_UU) VALUES (1123522,0,0,'Y',TO_TIMESTAMP('2025-08-29 11:13:58','YYYY-MM-DD HH24:MI:SS'),100,TO_TIMESTAMP('2025-08-29 11:13:58','YYYY-MM-DD HH24:MI:SS'),100,'lbr_pixcode','lbr_pixcode','lbr_pixcode','LBRA','eecead8d-84a0-45e6-8ef8-08bf33710ef1')
;

-- 29 de ago de 2025 11:13:59 BRT
INSERT INTO AD_Column (AD_Column_ID,Version,Name,AD_Table_ID,ColumnName,FieldLength,IsKey,IsParent,IsMandatory,IsTranslated,IsIdentifier,IsEncrypted,AD_Reference_ID,AD_Client_ID,AD_Org_ID,IsActive,Created,CreatedBy,Updated,UpdatedBy,AD_Element_ID,IsUpdateable,IsSelectionColumn,EntityType,IsAlwaysUpdateable,AD_Column_UU,IsToolbarButton) VALUES (1134405,0.0,'lbr_pixcode',1120790,'lbr_pixcode',100,'N','N','Y','N','N','N',10,0,0,'Y',TO_TIMESTAMP('2025-08-29 11:13:58','YYYY-MM-DD HH24:MI:SS'),100,TO_TIMESTAMP('2025-08-29 11:13:58','YYYY-MM-DD HH24:MI:SS'),100,1123522,'Y','N','LBRA','N','a82d673b-bd84-4df2-9c02-8ce79dd0fd43','N')
;

-- 29 de ago de 2025 11:13:59 BRT
INSERT INTO AD_Element (AD_Element_ID,AD_Client_ID,AD_Org_ID,IsActive,Created,CreatedBy,Updated,UpdatedBy,ColumnName,Name,PrintName,EntityType,AD_Element_UU) VALUES (1123523,0,0,'Y',TO_TIMESTAMP('2025-08-29 11:13:59','YYYY-MM-DD HH24:MI:SS'),100,TO_TIMESTAMP('2025-08-29 11:13:59','YYYY-MM-DD HH24:MI:SS'),100,'lbr_pixtype','lbr_pixtype','lbr_pixtype','LBRA','9d72556a-a3f7-49c8-9985-608ac7db9d21')
;

-- 29 de ago de 2025 11:13:59 BRT
INSERT INTO AD_Column (AD_Column_ID,Version,Name,AD_Table_ID,ColumnName,FieldLength,IsKey,IsParent,IsMandatory,IsTranslated,IsIdentifier,IsEncrypted,AD_Reference_ID,AD_Client_ID,AD_Org_ID,IsActive,Created,CreatedBy,Updated,UpdatedBy,AD_Element_ID,IsUpdateable,IsSelectionColumn,EntityType,IsAlwaysUpdateable,AD_Column_UU,IsToolbarButton) VALUES (1134406,0.0,'lbr_pixtype',1120790,'lbr_pixtype',1,'N','N','Y','N','N','N',20,0,0,'Y',TO_TIMESTAMP('2025-08-29 11:13:59','YYYY-MM-DD HH24:MI:SS'),100,TO_TIMESTAMP('2025-08-29 11:13:59','YYYY-MM-DD HH24:MI:SS'),100,1123523,'Y','N','LBRA','N','591e2bb2-035f-4396-bc50-8a82b3eb4289','N')
;

-- 29 de ago de 2025 11:14:00 BRT
INSERT INTO AD_Column (AD_Column_ID,Version,Name,Description,Help,AD_Table_ID,ColumnName,FieldLength,IsKey,IsParent,IsMandatory,IsTranslated,IsIdentifier,IsEncrypted,AD_Reference_ID,AD_Client_ID,AD_Org_ID,IsActive,Created,CreatedBy,Updated,UpdatedBy,AD_Element_ID,IsUpdateable,IsSelectionColumn,EntityType,IsAlwaysUpdateable,AD_Column_UU,IsToolbarButton) VALUES (1134407,0.0,'Default','Default value','The Default Checkbox indicates if this record will be used as a default value.',1120790,'IsDefault',1,'N','N','Y','N','N','N',20,0,0,'Y',TO_TIMESTAMP('2025-08-29 11:13:59','YYYY-MM-DD HH24:MI:SS'),100,TO_TIMESTAMP('2025-08-29 11:13:59','YYYY-MM-DD HH24:MI:SS'),100,1103,'Y','N','LBRA','N','fa12bdb4-74f9-48f6-8ab0-b0d2ad935107','N')
;

-- 29 de ago de 2025 11:14:31 BRT
UPDATE AD_Element SET ColumnName='LBR_PIXCode', Name='PIX Code', PrintName='PIX Code',Updated=TO_TIMESTAMP('2025-08-29 11:14:31','YYYY-MM-DD HH24:MI:SS'),UpdatedBy=100 WHERE AD_Element_ID=1123522
;

-- 29 de ago de 2025 11:14:31 BRT
UPDATE AD_Column SET ColumnName='LBR_PIXCode', Name='PIX Code', Description=NULL, Help=NULL, Placeholder=NULL WHERE AD_Element_ID=1123522
;

-- 29 de ago de 2025 11:14:31 BRT
UPDATE AD_Process_Para SET ColumnName='LBR_PIXCode', Name='PIX Code', Description=NULL, Help=NULL, AD_Element_ID=1123522 WHERE UPPER(ColumnName)='LBR_PIXCODE' AND IsCentrallyMaintained='Y' AND AD_Element_ID IS NULL
;

-- 29 de ago de 2025 11:14:31 BRT
UPDATE AD_Process_Para SET ColumnName='LBR_PIXCode', Name='PIX Code', Description=NULL, Help=NULL, Placeholder=NULL WHERE AD_Element_ID=1123522 AND IsCentrallyMaintained='Y'
;

-- 29 de ago de 2025 11:14:31 BRT
UPDATE AD_InfoColumn SET ColumnName='LBR_PIXCode', Name='PIX Code', Description=NULL, Help=NULL, Placeholder=NULL WHERE AD_Element_ID=1123522 AND IsCentrallyMaintained='Y'
;

-- 29 de ago de 2025 11:14:31 BRT
UPDATE AD_Field SET Name='PIX Code', Description=NULL, Help=NULL, Placeholder=NULL WHERE AD_Column_ID IN (SELECT AD_Column_ID FROM AD_Column WHERE AD_Element_ID=1123522) AND IsCentrallyMaintained='Y'
;

-- 29 de ago de 2025 11:14:31 BRT
UPDATE AD_PrintFormatItem SET PrintName='PIX Code', Name='PIX Code' WHERE IsCentrallyMaintained='Y' AND EXISTS (SELECT * FROM AD_Column c WHERE c.AD_Column_ID=AD_PrintFormatItem.AD_Column_ID AND c.AD_Element_ID=1123522)
;

-- 29 de ago de 2025 11:14:55 BRT
UPDATE AD_Element SET ColumnName='LBR_PIXType', Name='PIX Type', PrintName='PIX Type',Updated=TO_TIMESTAMP('2025-08-29 11:14:55','YYYY-MM-DD HH24:MI:SS'),UpdatedBy=100 WHERE AD_Element_ID=1123523
;

-- 29 de ago de 2025 11:14:55 BRT
UPDATE AD_Column SET ColumnName='LBR_PIXType', Name='PIX Type', Description=NULL, Help=NULL, Placeholder=NULL WHERE AD_Element_ID=1123523
;

-- 29 de ago de 2025 11:14:55 BRT
UPDATE AD_Process_Para SET ColumnName='LBR_PIXType', Name='PIX Type', Description=NULL, Help=NULL, AD_Element_ID=1123523 WHERE UPPER(ColumnName)='LBR_PIXTYPE' AND IsCentrallyMaintained='Y' AND AD_Element_ID IS NULL
;

-- 29 de ago de 2025 11:14:55 BRT
UPDATE AD_Process_Para SET ColumnName='LBR_PIXType', Name='PIX Type', Description=NULL, Help=NULL, Placeholder=NULL WHERE AD_Element_ID=1123523 AND IsCentrallyMaintained='Y'
;

-- 29 de ago de 2025 11:14:55 BRT
UPDATE AD_InfoColumn SET ColumnName='LBR_PIXType', Name='PIX Type', Description=NULL, Help=NULL, Placeholder=NULL WHERE AD_Element_ID=1123523 AND IsCentrallyMaintained='Y'
;

-- 29 de ago de 2025 11:14:55 BRT
UPDATE AD_Field SET Name='PIX Type', Description=NULL, Help=NULL, Placeholder=NULL WHERE AD_Column_ID IN (SELECT AD_Column_ID FROM AD_Column WHERE AD_Element_ID=1123523) AND IsCentrallyMaintained='Y'
;

-- 29 de ago de 2025 11:14:55 BRT
UPDATE AD_PrintFormatItem SET PrintName='PIX Type', Name='PIX Type' WHERE IsCentrallyMaintained='Y' AND EXISTS (SELECT * FROM AD_Column c WHERE c.AD_Column_ID=AD_PrintFormatItem.AD_Column_ID AND c.AD_Element_ID=1123523)
;

-- 29 de ago de 2025 11:15:39 BRT
UPDATE AD_Table SET AD_Window_ID=123,Updated=TO_TIMESTAMP('2025-08-29 11:15:39','YYYY-MM-DD HH24:MI:SS'),UpdatedBy=100 WHERE AD_Table_ID=1120790
;

-- 29 de ago de 2025 11:15:49 BRT
UPDATE AD_Column SET IsParent='Y', IsUpdateable='N',Updated=TO_TIMESTAMP('2025-08-29 11:15:49','YYYY-MM-DD HH24:MI:SS'),UpdatedBy=100 WHERE AD_Column_ID=1134404
;

-- 29 de ago de 2025 11:15:50 BRT
UPDATE AD_Column SET IsUpdateable='N', FKConstraintName='lbr_bpartnerpix_bp_fk', FKConstraintType='N',Updated=TO_TIMESTAMP('2025-08-29 11:15:50','YYYY-MM-DD HH24:MI:SS'),UpdatedBy=100 WHERE AD_Column_ID=1134404
;

-- 29 de ago de 2025 11:15:50 BRT
INSERT INTO t_alter_column values('lbr_bpartnerpix','C_BPartner_ID','NUMERIC(10)',null,null)
;

-- 29 de ago de 2025 11:15:50 BRT
ALTER TABLE LBR_BPartnerPIX DROP CONSTRAINT lbr_bpartnerpix_bp_fk
;

-- 29 de ago de 2025 11:15:50 BRT
ALTER TABLE LBR_BPartnerPIX ADD CONSTRAINT lbr_bpartnerpix_bp_fk FOREIGN KEY (C_BPartner_ID) REFERENCES c_bpartner(c_bpartner_id) DEFERRABLE INITIALLY DEFERRED
;

-- 29 de ago de 2025 11:16:26 BRT
INSERT INTO AD_Reference (AD_Reference_ID,Name,ValidationType,AD_Client_ID,AD_Org_ID,IsActive,Created,CreatedBy,Updated,UpdatedBy,EntityType,IsOrderByValue,AD_Reference_UU) VALUES (1120423,'LBR_PIXType','L',0,0,'Y',TO_TIMESTAMP('2025-08-29 11:16:25','YYYY-MM-DD HH24:MI:SS'),100,TO_TIMESTAMP('2025-08-29 11:16:25','YYYY-MM-DD HH24:MI:SS'),100,'LBRA','N','285e0213-f6bf-424b-bfd7-3d1f456426db')
;

-- 29 de ago de 2025 11:16:49 BRT
INSERT INTO AD_Ref_List (AD_Ref_List_ID,Name,AD_Reference_ID,Value,AD_Client_ID,AD_Org_ID,IsActive,Created,CreatedBy,Updated,UpdatedBy,EntityType,AD_Ref_List_UU) VALUES (1123143,'CPF',1120423,'C',0,0,'Y',TO_TIMESTAMP('2025-08-29 11:16:49','YYYY-MM-DD HH24:MI:SS'),100,TO_TIMESTAMP('2025-08-29 11:16:49','YYYY-MM-DD HH24:MI:SS'),100,'LBRA','77232543-bf89-4783-ab25-87a3f683cf65')
;

-- 29 de ago de 2025 11:16:57 BRT
INSERT INTO AD_Ref_List (AD_Ref_List_ID,Name,AD_Reference_ID,Value,AD_Client_ID,AD_Org_ID,IsActive,Created,CreatedBy,Updated,UpdatedBy,EntityType,AD_Ref_List_UU) VALUES (1123144,'CNPJ',1120423,'J',0,0,'Y',TO_TIMESTAMP('2025-08-29 11:16:57','YYYY-MM-DD HH24:MI:SS'),100,TO_TIMESTAMP('2025-08-29 11:16:57','YYYY-MM-DD HH24:MI:SS'),100,'LBRA','6113df39-2316-4a7d-9a59-48de640f4cbc')
;

-- 29 de ago de 2025 11:17:07 BRT
INSERT INTO AD_Ref_List (AD_Ref_List_ID,Name,AD_Reference_ID,Value,AD_Client_ID,AD_Org_ID,IsActive,Created,CreatedBy,Updated,UpdatedBy,EntityType,AD_Ref_List_UU) VALUES (1123145,'E-mail',1120423,'E',0,0,'Y',TO_TIMESTAMP('2025-08-29 11:17:07','YYYY-MM-DD HH24:MI:SS'),100,TO_TIMESTAMP('2025-08-29 11:17:07','YYYY-MM-DD HH24:MI:SS'),100,'LBRA','9c12fe7f-77ab-493f-9784-04d282070f0c')
;

-- 29 de ago de 2025 11:17:17 BRT
INSERT INTO AD_Ref_List (AD_Ref_List_ID,Name,AD_Reference_ID,Value,AD_Client_ID,AD_Org_ID,IsActive,Created,CreatedBy,Updated,UpdatedBy,EntityType,AD_Ref_List_UU) VALUES (1123146,'Phone',1120423,'P',0,0,'Y',TO_TIMESTAMP('2025-08-29 11:17:17','YYYY-MM-DD HH24:MI:SS'),100,TO_TIMESTAMP('2025-08-29 11:17:17','YYYY-MM-DD HH24:MI:SS'),100,'LBRA','e3b01974-1757-487b-a798-941cf724b054')
;

-- 29 de ago de 2025 11:17:35 BRT
INSERT INTO AD_Ref_List (AD_Ref_List_ID,Name,AD_Reference_ID,Value,AD_Client_ID,AD_Org_ID,IsActive,Created,CreatedBy,Updated,UpdatedBy,EntityType,AD_Ref_List_UU) VALUES (1123147,'Random',1120423,'R',0,0,'Y',TO_TIMESTAMP('2025-08-29 11:17:35','YYYY-MM-DD HH24:MI:SS'),100,TO_TIMESTAMP('2025-08-29 11:17:35','YYYY-MM-DD HH24:MI:SS'),100,'LBRA','ab48f4cd-7a42-4501-af94-b4406262ec66')
;

-- 29 de ago de 2025 11:17:44 BRT
UPDATE AD_Ref_List SET Value='Ro',Updated=TO_TIMESTAMP('2025-08-29 11:17:44','YYYY-MM-DD HH24:MI:SS'),UpdatedBy=100 WHERE AD_Ref_List_ID=1123147
;

-- 29 de ago de 2025 11:18:01 BRT
INSERT INTO AD_Ref_List (AD_Ref_List_ID,Name,AD_Reference_ID,Value,AD_Client_ID,AD_Org_ID,IsActive,Created,CreatedBy,Updated,UpdatedBy,EntityType,AD_Ref_List_UU) VALUES (1123148,'Unkown',1120423,'U',0,0,'Y',TO_TIMESTAMP('2025-08-29 11:18:01','YYYY-MM-DD HH24:MI:SS'),100,TO_TIMESTAMP('2025-08-29 11:18:01','YYYY-MM-DD HH24:MI:SS'),100,'LBRA','95281815-7f86-4e7b-9965-9747072d0c95')
;

-- 29 de ago de 2025 11:18:05 BRT
UPDATE AD_Ref_List SET Value='R',Updated=TO_TIMESTAMP('2025-08-29 11:18:05','YYYY-MM-DD HH24:MI:SS'),UpdatedBy=100 WHERE AD_Ref_List_ID=1123147
;

-- 29 de ago de 2025 11:18:39 BRT
UPDATE AD_Column SET DefaultValue='U', AD_Reference_ID=17, AD_Reference_Value_ID=1120423,Updated=TO_TIMESTAMP('2025-08-29 11:18:39','YYYY-MM-DD HH24:MI:SS'),UpdatedBy=100 WHERE AD_Column_ID=1134406
;

-- 29 de ago de 2025 11:18:42 BRT
INSERT INTO t_alter_column values('lbr_bpartnerpix','LBR_PIXType','CHAR(1)',null,'U')
;

-- 29 de ago de 2025 11:18:43 BRT
UPDATE LBR_BPartnerPIX SET LBR_PIXType='U' WHERE LBR_PIXType IS NULL
;

-- 29 de ago de 2025 11:19:38 BRT
INSERT INTO AD_Tab (AD_Tab_ID,Name,AD_Window_ID,SeqNo,IsSingleRow,AD_Table_ID,AD_Client_ID,AD_Org_ID,IsActive,Created,CreatedBy,Updated,UpdatedBy,HasTree,IsInfoTab,IsTranslationTab,IsReadOnly,Processing,ImportFields,TabLevel,IsSortTab,EntityType,IsInsertRecord,IsAdvancedTab,AD_Tab_UU,TreeDisplayedOn) VALUES (1120542,'PIX',123,65,'N',1120790,0,0,'Y',TO_TIMESTAMP('2025-08-29 11:19:37','YYYY-MM-DD HH24:MI:SS'),100,TO_TIMESTAMP('2025-08-29 11:19:37','YYYY-MM-DD HH24:MI:SS'),100,'N','N','N','N','N','N',1,'N','LBRA','Y','N','1183142f-7d4a-4749-ae0d-2012b3347f99','B')
;

-- 29 de ago de 2025 11:19:43 BRT
INSERT INTO AD_Field (AD_Field_ID,Name,Description,Help,AD_Tab_ID,AD_Column_ID,IsDisplayed,DisplayLength,SeqNo,IsSameLine,IsHeading,IsFieldOnly,IsEncrypted,AD_Client_ID,AD_Org_ID,IsActive,Created,CreatedBy,Updated,UpdatedBy,IsReadOnly,IsCentrallyMaintained,EntityType,AD_Field_UU,IsDisplayedGrid,ColumnSpan) VALUES (1132281,'Client','Client/Tenant for this installation.','A Client is a company or a legal entity. You cannot share data between Clients. Tenant is a synonym for Client.',1120542,1134396,'Y',10,10,'N','N','N','N',0,0,'Y',TO_TIMESTAMP('2025-08-29 11:19:42','YYYY-MM-DD HH24:MI:SS'),100,TO_TIMESTAMP('2025-08-29 11:19:42','YYYY-MM-DD HH24:MI:SS'),100,'N','Y','LBRA','a56b5820-182a-4677-a639-cacfb2a32c5a','N',2)
;

-- 29 de ago de 2025 11:19:43 BRT
INSERT INTO AD_Field (AD_Field_ID,Name,Description,Help,AD_Tab_ID,AD_Column_ID,IsDisplayed,DisplayLength,SeqNo,IsSameLine,IsHeading,IsFieldOnly,IsEncrypted,AD_Client_ID,AD_Org_ID,IsActive,Created,CreatedBy,Updated,UpdatedBy,IsReadOnly,IsCentrallyMaintained,EntityType,AD_Field_UU,IsAllowCopy,IsDisplayedGrid,SeqNoGrid,XPosition,ColumnSpan) VALUES (1132282,'Organization','Organizational entity within client','An organization is a unit of your client or legal entity - examples are store, department. You can share data between organizations.',1120542,1134397,'Y',10,20,'N','N','N','N',0,0,'Y',TO_TIMESTAMP('2025-08-29 11:19:43','YYYY-MM-DD HH24:MI:SS'),100,TO_TIMESTAMP('2025-08-29 11:19:43','YYYY-MM-DD HH24:MI:SS'),100,'N','Y','LBRA','7a55fee3-8a3b-4fd7-bf9a-2045f3278557','Y','Y',10,4,2)
;

-- 29 de ago de 2025 11:19:44 BRT
INSERT INTO AD_Field (AD_Field_ID,Name,AD_Tab_ID,AD_Column_ID,IsDisplayed,DisplayLength,IsSameLine,IsHeading,IsFieldOnly,IsEncrypted,AD_Client_ID,AD_Org_ID,IsActive,Created,CreatedBy,Updated,UpdatedBy,IsReadOnly,IsCentrallyMaintained,EntityType,AD_Field_UU,IsDisplayedGrid,ColumnSpan) VALUES (1132283,'Partner PIX',1120542,1134395,'N',10,'N','N','N','N',0,0,'Y',TO_TIMESTAMP('2025-08-29 11:19:43','YYYY-MM-DD HH24:MI:SS'),100,TO_TIMESTAMP('2025-08-29 11:19:43','YYYY-MM-DD HH24:MI:SS'),100,'N','Y','LBRA','80658e53-d7c6-4f43-acd6-518296e23c5c','N',2)
;

-- 29 de ago de 2025 11:19:44 BRT
INSERT INTO AD_Field (AD_Field_ID,Name,AD_Tab_ID,AD_Column_ID,IsDisplayed,DisplayLength,IsSameLine,IsHeading,IsFieldOnly,IsEncrypted,AD_Client_ID,AD_Org_ID,IsActive,Created,CreatedBy,Updated,UpdatedBy,IsReadOnly,IsCentrallyMaintained,EntityType,AD_Field_UU,IsDisplayedGrid,ColumnSpan) VALUES (1132284,'LBR_BPartnerPIX_UU',1120542,1134403,'N',36,'N','N','N','N',0,0,'Y',TO_TIMESTAMP('2025-08-29 11:19:44','YYYY-MM-DD HH24:MI:SS'),100,TO_TIMESTAMP('2025-08-29 11:19:44','YYYY-MM-DD HH24:MI:SS'),100,'N','Y','LBRA','3b180f69-f893-4ff0-aa15-30ef19c58693','N',2)
;

-- 29 de ago de 2025 11:19:44 BRT
INSERT INTO AD_Field (AD_Field_ID,Name,Description,Help,AD_Tab_ID,AD_Column_ID,IsDisplayed,DisplayLength,SeqNo,IsSameLine,IsHeading,IsFieldOnly,IsEncrypted,AD_Client_ID,AD_Org_ID,IsActive,Created,CreatedBy,Updated,UpdatedBy,IsReadOnly,IsCentrallyMaintained,EntityType,AD_Field_UU,IsDisplayedGrid,SeqNoGrid,ColumnSpan) VALUES (1132285,'Business Partner ','Identifies a Business Partner','A Business Partner is anyone with whom you transact.  This can include Vendor, Customer, Employee or Salesperson',1120542,1134404,'Y',10,30,'N','N','N','N',0,0,'Y',TO_TIMESTAMP('2025-08-29 11:19:44','YYYY-MM-DD HH24:MI:SS'),100,TO_TIMESTAMP('2025-08-29 11:19:44','YYYY-MM-DD HH24:MI:SS'),100,'N','Y','LBRA','f898a0ca-ac99-4d07-b3ff-2147b25896cf','Y',20,2)
;

-- 29 de ago de 2025 11:19:45 BRT
INSERT INTO AD_Field (AD_Field_ID,Name,AD_Tab_ID,AD_Column_ID,IsDisplayed,DisplayLength,SeqNo,IsSameLine,IsHeading,IsFieldOnly,IsEncrypted,AD_Client_ID,AD_Org_ID,IsActive,Created,CreatedBy,Updated,UpdatedBy,IsReadOnly,IsCentrallyMaintained,EntityType,AD_Field_UU,IsDisplayedGrid,SeqNoGrid,ColumnSpan) VALUES (1132286,'PIX Code',1120542,1134405,'Y',100,40,'N','N','N','N',0,0,'Y',TO_TIMESTAMP('2025-08-29 11:19:44','YYYY-MM-DD HH24:MI:SS'),100,TO_TIMESTAMP('2025-08-29 11:19:44','YYYY-MM-DD HH24:MI:SS'),100,'N','Y','LBRA','c4ebbb44-1075-442a-b59a-60eb6b89cc2b','Y',30,5)
;

-- 29 de ago de 2025 11:19:45 BRT
INSERT INTO AD_Field (AD_Field_ID,Name,AD_Tab_ID,AD_Column_ID,IsDisplayed,DisplayLength,SeqNo,IsSameLine,IsHeading,IsFieldOnly,IsEncrypted,AD_Client_ID,AD_Org_ID,IsActive,Created,CreatedBy,Updated,UpdatedBy,IsReadOnly,IsCentrallyMaintained,EntityType,AD_Field_UU,IsDisplayedGrid,SeqNoGrid,ColumnSpan) VALUES (1132287,'PIX Type',1120542,1134406,'Y',1,50,'N','N','N','N',0,0,'Y',TO_TIMESTAMP('2025-08-29 11:19:45','YYYY-MM-DD HH24:MI:SS'),100,TO_TIMESTAMP('2025-08-29 11:19:45','YYYY-MM-DD HH24:MI:SS'),100,'N','Y','LBRA','9488b9cb-5024-4dc5-8030-29d006b8b44f','Y',40,2)
;

-- 29 de ago de 2025 11:19:46 BRT
INSERT INTO AD_Field (AD_Field_ID,Name,Description,Help,AD_Tab_ID,AD_Column_ID,IsDisplayed,DisplayLength,SeqNo,IsSameLine,IsHeading,IsFieldOnly,IsEncrypted,AD_Client_ID,AD_Org_ID,IsActive,Created,CreatedBy,Updated,UpdatedBy,IsReadOnly,IsCentrallyMaintained,EntityType,AD_Field_UU,IsDisplayedGrid,SeqNoGrid,XPosition,ColumnSpan) VALUES (1132288,'Default','Default value','The Default Checkbox indicates if this record will be used as a default value.',1120542,1134407,'Y',1,60,'N','N','N','N',0,0,'Y',TO_TIMESTAMP('2025-08-29 11:19:45','YYYY-MM-DD HH24:MI:SS'),100,TO_TIMESTAMP('2025-08-29 11:19:45','YYYY-MM-DD HH24:MI:SS'),100,'N','Y','LBRA','137f8830-5c75-4530-873f-91a370a0988a','Y',50,2,2)
;

-- 29 de ago de 2025 11:19:46 BRT
INSERT INTO AD_Field (AD_Field_ID,Name,Description,Help,AD_Tab_ID,AD_Column_ID,IsDisplayed,DisplayLength,SeqNo,IsSameLine,IsHeading,IsFieldOnly,IsEncrypted,AD_Client_ID,AD_Org_ID,IsActive,Created,CreatedBy,Updated,UpdatedBy,IsReadOnly,IsCentrallyMaintained,EntityType,AD_Field_UU,IsDisplayedGrid,SeqNoGrid,XPosition,ColumnSpan) VALUES (1132289,'Active','The record is active in the system','There are two methods of making records unavailable in the system: One is to delete the record, the other is to de-activate the record. A de-activated record is not available for selection, but available for reports.
There are two reasons for de-activating and not deleting records:
(1) The system requires the record for audit purposes.
(2) The record is referenced by other records. E.g., you cannot delete a Business Partner, if there are invoices for this partner record existing. You de-activate the Business Partner and prevent that this record is used for future entries.',1120542,1134398,'Y',1,70,'N','N','N','N',0,0,'Y',TO_TIMESTAMP('2025-08-29 11:19:46','YYYY-MM-DD HH24:MI:SS'),100,TO_TIMESTAMP('2025-08-29 11:19:46','YYYY-MM-DD HH24:MI:SS'),100,'N','Y','LBRA','4761128c-e0af-41d6-97ee-1176cca987e7','Y',60,2,2)
;

-- 29 de ago de 2025 11:20:20 BRT
UPDATE AD_Field SET IsDisplayed='Y', SeqNo=40, AD_Reference_Value_ID=NULL, AD_Val_Rule_ID=NULL, XPosition=5, ColumnSpan=1, IsToolbarButton=NULL,Updated=TO_TIMESTAMP('2025-08-29 11:20:20','YYYY-MM-DD HH24:MI:SS'),UpdatedBy=100 WHERE AD_Field_ID=1132289
;

-- 29 de ago de 2025 11:20:20 BRT
UPDATE AD_Field SET IsDisplayed='Y', SeqNo=50, AD_Reference_Value_ID=NULL, AD_Val_Rule_ID=NULL, XPosition=6, ColumnSpan=1, IsToolbarButton=NULL,Updated=TO_TIMESTAMP('2025-08-29 11:20:20','YYYY-MM-DD HH24:MI:SS'),UpdatedBy=100 WHERE AD_Field_ID=1132288
;

-- 29 de ago de 2025 11:20:20 BRT
UPDATE AD_Field SET SeqNo=60, AD_Reference_Value_ID=NULL, AD_Val_Rule_ID=NULL, IsToolbarButton=NULL,Updated=TO_TIMESTAMP('2025-08-29 11:20:20','YYYY-MM-DD HH24:MI:SS'),UpdatedBy=100 WHERE AD_Field_ID=1132286
;

-- 29 de ago de 2025 11:20:20 BRT
UPDATE AD_Field SET SeqNo=70, AD_Reference_Value_ID=NULL, AD_Val_Rule_ID=NULL, IsToolbarButton=NULL,Updated=TO_TIMESTAMP('2025-08-29 11:20:20','YYYY-MM-DD HH24:MI:SS'),UpdatedBy=100 WHERE AD_Field_ID=1132287
;

-- 29 de ago de 2025 11:20:20 BRT
UPDATE AD_Field SET SeqNo=0, AD_Reference_Value_ID=NULL, AD_Val_Rule_ID=NULL, IsToolbarButton=NULL,Updated=TO_TIMESTAMP('2025-08-29 11:20:20','YYYY-MM-DD HH24:MI:SS'),UpdatedBy=100 WHERE AD_Field_ID=1132284
;

-- 29 de ago de 2025 11:20:20 BRT
UPDATE AD_Field SET SeqNo=0, AD_Reference_Value_ID=NULL, AD_Val_Rule_ID=NULL, IsToolbarButton=NULL,Updated=TO_TIMESTAMP('2025-08-29 11:20:20','YYYY-MM-DD HH24:MI:SS'),UpdatedBy=100 WHERE AD_Field_ID=1132283
;

-- 29 de ago de 2025 11:20:40 BRT
UPDATE AD_Field SET SeqNoGrid=0,IsDisplayedGrid='N', Updated=statement_timestamp(), UpdatedBy=100 WHERE AD_Field_ID=1132285
;

-- 29 de ago de 2025 11:20:40 BRT
UPDATE AD_Field SET SeqNoGrid=0,IsDisplayedGrid='N', Updated=statement_timestamp(), UpdatedBy=100 WHERE AD_Field_ID=1132282
;

-- 29 de ago de 2025 11:20:40 BRT
UPDATE AD_Field SET SeqNoGrid=10,IsDisplayedGrid='Y', Updated=statement_timestamp(), UpdatedBy=100 WHERE AD_Field_ID=1132289
;

-- 29 de ago de 2025 11:20:40 BRT
UPDATE AD_Field SET SeqNoGrid=20,IsDisplayedGrid='Y', Updated=statement_timestamp(), UpdatedBy=100 WHERE AD_Field_ID=1132288
;

-- 29 de ago de 2025 11:33:21 BRT
UPDATE AD_Field SET IsDisplayed='Y', SeqNo=30, AD_Reference_Value_ID=NULL, AD_Val_Rule_ID=NULL, XPosition=1, IsToolbarButton=NULL,Updated=TO_TIMESTAMP('2025-08-29 11:33:21','YYYY-MM-DD HH24:MI:SS'),UpdatedBy=100 WHERE AD_Field_ID=1132287
;

-- 29 de ago de 2025 11:33:21 BRT
UPDATE AD_Field SET SeqNo=40, AD_Reference_Value_ID=NULL, AD_Val_Rule_ID=NULL, IsToolbarButton=NULL,Updated=TO_TIMESTAMP('2025-08-29 11:33:21','YYYY-MM-DD HH24:MI:SS'),UpdatedBy=100 WHERE AD_Field_ID=1132285
;

-- 29 de ago de 2025 11:33:21 BRT
UPDATE AD_Field SET SeqNo=50, AD_Reference_Value_ID=NULL, AD_Val_Rule_ID=NULL, IsToolbarButton=NULL,Updated=TO_TIMESTAMP('2025-08-29 11:33:21','YYYY-MM-DD HH24:MI:SS'),UpdatedBy=100 WHERE AD_Field_ID=1132289
;

-- 29 de ago de 2025 11:33:21 BRT
UPDATE AD_Field SET SeqNo=60, AD_Reference_Value_ID=NULL, AD_Val_Rule_ID=NULL, IsToolbarButton=NULL,Updated=TO_TIMESTAMP('2025-08-29 11:33:21','YYYY-MM-DD HH24:MI:SS'),UpdatedBy=100 WHERE AD_Field_ID=1132288
;

-- 29 de ago de 2025 11:33:32 BRT
UPDATE AD_Field SET IsDisplayed='Y', SeqNo=30, AD_Reference_Value_ID=NULL, AD_Val_Rule_ID=NULL, XPosition=1, IsToolbarButton=NULL,Updated=TO_TIMESTAMP('2025-08-29 11:33:32','YYYY-MM-DD HH24:MI:SS'),UpdatedBy=100 WHERE AD_Field_ID=1132285
;

-- 29 de ago de 2025 11:33:32 BRT
UPDATE AD_Field SET SeqNo=40, AD_Reference_Value_ID=NULL, AD_Val_Rule_ID=NULL, IsToolbarButton=NULL,Updated=TO_TIMESTAMP('2025-08-29 11:33:32','YYYY-MM-DD HH24:MI:SS'),UpdatedBy=100 WHERE AD_Field_ID=1132287
;

-- 29 de ago de 2025 11:33:42 BRT
UPDATE AD_Field SET SeqNoGrid=30,IsDisplayedGrid='Y', Updated=statement_timestamp(), UpdatedBy=100 WHERE AD_Field_ID=1132287
;

-- 29 de ago de 2025 11:33:42 BRT
UPDATE AD_Field SET SeqNoGrid=40,IsDisplayedGrid='Y', Updated=statement_timestamp(), UpdatedBy=100 WHERE AD_Field_ID=1132286
;

-- 29 de ago de 2025 11:33:50 BRT
UPDATE AD_Field SET IsReadOnly='N', AD_Reference_Value_ID=NULL, AD_Val_Rule_ID=NULL, IsToolbarButton=NULL,Updated=TO_TIMESTAMP('2025-08-29 11:33:50','YYYY-MM-DD HH24:MI:SS'),UpdatedBy=100 WHERE AD_Field_ID=1132287
;

-- 29 de ago de 2025 11:34:09 BRT
UPDATE AD_Column SET DefaultValue=NULL,Updated=TO_TIMESTAMP('2025-08-29 11:34:09','YYYY-MM-DD HH24:MI:SS'),UpdatedBy=100 WHERE AD_Column_ID=1134406
;

-- 29 de ago de 2025 11:34:11 BRT
INSERT INTO t_alter_column values('lbr_bpartnerpix','LBR_PIXType','CHAR(1)',null,null)
;

-- 29 de ago de 2025 11:34:27 BRT
UPDATE AD_Ref_List SET IsActive='N',Updated=TO_TIMESTAMP('2025-08-29 11:34:27','YYYY-MM-DD HH24:MI:SS'),UpdatedBy=100 WHERE AD_Ref_List_ID=1123148
;

-- 29 de ago de 2025 13:01:11 BRT
INSERT INTO AD_Sequence (Name,CurrentNext,IsAudited,StartNewYear,Description,IsActive,IsTableID,AD_Client_ID,AD_Org_ID,Created,CreatedBy,Updated,UpdatedBy,AD_Sequence_ID,IsAutoSequence,StartNo,IncrementNo,CurrentNextSys,AD_Sequence_UU) VALUES ('LBR_BPartnerPIX',1000000,'N','N','Table LBR_BPartnerPIX','Y','Y',0,0,TO_TIMESTAMP('2025-08-29 13:01:10','YYYY-MM-DD HH24:MI:SS'),100,TO_TIMESTAMP('2025-08-29 13:01:10','YYYY-MM-DD HH24:MI:SS'),100,1154100,'Y',1000000,1,200000,'9c8f1e7a-89fc-4513-94b1-dd1343e788e4')
;

-- 29 de ago de 2025 11:34:27 BRT
SELECT Register_Migration_Script ('202508291254_BPartnerPIX.sql') FROM DUAL
;

