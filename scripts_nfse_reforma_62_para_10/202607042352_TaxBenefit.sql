CREATE TABLE LBR_TaxBenefit (
      LBR_TaxBenefit_ID          NUMERIC(10,0)    NOT NULL,
      LBR_TaxBenefit_UU          VARCHAR(36)      DEFAULT NULL,
      AD_Client_ID               NUMERIC(10,0)    NOT NULL,
      AD_Org_ID                  NUMERIC(10,0)    DEFAULT 0 NOT NULL,
      IsActive                   CHAR(1)          DEFAULT 'Y' NOT NULL,
      Created                    TIMESTAMP        DEFAULT NOW() NOT NULL,
      CreatedBy                  NUMERIC(10,0)    NOT NULL,
      Updated                    TIMESTAMP        DEFAULT NOW() NOT NULL,
      UpdatedBy                  NUMERIC(10,0)    NOT NULL,

      -- Benefit code (cBenef), e.g. SP010010
      Value                      VARCHAR(10)      NOT NULL,
      Name                       VARCHAR(60)      NOT NULL,

      -- Legal reference (Dispositivo), e.g. Artigo 001 do Anexo I do RICMS
      Description                VARCHAR(255)     DEFAULT NULL,

      -- UF granting the benefit, matched against the organization's region
      C_Region_ID                NUMERIC(10,0)    NOT NULL,

      -- Matching filters: comma-separated ICMS CSTs and optional CFOPs
      LBR_ICMS_CSTs              VARCHAR(60)      NOT NULL,
      LBR_CFOPs                  VARCHAR(255)     DEFAULT NULL,

      -- Applies to Simples Nacional taxpayers
      LBR_IsSimplesNacional      CHAR(1)          DEFAULT 'Y' NOT NULL,

      -- Priority: lowest number wins
      SeqNo                      NUMERIC(10,0)    DEFAULT 10 NOT NULL,

      -- Validity period
      ValidFrom                  TIMESTAMP        DEFAULT NULL,
      ValidTo                    TIMESTAMP        DEFAULT NULL,

      CONSTRAINT LBR_TaxBenefit_Key PRIMARY KEY (LBR_TaxBenefit_ID),
      CONSTRAINT LBR_TaxBenefit_UU_idx UNIQUE (LBR_TaxBenefit_UU),
      CONSTRAINT CRegion_LBRTaxBenefit FOREIGN KEY (C_Region_ID)
          REFERENCES C_Region (C_Region_ID) DEFERRABLE INITIALLY DEFERRED
  );

-- 4 de jul de 2026 23:25:27 BRT
INSERT INTO AD_Table (AD_Table_ID,Name,TableName,LoadSeq,AccessLevel,AD_Client_ID,AD_Org_ID,IsActive,Created,CreatedBy,Updated,UpdatedBy,IsSecurityEnabled,IsDeleteable,IsHighVolume,IsView,EntityType,ImportTable,IsChangeLog,ReplicationType,CopyColumnsFromTable,IsCentrallyMaintained,AD_Table_UU,Processing,DatabaseViewDrop,CopyComponentsFromView,IsSystemLanguage) VALUES (1120803,'Tax Benefit','LBR_TaxBenefit',0,'3',0,0,'Y',TO_TIMESTAMP('2026-07-04 23:25:26','YYYY-MM-DD HH24:MI:SS'),100,TO_TIMESTAMP('2026-07-04 23:25:26','YYYY-MM-DD HH24:MI:SS'),100,'N','Y','N','N','LBRA','N','Y','L','N','Y','70e3074c-1a07-47b9-aaf6-37d9574f3618','N','N','N','N')
;

-- 4 de jul de 2026 23:25:28 BRT
INSERT INTO AD_Sequence (Name,CurrentNext,IsAudited,StartNewYear,Description,IsActive,IsTableID,AD_Client_ID,AD_Org_ID,Created,CreatedBy,Updated,UpdatedBy,AD_Sequence_ID,IsAutoSequence,StartNo,IncrementNo,CurrentNextSys,AD_Sequence_UU) VALUES ('LBR_TaxBenefit',1000000,'N','N','Table LBR_TaxBenefit','Y','Y',0,0,TO_TIMESTAMP('2026-07-04 23:25:27','YYYY-MM-DD HH24:MI:SS'),100,TO_TIMESTAMP('2026-07-04 23:25:27','YYYY-MM-DD HH24:MI:SS'),100,1154113,'Y',1000000,1,200000,'257aed45-5d8c-48d5-a518-6e88962fb587')
;

-- 4 de jul de 2026 23:25:34 BRT
INSERT INTO AD_Element (AD_Element_ID,AD_Client_ID,AD_Org_ID,IsActive,Created,CreatedBy,Updated,UpdatedBy,ColumnName,Name,PrintName,EntityType,AD_Element_UU) VALUES (1123584,0,0,'Y',TO_TIMESTAMP('2026-07-04 23:25:33','YYYY-MM-DD HH24:MI:SS'),100,TO_TIMESTAMP('2026-07-04 23:25:33','YYYY-MM-DD HH24:MI:SS'),100,'LBR_TaxBenefit_ID','Tax Benefit','Tax Benefit','LBRA','113dfde2-05c3-4536-87b4-3aef801eaec8')
;

-- 4 de jul de 2026 23:25:34 BRT
INSERT INTO AD_Column (AD_Column_ID,Version,Name,AD_Table_ID,ColumnName,FieldLength,IsKey,IsParent,IsMandatory,IsTranslated,IsIdentifier,IsEncrypted,AD_Reference_ID,AD_Client_ID,AD_Org_ID,IsActive,Created,CreatedBy,Updated,UpdatedBy,AD_Element_ID,IsUpdateable,IsSelectionColumn,EntityType,IsAlwaysUpdateable,AD_Column_UU,IsToolbarButton) VALUES (1134636,0.0,'Tax Benefit',1120803,'LBR_TaxBenefit_ID',10,'Y','N','Y','N','N','N',13,0,0,'Y',TO_TIMESTAMP('2026-07-04 23:25:33','YYYY-MM-DD HH24:MI:SS'),100,TO_TIMESTAMP('2026-07-04 23:25:33','YYYY-MM-DD HH24:MI:SS'),100,1123584,'N','N','LBRA','N','daebff94-9361-4891-b07d-528618d7ac7e','N')
;

-- 4 de jul de 2026 23:25:34 BRT
INSERT INTO AD_Element (AD_Element_ID,AD_Client_ID,AD_Org_ID,IsActive,Created,CreatedBy,Updated,UpdatedBy,ColumnName,Name,PrintName,EntityType,AD_Element_UU) VALUES (1123585,0,0,'Y',TO_TIMESTAMP('2026-07-04 23:25:34','YYYY-MM-DD HH24:MI:SS'),100,TO_TIMESTAMP('2026-07-04 23:25:34','YYYY-MM-DD HH24:MI:SS'),100,'LBR_TaxBenefit_UU','LBR_TaxBenefit_UU','LBR_TaxBenefit_UU','LBRA','19d7cdab-0498-41c5-b8af-add890c7c5e5')
;

-- 4 de jul de 2026 23:25:35 BRT
INSERT INTO AD_Column (AD_Column_ID,Version,Name,AD_Table_ID,ColumnName,FieldLength,IsKey,IsParent,IsMandatory,IsTranslated,IsIdentifier,IsEncrypted,AD_Reference_ID,AD_Client_ID,AD_Org_ID,IsActive,Created,CreatedBy,Updated,UpdatedBy,AD_Element_ID,IsUpdateable,IsSelectionColumn,EntityType,IsAlwaysUpdateable,AD_Column_UU,IsToolbarButton) VALUES (1134637,0.0,'LBR_TaxBenefit_UU',1120803,'LBR_TaxBenefit_UU',36,'N','N','N','N','N','N',10,0,0,'Y',TO_TIMESTAMP('2026-07-04 23:25:34','YYYY-MM-DD HH24:MI:SS'),100,TO_TIMESTAMP('2026-07-04 23:25:34','YYYY-MM-DD HH24:MI:SS'),100,1123585,'N','N','LBRA','N','7c67e2ec-44f7-4399-a2d5-d22cca992773','N')
;

-- 4 de jul de 2026 23:25:35 BRT
INSERT INTO AD_Column (AD_Column_ID,Version,Name,Description,Help,AD_Table_ID,AD_Val_Rule_ID,ColumnName,DefaultValue,FieldLength,IsKey,IsParent,IsMandatory,IsTranslated,IsIdentifier,IsEncrypted,AD_Reference_ID,AD_Client_ID,AD_Org_ID,IsActive,Created,CreatedBy,Updated,UpdatedBy,AD_Element_ID,IsUpdateable,IsSelectionColumn,EntityType,IsAlwaysUpdateable,AD_Column_UU,IsToolbarButton,FKConstraintType) VALUES (1134638,0.0,'Client','Client/Tenant for this installation.','A Client is a company or a legal entity. You cannot share data between Clients. Tenant is a synonym for Client.',1120803,129,'AD_Client_ID','@#AD_Client_ID@',10,'N','N','Y','N','N','N',19,0,0,'Y',TO_TIMESTAMP('2026-07-04 23:25:35','YYYY-MM-DD HH24:MI:SS'),100,TO_TIMESTAMP('2026-07-04 23:25:35','YYYY-MM-DD HH24:MI:SS'),100,102,'N','N','LBRA','N','bd9bb360-d890-436c-9004-fe34ed20dea1','N','D')
;

-- 4 de jul de 2026 23:25:35 BRT
INSERT INTO AD_Column (AD_Column_ID,Version,Name,Description,Help,AD_Table_ID,AD_Val_Rule_ID,ColumnName,DefaultValue,FieldLength,IsKey,IsParent,IsMandatory,IsTranslated,IsIdentifier,IsEncrypted,AD_Reference_ID,AD_Client_ID,AD_Org_ID,IsActive,Created,CreatedBy,Updated,UpdatedBy,AD_Element_ID,IsUpdateable,IsSelectionColumn,EntityType,IsAlwaysUpdateable,AD_Column_UU,IsToolbarButton,FKConstraintType) VALUES (1134639,0.0,'Organization','Organizational entity within client','An organization is a unit of your client or legal entity - examples are store, department. You can share data between organizations.',1120803,104,'AD_Org_ID','@#AD_Org_ID@',10,'N','N','Y','N','N','N',19,0,0,'Y',TO_TIMESTAMP('2026-07-04 23:25:35','YYYY-MM-DD HH24:MI:SS'),100,TO_TIMESTAMP('2026-07-04 23:25:35','YYYY-MM-DD HH24:MI:SS'),100,113,'N','N','LBRA','N','cfd02b1c-4a3b-4542-afab-d73582434a39','N','D')
;

-- 4 de jul de 2026 23:25:36 BRT
INSERT INTO AD_Column (AD_Column_ID,Version,Name,Description,Help,AD_Table_ID,ColumnName,DefaultValue,FieldLength,IsKey,IsParent,IsMandatory,IsTranslated,IsIdentifier,IsEncrypted,AD_Reference_ID,AD_Client_ID,AD_Org_ID,IsActive,Created,CreatedBy,Updated,UpdatedBy,AD_Element_ID,IsUpdateable,IsSelectionColumn,EntityType,IsAlwaysUpdateable,AD_Column_UU,IsToolbarButton) VALUES (1134640,0.0,'Active','The record is active in the system','There are two methods of making records unavailable in the system: One is to delete the record, the other is to de-activate the record. A de-activated record is not available for selection, but available for reports.
There are two reasons for de-activating and not deleting records:
(1) The system requires the record for audit purposes.
(2) The record is referenced by other records. E.g., you cannot delete a Business Partner, if there are invoices for this partner record existing. You de-activate the Business Partner and prevent that this record is used for future entries.',1120803,'IsActive','Y',1,'N','N','Y','N','N','N',20,0,0,'Y',TO_TIMESTAMP('2026-07-04 23:25:35','YYYY-MM-DD HH24:MI:SS'),100,TO_TIMESTAMP('2026-07-04 23:25:35','YYYY-MM-DD HH24:MI:SS'),100,348,'Y','N','LBRA','N','caa20b0c-07b1-4955-b3e4-68ef8c74fced','N')
;

-- 4 de jul de 2026 23:25:36 BRT
INSERT INTO AD_Column (AD_Column_ID,Version,Name,Description,Help,AD_Table_ID,ColumnName,DefaultValue,FieldLength,IsKey,IsParent,IsMandatory,IsTranslated,IsIdentifier,IsEncrypted,AD_Reference_ID,AD_Client_ID,AD_Org_ID,IsActive,Created,CreatedBy,Updated,UpdatedBy,AD_Element_ID,IsUpdateable,IsSelectionColumn,EntityType,IsAlwaysUpdateable,AD_Column_UU,IsToolbarButton) VALUES (1134641,0.0,'Created','Date this record was created','The Created field indicates the date that this record was created.',1120803,'Created','SYSDATE',29,'N','N','Y','N','N','N',16,0,0,'Y',TO_TIMESTAMP('2026-07-04 23:25:36','YYYY-MM-DD HH24:MI:SS'),100,TO_TIMESTAMP('2026-07-04 23:25:36','YYYY-MM-DD HH24:MI:SS'),100,245,'N','N','LBRA','N','cad11be4-dcb4-44ec-a8ef-cd6d380eb76c','N')
;

-- 4 de jul de 2026 23:25:37 BRT
INSERT INTO AD_Column (AD_Column_ID,Version,Name,Description,Help,AD_Table_ID,ColumnName,FieldLength,IsKey,IsParent,IsMandatory,IsTranslated,IsIdentifier,IsEncrypted,AD_Reference_ID,AD_Reference_Value_ID,AD_Client_ID,AD_Org_ID,IsActive,Created,CreatedBy,Updated,UpdatedBy,AD_Element_ID,IsUpdateable,IsSelectionColumn,EntityType,IsAlwaysUpdateable,AD_Column_UU,IsToolbarButton,FKConstraintType) VALUES (1134642,0.0,'Created By','User who created this records','The Created By field indicates the user who created this record.',1120803,'CreatedBy',10,'N','N','Y','N','N','N',18,110,0,0,'Y',TO_TIMESTAMP('2026-07-04 23:25:36','YYYY-MM-DD HH24:MI:SS'),100,TO_TIMESTAMP('2026-07-04 23:25:36','YYYY-MM-DD HH24:MI:SS'),100,246,'N','N','LBRA','N','78ae428f-bdea-44d8-8666-df37f7548678','N','D')
;

-- 4 de jul de 2026 23:25:37 BRT
INSERT INTO AD_Column (AD_Column_ID,Version,Name,Description,Help,AD_Table_ID,ColumnName,DefaultValue,FieldLength,IsKey,IsParent,IsMandatory,IsTranslated,IsIdentifier,IsEncrypted,AD_Reference_ID,AD_Client_ID,AD_Org_ID,IsActive,Created,CreatedBy,Updated,UpdatedBy,AD_Element_ID,IsUpdateable,IsSelectionColumn,EntityType,IsAlwaysUpdateable,AD_Column_UU,IsToolbarButton) VALUES (1134643,0.0,'Updated','Date this record was updated','The Updated field indicates the date that this record was updated.',1120803,'Updated','SYSDATE',29,'N','N','Y','N','N','N',16,0,0,'Y',TO_TIMESTAMP('2026-07-04 23:25:37','YYYY-MM-DD HH24:MI:SS'),100,TO_TIMESTAMP('2026-07-04 23:25:37','YYYY-MM-DD HH24:MI:SS'),100,607,'N','N','LBRA','N','a9c958ac-9d17-4db2-9042-fab423eb50a5','N')
;

-- 4 de jul de 2026 23:25:37 BRT
INSERT INTO AD_Column (AD_Column_ID,Version,Name,Description,Help,AD_Table_ID,ColumnName,FieldLength,IsKey,IsParent,IsMandatory,IsTranslated,IsIdentifier,IsEncrypted,AD_Reference_ID,AD_Reference_Value_ID,AD_Client_ID,AD_Org_ID,IsActive,Created,CreatedBy,Updated,UpdatedBy,AD_Element_ID,IsUpdateable,IsSelectionColumn,EntityType,IsAlwaysUpdateable,AD_Column_UU,IsToolbarButton,FKConstraintType) VALUES (1134644,0.0,'Updated By','User who updated this records','The Updated By field indicates the user who updated this record.',1120803,'UpdatedBy',10,'N','N','Y','N','N','N',18,110,0,0,'Y',TO_TIMESTAMP('2026-07-04 23:25:37','YYYY-MM-DD HH24:MI:SS'),100,TO_TIMESTAMP('2026-07-04 23:25:37','YYYY-MM-DD HH24:MI:SS'),100,608,'N','N','LBRA','N','21664f45-c63c-4ce6-adcd-dfb02130a426','N','D')
;

-- 4 de jul de 2026 23:25:38 BRT
INSERT INTO AD_Column (AD_Column_ID,Version,Name,Description,Help,AD_Table_ID,ColumnName,FieldLength,IsKey,IsParent,IsMandatory,IsTranslated,IsIdentifier,IsEncrypted,AD_Reference_ID,AD_Client_ID,AD_Org_ID,IsActive,Created,CreatedBy,Updated,UpdatedBy,AD_Element_ID,IsUpdateable,IsSelectionColumn,EntityType,IsAlwaysUpdateable,AD_Column_UU,SeqNoSelection,IsToolbarButton) VALUES (1134645,0.0,'Search Key','Search key for the record in the format required - must be unique','A search key allows you a fast method of finding a particular record.
If you leave the search key empty, the system automatically creates a numeric number.  The document sequence used for this fallback number is defined in the "Maintain Sequence" window with the name "DocumentNo_<TableName>", where TableName is the actual name of the table (e.g. C_Order).',1120803,'Value',10,'N','N','Y','N','N','N',10,0,0,'Y',TO_TIMESTAMP('2026-07-04 23:25:37','YYYY-MM-DD HH24:MI:SS'),100,TO_TIMESTAMP('2026-07-04 23:25:37','YYYY-MM-DD HH24:MI:SS'),100,620,'Y','Y','LBRA','N','448db929-ed32-40bf-880c-602b59fe89c1',10,'N')
;

-- 4 de jul de 2026 23:25:38 BRT
INSERT INTO AD_Column (AD_Column_ID,Version,Name,Description,Help,AD_Table_ID,ColumnName,FieldLength,IsKey,IsParent,IsMandatory,IsTranslated,IsIdentifier,IsEncrypted,AD_Reference_ID,AD_Client_ID,AD_Org_ID,IsActive,Created,CreatedBy,Updated,UpdatedBy,AD_Element_ID,IsUpdateable,IsSelectionColumn,EntityType,IsAlwaysUpdateable,AD_Column_UU,SeqNoSelection,IsToolbarButton) VALUES (1134646,0.0,'Name','Alphanumeric identifier of the entity','The name of an entity (record) is used as an default search option in addition to the search key. The name is up to 60 characters in length.',1120803,'Name',60,'N','N','Y','N','Y','N',10,0,0,'Y',TO_TIMESTAMP('2026-07-04 23:25:38','YYYY-MM-DD HH24:MI:SS'),100,TO_TIMESTAMP('2026-07-04 23:25:38','YYYY-MM-DD HH24:MI:SS'),100,469,'Y','Y','LBRA','N','827a55f6-c2f9-495a-901c-d39f0951f843',20,'N')
;

-- 4 de jul de 2026 23:25:38 BRT
INSERT INTO AD_Column (AD_Column_ID,Version,Name,Description,Help,AD_Table_ID,ColumnName,FieldLength,IsKey,IsParent,IsMandatory,IsTranslated,IsIdentifier,IsEncrypted,AD_Reference_ID,AD_Client_ID,AD_Org_ID,IsActive,Created,CreatedBy,Updated,UpdatedBy,AD_Element_ID,IsUpdateable,IsSelectionColumn,EntityType,IsAlwaysUpdateable,AD_Column_UU,SeqNoSelection,IsToolbarButton) VALUES (1134647,0.0,'Description','Optional short description of the record','A description is limited to 255 characters.',1120803,'Description',255,'N','N','N','N','N','N',10,0,0,'Y',TO_TIMESTAMP('2026-07-04 23:25:38','YYYY-MM-DD HH24:MI:SS'),100,TO_TIMESTAMP('2026-07-04 23:25:38','YYYY-MM-DD HH24:MI:SS'),100,275,'Y','Y','LBRA','N','075c00ce-49e3-4d4e-a68c-ff319efd2ada',30,'N')
;

-- 4 de jul de 2026 23:25:39 BRT
INSERT INTO AD_Column (AD_Column_ID,Version,Name,Description,Help,AD_Table_ID,AD_Val_Rule_ID,ColumnName,FieldLength,IsKey,IsParent,IsMandatory,IsTranslated,IsIdentifier,IsEncrypted,AD_Reference_ID,AD_Reference_Value_ID,AD_Client_ID,AD_Org_ID,IsActive,Created,CreatedBy,Updated,UpdatedBy,AD_Element_ID,IsUpdateable,IsSelectionColumn,EntityType,IsAlwaysUpdateable,AD_Column_UU,IsToolbarButton,FKConstraintType) VALUES (1134648,0.0,'Region','Identifies a geographical Region','The Region identifies a unique Region for this Country.',1120803,1000003,'C_Region_ID',10,'N','N','Y','N','N','N',18,157,0,0,'Y',TO_TIMESTAMP('2026-07-04 23:25:38','YYYY-MM-DD HH24:MI:SS'),100,TO_TIMESTAMP('2026-07-04 23:25:38','YYYY-MM-DD HH24:MI:SS'),100,209,'Y','N','LBRA','N','1e9d65a0-4d99-4896-a0ab-727f0b6193cd','N','N')
;

-- 4 de jul de 2026 23:25:39 BRT
INSERT INTO AD_Element (AD_Element_ID,AD_Client_ID,AD_Org_ID,IsActive,Created,CreatedBy,Updated,UpdatedBy,ColumnName,Name,PrintName,EntityType,AD_Element_UU) VALUES (1123586,0,0,'Y',TO_TIMESTAMP('2026-07-04 23:25:39','YYYY-MM-DD HH24:MI:SS'),100,TO_TIMESTAMP('2026-07-04 23:25:39','YYYY-MM-DD HH24:MI:SS'),100,'lbr_icms_csts','lbr_icms_csts','lbr_icms_csts','LBRA','62e960aa-fbe3-4e92-b4fe-00fdf91a39af')
;

-- 4 de jul de 2026 23:25:40 BRT
INSERT INTO AD_Column (AD_Column_ID,Version,Name,AD_Table_ID,ColumnName,FieldLength,IsKey,IsParent,IsMandatory,IsTranslated,IsIdentifier,IsEncrypted,AD_Reference_ID,AD_Client_ID,AD_Org_ID,IsActive,Created,CreatedBy,Updated,UpdatedBy,AD_Element_ID,IsUpdateable,IsSelectionColumn,EntityType,IsAlwaysUpdateable,AD_Column_UU,IsToolbarButton) VALUES (1134649,0.0,'lbr_icms_csts',1120803,'lbr_icms_csts',60,'N','N','Y','N','N','N',10,0,0,'Y',TO_TIMESTAMP('2026-07-04 23:25:39','YYYY-MM-DD HH24:MI:SS'),100,TO_TIMESTAMP('2026-07-04 23:25:39','YYYY-MM-DD HH24:MI:SS'),100,1123586,'Y','N','LBRA','N','8883ddde-0730-44f2-8ba6-5faf0abe7a14','N')
;

-- 4 de jul de 2026 23:25:41 BRT
INSERT INTO AD_Element (AD_Element_ID,AD_Client_ID,AD_Org_ID,IsActive,Created,CreatedBy,Updated,UpdatedBy,ColumnName,Name,PrintName,EntityType,AD_Element_UU) VALUES (1123587,0,0,'Y',TO_TIMESTAMP('2026-07-04 23:25:40','YYYY-MM-DD HH24:MI:SS'),100,TO_TIMESTAMP('2026-07-04 23:25:40','YYYY-MM-DD HH24:MI:SS'),100,'lbr_cfops','lbr_cfops','lbr_cfops','LBRA','c41b710a-6bdd-400e-a062-49eea6d94fa2')
;

-- 4 de jul de 2026 23:25:41 BRT
INSERT INTO AD_Column (AD_Column_ID,Version,Name,AD_Table_ID,ColumnName,FieldLength,IsKey,IsParent,IsMandatory,IsTranslated,IsIdentifier,IsEncrypted,AD_Reference_ID,AD_Client_ID,AD_Org_ID,IsActive,Created,CreatedBy,Updated,UpdatedBy,AD_Element_ID,IsUpdateable,IsSelectionColumn,EntityType,IsAlwaysUpdateable,AD_Column_UU,IsToolbarButton) VALUES (1134650,0.0,'lbr_cfops',1120803,'lbr_cfops',255,'N','N','N','N','N','N',10,0,0,'Y',TO_TIMESTAMP('2026-07-04 23:25:40','YYYY-MM-DD HH24:MI:SS'),100,TO_TIMESTAMP('2026-07-04 23:25:40','YYYY-MM-DD HH24:MI:SS'),100,1123587,'Y','N','LBRA','N','e19b4f95-d236-4d05-a6cf-67e87c6c43ef','N')
;

-- 4 de jul de 2026 23:25:41 BRT
INSERT INTO AD_Element (AD_Element_ID,AD_Client_ID,AD_Org_ID,IsActive,Created,CreatedBy,Updated,UpdatedBy,ColumnName,Name,PrintName,EntityType,AD_Element_UU) VALUES (1123588,0,0,'Y',TO_TIMESTAMP('2026-07-04 23:25:41','YYYY-MM-DD HH24:MI:SS'),100,TO_TIMESTAMP('2026-07-04 23:25:41','YYYY-MM-DD HH24:MI:SS'),100,'lbr_issimplesnacional','lbr_issimplesnacional','lbr_issimplesnacional','LBRA','753b0621-053f-48a7-9da6-0bd34b920635')
;

-- 4 de jul de 2026 23:25:42 BRT
INSERT INTO AD_Column (AD_Column_ID,Version,Name,AD_Table_ID,ColumnName,FieldLength,IsKey,IsParent,IsMandatory,IsTranslated,IsIdentifier,IsEncrypted,AD_Reference_ID,AD_Client_ID,AD_Org_ID,IsActive,Created,CreatedBy,Updated,UpdatedBy,AD_Element_ID,IsUpdateable,IsSelectionColumn,EntityType,IsAlwaysUpdateable,AD_Column_UU,IsToolbarButton) VALUES (1134651,0.0,'lbr_issimplesnacional',1120803,'lbr_issimplesnacional',1,'N','N','Y','N','N','N',20,0,0,'Y',TO_TIMESTAMP('2026-07-04 23:25:41','YYYY-MM-DD HH24:MI:SS'),100,TO_TIMESTAMP('2026-07-04 23:25:41','YYYY-MM-DD HH24:MI:SS'),100,1123588,'Y','N','LBRA','N','638ebf02-1396-4ef8-a2e3-f61421019ecb','N')
;

-- 4 de jul de 2026 23:25:42 BRT
INSERT INTO AD_Column (AD_Column_ID,Version,Name,Description,Help,AD_Table_ID,ColumnName,FieldLength,IsKey,IsParent,IsMandatory,IsTranslated,IsIdentifier,IsEncrypted,AD_Reference_ID,AD_Client_ID,AD_Org_ID,IsActive,Created,CreatedBy,Updated,UpdatedBy,AD_Element_ID,IsUpdateable,IsSelectionColumn,EntityType,IsAlwaysUpdateable,AD_Column_UU,IsToolbarButton) VALUES (1134652,0.0,'Sequence','Method of ordering records; lowest number comes first','The Sequence indicates the order of records',1120803,'SeqNo',10,'N','N','Y','N','N','N',11,0,0,'Y',TO_TIMESTAMP('2026-07-04 23:25:42','YYYY-MM-DD HH24:MI:SS'),100,TO_TIMESTAMP('2026-07-04 23:25:42','YYYY-MM-DD HH24:MI:SS'),100,566,'Y','N','LBRA','N','d39e2911-c0a8-45e4-a6b9-4e304e5ce285','N')
;

-- 4 de jul de 2026 23:25:42 BRT
INSERT INTO AD_Column (AD_Column_ID,Version,Name,Description,Help,AD_Table_ID,ColumnName,FieldLength,IsKey,IsParent,IsMandatory,IsTranslated,IsIdentifier,IsEncrypted,AD_Reference_ID,AD_Client_ID,AD_Org_ID,IsActive,Created,CreatedBy,Updated,UpdatedBy,AD_Element_ID,IsUpdateable,IsSelectionColumn,EntityType,IsAlwaysUpdateable,AD_Column_UU,IsToolbarButton) VALUES (1134653,0.0,'Valid from','Valid from including this date (first day)','The Valid From date indicates the first day of a date range',1120803,'ValidFrom',29,'N','N','N','N','N','N',15,0,0,'Y',TO_TIMESTAMP('2026-07-04 23:25:42','YYYY-MM-DD HH24:MI:SS'),100,TO_TIMESTAMP('2026-07-04 23:25:42','YYYY-MM-DD HH24:MI:SS'),100,617,'Y','N','LBRA','N','f97b4c90-27b0-463a-89c9-ebdaf8183d0f','N')
;

-- 4 de jul de 2026 23:25:43 BRT
INSERT INTO AD_Column (AD_Column_ID,Version,Name,Description,Help,AD_Table_ID,ColumnName,FieldLength,IsKey,IsParent,IsMandatory,IsTranslated,IsIdentifier,IsEncrypted,AD_Reference_ID,AD_Client_ID,AD_Org_ID,IsActive,Created,CreatedBy,Updated,UpdatedBy,AD_Element_ID,IsUpdateable,IsSelectionColumn,EntityType,IsAlwaysUpdateable,AD_Column_UU,IsToolbarButton) VALUES (1134654,0.0,'Valid to','Valid to including this date (last day)','The Valid To date indicates the last day of a date range',1120803,'ValidTo',29,'N','N','N','N','N','N',15,0,0,'Y',TO_TIMESTAMP('2026-07-04 23:25:42','YYYY-MM-DD HH24:MI:SS'),100,TO_TIMESTAMP('2026-07-04 23:25:42','YYYY-MM-DD HH24:MI:SS'),100,618,'Y','N','LBRA','N','5754c14c-2c78-4ba5-aaea-80e51ad274bf','N')
;

-- 4 de jul de 2026 23:26:01 BRT
INSERT INTO AD_Window (AD_Window_ID,Name,AD_Client_ID,AD_Org_ID,IsActive,Created,CreatedBy,Updated,UpdatedBy,WindowType,Processing,EntityType,IsSOTrx,IsDefault,WinHeight,WinWidth,IsBetaFunctionality,AD_Window_UU) VALUES (1120197,'Tax Benefit',0,0,'Y',TO_TIMESTAMP('2026-07-04 23:26:00','YYYY-MM-DD HH24:MI:SS'),100,TO_TIMESTAMP('2026-07-04 23:26:00','YYYY-MM-DD HH24:MI:SS'),100,'M','N','LBRA','Y','N',0,0,'N','c6d24dde-9534-4189-b341-6e0f0f1391ea')
;

-- 4 de jul de 2026 23:26:16 BRT
INSERT INTO AD_Tab (AD_Tab_ID,Name,AD_Window_ID,SeqNo,IsSingleRow,AD_Table_ID,AD_Client_ID,AD_Org_ID,IsActive,Created,CreatedBy,Updated,UpdatedBy,HasTree,IsInfoTab,IsTranslationTab,IsReadOnly,Processing,ImportFields,TabLevel,IsSortTab,EntityType,IsInsertRecord,IsAdvancedTab,AD_Tab_UU,TreeDisplayedOn) VALUES (1120555,'Tax Benefit',1120197,10,'Y',1120803,0,0,'Y',TO_TIMESTAMP('2026-07-04 23:26:16','YYYY-MM-DD HH24:MI:SS'),100,TO_TIMESTAMP('2026-07-04 23:26:16','YYYY-MM-DD HH24:MI:SS'),100,'N','N','N','N','N','N',0,'N','LBRA','Y','N','e1e1339b-d660-467a-9b9d-2c699cc31c59','B')
;

-- 4 de jul de 2026 23:26:50 BRT
INSERT INTO AD_Field (AD_Field_ID,Name,Description,Help,AD_Tab_ID,AD_Column_ID,IsDisplayed,DisplayLength,SeqNo,IsSameLine,IsHeading,IsFieldOnly,IsEncrypted,AD_Client_ID,AD_Org_ID,IsActive,Created,CreatedBy,Updated,UpdatedBy,IsReadOnly,IsCentrallyMaintained,EntityType,AD_Field_UU,IsDisplayedGrid,ColumnSpan) VALUES (1132455,'Client','Client/Tenant for this installation.','A Client is a company or a legal entity. You cannot share data between Clients. Tenant is a synonym for Client.',1120555,1134638,'Y',10,10,'N','N','N','N',0,0,'Y',TO_TIMESTAMP('2026-07-04 23:26:49','YYYY-MM-DD HH24:MI:SS'),100,TO_TIMESTAMP('2026-07-04 23:26:49','YYYY-MM-DD HH24:MI:SS'),100,'N','Y','LBRA','b9d2392b-b97d-4a93-b82d-27dd44dbf14f','N',2)
;

-- 4 de jul de 2026 23:26:50 BRT
INSERT INTO AD_Field (AD_Field_ID,Name,Description,Help,AD_Tab_ID,AD_Column_ID,IsDisplayed,DisplayLength,SeqNo,IsSameLine,IsHeading,IsFieldOnly,IsEncrypted,AD_Client_ID,AD_Org_ID,IsActive,Created,CreatedBy,Updated,UpdatedBy,IsReadOnly,IsCentrallyMaintained,EntityType,AD_Field_UU,IsAllowCopy,IsDisplayedGrid,SeqNoGrid,XPosition,ColumnSpan) VALUES (1132456,'Organization','Organizational entity within client','An organization is a unit of your client or legal entity - examples are store, department. You can share data between organizations.',1120555,1134639,'Y',10,20,'N','N','N','N',0,0,'Y',TO_TIMESTAMP('2026-07-04 23:26:50','YYYY-MM-DD HH24:MI:SS'),100,TO_TIMESTAMP('2026-07-04 23:26:50','YYYY-MM-DD HH24:MI:SS'),100,'N','Y','LBRA','bedc7f1d-ffaf-4f7c-bbc7-8ef1ea37354f','Y','Y',10,4,2)
;

-- 4 de jul de 2026 23:26:50 BRT
INSERT INTO AD_Field (AD_Field_ID,Name,Description,Help,AD_Tab_ID,AD_Column_ID,IsDisplayed,DisplayLength,SeqNo,IsSameLine,IsHeading,IsFieldOnly,IsEncrypted,AD_Client_ID,AD_Org_ID,IsActive,Created,CreatedBy,Updated,UpdatedBy,IsReadOnly,IsCentrallyMaintained,EntityType,AD_Field_UU,IsDisplayedGrid,SeqNoGrid,ColumnSpan) VALUES (1132457,'Search Key','Search key for the record in the format required - must be unique','A search key allows you a fast method of finding a particular record.
If you leave the search key empty, the system automatically creates a numeric number.  The document sequence used for this fallback number is defined in the "Maintain Sequence" window with the name "DocumentNo_<TableName>", where TableName is the actual name of the table (e.g. C_Order).',1120555,1134645,'Y',10,30,'N','N','N','N',0,0,'Y',TO_TIMESTAMP('2026-07-04 23:26:50','YYYY-MM-DD HH24:MI:SS'),100,TO_TIMESTAMP('2026-07-04 23:26:50','YYYY-MM-DD HH24:MI:SS'),100,'N','Y','LBRA','74c5ded3-16ea-4180-97fa-eff12d434a79','Y',20,2)
;

-- 4 de jul de 2026 23:26:51 BRT
INSERT INTO AD_Field (AD_Field_ID,Name,Description,Help,AD_Tab_ID,AD_Column_ID,IsDisplayed,DisplayLength,SeqNo,IsSameLine,IsHeading,IsFieldOnly,IsEncrypted,AD_Client_ID,AD_Org_ID,IsActive,Created,CreatedBy,Updated,UpdatedBy,IsReadOnly,IsCentrallyMaintained,EntityType,AD_Field_UU,IsDisplayedGrid,SeqNoGrid,ColumnSpan) VALUES (1132458,'Name','Alphanumeric identifier of the entity','The name of an entity (record) is used as an default search option in addition to the search key. The name is up to 60 characters in length.',1120555,1134646,'Y',60,40,'N','N','N','N',0,0,'Y',TO_TIMESTAMP('2026-07-04 23:26:50','YYYY-MM-DD HH24:MI:SS'),100,TO_TIMESTAMP('2026-07-04 23:26:50','YYYY-MM-DD HH24:MI:SS'),100,'N','Y','LBRA','f6cb72da-83d5-4f0e-9383-173f35f73fb9','Y',30,5)
;

-- 4 de jul de 2026 23:26:51 BRT
INSERT INTO AD_Field (AD_Field_ID,Name,Description,Help,AD_Tab_ID,AD_Column_ID,IsDisplayed,DisplayLength,SeqNo,IsSameLine,IsHeading,IsFieldOnly,IsEncrypted,AD_Client_ID,AD_Org_ID,IsActive,Created,CreatedBy,Updated,UpdatedBy,IsReadOnly,IsCentrallyMaintained,EntityType,AD_Field_UU,IsDisplayedGrid,SeqNoGrid,ColumnSpan) VALUES (1132459,'Description','Optional short description of the record','A description is limited to 255 characters.',1120555,1134647,'Y',255,50,'N','N','N','N',0,0,'Y',TO_TIMESTAMP('2026-07-04 23:26:51','YYYY-MM-DD HH24:MI:SS'),100,TO_TIMESTAMP('2026-07-04 23:26:51','YYYY-MM-DD HH24:MI:SS'),100,'N','Y','LBRA','fa1a90c9-484e-428b-8e38-8f49507ecfe7','Y',40,5)
;

-- 4 de jul de 2026 23:26:51 BRT
INSERT INTO AD_Field (AD_Field_ID,Name,AD_Tab_ID,AD_Column_ID,IsDisplayed,DisplayLength,IsSameLine,IsHeading,IsFieldOnly,IsEncrypted,AD_Client_ID,AD_Org_ID,IsActive,Created,CreatedBy,Updated,UpdatedBy,IsReadOnly,IsCentrallyMaintained,EntityType,AD_Field_UU,IsDisplayedGrid,ColumnSpan) VALUES (1132460,'Tax Benefit',1120555,1134636,'N',10,'N','N','N','N',0,0,'Y',TO_TIMESTAMP('2026-07-04 23:26:51','YYYY-MM-DD HH24:MI:SS'),100,TO_TIMESTAMP('2026-07-04 23:26:51','YYYY-MM-DD HH24:MI:SS'),100,'N','Y','LBRA','3a450b30-14da-4b86-9360-9ffd29ddbb43','N',2)
;

-- 4 de jul de 2026 23:26:52 BRT
INSERT INTO AD_Field (AD_Field_ID,Name,AD_Tab_ID,AD_Column_ID,IsDisplayed,DisplayLength,IsSameLine,IsHeading,IsFieldOnly,IsEncrypted,AD_Client_ID,AD_Org_ID,IsActive,Created,CreatedBy,Updated,UpdatedBy,IsReadOnly,IsCentrallyMaintained,EntityType,AD_Field_UU,IsDisplayedGrid,ColumnSpan) VALUES (1132461,'LBR_TaxBenefit_UU',1120555,1134637,'N',36,'N','N','N','N',0,0,'Y',TO_TIMESTAMP('2026-07-04 23:26:51','YYYY-MM-DD HH24:MI:SS'),100,TO_TIMESTAMP('2026-07-04 23:26:51','YYYY-MM-DD HH24:MI:SS'),100,'N','Y','LBRA','9ed0e1ab-595d-4a72-9770-bc5bd2eb32cd','N',2)
;

-- 4 de jul de 2026 23:26:52 BRT
INSERT INTO AD_Field (AD_Field_ID,Name,Description,Help,AD_Tab_ID,AD_Column_ID,IsDisplayed,DisplayLength,SeqNo,IsSameLine,IsHeading,IsFieldOnly,IsEncrypted,AD_Client_ID,AD_Org_ID,IsActive,Created,CreatedBy,Updated,UpdatedBy,IsReadOnly,IsCentrallyMaintained,EntityType,AD_Field_UU,IsDisplayedGrid,SeqNoGrid,ColumnSpan) VALUES (1132462,'Region','Identifies a geographical Region','The Region identifies a unique Region for this Country.',1120555,1134648,'Y',10,60,'N','N','N','N',0,0,'Y',TO_TIMESTAMP('2026-07-04 23:26:52','YYYY-MM-DD HH24:MI:SS'),100,TO_TIMESTAMP('2026-07-04 23:26:52','YYYY-MM-DD HH24:MI:SS'),100,'N','Y','LBRA','a81d48a4-5268-4f1d-90fe-80c1e7633ced','Y',50,2)
;

-- 4 de jul de 2026 23:26:53 BRT
INSERT INTO AD_Field (AD_Field_ID,Name,AD_Tab_ID,AD_Column_ID,IsDisplayed,DisplayLength,SeqNo,IsSameLine,IsHeading,IsFieldOnly,IsEncrypted,AD_Client_ID,AD_Org_ID,IsActive,Created,CreatedBy,Updated,UpdatedBy,IsReadOnly,IsCentrallyMaintained,EntityType,AD_Field_UU,IsDisplayedGrid,SeqNoGrid,ColumnSpan) VALUES (1132463,'lbr_icms_csts',1120555,1134649,'Y',60,70,'N','N','N','N',0,0,'Y',TO_TIMESTAMP('2026-07-04 23:26:52','YYYY-MM-DD HH24:MI:SS'),100,TO_TIMESTAMP('2026-07-04 23:26:52','YYYY-MM-DD HH24:MI:SS'),100,'N','Y','LBRA','dcb35687-c461-43b5-89a9-e5a481156cf0','Y',60,5)
;

-- 4 de jul de 2026 23:26:53 BRT
INSERT INTO AD_Field (AD_Field_ID,Name,AD_Tab_ID,AD_Column_ID,IsDisplayed,DisplayLength,SeqNo,IsSameLine,IsHeading,IsFieldOnly,IsEncrypted,AD_Client_ID,AD_Org_ID,IsActive,Created,CreatedBy,Updated,UpdatedBy,IsReadOnly,IsCentrallyMaintained,EntityType,AD_Field_UU,IsDisplayedGrid,SeqNoGrid,ColumnSpan) VALUES (1132464,'lbr_cfops',1120555,1134650,'Y',255,80,'N','N','N','N',0,0,'Y',TO_TIMESTAMP('2026-07-04 23:26:53','YYYY-MM-DD HH24:MI:SS'),100,TO_TIMESTAMP('2026-07-04 23:26:53','YYYY-MM-DD HH24:MI:SS'),100,'N','Y','LBRA','46c51ca0-886d-4ee4-a9d5-fdbe051ac21d','Y',70,5)
;

-- 4 de jul de 2026 23:26:53 BRT
INSERT INTO AD_Field (AD_Field_ID,Name,AD_Tab_ID,AD_Column_ID,IsDisplayed,DisplayLength,SeqNo,IsSameLine,IsHeading,IsFieldOnly,IsEncrypted,AD_Client_ID,AD_Org_ID,IsActive,Created,CreatedBy,Updated,UpdatedBy,IsReadOnly,IsCentrallyMaintained,EntityType,AD_Field_UU,IsDisplayedGrid,SeqNoGrid,XPosition,ColumnSpan) VALUES (1132465,'lbr_issimplesnacional',1120555,1134651,'Y',1,90,'N','N','N','N',0,0,'Y',TO_TIMESTAMP('2026-07-04 23:26:53','YYYY-MM-DD HH24:MI:SS'),100,TO_TIMESTAMP('2026-07-04 23:26:53','YYYY-MM-DD HH24:MI:SS'),100,'N','Y','LBRA','8c72c4b6-c9df-41b5-aa14-903bc29ac0ae','Y',80,2,2)
;

-- 4 de jul de 2026 23:26:54 BRT
INSERT INTO AD_Field (AD_Field_ID,Name,Description,Help,AD_Tab_ID,AD_Column_ID,IsDisplayed,DisplayLength,SeqNo,IsSameLine,IsHeading,IsFieldOnly,IsEncrypted,AD_Client_ID,AD_Org_ID,IsActive,Created,CreatedBy,Updated,UpdatedBy,IsReadOnly,IsCentrallyMaintained,EntityType,AD_Field_UU,IsDisplayedGrid,SeqNoGrid,ColumnSpan) VALUES (1132466,'Sequence','Method of ordering records; lowest number comes first','The Sequence indicates the order of records',1120555,1134652,'Y',10,100,'N','N','N','N',0,0,'Y',TO_TIMESTAMP('2026-07-04 23:26:53','YYYY-MM-DD HH24:MI:SS'),100,TO_TIMESTAMP('2026-07-04 23:26:53','YYYY-MM-DD HH24:MI:SS'),100,'N','Y','LBRA','254b672b-6239-4fc2-9bae-1222875260c6','Y',90,2)
;

-- 4 de jul de 2026 23:26:54 BRT
INSERT INTO AD_Field (AD_Field_ID,Name,Description,Help,AD_Tab_ID,AD_Column_ID,IsDisplayed,DisplayLength,SeqNo,IsSameLine,IsHeading,IsFieldOnly,IsEncrypted,AD_Client_ID,AD_Org_ID,IsActive,Created,CreatedBy,Updated,UpdatedBy,IsReadOnly,IsCentrallyMaintained,EntityType,AD_Field_UU,IsDisplayedGrid,SeqNoGrid,ColumnSpan) VALUES (1132467,'Valid from','Valid from including this date (first day)','The Valid From date indicates the first day of a date range',1120555,1134653,'Y',29,110,'N','N','N','N',0,0,'Y',TO_TIMESTAMP('2026-07-04 23:26:54','YYYY-MM-DD HH24:MI:SS'),100,TO_TIMESTAMP('2026-07-04 23:26:54','YYYY-MM-DD HH24:MI:SS'),100,'N','Y','LBRA','66c0291a-c8ba-4123-91ed-2e0da6af2c01','Y',100,2)
;

-- 4 de jul de 2026 23:26:54 BRT
INSERT INTO AD_Field (AD_Field_ID,Name,Description,Help,AD_Tab_ID,AD_Column_ID,IsDisplayed,DisplayLength,SeqNo,IsSameLine,IsHeading,IsFieldOnly,IsEncrypted,AD_Client_ID,AD_Org_ID,IsActive,Created,CreatedBy,Updated,UpdatedBy,IsReadOnly,IsCentrallyMaintained,EntityType,AD_Field_UU,IsDisplayedGrid,SeqNoGrid,ColumnSpan) VALUES (1132468,'Valid to','Valid to including this date (last day)','The Valid To date indicates the last day of a date range',1120555,1134654,'Y',29,120,'N','N','N','N',0,0,'Y',TO_TIMESTAMP('2026-07-04 23:26:54','YYYY-MM-DD HH24:MI:SS'),100,TO_TIMESTAMP('2026-07-04 23:26:54','YYYY-MM-DD HH24:MI:SS'),100,'N','Y','LBRA','02aa28d6-7d12-46fe-8281-90b0397d7492','Y',110,2)
;

-- 4 de jul de 2026 23:26:55 BRT
INSERT INTO AD_Field (AD_Field_ID,Name,Description,Help,AD_Tab_ID,AD_Column_ID,IsDisplayed,DisplayLength,SeqNo,IsSameLine,IsHeading,IsFieldOnly,IsEncrypted,AD_Client_ID,AD_Org_ID,IsActive,Created,CreatedBy,Updated,UpdatedBy,IsReadOnly,IsCentrallyMaintained,EntityType,AD_Field_UU,IsDisplayedGrid,SeqNoGrid,XPosition,ColumnSpan) VALUES (1132469,'Active','The record is active in the system','There are two methods of making records unavailable in the system: One is to delete the record, the other is to de-activate the record. A de-activated record is not available for selection, but available for reports.
There are two reasons for de-activating and not deleting records:
(1) The system requires the record for audit purposes.
(2) The record is referenced by other records. E.g., you cannot delete a Business Partner, if there are invoices for this partner record existing. You de-activate the Business Partner and prevent that this record is used for future entries.',1120555,1134640,'Y',1,130,'N','N','N','N',0,0,'Y',TO_TIMESTAMP('2026-07-04 23:26:54','YYYY-MM-DD HH24:MI:SS'),100,TO_TIMESTAMP('2026-07-04 23:26:54','YYYY-MM-DD HH24:MI:SS'),100,'N','Y','LBRA','d6c72063-9548-4fd0-aab6-b6e2322d3547','Y',120,2,2)
;

-- 4 de jul de 2026 23:28:00 BRT
UPDATE AD_Field SET IsDisplayed='Y', SeqNo=40, AD_Reference_Value_ID=NULL, AD_Val_Rule_ID=NULL, XPosition=4, IsToolbarButton=NULL,Updated=TO_TIMESTAMP('2026-07-04 23:28:00','YYYY-MM-DD HH24:MI:SS'),UpdatedBy=100 WHERE AD_Field_ID=1132466
;

-- 4 de jul de 2026 23:28:01 BRT
UPDATE AD_Field SET SeqNo=50, AD_Reference_Value_ID=NULL, AD_Val_Rule_ID=NULL, IsToolbarButton=NULL,Updated=TO_TIMESTAMP('2026-07-04 23:28:00','YYYY-MM-DD HH24:MI:SS'),UpdatedBy=100 WHERE AD_Field_ID=1132458
;

-- 4 de jul de 2026 23:28:01 BRT
UPDATE AD_Field SET SeqNo=60, AD_Reference_Value_ID=NULL, AD_Val_Rule_ID=NULL, NumLines=4, IsToolbarButton=NULL,Updated=TO_TIMESTAMP('2026-07-04 23:28:01','YYYY-MM-DD HH24:MI:SS'),UpdatedBy=100 WHERE AD_Field_ID=1132459
;

-- 4 de jul de 2026 23:28:01 BRT
UPDATE AD_Field SET SeqNo=70, AD_Reference_Value_ID=NULL, AD_Val_Rule_ID=NULL, IsToolbarButton=NULL,Updated=TO_TIMESTAMP('2026-07-04 23:28:01','YYYY-MM-DD HH24:MI:SS'),UpdatedBy=100 WHERE AD_Field_ID=1132462
;

-- 4 de jul de 2026 23:28:01 BRT
UPDATE AD_Field SET SeqNo=80, AD_Reference_Value_ID=NULL, AD_Val_Rule_ID=NULL, NumLines=2, IsToolbarButton=NULL,Updated=TO_TIMESTAMP('2026-07-04 23:28:01','YYYY-MM-DD HH24:MI:SS'),UpdatedBy=100 WHERE AD_Field_ID=1132463
;

-- 4 de jul de 2026 23:28:01 BRT
UPDATE AD_Field SET SeqNo=90, AD_Reference_Value_ID=NULL, AD_Val_Rule_ID=NULL, NumLines=2, IsToolbarButton=NULL,Updated=TO_TIMESTAMP('2026-07-04 23:28:01','YYYY-MM-DD HH24:MI:SS'),UpdatedBy=100 WHERE AD_Field_ID=1132464
;

-- 4 de jul de 2026 23:28:01 BRT
UPDATE AD_Field SET IsDisplayed='Y', SeqNo=100, AD_Reference_Value_ID=NULL, AD_Val_Rule_ID=NULL, XPosition=2, IsToolbarButton=NULL,Updated=TO_TIMESTAMP('2026-07-04 23:28:01','YYYY-MM-DD HH24:MI:SS'),UpdatedBy=100 WHERE AD_Field_ID=1132465
;

-- 4 de jul de 2026 23:28:01 BRT
UPDATE AD_Field SET IsDisplayed='Y', SeqNo=110, AD_Reference_Value_ID=NULL, AD_Val_Rule_ID=NULL, XPosition=5, IsToolbarButton=NULL,Updated=TO_TIMESTAMP('2026-07-04 23:28:01','YYYY-MM-DD HH24:MI:SS'),UpdatedBy=100 WHERE AD_Field_ID=1132469
;

-- 4 de jul de 2026 23:28:01 BRT
UPDATE AD_Field SET SeqNo=120, AD_Reference_Value_ID=NULL, AD_Val_Rule_ID=NULL, IsToolbarButton=NULL,Updated=TO_TIMESTAMP('2026-07-04 23:28:01','YYYY-MM-DD HH24:MI:SS'),UpdatedBy=100 WHERE AD_Field_ID=1132467
;

-- 4 de jul de 2026 23:28:01 BRT
UPDATE AD_Field SET IsDisplayed='Y', SeqNo=130, AD_Reference_Value_ID=NULL, AD_Val_Rule_ID=NULL, XPosition=4, IsToolbarButton=NULL,Updated=TO_TIMESTAMP('2026-07-04 23:28:01','YYYY-MM-DD HH24:MI:SS'),UpdatedBy=100 WHERE AD_Field_ID=1132468
;

-- 4 de jul de 2026 23:28:01 BRT
UPDATE AD_Field SET SeqNo=0, AD_Reference_Value_ID=NULL, AD_Val_Rule_ID=NULL, IsToolbarButton=NULL,Updated=TO_TIMESTAMP('2026-07-04 23:28:01','YYYY-MM-DD HH24:MI:SS'),UpdatedBy=100 WHERE AD_Field_ID=1132461
;

-- 4 de jul de 2026 23:28:01 BRT
UPDATE AD_Field SET SeqNo=0, AD_Reference_Value_ID=NULL, AD_Val_Rule_ID=NULL, IsToolbarButton=NULL,Updated=TO_TIMESTAMP('2026-07-04 23:28:01','YYYY-MM-DD HH24:MI:SS'),UpdatedBy=100 WHERE AD_Field_ID=1132460
;

-- 4 de jul de 2026 23:28:20 BRT
UPDATE AD_Element SET ColumnName='LBR_CFOPs', Name='CFOPs', PrintName='CFOPs',Updated=TO_TIMESTAMP('2026-07-04 23:28:20','YYYY-MM-DD HH24:MI:SS'),UpdatedBy=100 WHERE AD_Element_ID=1123587
;

-- 4 de jul de 2026 23:28:20 BRT
UPDATE AD_Column SET ColumnName='LBR_CFOPs', Name='CFOPs', Description=NULL, Help=NULL, Placeholder=NULL WHERE AD_Element_ID=1123587
;

-- 4 de jul de 2026 23:28:20 BRT
UPDATE AD_Process_Para SET ColumnName='LBR_CFOPs', Name='CFOPs', Description=NULL, Help=NULL, AD_Element_ID=1123587 WHERE UPPER(ColumnName)='LBR_CFOPS' AND IsCentrallyMaintained='Y' AND AD_Element_ID IS NULL
;

-- 4 de jul de 2026 23:28:20 BRT
UPDATE AD_Process_Para SET ColumnName='LBR_CFOPs', Name='CFOPs', Description=NULL, Help=NULL, Placeholder=NULL WHERE AD_Element_ID=1123587 AND IsCentrallyMaintained='Y'
;

-- 4 de jul de 2026 23:28:20 BRT
UPDATE AD_InfoColumn SET ColumnName='LBR_CFOPs', Name='CFOPs', Description=NULL, Help=NULL, Placeholder=NULL WHERE AD_Element_ID=1123587 AND IsCentrallyMaintained='Y'
;

-- 4 de jul de 2026 23:28:20 BRT
UPDATE AD_Field SET Name='CFOPs', Description=NULL, Help=NULL, Placeholder=NULL WHERE AD_Column_ID IN (SELECT AD_Column_ID FROM AD_Column WHERE AD_Element_ID=1123587) AND IsCentrallyMaintained='Y'
;

-- 4 de jul de 2026 23:28:20 BRT
UPDATE AD_PrintFormatItem SET PrintName='CFOPs', Name='CFOPs' WHERE IsCentrallyMaintained='Y' AND EXISTS (SELECT * FROM AD_Column c WHERE c.AD_Column_ID=AD_PrintFormatItem.AD_Column_ID AND c.AD_Element_ID=1123587)
;

-- 4 de jul de 2026 23:28:40 BRT
UPDATE AD_Element SET ColumnName='LBR_ICMS_CSTs', Name='CSTs (ICMS)', PrintName='CSTs (ICMS)',Updated=TO_TIMESTAMP('2026-07-04 23:28:40','YYYY-MM-DD HH24:MI:SS'),UpdatedBy=100 WHERE AD_Element_ID=1123586
;

-- 4 de jul de 2026 23:28:40 BRT
UPDATE AD_Column SET ColumnName='LBR_ICMS_CSTs', Name='CSTs (ICMS)', Description=NULL, Help=NULL, Placeholder=NULL WHERE AD_Element_ID=1123586
;

-- 4 de jul de 2026 23:28:40 BRT
UPDATE AD_Process_Para SET ColumnName='LBR_ICMS_CSTs', Name='CSTs (ICMS)', Description=NULL, Help=NULL, AD_Element_ID=1123586 WHERE UPPER(ColumnName)='LBR_ICMS_CSTS' AND IsCentrallyMaintained='Y' AND AD_Element_ID IS NULL
;

-- 4 de jul de 2026 23:28:40 BRT
UPDATE AD_Process_Para SET ColumnName='LBR_ICMS_CSTs', Name='CSTs (ICMS)', Description=NULL, Help=NULL, Placeholder=NULL WHERE AD_Element_ID=1123586 AND IsCentrallyMaintained='Y'
;

-- 4 de jul de 2026 23:28:40 BRT
UPDATE AD_InfoColumn SET ColumnName='LBR_ICMS_CSTs', Name='CSTs (ICMS)', Description=NULL, Help=NULL, Placeholder=NULL WHERE AD_Element_ID=1123586 AND IsCentrallyMaintained='Y'
;

-- 4 de jul de 2026 23:28:40 BRT
UPDATE AD_Field SET Name='CSTs (ICMS)', Description=NULL, Help=NULL, Placeholder=NULL WHERE AD_Column_ID IN (SELECT AD_Column_ID FROM AD_Column WHERE AD_Element_ID=1123586) AND IsCentrallyMaintained='Y'
;

-- 4 de jul de 2026 23:28:40 BRT
UPDATE AD_PrintFormatItem SET PrintName='CSTs (ICMS)', Name='CSTs (ICMS)' WHERE IsCentrallyMaintained='Y' AND EXISTS (SELECT * FROM AD_Column c WHERE c.AD_Column_ID=AD_PrintFormatItem.AD_Column_ID AND c.AD_Element_ID=1123586)
;

-- 4 de jul de 2026 23:29:07 BRT
UPDATE AD_Element SET ColumnName='LBR_IsSimplesNacional', Name='Simples Nacional', PrintName='Simples Nacional',Updated=TO_TIMESTAMP('2026-07-04 23:29:07','YYYY-MM-DD HH24:MI:SS'),UpdatedBy=100 WHERE AD_Element_ID=1123588
;

-- 4 de jul de 2026 23:29:07 BRT
UPDATE AD_Column SET ColumnName='LBR_IsSimplesNacional', Name='Simples Nacional', Description=NULL, Help=NULL, Placeholder=NULL WHERE AD_Element_ID=1123588
;

-- 4 de jul de 2026 23:29:08 BRT
UPDATE AD_Process_Para SET ColumnName='LBR_IsSimplesNacional', Name='Simples Nacional', Description=NULL, Help=NULL, AD_Element_ID=1123588 WHERE UPPER(ColumnName)='LBR_ISSIMPLESNACIONAL' AND IsCentrallyMaintained='Y' AND AD_Element_ID IS NULL
;

-- 4 de jul de 2026 23:29:08 BRT
UPDATE AD_Process_Para SET ColumnName='LBR_IsSimplesNacional', Name='Simples Nacional', Description=NULL, Help=NULL, Placeholder=NULL WHERE AD_Element_ID=1123588 AND IsCentrallyMaintained='Y'
;

-- 4 de jul de 2026 23:29:08 BRT
UPDATE AD_InfoColumn SET ColumnName='LBR_IsSimplesNacional', Name='Simples Nacional', Description=NULL, Help=NULL, Placeholder=NULL WHERE AD_Element_ID=1123588 AND IsCentrallyMaintained='Y'
;

-- 4 de jul de 2026 23:29:08 BRT
UPDATE AD_Field SET Name='Simples Nacional', Description=NULL, Help=NULL, Placeholder=NULL WHERE AD_Column_ID IN (SELECT AD_Column_ID FROM AD_Column WHERE AD_Element_ID=1123588) AND IsCentrallyMaintained='Y'
;

-- 4 de jul de 2026 23:29:08 BRT
UPDATE AD_PrintFormatItem SET PrintName='Simples Nacional', Name='Simples Nacional' WHERE IsCentrallyMaintained='Y' AND EXISTS (SELECT * FROM AD_Column c WHERE c.AD_Column_ID=AD_PrintFormatItem.AD_Column_ID AND c.AD_Element_ID=1123588)
;

-- 4 de jul de 2026 23:30:28 BRT
INSERT INTO AD_Menu (AD_Menu_ID,Name,"action",AD_Window_ID,AD_Client_ID,AD_Org_ID,IsActive,Created,CreatedBy,Updated,UpdatedBy,IsSummary,IsSOTrx,IsReadOnly,EntityType,IsCentrallyMaintained,AD_Menu_UU) VALUES (1120467,'Tax Benefit','W',1120197,0,0,'Y',TO_TIMESTAMP('2026-07-04 23:30:28','YYYY-MM-DD HH24:MI:SS'),100,TO_TIMESTAMP('2026-07-04 23:30:28','YYYY-MM-DD HH24:MI:SS'),100,'N','Y','N','LBRA','Y','544c64e6-cfc7-43e2-8f49-8f0acae17d9a')
;

-- 4 de jul de 2026 23:30:28 BRT
INSERT INTO AD_TreeNodeMM (AD_Client_ID,AD_Org_ID, IsActive,Created,CreatedBy,Updated,UpdatedBy, AD_Tree_ID, Node_ID, Parent_ID, SeqNo, AD_TreeNodeMM_UU) SELECT t.AD_Client_ID, 0, 'Y', statement_timestamp(), 100, statement_timestamp(), 100,t.AD_Tree_ID, 1120467, 0, 999, Generate_UUID() FROM AD_Tree t WHERE t.AD_Client_ID=0 AND t.IsActive='Y' AND t.IsAllNodes='Y' AND t.TreeType='MM' AND NOT EXISTS (SELECT * FROM AD_TreeNodeMM e WHERE e.AD_Tree_ID=t.AD_Tree_ID AND Node_ID=1120467)
;

-- 4 de jul de 2026 23:30:41 BRT
UPDATE AD_TreeNodeMM SET Parent_ID=0, SeqNo=0, Updated=statement_timestamp() WHERE AD_Tree_ID=10 AND Node_ID=218
;

-- 4 de jul de 2026 23:30:41 BRT
UPDATE AD_TreeNodeMM SET Parent_ID=0, SeqNo=1, Updated=statement_timestamp() WHERE AD_Tree_ID=10 AND Node_ID=153
;

-- 4 de jul de 2026 23:30:41 BRT
UPDATE AD_TreeNodeMM SET Parent_ID=0, SeqNo=2, Updated=statement_timestamp() WHERE AD_Tree_ID=10 AND Node_ID=263
;

-- 4 de jul de 2026 23:30:41 BRT
UPDATE AD_TreeNodeMM SET Parent_ID=0, SeqNo=3, Updated=statement_timestamp() WHERE AD_Tree_ID=10 AND Node_ID=166
;

-- 4 de jul de 2026 23:30:41 BRT
UPDATE AD_TreeNodeMM SET Parent_ID=0, SeqNo=4, Updated=statement_timestamp() WHERE AD_Tree_ID=10 AND Node_ID=203
;

-- 4 de jul de 2026 23:30:41 BRT
UPDATE AD_TreeNodeMM SET Parent_ID=0, SeqNo=5, Updated=statement_timestamp() WHERE AD_Tree_ID=10 AND Node_ID=53242
;

-- 4 de jul de 2026 23:30:41 BRT
UPDATE AD_TreeNodeMM SET Parent_ID=0, SeqNo=6, Updated=statement_timestamp() WHERE AD_Tree_ID=10 AND Node_ID=1120359
;

-- 4 de jul de 2026 23:30:41 BRT
UPDATE AD_TreeNodeMM SET Parent_ID=0, SeqNo=7, Updated=statement_timestamp() WHERE AD_Tree_ID=10 AND Node_ID=236
;

-- 4 de jul de 2026 23:30:41 BRT
UPDATE AD_TreeNodeMM SET Parent_ID=0, SeqNo=8, Updated=statement_timestamp() WHERE AD_Tree_ID=10 AND Node_ID=183
;

-- 4 de jul de 2026 23:30:41 BRT
UPDATE AD_TreeNodeMM SET Parent_ID=0, SeqNo=9, Updated=statement_timestamp() WHERE AD_Tree_ID=10 AND Node_ID=160
;

-- 4 de jul de 2026 23:30:41 BRT
UPDATE AD_TreeNodeMM SET Parent_ID=0, SeqNo=10, Updated=statement_timestamp() WHERE AD_Tree_ID=10 AND Node_ID=278
;

-- 4 de jul de 2026 23:30:41 BRT
UPDATE AD_TreeNodeMM SET Parent_ID=0, SeqNo=11, Updated=statement_timestamp() WHERE AD_Tree_ID=10 AND Node_ID=345
;

-- 4 de jul de 2026 23:30:41 BRT
UPDATE AD_TreeNodeMM SET Parent_ID=0, SeqNo=12, Updated=statement_timestamp() WHERE AD_Tree_ID=10 AND Node_ID=53296
;

-- 4 de jul de 2026 23:30:41 BRT
UPDATE AD_TreeNodeMM SET Parent_ID=0, SeqNo=13, Updated=statement_timestamp() WHERE AD_Tree_ID=10 AND Node_ID=53014
;

-- 4 de jul de 2026 23:30:41 BRT
UPDATE AD_TreeNodeMM SET Parent_ID=0, SeqNo=14, Updated=statement_timestamp() WHERE AD_Tree_ID=10 AND Node_ID=53108
;

-- 4 de jul de 2026 23:30:41 BRT
UPDATE AD_TreeNodeMM SET Parent_ID=0, SeqNo=15, Updated=statement_timestamp() WHERE AD_Tree_ID=10 AND Node_ID=1000000
;

-- 4 de jul de 2026 23:30:41 BRT
UPDATE AD_TreeNodeMM SET Parent_ID=1000015, SeqNo=0, Updated=statement_timestamp() WHERE AD_Tree_ID=10 AND Node_ID=1120182
;

-- 4 de jul de 2026 23:30:41 BRT
UPDATE AD_TreeNodeMM SET Parent_ID=1000015, SeqNo=1, Updated=statement_timestamp() WHERE AD_Tree_ID=10 AND Node_ID=1000018
;

-- 4 de jul de 2026 23:30:41 BRT
UPDATE AD_TreeNodeMM SET Parent_ID=1000015, SeqNo=2, Updated=statement_timestamp() WHERE AD_Tree_ID=10 AND Node_ID=1120018
;

-- 4 de jul de 2026 23:30:41 BRT
UPDATE AD_TreeNodeMM SET Parent_ID=1000015, SeqNo=3, Updated=statement_timestamp() WHERE AD_Tree_ID=10 AND Node_ID=1120463
;

-- 4 de jul de 2026 23:30:41 BRT
UPDATE AD_TreeNodeMM SET Parent_ID=1000015, SeqNo=4, Updated=statement_timestamp() WHERE AD_Tree_ID=10 AND Node_ID=1120363
;

-- 4 de jul de 2026 23:30:41 BRT
UPDATE AD_TreeNodeMM SET Parent_ID=1000015, SeqNo=5, Updated=statement_timestamp() WHERE AD_Tree_ID=10 AND Node_ID=1000017
;

-- 4 de jul de 2026 23:30:41 BRT
UPDATE AD_TreeNodeMM SET Parent_ID=1000015, SeqNo=6, Updated=statement_timestamp() WHERE AD_Tree_ID=10 AND Node_ID=1120422
;

-- 4 de jul de 2026 23:30:41 BRT
UPDATE AD_TreeNodeMM SET Parent_ID=1000015, SeqNo=7, Updated=statement_timestamp() WHERE AD_Tree_ID=10 AND Node_ID=1000019
;

-- 4 de jul de 2026 23:30:41 BRT
UPDATE AD_TreeNodeMM SET Parent_ID=1000015, SeqNo=8, Updated=statement_timestamp() WHERE AD_Tree_ID=10 AND Node_ID=1120462
;

-- 4 de jul de 2026 23:30:41 BRT
UPDATE AD_TreeNodeMM SET Parent_ID=1000015, SeqNo=9, Updated=statement_timestamp() WHERE AD_Tree_ID=10 AND Node_ID=1000013
;

-- 4 de jul de 2026 23:30:41 BRT
UPDATE AD_TreeNodeMM SET Parent_ID=1000015, SeqNo=10, Updated=statement_timestamp() WHERE AD_Tree_ID=10 AND Node_ID=1000028
;

-- 4 de jul de 2026 23:30:41 BRT
UPDATE AD_TreeNodeMM SET Parent_ID=1000015, SeqNo=11, Updated=statement_timestamp() WHERE AD_Tree_ID=10 AND Node_ID=1120287
;

-- 4 de jul de 2026 23:30:41 BRT
UPDATE AD_TreeNodeMM SET Parent_ID=1000015, SeqNo=12, Updated=statement_timestamp() WHERE AD_Tree_ID=10 AND Node_ID=1120243
;

-- 4 de jul de 2026 23:30:41 BRT
UPDATE AD_TreeNodeMM SET Parent_ID=1000015, SeqNo=13, Updated=statement_timestamp() WHERE AD_Tree_ID=10 AND Node_ID=1000009
;

-- 4 de jul de 2026 23:30:41 BRT
UPDATE AD_TreeNodeMM SET Parent_ID=1000015, SeqNo=14, Updated=statement_timestamp() WHERE AD_Tree_ID=10 AND Node_ID=1120467
;


-- 4 de jul de 2026 23:58:00 BRT
-- AD_Org_ID always defaults to 0 (shared record), read-only on the window
UPDATE AD_Column SET DefaultValue='0',Updated=TO_TIMESTAMP('2026-07-04 23:58:00','YYYY-MM-DD HH24:MI:SS'),UpdatedBy=100 WHERE AD_Column_ID=1134639
;

-- 4 de jul de 2026 23:58:00 BRT
UPDATE AD_Field SET IsReadOnly='Y',Updated=TO_TIMESTAMP('2026-07-04 23:58:00','YYYY-MM-DD HH24:MI:SS'),UpdatedBy=100 WHERE AD_Field_ID=1132456
;

-- 5 de jul de 2026 00:15:00 BRT
-- Translations (pt_BR)

INSERT INTO AD_Element_Trl (AD_Language,AD_Element_ID, Description,Help,Name,PO_Description,PO_Help,PO_Name,PO_PrintName,PrintName, IsTranslated,AD_Client_ID,AD_Org_ID,Created,Createdby,Updated,UpdatedBy) SELECT l.AD_Language,t.AD_Element_ID, t.Description,t.Help,t.Name,t.PO_Description,t.PO_Help,t.PO_Name,t.PO_PrintName,t.PrintName, 'N',t.AD_Client_ID,t.AD_Org_ID,t.Created,t.Createdby,t.Updated,t.UpdatedBy FROM AD_Language l, AD_Element t WHERE l.IsActive='Y' AND l.IsSystemLanguage='Y' AND l.IsBaseLanguage='N' AND t.AD_Element_ID=1123584 AND NOT EXISTS (SELECT * FROM AD_Element_Trl tt WHERE tt.AD_Language=l.AD_Language AND tt.AD_Element_ID=t.AD_Element_ID)
;

UPDATE AD_Element_Trl SET Name='Benefício Fiscal',PrintName='Benefício Fiscal',IsTranslated='Y',Updated=TO_TIMESTAMP('2026-07-05 00:15:00','YYYY-MM-DD HH24:MI:SS'),UpdatedBy=100 WHERE AD_Element_ID=1123584 AND AD_Language='pt_BR'
;

INSERT INTO AD_Element_Trl (AD_Language,AD_Element_ID, Description,Help,Name,PO_Description,PO_Help,PO_Name,PO_PrintName,PrintName, IsTranslated,AD_Client_ID,AD_Org_ID,Created,Createdby,Updated,UpdatedBy) SELECT l.AD_Language,t.AD_Element_ID, t.Description,t.Help,t.Name,t.PO_Description,t.PO_Help,t.PO_Name,t.PO_PrintName,t.PrintName, 'N',t.AD_Client_ID,t.AD_Org_ID,t.Created,t.Createdby,t.Updated,t.UpdatedBy FROM AD_Language l, AD_Element t WHERE l.IsActive='Y' AND l.IsSystemLanguage='Y' AND l.IsBaseLanguage='N' AND t.AD_Element_ID=1123585 AND NOT EXISTS (SELECT * FROM AD_Element_Trl tt WHERE tt.AD_Language=l.AD_Language AND tt.AD_Element_ID=t.AD_Element_ID)
;

INSERT INTO AD_Element_Trl (AD_Language,AD_Element_ID, Description,Help,Name,PO_Description,PO_Help,PO_Name,PO_PrintName,PrintName, IsTranslated,AD_Client_ID,AD_Org_ID,Created,Createdby,Updated,UpdatedBy) SELECT l.AD_Language,t.AD_Element_ID, t.Description,t.Help,t.Name,t.PO_Description,t.PO_Help,t.PO_Name,t.PO_PrintName,t.PrintName, 'N',t.AD_Client_ID,t.AD_Org_ID,t.Created,t.Createdby,t.Updated,t.UpdatedBy FROM AD_Language l, AD_Element t WHERE l.IsActive='Y' AND l.IsSystemLanguage='Y' AND l.IsBaseLanguage='N' AND t.AD_Element_ID=1123586 AND NOT EXISTS (SELECT * FROM AD_Element_Trl tt WHERE tt.AD_Language=l.AD_Language AND tt.AD_Element_ID=t.AD_Element_ID)
;

UPDATE AD_Element_Trl SET Name='CSTs do ICMS',PrintName='CSTs do ICMS',IsTranslated='Y',Updated=TO_TIMESTAMP('2026-07-05 00:15:00','YYYY-MM-DD HH24:MI:SS'),UpdatedBy=100 WHERE AD_Element_ID=1123586 AND AD_Language='pt_BR'
;

INSERT INTO AD_Element_Trl (AD_Language,AD_Element_ID, Description,Help,Name,PO_Description,PO_Help,PO_Name,PO_PrintName,PrintName, IsTranslated,AD_Client_ID,AD_Org_ID,Created,Createdby,Updated,UpdatedBy) SELECT l.AD_Language,t.AD_Element_ID, t.Description,t.Help,t.Name,t.PO_Description,t.PO_Help,t.PO_Name,t.PO_PrintName,t.PrintName, 'N',t.AD_Client_ID,t.AD_Org_ID,t.Created,t.Createdby,t.Updated,t.UpdatedBy FROM AD_Language l, AD_Element t WHERE l.IsActive='Y' AND l.IsSystemLanguage='Y' AND l.IsBaseLanguage='N' AND t.AD_Element_ID=1123587 AND NOT EXISTS (SELECT * FROM AD_Element_Trl tt WHERE tt.AD_Language=l.AD_Language AND tt.AD_Element_ID=t.AD_Element_ID)
;

UPDATE AD_Element_Trl SET Name='CFOPs',PrintName='CFOPs',IsTranslated='Y',Updated=TO_TIMESTAMP('2026-07-05 00:15:00','YYYY-MM-DD HH24:MI:SS'),UpdatedBy=100 WHERE AD_Element_ID=1123587 AND AD_Language='pt_BR'
;

INSERT INTO AD_Element_Trl (AD_Language,AD_Element_ID, Description,Help,Name,PO_Description,PO_Help,PO_Name,PO_PrintName,PrintName, IsTranslated,AD_Client_ID,AD_Org_ID,Created,Createdby,Updated,UpdatedBy) SELECT l.AD_Language,t.AD_Element_ID, t.Description,t.Help,t.Name,t.PO_Description,t.PO_Help,t.PO_Name,t.PO_PrintName,t.PrintName, 'N',t.AD_Client_ID,t.AD_Org_ID,t.Created,t.Createdby,t.Updated,t.UpdatedBy FROM AD_Language l, AD_Element t WHERE l.IsActive='Y' AND l.IsSystemLanguage='Y' AND l.IsBaseLanguage='N' AND t.AD_Element_ID=1123588 AND NOT EXISTS (SELECT * FROM AD_Element_Trl tt WHERE tt.AD_Language=l.AD_Language AND tt.AD_Element_ID=t.AD_Element_ID)
;

UPDATE AD_Element_Trl SET Name='Simples Nacional',PrintName='Simples Nacional',IsTranslated='Y',Updated=TO_TIMESTAMP('2026-07-05 00:15:00','YYYY-MM-DD HH24:MI:SS'),UpdatedBy=100 WHERE AD_Element_ID=1123588 AND AD_Language='pt_BR'
;

INSERT INTO AD_Window_Trl (AD_Language,AD_Window_ID, Description,Help,Name, IsTranslated,AD_Client_ID,AD_Org_ID,Created,Createdby,Updated,UpdatedBy) SELECT l.AD_Language,t.AD_Window_ID, t.Description,t.Help,t.Name, 'N',t.AD_Client_ID,t.AD_Org_ID,t.Created,t.Createdby,t.Updated,t.UpdatedBy FROM AD_Language l, AD_Window t WHERE l.IsActive='Y' AND l.IsSystemLanguage='Y' AND l.IsBaseLanguage='N' AND t.AD_Window_ID=1120197 AND NOT EXISTS (SELECT * FROM AD_Window_Trl tt WHERE tt.AD_Language=l.AD_Language AND tt.AD_Window_ID=t.AD_Window_ID)
;

UPDATE AD_Window_Trl SET Name='Benefício Fiscal',IsTranslated='Y',Updated=TO_TIMESTAMP('2026-07-05 00:15:00','YYYY-MM-DD HH24:MI:SS'),UpdatedBy=100 WHERE AD_Window_ID=1120197 AND AD_Language='pt_BR'
;

INSERT INTO AD_Tab_Trl (AD_Language,AD_Tab_ID, CommitWarning,Description,Help,Name, IsTranslated,AD_Client_ID,AD_Org_ID,Created,Createdby,Updated,UpdatedBy) SELECT l.AD_Language,t.AD_Tab_ID, t.CommitWarning,t.Description,t.Help,t.Name, 'N',t.AD_Client_ID,t.AD_Org_ID,t.Created,t.Createdby,t.Updated,t.UpdatedBy FROM AD_Language l, AD_Tab t WHERE l.IsActive='Y' AND l.IsSystemLanguage='Y' AND l.IsBaseLanguage='N' AND t.AD_Tab_ID=1120555 AND NOT EXISTS (SELECT * FROM AD_Tab_Trl tt WHERE tt.AD_Language=l.AD_Language AND tt.AD_Tab_ID=t.AD_Tab_ID)
;

UPDATE AD_Tab_Trl SET Name='Benefício Fiscal',IsTranslated='Y',Updated=TO_TIMESTAMP('2026-07-05 00:15:00','YYYY-MM-DD HH24:MI:SS'),UpdatedBy=100 WHERE AD_Tab_ID=1120555 AND AD_Language='pt_BR'
;

INSERT INTO AD_Menu_Trl (AD_Language,AD_Menu_ID, Description,Name, IsTranslated,AD_Client_ID,AD_Org_ID,Created,Createdby,Updated,UpdatedBy) SELECT l.AD_Language,t.AD_Menu_ID, t.Description,t.Name, 'N',t.AD_Client_ID,t.AD_Org_ID,t.Created,t.Createdby,t.Updated,t.UpdatedBy FROM AD_Language l, AD_Menu t WHERE l.IsActive='Y' AND l.IsSystemLanguage='Y' AND l.IsBaseLanguage='N' AND t.AD_Menu_ID=1120467 AND NOT EXISTS (SELECT * FROM AD_Menu_Trl tt WHERE tt.AD_Language=l.AD_Language AND tt.AD_Menu_ID=t.AD_Menu_ID)
;

UPDATE AD_Menu_Trl SET Name='Benefício Fiscal',IsTranslated='Y',Updated=TO_TIMESTAMP('2026-07-05 00:15:00','YYYY-MM-DD HH24:MI:SS'),UpdatedBy=100 WHERE AD_Menu_ID=1120467 AND AD_Language='pt_BR'
;

SELECT Register_Migration_Script ('202607042352_TaxBenefit.sql') FROM DUAL
;
