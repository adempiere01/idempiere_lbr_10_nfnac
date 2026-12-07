-- NFSe DFe Retrieval - Table for storing distributed NFSe documents
-- @author Ricardo Santana (Kenos, www.kenos.com.br)

CREATE TABLE LBR_NFSeDFeType (
    LBR_NFSeDFeType_ID         NUMERIC(10,0) NOT NULL,
    LBR_NFSeDFeType_UU         VARCHAR(36) DEFAULT NULL,
    AD_Client_ID           NUMERIC(10,0) NOT NULL,
    AD_Org_ID              NUMERIC(10,0) NOT NULL,
    IsActive               CHAR(1) NOT NULL DEFAULT 'Y',
    Created                TIMESTAMP NOT NULL DEFAULT statement_timestamp(),
    CreatedBy              NUMERIC(10,0) NOT NULL,
    Updated                TIMESTAMP NOT NULL DEFAULT statement_timestamp(),
    UpdatedBy              NUMERIC(10,0) NOT NULL,
    Name                   VARCHAR(120) DEFAULT NULL,
    CONSTRAINT LBR_NFSeDFeType_Key PRIMARY KEY (LBR_NFSeDFeType_ID)
);

CREATE TABLE LBR_NFSeDFeEvtType (
    LBR_NFSeDFeEvtType_ID         NUMERIC(10,0) NOT NULL,
    LBR_NFSeDFeEvtType_UU         VARCHAR(36) DEFAULT NULL,
    AD_Client_ID           NUMERIC(10,0) NOT NULL,
    AD_Org_ID              NUMERIC(10,0) NOT NULL,
    IsActive               CHAR(1) NOT NULL DEFAULT 'Y',
    Created                TIMESTAMP NOT NULL DEFAULT statement_timestamp(),
    CreatedBy              NUMERIC(10,0) NOT NULL,
    Updated                TIMESTAMP NOT NULL DEFAULT statement_timestamp(),
    UpdatedBy              NUMERIC(10,0) NOT NULL,
    Name                   VARCHAR(120) DEFAULT NULL,
    CONSTRAINT LBR_NFSeDFeEvtType_Key PRIMARY KEY (LBR_NFSeDFeEvtType_ID)
);

CREATE TABLE LBR_NFSeDFe (
    LBR_NFSeDFe_ID         NUMERIC(10,0) NOT NULL,
    LBR_NFSeDFe_UU         VARCHAR(36) DEFAULT NULL,
    AD_Client_ID           NUMERIC(10,0) NOT NULL,
    AD_Org_ID              NUMERIC(10,0) NOT NULL,
    IsActive               CHAR(1) NOT NULL DEFAULT 'Y',
    Created                TIMESTAMP NOT NULL DEFAULT statement_timestamp(),
    CreatedBy              NUMERIC(10,0) NOT NULL,
    Updated                TIMESTAMP NOT NULL DEFAULT statement_timestamp(),
    UpdatedBy              NUMERIC(10,0) NOT NULL,

    -- NSU & Identification
    LBR_NSU                INTEGER NOT NULL,
    LBR_NFSeKey            VARCHAR(50),          -- chaveAcesso (50-char NFSe access key)
    LBR_DPSKey             VARCHAR(42),          -- chaveAcessoDPS (42-char NFSe access key)
    DocumentNo             VARCHAR(30),          -- nNFSe (NFSe number)
    LBR_nDFSe              VARCHAR(30),          -- nDFSe (DFSe sequential number)

    -- Document Type (from DistribuicaoNSU.TipoDocumento)
    LBR_NFSeDFeType_ID     NUMERIC(10,0),          -- NFSE, EVENTO, DPS, PEDIDO_REGISTRO_EVENTO
    LBR_NFSeDFeEvtType_ID  NUMERIC(10,0),          -- TipoEvento from JSON (CANCELAMENTO, etc.)

    -- Provider (Emitente/Prestador)
    lbr_CNPJ               VARCHAR(18),
    lbr_CPF                VARCHAR(14),
    BPName                 VARCHAR(255),         -- xNome from emit
    lbr_CCM                VARCHAR(30),          -- Inscricao Municipal

    -- Dates
    DateDoc                TIMESTAMP,            -- dhEmi (emission date)
    DateTrx                TIMESTAMP,            -- dhProc (processing date)

    -- Values
    GrandTotal             NUMERIC DEFAULT 0,    -- vServPrest.vServ (total service value)

    -- Service Info
    LBR_ServiceCode        VARCHAR(20),          -- cTribNac (national service code)
    LBR_CityServiceCode    VARCHAR(20),          -- cTribMun (municipal service code)
    LBR_CityCodeExecuted   VARCHAR(10),          -- cLocPrestacao (service location)
    LBR_CityCodeTaxDue     VARCHAR(10),          -- cLocIncid (service location)

    -- Status & Processing
    lbr_NFeEnv             CHAR(1) DEFAULT '1',  -- 1=Production, 2=Homologation
    Processed              CHAR(1) NOT NULL DEFAULT 'N',
    LBR_IsXMLValid         CHAR(1) DEFAULT 'N',  -- Y = full XML attached

    -- Event-specific fields
    SeqNo                  NUMERIC(10,0),        -- nSeqEvento
    DocumentNote           VARCHAR(2000),        -- xDesc (event description)

    -- SOTrx flag (Y=we are the provider, N=we are the taker)
    IsSOTrx                CHAR(1) DEFAULT 'N',

    -- Description (service description)
    Description            VARCHAR(2000),        -- xDescServ

    CONSTRAINT LBR_NFSeDFe_Key PRIMARY KEY (LBR_NFSeDFe_ID)
);

-- 18 de fev de 2026 14:30:06 BRT
INSERT INTO AD_Table (AD_Table_ID,Name,TableName,LoadSeq,AccessLevel,AD_Client_ID,AD_Org_ID,IsActive,Created,CreatedBy,Updated,UpdatedBy,IsSecurityEnabled,IsDeleteable,IsHighVolume,IsView,EntityType,ImportTable,IsChangeLog,ReplicationType,CopyColumnsFromTable,IsCentrallyMaintained,AD_Table_UU,Processing,DatabaseViewDrop,CopyComponentsFromView,IsSystemLanguage) VALUES (1120797,'NFS-e DF-e Type','LBR_NFSeDFeType',0,'3',0,0,'Y',TO_TIMESTAMP('2026-02-18 14:30:05','YYYY-MM-DD HH24:MI:SS'),100,TO_TIMESTAMP('2026-02-18 14:30:05','YYYY-MM-DD HH24:MI:SS'),100,'N','Y','N','N','LBRA','N','Y','L','N','Y','414cf074-a3fa-449a-99da-5d1ec0e5e344','N','N','N','N')
;

-- 18 de fev de 2026 14:30:06 BRT
INSERT INTO AD_Sequence (Name,CurrentNext,IsAudited,StartNewYear,Description,IsActive,IsTableID,AD_Client_ID,AD_Org_ID,Created,CreatedBy,Updated,UpdatedBy,AD_Sequence_ID,IsAutoSequence,StartNo,IncrementNo,CurrentNextSys,AD_Sequence_UU) VALUES ('LBR_NFSeDFeType',1000000,'N','N','Table LBR_NFSeDFeType','Y','Y',0,0,TO_TIMESTAMP('2026-02-18 14:30:06','YYYY-MM-DD HH24:MI:SS'),100,TO_TIMESTAMP('2026-02-18 14:30:06','YYYY-MM-DD HH24:MI:SS'),100,1154107,'Y',1000000,1,200000,'e271480b-24f0-445d-ad22-2d1eba0af7a6')
;

-- 18 de fev de 2026 14:30:13 BRT
INSERT INTO AD_Element (AD_Element_ID,AD_Client_ID,AD_Org_ID,IsActive,Created,CreatedBy,Updated,UpdatedBy,ColumnName,Name,PrintName,EntityType,AD_Element_UU) VALUES (1123542,0,0,'Y',TO_TIMESTAMP('2026-02-18 14:30:13','YYYY-MM-DD HH24:MI:SS'),100,TO_TIMESTAMP('2026-02-18 14:30:13','YYYY-MM-DD HH24:MI:SS'),100,'LBR_NFSeDFeType_ID','NFS-e DF-e Type','NFS-e DF-e Type','LBRA','6fa105e9-5d0b-44fc-a35b-f4d58a4c6f92')
;

-- 18 de fev de 2026 14:30:14 BRT
INSERT INTO AD_Column (AD_Column_ID,Version,Name,AD_Table_ID,ColumnName,FieldLength,IsKey,IsParent,IsMandatory,IsTranslated,IsIdentifier,IsEncrypted,AD_Reference_ID,AD_Client_ID,AD_Org_ID,IsActive,Created,CreatedBy,Updated,UpdatedBy,AD_Element_ID,IsUpdateable,IsSelectionColumn,EntityType,IsAlwaysUpdateable,AD_Column_UU,IsToolbarButton) VALUES (1134507,0.0,'NFS-e DF-e Type',1120797,'LBR_NFSeDFeType_ID',10,'Y','N','Y','N','N','N',13,0,0,'Y',TO_TIMESTAMP('2026-02-18 14:30:13','YYYY-MM-DD HH24:MI:SS'),100,TO_TIMESTAMP('2026-02-18 14:30:13','YYYY-MM-DD HH24:MI:SS'),100,1123542,'N','N','LBRA','N','e655e64c-799a-4c39-ad67-3de893104a99','N')
;

-- 18 de fev de 2026 14:30:14 BRT
INSERT INTO AD_Element (AD_Element_ID,AD_Client_ID,AD_Org_ID,IsActive,Created,CreatedBy,Updated,UpdatedBy,ColumnName,Name,PrintName,EntityType,AD_Element_UU) VALUES (1123543,0,0,'Y',TO_TIMESTAMP('2026-02-18 14:30:14','YYYY-MM-DD HH24:MI:SS'),100,TO_TIMESTAMP('2026-02-18 14:30:14','YYYY-MM-DD HH24:MI:SS'),100,'LBR_NFSeDFeType_UU','LBR_NFSeDFeType_UU','LBR_NFSeDFeType_UU','LBRA','028a8b7c-5c2a-45a1-89d1-b5660caf1721')
;

-- 18 de fev de 2026 14:30:14 BRT
INSERT INTO AD_Column (AD_Column_ID,Version,Name,AD_Table_ID,ColumnName,FieldLength,IsKey,IsParent,IsMandatory,IsTranslated,IsIdentifier,IsEncrypted,AD_Reference_ID,AD_Client_ID,AD_Org_ID,IsActive,Created,CreatedBy,Updated,UpdatedBy,AD_Element_ID,IsUpdateable,IsSelectionColumn,EntityType,IsAlwaysUpdateable,AD_Column_UU,IsToolbarButton) VALUES (1134508,0.0,'LBR_NFSeDFeType_UU',1120797,'LBR_NFSeDFeType_UU',36,'N','N','N','N','N','N',10,0,0,'Y',TO_TIMESTAMP('2026-02-18 14:30:14','YYYY-MM-DD HH24:MI:SS'),100,TO_TIMESTAMP('2026-02-18 14:30:14','YYYY-MM-DD HH24:MI:SS'),100,1123543,'N','N','LBRA','N','162b6f53-5aa6-456d-9d58-3d8cd473c7d6','N')
;

-- 18 de fev de 2026 14:30:15 BRT
INSERT INTO AD_Column (AD_Column_ID,Version,Name,Description,Help,AD_Table_ID,AD_Val_Rule_ID,ColumnName,DefaultValue,FieldLength,IsKey,IsParent,IsMandatory,IsTranslated,IsIdentifier,IsEncrypted,AD_Reference_ID,AD_Client_ID,AD_Org_ID,IsActive,Created,CreatedBy,Updated,UpdatedBy,AD_Element_ID,IsUpdateable,IsSelectionColumn,EntityType,IsAlwaysUpdateable,AD_Column_UU,IsToolbarButton,FKConstraintType) VALUES (1134509,0.0,'Client','Client/Tenant for this installation.','A Client is a company or a legal entity. You cannot share data between Clients. Tenant is a synonym for Client.',1120797,129,'AD_Client_ID','@#AD_Client_ID@',10,'N','N','Y','N','N','N',19,0,0,'Y',TO_TIMESTAMP('2026-02-18 14:30:14','YYYY-MM-DD HH24:MI:SS'),100,TO_TIMESTAMP('2026-02-18 14:30:14','YYYY-MM-DD HH24:MI:SS'),100,102,'N','N','LBRA','N','81049748-f95d-4b7a-a576-09838b97e3a3','N','D')
;

-- 18 de fev de 2026 14:30:15 BRT
INSERT INTO AD_Column (AD_Column_ID,Version,Name,Description,Help,AD_Table_ID,AD_Val_Rule_ID,ColumnName,DefaultValue,FieldLength,IsKey,IsParent,IsMandatory,IsTranslated,IsIdentifier,IsEncrypted,AD_Reference_ID,AD_Client_ID,AD_Org_ID,IsActive,Created,CreatedBy,Updated,UpdatedBy,AD_Element_ID,IsUpdateable,IsSelectionColumn,EntityType,IsAlwaysUpdateable,AD_Column_UU,IsToolbarButton,FKConstraintType) VALUES (1134510,0.0,'Organization','Organizational entity within client','An organization is a unit of your client or legal entity - examples are store, department. You can share data between organizations.',1120797,104,'AD_Org_ID','@#AD_Org_ID@',10,'N','N','Y','N','N','N',19,0,0,'Y',TO_TIMESTAMP('2026-02-18 14:30:15','YYYY-MM-DD HH24:MI:SS'),100,TO_TIMESTAMP('2026-02-18 14:30:15','YYYY-MM-DD HH24:MI:SS'),100,113,'N','N','LBRA','N','eddb6e9a-61c0-4491-9973-ce9b37893a6a','N','D')
;

-- 18 de fev de 2026 14:30:15 BRT
INSERT INTO AD_Column (AD_Column_ID,Version,Name,Description,Help,AD_Table_ID,ColumnName,DefaultValue,FieldLength,IsKey,IsParent,IsMandatory,IsTranslated,IsIdentifier,IsEncrypted,AD_Reference_ID,AD_Client_ID,AD_Org_ID,IsActive,Created,CreatedBy,Updated,UpdatedBy,AD_Element_ID,IsUpdateable,IsSelectionColumn,EntityType,IsAlwaysUpdateable,AD_Column_UU,IsToolbarButton) VALUES (1134511,0.0,'Active','The record is active in the system','There are two methods of making records unavailable in the system: One is to delete the record, the other is to de-activate the record. A de-activated record is not available for selection, but available for reports.
There are two reasons for de-activating and not deleting records:
(1) The system requires the record for audit purposes.
(2) The record is referenced by other records. E.g., you cannot delete a Business Partner, if there are invoices for this partner record existing. You de-activate the Business Partner and prevent that this record is used for future entries.',1120797,'IsActive','Y',1,'N','N','Y','N','N','N',20,0,0,'Y',TO_TIMESTAMP('2026-02-18 14:30:15','YYYY-MM-DD HH24:MI:SS'),100,TO_TIMESTAMP('2026-02-18 14:30:15','YYYY-MM-DD HH24:MI:SS'),100,348,'Y','N','LBRA','N','79bf55b0-049c-4b28-85c8-0f7638dc1685','N')
;

-- 18 de fev de 2026 14:30:16 BRT
INSERT INTO AD_Column (AD_Column_ID,Version,Name,Description,Help,AD_Table_ID,ColumnName,DefaultValue,FieldLength,IsKey,IsParent,IsMandatory,IsTranslated,IsIdentifier,IsEncrypted,AD_Reference_ID,AD_Client_ID,AD_Org_ID,IsActive,Created,CreatedBy,Updated,UpdatedBy,AD_Element_ID,IsUpdateable,IsSelectionColumn,EntityType,IsAlwaysUpdateable,AD_Column_UU,IsToolbarButton) VALUES (1134512,0.0,'Created','Date this record was created','The Created field indicates the date that this record was created.',1120797,'Created','SYSDATE',29,'N','N','Y','N','N','N',16,0,0,'Y',TO_TIMESTAMP('2026-02-18 14:30:15','YYYY-MM-DD HH24:MI:SS'),100,TO_TIMESTAMP('2026-02-18 14:30:15','YYYY-MM-DD HH24:MI:SS'),100,245,'N','N','LBRA','N','a985bea9-c41f-44b4-bfd9-a43dddac2f84','N')
;

-- 18 de fev de 2026 14:30:16 BRT
INSERT INTO AD_Column (AD_Column_ID,Version,Name,Description,Help,AD_Table_ID,ColumnName,FieldLength,IsKey,IsParent,IsMandatory,IsTranslated,IsIdentifier,IsEncrypted,AD_Reference_ID,AD_Reference_Value_ID,AD_Client_ID,AD_Org_ID,IsActive,Created,CreatedBy,Updated,UpdatedBy,AD_Element_ID,IsUpdateable,IsSelectionColumn,EntityType,IsAlwaysUpdateable,AD_Column_UU,IsToolbarButton,FKConstraintType) VALUES (1134513,0.0,'Created By','User who created this records','The Created By field indicates the user who created this record.',1120797,'CreatedBy',10,'N','N','Y','N','N','N',18,110,0,0,'Y',TO_TIMESTAMP('2026-02-18 14:30:16','YYYY-MM-DD HH24:MI:SS'),100,TO_TIMESTAMP('2026-02-18 14:30:16','YYYY-MM-DD HH24:MI:SS'),100,246,'N','N','LBRA','N','18bb1694-9fc6-4cb1-a0f6-8b96400aa349','N','D')
;

-- 18 de fev de 2026 14:30:16 BRT
INSERT INTO AD_Column (AD_Column_ID,Version,Name,Description,Help,AD_Table_ID,ColumnName,DefaultValue,FieldLength,IsKey,IsParent,IsMandatory,IsTranslated,IsIdentifier,IsEncrypted,AD_Reference_ID,AD_Client_ID,AD_Org_ID,IsActive,Created,CreatedBy,Updated,UpdatedBy,AD_Element_ID,IsUpdateable,IsSelectionColumn,EntityType,IsAlwaysUpdateable,AD_Column_UU,IsToolbarButton) VALUES (1134514,0.0,'Updated','Date this record was updated','The Updated field indicates the date that this record was updated.',1120797,'Updated','SYSDATE',29,'N','N','Y','N','N','N',16,0,0,'Y',TO_TIMESTAMP('2026-02-18 14:30:16','YYYY-MM-DD HH24:MI:SS'),100,TO_TIMESTAMP('2026-02-18 14:30:16','YYYY-MM-DD HH24:MI:SS'),100,607,'N','N','LBRA','N','4ec4af5e-070b-45c1-bd4b-b9807b15c781','N')
;

-- 18 de fev de 2026 14:30:17 BRT
INSERT INTO AD_Column (AD_Column_ID,Version,Name,Description,Help,AD_Table_ID,ColumnName,FieldLength,IsKey,IsParent,IsMandatory,IsTranslated,IsIdentifier,IsEncrypted,AD_Reference_ID,AD_Reference_Value_ID,AD_Client_ID,AD_Org_ID,IsActive,Created,CreatedBy,Updated,UpdatedBy,AD_Element_ID,IsUpdateable,IsSelectionColumn,EntityType,IsAlwaysUpdateable,AD_Column_UU,IsToolbarButton,FKConstraintType) VALUES (1134515,0.0,'Updated By','User who updated this records','The Updated By field indicates the user who updated this record.',1120797,'UpdatedBy',10,'N','N','Y','N','N','N',18,110,0,0,'Y',TO_TIMESTAMP('2026-02-18 14:30:16','YYYY-MM-DD HH24:MI:SS'),100,TO_TIMESTAMP('2026-02-18 14:30:16','YYYY-MM-DD HH24:MI:SS'),100,608,'N','N','LBRA','N','9019d202-3fa9-4e0b-9dab-646a88da54a4','N','D')
;

-- 18 de fev de 2026 14:30:17 BRT
INSERT INTO AD_Column (AD_Column_ID,Version,Name,Description,Help,AD_Table_ID,ColumnName,FieldLength,IsKey,IsParent,IsMandatory,IsTranslated,IsIdentifier,IsEncrypted,AD_Reference_ID,AD_Client_ID,AD_Org_ID,IsActive,Created,CreatedBy,Updated,UpdatedBy,AD_Element_ID,IsUpdateable,IsSelectionColumn,EntityType,IsAlwaysUpdateable,AD_Column_UU,SeqNoSelection,IsToolbarButton) VALUES (1134516,0.0,'Name','Alphanumeric identifier of the entity','The name of an entity (record) is used as an default search option in addition to the search key. The name is up to 60 characters in length.',1120797,'Name',120,'N','N','N','N','Y','N',10,0,0,'Y',TO_TIMESTAMP('2026-02-18 14:30:17','YYYY-MM-DD HH24:MI:SS'),100,TO_TIMESTAMP('2026-02-18 14:30:17','YYYY-MM-DD HH24:MI:SS'),100,469,'Y','Y','LBRA','N','20edc037-9367-4598-894c-082764713a49',10,'N')
;

-- 18 de fev de 2026 14:30:30 BRT
INSERT INTO AD_Table (AD_Table_ID,Name,TableName,LoadSeq,AccessLevel,AD_Client_ID,AD_Org_ID,IsActive,Created,CreatedBy,Updated,UpdatedBy,IsSecurityEnabled,IsDeleteable,IsHighVolume,IsView,EntityType,ImportTable,IsChangeLog,ReplicationType,CopyColumnsFromTable,IsCentrallyMaintained,AD_Table_UU,Processing,DatabaseViewDrop,CopyComponentsFromView,IsSystemLanguage) VALUES (1120798,'NFS-e DF-e Event Type','LBR_NFSeDFeEvtType',0,'3',0,0,'Y',TO_TIMESTAMP('2026-02-18 14:30:29','YYYY-MM-DD HH24:MI:SS'),100,TO_TIMESTAMP('2026-02-18 14:30:29','YYYY-MM-DD HH24:MI:SS'),100,'N','Y','N','N','U','N','Y','L','N','Y','cd4fd0a6-ef25-46af-b977-f9b102de3c60','N','N','N','N')
;

-- 18 de fev de 2026 14:30:30 BRT
INSERT INTO AD_Sequence (Name,CurrentNext,IsAudited,StartNewYear,Description,IsActive,IsTableID,AD_Client_ID,AD_Org_ID,Created,CreatedBy,Updated,UpdatedBy,AD_Sequence_ID,IsAutoSequence,StartNo,IncrementNo,CurrentNextSys,AD_Sequence_UU) VALUES ('LBR_NFSeDFeEvtType',1000000,'N','N','Table LBR_NFSeDFeEvtType','Y','Y',0,0,TO_TIMESTAMP('2026-02-18 14:30:30','YYYY-MM-DD HH24:MI:SS'),100,TO_TIMESTAMP('2026-02-18 14:30:30','YYYY-MM-DD HH24:MI:SS'),100,1154108,'Y',1000000,1,200000,'1f27f948-c093-449f-b1d5-328fcad16057')
;

-- 18 de fev de 2026 14:30:36 BRT
INSERT INTO AD_Element (AD_Element_ID,AD_Client_ID,AD_Org_ID,IsActive,Created,CreatedBy,Updated,UpdatedBy,ColumnName,Name,PrintName,EntityType,AD_Element_UU) VALUES (1123544,0,0,'Y',TO_TIMESTAMP('2026-02-18 14:30:36','YYYY-MM-DD HH24:MI:SS'),100,TO_TIMESTAMP('2026-02-18 14:30:36','YYYY-MM-DD HH24:MI:SS'),100,'LBR_NFSeDFeEvtType_ID','NFS-e DF-e Event Type','NFS-e DF-e Event Type','LBRA','0fc19abf-caaa-4b7d-bc47-88f306929537')
;

-- 18 de fev de 2026 14:30:36 BRT
INSERT INTO AD_Column (AD_Column_ID,Version,Name,AD_Table_ID,ColumnName,FieldLength,IsKey,IsParent,IsMandatory,IsTranslated,IsIdentifier,IsEncrypted,AD_Reference_ID,AD_Client_ID,AD_Org_ID,IsActive,Created,CreatedBy,Updated,UpdatedBy,AD_Element_ID,IsUpdateable,IsSelectionColumn,EntityType,IsAlwaysUpdateable,AD_Column_UU,IsToolbarButton) VALUES (1134517,0.0,'NFS-e DF-e Event Type',1120798,'LBR_NFSeDFeEvtType_ID',10,'Y','N','Y','N','N','N',13,0,0,'Y',TO_TIMESTAMP('2026-02-18 14:30:36','YYYY-MM-DD HH24:MI:SS'),100,TO_TIMESTAMP('2026-02-18 14:30:36','YYYY-MM-DD HH24:MI:SS'),100,1123544,'N','N','LBRA','N','d7ba7811-ec2d-49f2-b132-2f7aa4fa3a5f','N')
;

-- 18 de fev de 2026 14:30:37 BRT
INSERT INTO AD_Element (AD_Element_ID,AD_Client_ID,AD_Org_ID,IsActive,Created,CreatedBy,Updated,UpdatedBy,ColumnName,Name,PrintName,EntityType,AD_Element_UU) VALUES (1123545,0,0,'Y',TO_TIMESTAMP('2026-02-18 14:30:36','YYYY-MM-DD HH24:MI:SS'),100,TO_TIMESTAMP('2026-02-18 14:30:36','YYYY-MM-DD HH24:MI:SS'),100,'LBR_NFSeDFeEvtType_UU','LBR_NFSeDFeEvtType_UU','LBR_NFSeDFeEvtType_UU','LBRA','30a0df2a-2601-4d37-9bb0-42c5ee4a9b62')
;

-- 18 de fev de 2026 14:30:37 BRT
INSERT INTO AD_Column (AD_Column_ID,Version,Name,AD_Table_ID,ColumnName,FieldLength,IsKey,IsParent,IsMandatory,IsTranslated,IsIdentifier,IsEncrypted,AD_Reference_ID,AD_Client_ID,AD_Org_ID,IsActive,Created,CreatedBy,Updated,UpdatedBy,AD_Element_ID,IsUpdateable,IsSelectionColumn,EntityType,IsAlwaysUpdateable,AD_Column_UU,IsToolbarButton) VALUES (1134518,0.0,'LBR_NFSeDFeEvtType_UU',1120798,'LBR_NFSeDFeEvtType_UU',36,'N','N','N','N','N','N',10,0,0,'Y',TO_TIMESTAMP('2026-02-18 14:30:36','YYYY-MM-DD HH24:MI:SS'),100,TO_TIMESTAMP('2026-02-18 14:30:36','YYYY-MM-DD HH24:MI:SS'),100,1123545,'N','N','LBRA','N','e1455592-ac5c-436d-ad50-0bb2eaf4398e','N')
;

-- 18 de fev de 2026 14:30:37 BRT
INSERT INTO AD_Column (AD_Column_ID,Version,Name,Description,Help,AD_Table_ID,AD_Val_Rule_ID,ColumnName,DefaultValue,FieldLength,IsKey,IsParent,IsMandatory,IsTranslated,IsIdentifier,IsEncrypted,AD_Reference_ID,AD_Client_ID,AD_Org_ID,IsActive,Created,CreatedBy,Updated,UpdatedBy,AD_Element_ID,IsUpdateable,IsSelectionColumn,EntityType,IsAlwaysUpdateable,AD_Column_UU,IsToolbarButton,FKConstraintType) VALUES (1134519,0.0,'Client','Client/Tenant for this installation.','A Client is a company or a legal entity. You cannot share data between Clients. Tenant is a synonym for Client.',1120798,129,'AD_Client_ID','@#AD_Client_ID@',10,'N','N','Y','N','N','N',19,0,0,'Y',TO_TIMESTAMP('2026-02-18 14:30:37','YYYY-MM-DD HH24:MI:SS'),100,TO_TIMESTAMP('2026-02-18 14:30:37','YYYY-MM-DD HH24:MI:SS'),100,102,'N','N','LBRA','N','bea6fe63-3b17-48e6-9176-30080fac3399','N','D')
;

-- 18 de fev de 2026 14:30:38 BRT
INSERT INTO AD_Column (AD_Column_ID,Version,Name,Description,Help,AD_Table_ID,AD_Val_Rule_ID,ColumnName,DefaultValue,FieldLength,IsKey,IsParent,IsMandatory,IsTranslated,IsIdentifier,IsEncrypted,AD_Reference_ID,AD_Client_ID,AD_Org_ID,IsActive,Created,CreatedBy,Updated,UpdatedBy,AD_Element_ID,IsUpdateable,IsSelectionColumn,EntityType,IsAlwaysUpdateable,AD_Column_UU,IsToolbarButton,FKConstraintType) VALUES (1134520,0.0,'Organization','Organizational entity within client','An organization is a unit of your client or legal entity - examples are store, department. You can share data between organizations.',1120798,104,'AD_Org_ID','@#AD_Org_ID@',10,'N','N','Y','N','N','N',19,0,0,'Y',TO_TIMESTAMP('2026-02-18 14:30:37','YYYY-MM-DD HH24:MI:SS'),100,TO_TIMESTAMP('2026-02-18 14:30:37','YYYY-MM-DD HH24:MI:SS'),100,113,'N','N','LBRA','N','f6c8258c-202f-4ceb-bea1-88ff2d5126f4','N','D')
;

-- 18 de fev de 2026 14:30:38 BRT
INSERT INTO AD_Column (AD_Column_ID,Version,Name,Description,Help,AD_Table_ID,ColumnName,DefaultValue,FieldLength,IsKey,IsParent,IsMandatory,IsTranslated,IsIdentifier,IsEncrypted,AD_Reference_ID,AD_Client_ID,AD_Org_ID,IsActive,Created,CreatedBy,Updated,UpdatedBy,AD_Element_ID,IsUpdateable,IsSelectionColumn,EntityType,IsAlwaysUpdateable,AD_Column_UU,IsToolbarButton) VALUES (1134521,0.0,'Active','The record is active in the system','There are two methods of making records unavailable in the system: One is to delete the record, the other is to de-activate the record. A de-activated record is not available for selection, but available for reports.
There are two reasons for de-activating and not deleting records:
(1) The system requires the record for audit purposes.
(2) The record is referenced by other records. E.g., you cannot delete a Business Partner, if there are invoices for this partner record existing. You de-activate the Business Partner and prevent that this record is used for future entries.',1120798,'IsActive','Y',1,'N','N','Y','N','N','N',20,0,0,'Y',TO_TIMESTAMP('2026-02-18 14:30:38','YYYY-MM-DD HH24:MI:SS'),100,TO_TIMESTAMP('2026-02-18 14:30:38','YYYY-MM-DD HH24:MI:SS'),100,348,'Y','N','LBRA','N','220b04fc-ef02-4713-9987-3ab1c6510e08','N')
;

-- 18 de fev de 2026 14:30:38 BRT
INSERT INTO AD_Column (AD_Column_ID,Version,Name,Description,Help,AD_Table_ID,ColumnName,DefaultValue,FieldLength,IsKey,IsParent,IsMandatory,IsTranslated,IsIdentifier,IsEncrypted,AD_Reference_ID,AD_Client_ID,AD_Org_ID,IsActive,Created,CreatedBy,Updated,UpdatedBy,AD_Element_ID,IsUpdateable,IsSelectionColumn,EntityType,IsAlwaysUpdateable,AD_Column_UU,IsToolbarButton) VALUES (1134522,0.0,'Created','Date this record was created','The Created field indicates the date that this record was created.',1120798,'Created','SYSDATE',29,'N','N','Y','N','N','N',16,0,0,'Y',TO_TIMESTAMP('2026-02-18 14:30:38','YYYY-MM-DD HH24:MI:SS'),100,TO_TIMESTAMP('2026-02-18 14:30:38','YYYY-MM-DD HH24:MI:SS'),100,245,'N','N','LBRA','N','092951eb-8bf1-4de4-96ad-e9b947e87682','N')
;

-- 18 de fev de 2026 14:30:39 BRT
INSERT INTO AD_Column (AD_Column_ID,Version,Name,Description,Help,AD_Table_ID,ColumnName,FieldLength,IsKey,IsParent,IsMandatory,IsTranslated,IsIdentifier,IsEncrypted,AD_Reference_ID,AD_Reference_Value_ID,AD_Client_ID,AD_Org_ID,IsActive,Created,CreatedBy,Updated,UpdatedBy,AD_Element_ID,IsUpdateable,IsSelectionColumn,EntityType,IsAlwaysUpdateable,AD_Column_UU,IsToolbarButton,FKConstraintType) VALUES (1134523,0.0,'Created By','User who created this records','The Created By field indicates the user who created this record.',1120798,'CreatedBy',10,'N','N','Y','N','N','N',18,110,0,0,'Y',TO_TIMESTAMP('2026-02-18 14:30:38','YYYY-MM-DD HH24:MI:SS'),100,TO_TIMESTAMP('2026-02-18 14:30:38','YYYY-MM-DD HH24:MI:SS'),100,246,'N','N','LBRA','N','027bb722-bc23-4d13-ae10-adac68b0f659','N','D')
;

-- 18 de fev de 2026 14:30:39 BRT
INSERT INTO AD_Column (AD_Column_ID,Version,Name,Description,Help,AD_Table_ID,ColumnName,DefaultValue,FieldLength,IsKey,IsParent,IsMandatory,IsTranslated,IsIdentifier,IsEncrypted,AD_Reference_ID,AD_Client_ID,AD_Org_ID,IsActive,Created,CreatedBy,Updated,UpdatedBy,AD_Element_ID,IsUpdateable,IsSelectionColumn,EntityType,IsAlwaysUpdateable,AD_Column_UU,IsToolbarButton) VALUES (1134524,0.0,'Updated','Date this record was updated','The Updated field indicates the date that this record was updated.',1120798,'Updated','SYSDATE',29,'N','N','Y','N','N','N',16,0,0,'Y',TO_TIMESTAMP('2026-02-18 14:30:39','YYYY-MM-DD HH24:MI:SS'),100,TO_TIMESTAMP('2026-02-18 14:30:39','YYYY-MM-DD HH24:MI:SS'),100,607,'N','N','LBRA','N','e4d8042e-d4e0-4490-b644-18ae315cd02f','N')
;

-- 18 de fev de 2026 14:30:39 BRT
INSERT INTO AD_Column (AD_Column_ID,Version,Name,Description,Help,AD_Table_ID,ColumnName,FieldLength,IsKey,IsParent,IsMandatory,IsTranslated,IsIdentifier,IsEncrypted,AD_Reference_ID,AD_Reference_Value_ID,AD_Client_ID,AD_Org_ID,IsActive,Created,CreatedBy,Updated,UpdatedBy,AD_Element_ID,IsUpdateable,IsSelectionColumn,EntityType,IsAlwaysUpdateable,AD_Column_UU,IsToolbarButton,FKConstraintType) VALUES (1134525,0.0,'Updated By','User who updated this records','The Updated By field indicates the user who updated this record.',1120798,'UpdatedBy',10,'N','N','Y','N','N','N',18,110,0,0,'Y',TO_TIMESTAMP('2026-02-18 14:30:39','YYYY-MM-DD HH24:MI:SS'),100,TO_TIMESTAMP('2026-02-18 14:30:39','YYYY-MM-DD HH24:MI:SS'),100,608,'N','N','LBRA','N','6967ed92-7e6b-40e9-bfee-9ff77f1066bb','N','D')
;

-- 18 de fev de 2026 14:30:40 BRT
INSERT INTO AD_Column (AD_Column_ID,Version,Name,Description,Help,AD_Table_ID,ColumnName,FieldLength,IsKey,IsParent,IsMandatory,IsTranslated,IsIdentifier,IsEncrypted,AD_Reference_ID,AD_Client_ID,AD_Org_ID,IsActive,Created,CreatedBy,Updated,UpdatedBy,AD_Element_ID,IsUpdateable,IsSelectionColumn,EntityType,IsAlwaysUpdateable,AD_Column_UU,SeqNoSelection,IsToolbarButton) VALUES (1134526,0.0,'Name','Alphanumeric identifier of the entity','The name of an entity (record) is used as an default search option in addition to the search key. The name is up to 60 characters in length.',1120798,'Name',120,'N','N','N','N','Y','N',10,0,0,'Y',TO_TIMESTAMP('2026-02-18 14:30:40','YYYY-MM-DD HH24:MI:SS'),100,TO_TIMESTAMP('2026-02-18 14:30:40','YYYY-MM-DD HH24:MI:SS'),100,469,'Y','Y','LBRA','N','32e7c87a-7264-4fab-8379-5a2b9edaa605',10,'N')
;

-- 18 de fev de 2026 14:30:51 BRT
UPDATE AD_Column SET IsMandatory='Y', SeqNo=1,Updated=TO_TIMESTAMP('2026-02-18 14:30:51','YYYY-MM-DD HH24:MI:SS'),UpdatedBy=100 WHERE AD_Column_ID=1134526
;

-- 18 de fev de 2026 14:31:01 BRT
UPDATE AD_Column SET IsMandatory='Y', SeqNo=1,Updated=TO_TIMESTAMP('2026-02-18 14:31:01','YYYY-MM-DD HH24:MI:SS'),UpdatedBy=100 WHERE AD_Column_ID=1134516
;

-- 18 de fev de 2026 14:31:05 BRT
INSERT INTO t_alter_column values('lbr_nfsedfetype','Name','VARCHAR(120)',null,null)
;

-- 18 de fev de 2026 14:31:05 BRT
INSERT INTO t_alter_column values('lbr_nfsedfetype','Name',null,'NOT NULL',null)
;

-- 18 de fev de 2026 14:31:14 BRT
INSERT INTO t_alter_column values('lbr_nfsedfeevttype','Name','VARCHAR(120)',null,null)
;

-- 18 de fev de 2026 14:31:14 BRT
INSERT INTO t_alter_column values('lbr_nfsedfeevttype','Name',null,'NOT NULL',null)
;

-- 18 de fev de 2026 14:31:30 BRT
INSERT INTO AD_Table (AD_Table_ID,Name,TableName,LoadSeq,AccessLevel,AD_Client_ID,AD_Org_ID,IsActive,Created,CreatedBy,Updated,UpdatedBy,IsSecurityEnabled,IsDeleteable,IsHighVolume,IsView,EntityType,ImportTable,IsChangeLog,ReplicationType,CopyColumnsFromTable,IsCentrallyMaintained,AD_Table_UU,Processing,DatabaseViewDrop,CopyComponentsFromView,IsSystemLanguage) VALUES (1120799,'NFS-e DF-e','LBR_NFSeDFe',0,'3',0,0,'Y',TO_TIMESTAMP('2026-02-18 14:31:30','YYYY-MM-DD HH24:MI:SS'),100,TO_TIMESTAMP('2026-02-18 14:31:30','YYYY-MM-DD HH24:MI:SS'),100,'N','Y','N','N','LBRA','N','Y','L','N','Y','a98d2b1f-817c-42c0-b14b-d395ecd8512f','N','N','N','N')
;

-- 18 de fev de 2026 14:31:30 BRT
INSERT INTO AD_Sequence (Name,CurrentNext,IsAudited,StartNewYear,Description,IsActive,IsTableID,AD_Client_ID,AD_Org_ID,Created,CreatedBy,Updated,UpdatedBy,AD_Sequence_ID,IsAutoSequence,StartNo,IncrementNo,CurrentNextSys,AD_Sequence_UU) VALUES ('LBR_NFSeDFe',1000000,'N','N','Table LBR_NFSeDFe','Y','Y',0,0,TO_TIMESTAMP('2026-02-18 14:31:30','YYYY-MM-DD HH24:MI:SS'),100,TO_TIMESTAMP('2026-02-18 14:31:30','YYYY-MM-DD HH24:MI:SS'),100,1154109,'Y',1000000,1,200000,'de11df79-b8a2-4a8c-a139-40f169c8f73c')
;

-- 18 de fev de 2026 14:31:37 BRT
INSERT INTO AD_Element (AD_Element_ID,AD_Client_ID,AD_Org_ID,IsActive,Created,CreatedBy,Updated,UpdatedBy,ColumnName,Name,PrintName,EntityType,AD_Element_UU) VALUES (1123546,0,0,'Y',TO_TIMESTAMP('2026-02-18 14:31:37','YYYY-MM-DD HH24:MI:SS'),100,TO_TIMESTAMP('2026-02-18 14:31:37','YYYY-MM-DD HH24:MI:SS'),100,'LBR_NFSeDFe_ID','NFS-e DF-e','NFS-e DF-e','LBRA','df536417-3fee-4449-a43f-7031e669b6d8')
;

-- 18 de fev de 2026 14:31:37 BRT
INSERT INTO AD_Column (AD_Column_ID,Version,Name,AD_Table_ID,ColumnName,FieldLength,IsKey,IsParent,IsMandatory,IsTranslated,IsIdentifier,IsEncrypted,AD_Reference_ID,AD_Client_ID,AD_Org_ID,IsActive,Created,CreatedBy,Updated,UpdatedBy,AD_Element_ID,IsUpdateable,IsSelectionColumn,EntityType,IsAlwaysUpdateable,AD_Column_UU,IsToolbarButton) VALUES (1134527,0.0,'NFS-e DF-e',1120799,'LBR_NFSeDFe_ID',10,'Y','N','Y','N','N','N',13,0,0,'Y',TO_TIMESTAMP('2026-02-18 14:31:37','YYYY-MM-DD HH24:MI:SS'),100,TO_TIMESTAMP('2026-02-18 14:31:37','YYYY-MM-DD HH24:MI:SS'),100,1123546,'N','N','LBRA','N','c1b2c22d-c496-4006-8a23-582277823b0a','N')
;

-- 18 de fev de 2026 14:31:37 BRT
INSERT INTO AD_Element (AD_Element_ID,AD_Client_ID,AD_Org_ID,IsActive,Created,CreatedBy,Updated,UpdatedBy,ColumnName,Name,PrintName,EntityType,AD_Element_UU) VALUES (1123547,0,0,'Y',TO_TIMESTAMP('2026-02-18 14:31:37','YYYY-MM-DD HH24:MI:SS'),100,TO_TIMESTAMP('2026-02-18 14:31:37','YYYY-MM-DD HH24:MI:SS'),100,'LBR_NFSeDFe_UU','LBR_NFSeDFe_UU','LBR_NFSeDFe_UU','LBRA','aee7383e-6d95-4a8a-9972-67a15135581d')
;

-- 18 de fev de 2026 14:31:38 BRT
INSERT INTO AD_Column (AD_Column_ID,Version,Name,AD_Table_ID,ColumnName,FieldLength,IsKey,IsParent,IsMandatory,IsTranslated,IsIdentifier,IsEncrypted,AD_Reference_ID,AD_Client_ID,AD_Org_ID,IsActive,Created,CreatedBy,Updated,UpdatedBy,AD_Element_ID,IsUpdateable,IsSelectionColumn,EntityType,IsAlwaysUpdateable,AD_Column_UU,IsToolbarButton) VALUES (1134528,0.0,'LBR_NFSeDFe_UU',1120799,'LBR_NFSeDFe_UU',36,'N','N','N','N','N','N',10,0,0,'Y',TO_TIMESTAMP('2026-02-18 14:31:37','YYYY-MM-DD HH24:MI:SS'),100,TO_TIMESTAMP('2026-02-18 14:31:37','YYYY-MM-DD HH24:MI:SS'),100,1123547,'N','N','LBRA','N','8f254c7e-42df-451e-a9f0-0f5352399b60','N')
;

-- 18 de fev de 2026 14:31:38 BRT
INSERT INTO AD_Column (AD_Column_ID,Version,Name,Description,Help,AD_Table_ID,AD_Val_Rule_ID,ColumnName,DefaultValue,FieldLength,IsKey,IsParent,IsMandatory,IsTranslated,IsIdentifier,IsEncrypted,AD_Reference_ID,AD_Client_ID,AD_Org_ID,IsActive,Created,CreatedBy,Updated,UpdatedBy,AD_Element_ID,IsUpdateable,IsSelectionColumn,EntityType,IsAlwaysUpdateable,AD_Column_UU,IsToolbarButton,FKConstraintType) VALUES (1134529,0.0,'Client','Client/Tenant for this installation.','A Client is a company or a legal entity. You cannot share data between Clients. Tenant is a synonym for Client.',1120799,129,'AD_Client_ID','@#AD_Client_ID@',10,'N','N','Y','N','N','N',19,0,0,'Y',TO_TIMESTAMP('2026-02-18 14:31:38','YYYY-MM-DD HH24:MI:SS'),100,TO_TIMESTAMP('2026-02-18 14:31:38','YYYY-MM-DD HH24:MI:SS'),100,102,'N','N','LBRA','N','3372405e-57bd-46b6-9d64-b6743eaab220','N','D')
;

-- 18 de fev de 2026 14:31:39 BRT
INSERT INTO AD_Column (AD_Column_ID,Version,Name,Description,Help,AD_Table_ID,AD_Val_Rule_ID,ColumnName,DefaultValue,FieldLength,IsKey,IsParent,IsMandatory,IsTranslated,IsIdentifier,IsEncrypted,AD_Reference_ID,AD_Client_ID,AD_Org_ID,IsActive,Created,CreatedBy,Updated,UpdatedBy,AD_Element_ID,IsUpdateable,IsSelectionColumn,EntityType,IsAlwaysUpdateable,AD_Column_UU,IsToolbarButton,FKConstraintType) VALUES (1134530,0.0,'Organization','Organizational entity within client','An organization is a unit of your client or legal entity - examples are store, department. You can share data between organizations.',1120799,104,'AD_Org_ID','@#AD_Org_ID@',10,'N','N','Y','N','N','N',19,0,0,'Y',TO_TIMESTAMP('2026-02-18 14:31:38','YYYY-MM-DD HH24:MI:SS'),100,TO_TIMESTAMP('2026-02-18 14:31:38','YYYY-MM-DD HH24:MI:SS'),100,113,'N','N','LBRA','N','fcc0b268-2fcd-4ac3-81b1-e77fd9663fa0','N','D')
;

-- 18 de fev de 2026 14:31:39 BRT
INSERT INTO AD_Column (AD_Column_ID,Version,Name,Description,Help,AD_Table_ID,ColumnName,DefaultValue,FieldLength,IsKey,IsParent,IsMandatory,IsTranslated,IsIdentifier,IsEncrypted,AD_Reference_ID,AD_Client_ID,AD_Org_ID,IsActive,Created,CreatedBy,Updated,UpdatedBy,AD_Element_ID,IsUpdateable,IsSelectionColumn,EntityType,IsAlwaysUpdateable,AD_Column_UU,IsToolbarButton) VALUES (1134531,0.0,'Active','The record is active in the system','There are two methods of making records unavailable in the system: One is to delete the record, the other is to de-activate the record. A de-activated record is not available for selection, but available for reports.
There are two reasons for de-activating and not deleting records:
(1) The system requires the record for audit purposes.
(2) The record is referenced by other records. E.g., you cannot delete a Business Partner, if there are invoices for this partner record existing. You de-activate the Business Partner and prevent that this record is used for future entries.',1120799,'IsActive','Y',1,'N','N','Y','N','N','N',20,0,0,'Y',TO_TIMESTAMP('2026-02-18 14:31:39','YYYY-MM-DD HH24:MI:SS'),100,TO_TIMESTAMP('2026-02-18 14:31:39','YYYY-MM-DD HH24:MI:SS'),100,348,'Y','N','LBRA','N','8c6c9329-f829-446f-8b78-98a9e6c88397','N')
;

-- 18 de fev de 2026 14:31:39 BRT
INSERT INTO AD_Column (AD_Column_ID,Version,Name,Description,Help,AD_Table_ID,ColumnName,DefaultValue,FieldLength,IsKey,IsParent,IsMandatory,IsTranslated,IsIdentifier,IsEncrypted,AD_Reference_ID,AD_Client_ID,AD_Org_ID,IsActive,Created,CreatedBy,Updated,UpdatedBy,AD_Element_ID,IsUpdateable,IsSelectionColumn,EntityType,IsAlwaysUpdateable,AD_Column_UU,IsToolbarButton) VALUES (1134532,0.0,'Created','Date this record was created','The Created field indicates the date that this record was created.',1120799,'Created','SYSDATE',29,'N','N','Y','N','N','N',16,0,0,'Y',TO_TIMESTAMP('2026-02-18 14:31:39','YYYY-MM-DD HH24:MI:SS'),100,TO_TIMESTAMP('2026-02-18 14:31:39','YYYY-MM-DD HH24:MI:SS'),100,245,'N','N','LBRA','N','829212d5-eaf9-412a-8916-51b50eb862ae','N')
;

-- 18 de fev de 2026 14:31:40 BRT
INSERT INTO AD_Column (AD_Column_ID,Version,Name,Description,Help,AD_Table_ID,ColumnName,FieldLength,IsKey,IsParent,IsMandatory,IsTranslated,IsIdentifier,IsEncrypted,AD_Reference_ID,AD_Reference_Value_ID,AD_Client_ID,AD_Org_ID,IsActive,Created,CreatedBy,Updated,UpdatedBy,AD_Element_ID,IsUpdateable,IsSelectionColumn,EntityType,IsAlwaysUpdateable,AD_Column_UU,IsToolbarButton,FKConstraintType) VALUES (1134533,0.0,'Created By','User who created this records','The Created By field indicates the user who created this record.',1120799,'CreatedBy',10,'N','N','Y','N','N','N',18,110,0,0,'Y',TO_TIMESTAMP('2026-02-18 14:31:39','YYYY-MM-DD HH24:MI:SS'),100,TO_TIMESTAMP('2026-02-18 14:31:39','YYYY-MM-DD HH24:MI:SS'),100,246,'N','N','LBRA','N','114c63ee-871f-438f-a253-f4726e56222b','N','D')
;

-- 18 de fev de 2026 14:31:40 BRT
INSERT INTO AD_Column (AD_Column_ID,Version,Name,Description,Help,AD_Table_ID,ColumnName,DefaultValue,FieldLength,IsKey,IsParent,IsMandatory,IsTranslated,IsIdentifier,IsEncrypted,AD_Reference_ID,AD_Client_ID,AD_Org_ID,IsActive,Created,CreatedBy,Updated,UpdatedBy,AD_Element_ID,IsUpdateable,IsSelectionColumn,EntityType,IsAlwaysUpdateable,AD_Column_UU,IsToolbarButton) VALUES (1134534,0.0,'Updated','Date this record was updated','The Updated field indicates the date that this record was updated.',1120799,'Updated','SYSDATE',29,'N','N','Y','N','N','N',16,0,0,'Y',TO_TIMESTAMP('2026-02-18 14:31:40','YYYY-MM-DD HH24:MI:SS'),100,TO_TIMESTAMP('2026-02-18 14:31:40','YYYY-MM-DD HH24:MI:SS'),100,607,'N','N','LBRA','N','42f8902c-f724-42c2-8af7-17e49890b6fb','N')
;

-- 18 de fev de 2026 14:31:40 BRT
INSERT INTO AD_Column (AD_Column_ID,Version,Name,Description,Help,AD_Table_ID,ColumnName,FieldLength,IsKey,IsParent,IsMandatory,IsTranslated,IsIdentifier,IsEncrypted,AD_Reference_ID,AD_Reference_Value_ID,AD_Client_ID,AD_Org_ID,IsActive,Created,CreatedBy,Updated,UpdatedBy,AD_Element_ID,IsUpdateable,IsSelectionColumn,EntityType,IsAlwaysUpdateable,AD_Column_UU,IsToolbarButton,FKConstraintType) VALUES (1134535,0.0,'Updated By','User who updated this records','The Updated By field indicates the user who updated this record.',1120799,'UpdatedBy',10,'N','N','Y','N','N','N',18,110,0,0,'Y',TO_TIMESTAMP('2026-02-18 14:31:40','YYYY-MM-DD HH24:MI:SS'),100,TO_TIMESTAMP('2026-02-18 14:31:40','YYYY-MM-DD HH24:MI:SS'),100,608,'N','N','LBRA','N','4f4bdbb9-aa10-4cdb-80d9-a1943eb0aa7b','N','D')
;

-- 18 de fev de 2026 14:31:41 BRT
INSERT INTO AD_Column (AD_Column_ID,Version,Name,Description,Help,AD_Table_ID,ColumnName,FieldLength,IsKey,IsParent,IsMandatory,IsTranslated,IsIdentifier,IsEncrypted,AD_Reference_ID,AD_Client_ID,AD_Org_ID,IsActive,Created,CreatedBy,Updated,UpdatedBy,AD_Element_ID,IsUpdateable,IsSelectionColumn,EntityType,IsAlwaysUpdateable,AD_Column_UU,IsToolbarButton,FKConstraintType) VALUES (1134536,0.0,'NSU','Unic Sequencial Number used on Manifest of Fiscal Documento','Unic Sequencial Number used on Manifest of Fiscal Documento',1120799,'LBR_NSU',10,'N','N','Y','N','N','N',10,0,0,'Y',TO_TIMESTAMP('2026-02-18 14:31:40','YYYY-MM-DD HH24:MI:SS'),100,TO_TIMESTAMP('2026-02-18 14:31:40','YYYY-MM-DD HH24:MI:SS'),100,1122885,'Y','N','LBRA','N','6264d123-8bc3-4294-84b1-04a17b9ab532','N','N')
;

-- 18 de fev de 2026 14:31:41 BRT
INSERT INTO AD_Element (AD_Element_ID,AD_Client_ID,AD_Org_ID,IsActive,Created,CreatedBy,Updated,UpdatedBy,ColumnName,Name,PrintName,EntityType,AD_Element_UU) VALUES (1123548,0,0,'Y',TO_TIMESTAMP('2026-02-18 14:31:41','YYYY-MM-DD HH24:MI:SS'),100,TO_TIMESTAMP('2026-02-18 14:31:41','YYYY-MM-DD HH24:MI:SS'),100,'lbr_nfsekey','lbr_nfsekey','lbr_nfsekey','LBRA','37d97341-f82c-46a2-abab-e09cb8d18a67')
;

-- 18 de fev de 2026 14:31:41 BRT
INSERT INTO AD_Column (AD_Column_ID,Version,Name,AD_Table_ID,ColumnName,FieldLength,IsKey,IsParent,IsMandatory,IsTranslated,IsIdentifier,IsEncrypted,AD_Reference_ID,AD_Client_ID,AD_Org_ID,IsActive,Created,CreatedBy,Updated,UpdatedBy,AD_Element_ID,IsUpdateable,IsSelectionColumn,EntityType,IsAlwaysUpdateable,AD_Column_UU,IsToolbarButton) VALUES (1134537,0.0,'lbr_nfsekey',1120799,'lbr_nfsekey',50,'N','N','N','N','N','N',10,0,0,'Y',TO_TIMESTAMP('2026-02-18 14:31:41','YYYY-MM-DD HH24:MI:SS'),100,TO_TIMESTAMP('2026-02-18 14:31:41','YYYY-MM-DD HH24:MI:SS'),100,1123548,'Y','N','LBRA','N','8dfc07b3-fde3-457a-b719-160020b88143','N')
;

-- 18 de fev de 2026 14:31:42 BRT
INSERT INTO AD_Element (AD_Element_ID,AD_Client_ID,AD_Org_ID,IsActive,Created,CreatedBy,Updated,UpdatedBy,ColumnName,Name,PrintName,EntityType,AD_Element_UU) VALUES (1123549,0,0,'Y',TO_TIMESTAMP('2026-02-18 14:31:41','YYYY-MM-DD HH24:MI:SS'),100,TO_TIMESTAMP('2026-02-18 14:31:41','YYYY-MM-DD HH24:MI:SS'),100,'lbr_dpskey','lbr_dpskey','lbr_dpskey','LBRA','b5b172ca-bcef-4b2e-bdb6-606cca6970c8')
;

-- 18 de fev de 2026 14:31:42 BRT
INSERT INTO AD_Column (AD_Column_ID,Version,Name,AD_Table_ID,ColumnName,FieldLength,IsKey,IsParent,IsMandatory,IsTranslated,IsIdentifier,IsEncrypted,AD_Reference_ID,AD_Client_ID,AD_Org_ID,IsActive,Created,CreatedBy,Updated,UpdatedBy,AD_Element_ID,IsUpdateable,IsSelectionColumn,EntityType,IsAlwaysUpdateable,AD_Column_UU,IsToolbarButton) VALUES (1134538,0.0,'lbr_dpskey',1120799,'lbr_dpskey',42,'N','N','N','N','N','N',10,0,0,'Y',TO_TIMESTAMP('2026-02-18 14:31:41','YYYY-MM-DD HH24:MI:SS'),100,TO_TIMESTAMP('2026-02-18 14:31:41','YYYY-MM-DD HH24:MI:SS'),100,1123549,'Y','N','LBRA','N','72d52189-7341-4a41-9172-d0715ef80c1c','N')
;

-- 18 de fev de 2026 14:31:42 BRT
INSERT INTO AD_Column (AD_Column_ID,Version,Name,Description,Help,AD_Table_ID,ColumnName,FieldLength,IsKey,IsParent,IsMandatory,IsTranslated,IsIdentifier,IsEncrypted,AD_Reference_ID,AD_Client_ID,AD_Org_ID,IsActive,Created,CreatedBy,Updated,UpdatedBy,AD_Element_ID,IsUpdateable,IsSelectionColumn,EntityType,IsAlwaysUpdateable,AD_Column_UU,SeqNoSelection,IsToolbarButton) VALUES (1134539,0.0,'Document No','Document sequence number of the document','The document number is usually automatically generated by the system and determined by the document type of the document. If the document is not saved, the preliminary number is displayed in "<>".

If the document type of your document has no automatic document sequence defined, the field is empty if you create a new document. This is for documents which usually have an external number (like vendor invoice).  If you leave the field empty, the system will generate a document number for you. The document sequence used for this fallback number is defined in the "Maintain Sequence" window with the name "DocumentNo_<TableName>", where TableName is the actual name of the table (e.g. C_Order).',1120799,'DocumentNo',30,'N','N','N','N','N','N',10,0,0,'Y',TO_TIMESTAMP('2026-02-18 14:31:42','YYYY-MM-DD HH24:MI:SS'),100,TO_TIMESTAMP('2026-02-18 14:31:42','YYYY-MM-DD HH24:MI:SS'),100,290,'N','Y','LBRA','N','7d56fada-1955-4ff9-81eb-0f5b24e0fe44',10,'N')
;

-- 18 de fev de 2026 14:31:43 BRT
INSERT INTO AD_Element (AD_Element_ID,AD_Client_ID,AD_Org_ID,IsActive,Created,CreatedBy,Updated,UpdatedBy,ColumnName,Name,PrintName,EntityType,AD_Element_UU) VALUES (1123550,0,0,'Y',TO_TIMESTAMP('2026-02-18 14:31:42','YYYY-MM-DD HH24:MI:SS'),100,TO_TIMESTAMP('2026-02-18 14:31:42','YYYY-MM-DD HH24:MI:SS'),100,'lbr_ndfse','lbr_ndfse','lbr_ndfse','LBRA','541b5f41-66b6-4699-9aa4-5da80580120b')
;

-- 18 de fev de 2026 14:31:43 BRT
INSERT INTO AD_Column (AD_Column_ID,Version,Name,AD_Table_ID,ColumnName,FieldLength,IsKey,IsParent,IsMandatory,IsTranslated,IsIdentifier,IsEncrypted,AD_Reference_ID,AD_Client_ID,AD_Org_ID,IsActive,Created,CreatedBy,Updated,UpdatedBy,AD_Element_ID,IsUpdateable,IsSelectionColumn,EntityType,IsAlwaysUpdateable,AD_Column_UU,IsToolbarButton) VALUES (1134540,0.0,'lbr_ndfse',1120799,'lbr_ndfse',30,'N','N','N','N','N','N',10,0,0,'Y',TO_TIMESTAMP('2026-02-18 14:31:42','YYYY-MM-DD HH24:MI:SS'),100,TO_TIMESTAMP('2026-02-18 14:31:42','YYYY-MM-DD HH24:MI:SS'),100,1123550,'Y','N','LBRA','N','2fa4a3ab-5548-440e-8956-6f9971e37123','N')
;

-- 18 de fev de 2026 14:31:43 BRT
INSERT INTO AD_Column (AD_Column_ID,Version,Name,AD_Table_ID,ColumnName,FieldLength,IsKey,IsParent,IsMandatory,IsTranslated,IsIdentifier,IsEncrypted,AD_Reference_ID,AD_Client_ID,AD_Org_ID,IsActive,Created,CreatedBy,Updated,UpdatedBy,AD_Element_ID,IsUpdateable,IsSelectionColumn,EntityType,IsAlwaysUpdateable,AD_Column_UU,IsToolbarButton,FKConstraintType) VALUES (1134541,0.0,'NFS-e DF-e Type',1120799,'LBR_NFSeDFeType_ID',10,'N','N','N','N','N','N',19,0,0,'Y',TO_TIMESTAMP('2026-02-18 14:31:43','YYYY-MM-DD HH24:MI:SS'),100,TO_TIMESTAMP('2026-02-18 14:31:43','YYYY-MM-DD HH24:MI:SS'),100,1123542,'N','N','LBRA','N','7355916c-d19f-434b-bc9d-e19265254e58','N','N')
;

-- 18 de fev de 2026 14:31:44 BRT
INSERT INTO AD_Column (AD_Column_ID,Version,Name,AD_Table_ID,ColumnName,FieldLength,IsKey,IsParent,IsMandatory,IsTranslated,IsIdentifier,IsEncrypted,AD_Reference_ID,AD_Client_ID,AD_Org_ID,IsActive,Created,CreatedBy,Updated,UpdatedBy,AD_Element_ID,IsUpdateable,IsSelectionColumn,EntityType,IsAlwaysUpdateable,AD_Column_UU,IsToolbarButton,FKConstraintType) VALUES (1134542,0.0,'NFS-e DF-e Event Type',1120799,'LBR_NFSeDFeEvtType_ID',10,'N','N','N','N','N','N',19,0,0,'Y',TO_TIMESTAMP('2026-02-18 14:31:43','YYYY-MM-DD HH24:MI:SS'),100,TO_TIMESTAMP('2026-02-18 14:31:43','YYYY-MM-DD HH24:MI:SS'),100,1123544,'N','N','LBRA','N','bbda8c94-19b4-4a92-9c5e-28e589756574','N','N')
;

-- 18 de fev de 2026 14:31:44 BRT
INSERT INTO AD_Column (AD_Column_ID,Version,Name,Description,Help,AD_Table_ID,ColumnName,FieldLength,IsKey,IsParent,IsMandatory,IsTranslated,IsIdentifier,IsEncrypted,AD_Reference_ID,AD_Client_ID,AD_Org_ID,IsActive,Created,CreatedBy,Updated,UpdatedBy,AD_Element_ID,IsUpdateable,IsSelectionColumn,EntityType,IsAlwaysUpdateable,AD_Column_UU,IsToolbarButton) VALUES (1134543,0.0,'CNPJ','Used to identify Legal Entities in Brazil','Used to identify Legal Entities in Brazil',1120799,'lbr_CNPJ',18,'N','N','N','N','N','N',10,0,0,'Y',TO_TIMESTAMP('2026-02-18 14:31:44','YYYY-MM-DD HH24:MI:SS'),100,TO_TIMESTAMP('2026-02-18 14:31:44','YYYY-MM-DD HH24:MI:SS'),100,1000009,'Y','N','LBRA','N','7e5a813c-00a0-4267-858a-0a46a0adf20f','N')
;

-- 18 de fev de 2026 14:31:44 BRT
INSERT INTO AD_Column (AD_Column_ID,Version,Name,Description,Help,AD_Table_ID,ColumnName,FieldLength,IsKey,IsParent,IsMandatory,IsTranslated,IsIdentifier,IsEncrypted,AD_Reference_ID,AD_Client_ID,AD_Org_ID,IsActive,Created,CreatedBy,Updated,UpdatedBy,AD_Element_ID,IsUpdateable,IsSelectionColumn,EntityType,IsAlwaysUpdateable,AD_Column_UU,IsToolbarButton) VALUES (1134544,0.0,'CPF','Used to identify individuals in Brazil','Used to identify individuals in Brazil',1120799,'lbr_CPF',14,'N','N','N','N','N','N',10,0,0,'Y',TO_TIMESTAMP('2026-02-18 14:31:44','YYYY-MM-DD HH24:MI:SS'),100,TO_TIMESTAMP('2026-02-18 14:31:44','YYYY-MM-DD HH24:MI:SS'),100,1000010,'Y','N','LBRA','N','a7336253-df3c-48bc-ac1d-d093285453db','N')
;

-- 18 de fev de 2026 14:31:45 BRT
INSERT INTO AD_Column (AD_Column_ID,Version,Name,AD_Table_ID,ColumnName,FieldLength,IsKey,IsParent,IsMandatory,IsTranslated,IsIdentifier,IsEncrypted,AD_Reference_ID,AD_Client_ID,AD_Org_ID,IsActive,Created,CreatedBy,Updated,UpdatedBy,AD_Element_ID,IsUpdateable,IsSelectionColumn,EntityType,IsAlwaysUpdateable,AD_Column_UU,SeqNoSelection,IsToolbarButton) VALUES (1134545,0.0,'BP Name',1120799,'BPName',255,'N','N','N','N','N','N',10,0,0,'Y',TO_TIMESTAMP('2026-02-18 14:31:44','YYYY-MM-DD HH24:MI:SS'),100,TO_TIMESTAMP('2026-02-18 14:31:44','YYYY-MM-DD HH24:MI:SS'),100,2510,'N','Y','LBRA','N','98f669f6-0960-44f8-98f0-76bf92dcc15c',20,'N')
;

-- 18 de fev de 2026 14:31:45 BRT
INSERT INTO AD_Column (AD_Column_ID,Version,Name,Description,Help,AD_Table_ID,ColumnName,FieldLength,IsKey,IsParent,IsMandatory,IsTranslated,IsIdentifier,IsEncrypted,AD_Reference_ID,AD_Client_ID,AD_Org_ID,IsActive,Created,CreatedBy,Updated,UpdatedBy,AD_Element_ID,IsUpdateable,IsSelectionColumn,EntityType,IsAlwaysUpdateable,AD_Column_UU,IsToolbarButton) VALUES (1134546,0.0,'CCM','City Identification Code used in Brazil (City Tax ID)','City Identification Code used in Brazil (City Tax ID)',1120799,'lbr_CCM',30,'N','N','N','N','N','N',10,0,0,'Y',TO_TIMESTAMP('2026-02-18 14:31:45','YYYY-MM-DD HH24:MI:SS'),100,TO_TIMESTAMP('2026-02-18 14:31:45','YYYY-MM-DD HH24:MI:SS'),100,1000012,'Y','N','LBRA','N','2839bc15-c4a0-4843-bbe8-99af7de388ab','N')
;

-- 18 de fev de 2026 14:31:45 BRT
INSERT INTO AD_Column (AD_Column_ID,Version,Name,Description,Help,AD_Table_ID,ColumnName,FieldLength,IsKey,IsParent,IsMandatory,IsTranslated,IsIdentifier,IsEncrypted,AD_Reference_ID,AD_Client_ID,AD_Org_ID,IsActive,Created,CreatedBy,Updated,UpdatedBy,AD_Element_ID,IsUpdateable,IsSelectionColumn,EntityType,IsAlwaysUpdateable,AD_Column_UU,IsToolbarButton) VALUES (1134547,0.0,'Document Date','Date of the Document','The Document Date indicates the date the document was generated.  It may or may not be the same as the accounting date.',1120799,'DateDoc',29,'N','N','N','N','N','N',15,0,0,'Y',TO_TIMESTAMP('2026-02-18 14:31:45','YYYY-MM-DD HH24:MI:SS'),100,TO_TIMESTAMP('2026-02-18 14:31:45','YYYY-MM-DD HH24:MI:SS'),100,265,'Y','N','LBRA','N','bbd0bc03-15eb-4540-8e1f-f58a8762b5d8','N')
;

-- 18 de fev de 2026 14:31:46 BRT
INSERT INTO AD_Column (AD_Column_ID,Version,Name,Description,Help,AD_Table_ID,ColumnName,FieldLength,IsKey,IsParent,IsMandatory,IsTranslated,IsIdentifier,IsEncrypted,AD_Reference_ID,AD_Client_ID,AD_Org_ID,IsActive,Created,CreatedBy,Updated,UpdatedBy,AD_Element_ID,IsUpdateable,IsSelectionColumn,EntityType,IsAlwaysUpdateable,AD_Column_UU,IsToolbarButton) VALUES (1134548,0.0,'Transaction Date','Transaction Date','The Transaction Date indicates the date of the transaction.',1120799,'DateTrx',29,'N','N','N','N','N','N',15,0,0,'Y',TO_TIMESTAMP('2026-02-18 14:31:45','YYYY-MM-DD HH24:MI:SS'),100,TO_TIMESTAMP('2026-02-18 14:31:45','YYYY-MM-DD HH24:MI:SS'),100,1297,'N','N','LBRA','N','83c9a016-d129-4317-9adc-a3536a487bdc','N')
;

-- 18 de fev de 2026 14:31:46 BRT
INSERT INTO AD_Column (AD_Column_ID,Version,Name,Description,Help,AD_Table_ID,ColumnName,FieldLength,IsKey,IsParent,IsMandatory,IsTranslated,IsIdentifier,IsEncrypted,AD_Reference_ID,AD_Client_ID,AD_Org_ID,IsActive,Created,CreatedBy,Updated,UpdatedBy,AD_Element_ID,IsUpdateable,IsSelectionColumn,EntityType,IsAlwaysUpdateable,AD_Column_UU,IsToolbarButton) VALUES (1134549,0.0,'Grand Total','Total amount of document','The Grand Total displays the total amount including Tax and Freight in document currency',1120799,'GrandTotal',131089,'N','N','N','N','N','N',12,0,0,'Y',TO_TIMESTAMP('2026-02-18 14:31:46','YYYY-MM-DD HH24:MI:SS'),100,TO_TIMESTAMP('2026-02-18 14:31:46','YYYY-MM-DD HH24:MI:SS'),100,316,'N','N','LBRA','N','1e9c51a3-0ad0-425a-a4ba-3c81f2e4eb8c','N')
;

-- 18 de fev de 2026 14:31:46 BRT
INSERT INTO AD_Column (AD_Column_ID,Version,Name,Description,Help,AD_Table_ID,ColumnName,FieldLength,IsKey,IsParent,IsMandatory,IsTranslated,IsIdentifier,IsEncrypted,AD_Reference_ID,AD_Client_ID,AD_Org_ID,IsActive,Created,CreatedBy,Updated,UpdatedBy,AD_Element_ID,IsUpdateable,IsSelectionColumn,EntityType,IsAlwaysUpdateable,AD_Column_UU,IsToolbarButton,FKConstraintType) VALUES (1134550,0.0,'Service Code','Service Code used for Nota Fiscal de Servicos Eletronica','Service Code used for Nota Fiscal de Servicos Eletronica',1120799,'lbr_ServiceCode',20,'N','N','N','N','N','N',10,0,0,'Y',TO_TIMESTAMP('2026-02-18 14:31:46','YYYY-MM-DD HH24:MI:SS'),100,TO_TIMESTAMP('2026-02-18 14:31:46','YYYY-MM-DD HH24:MI:SS'),100,1100059,'Y','N','LBRA','N','0ecd312c-b327-49c7-9741-73c78a96af0b','N','N')
;

-- 18 de fev de 2026 14:31:47 BRT
INSERT INTO AD_Element (AD_Element_ID,AD_Client_ID,AD_Org_ID,IsActive,Created,CreatedBy,Updated,UpdatedBy,ColumnName,Name,PrintName,EntityType,AD_Element_UU) VALUES (1123551,0,0,'Y',TO_TIMESTAMP('2026-02-18 14:31:46','YYYY-MM-DD HH24:MI:SS'),100,TO_TIMESTAMP('2026-02-18 14:31:46','YYYY-MM-DD HH24:MI:SS'),100,'lbr_cityservicecode','lbr_cityservicecode','lbr_cityservicecode','LBRA','c8315e59-ecc9-4abf-9f9b-0fa4a26df0a3')
;

-- 18 de fev de 2026 14:31:47 BRT
INSERT INTO AD_Column (AD_Column_ID,Version,Name,AD_Table_ID,ColumnName,FieldLength,IsKey,IsParent,IsMandatory,IsTranslated,IsIdentifier,IsEncrypted,AD_Reference_ID,AD_Client_ID,AD_Org_ID,IsActive,Created,CreatedBy,Updated,UpdatedBy,AD_Element_ID,IsUpdateable,IsSelectionColumn,EntityType,IsAlwaysUpdateable,AD_Column_UU,IsToolbarButton) VALUES (1134551,0.0,'lbr_cityservicecode',1120799,'lbr_cityservicecode',20,'N','N','N','N','N','N',10,0,0,'Y',TO_TIMESTAMP('2026-02-18 14:31:46','YYYY-MM-DD HH24:MI:SS'),100,TO_TIMESTAMP('2026-02-18 14:31:46','YYYY-MM-DD HH24:MI:SS'),100,1123551,'Y','N','LBRA','N','d240cfec-b2ca-41c7-a5d6-3ec36c61298f','N')
;

-- 18 de fev de 2026 14:31:47 BRT
INSERT INTO AD_Element (AD_Element_ID,AD_Client_ID,AD_Org_ID,IsActive,Created,CreatedBy,Updated,UpdatedBy,ColumnName,Name,PrintName,EntityType,AD_Element_UU) VALUES (1123552,0,0,'Y',TO_TIMESTAMP('2026-02-18 14:31:47','YYYY-MM-DD HH24:MI:SS'),100,TO_TIMESTAMP('2026-02-18 14:31:47','YYYY-MM-DD HH24:MI:SS'),100,'lbr_citycodeexecuted','lbr_citycodeexecuted','lbr_citycodeexecuted','LBRA','ca954073-c67e-4381-a444-08bab2214a80')
;

-- 18 de fev de 2026 14:31:48 BRT
INSERT INTO AD_Column (AD_Column_ID,Version,Name,AD_Table_ID,ColumnName,FieldLength,IsKey,IsParent,IsMandatory,IsTranslated,IsIdentifier,IsEncrypted,AD_Reference_ID,AD_Client_ID,AD_Org_ID,IsActive,Created,CreatedBy,Updated,UpdatedBy,AD_Element_ID,IsUpdateable,IsSelectionColumn,EntityType,IsAlwaysUpdateable,AD_Column_UU,IsToolbarButton) VALUES (1134552,0.0,'lbr_citycodeexecuted',1120799,'lbr_citycodeexecuted',10,'N','N','N','N','N','N',10,0,0,'Y',TO_TIMESTAMP('2026-02-18 14:31:47','YYYY-MM-DD HH24:MI:SS'),100,TO_TIMESTAMP('2026-02-18 14:31:47','YYYY-MM-DD HH24:MI:SS'),100,1123552,'Y','N','LBRA','N','c27df470-78dc-415a-8c19-b1f20a95e801','N')
;

-- 18 de fev de 2026 14:31:48 BRT
INSERT INTO AD_Element (AD_Element_ID,AD_Client_ID,AD_Org_ID,IsActive,Created,CreatedBy,Updated,UpdatedBy,ColumnName,Name,PrintName,EntityType,AD_Element_UU) VALUES (1123553,0,0,'Y',TO_TIMESTAMP('2026-02-18 14:31:48','YYYY-MM-DD HH24:MI:SS'),100,TO_TIMESTAMP('2026-02-18 14:31:48','YYYY-MM-DD HH24:MI:SS'),100,'lbr_citycodetaxdue','lbr_citycodetaxdue','lbr_citycodetaxdue','LBRA','9a957a1c-3353-403e-b650-50be2fe28616')
;

-- 18 de fev de 2026 14:31:48 BRT
INSERT INTO AD_Column (AD_Column_ID,Version,Name,AD_Table_ID,ColumnName,FieldLength,IsKey,IsParent,IsMandatory,IsTranslated,IsIdentifier,IsEncrypted,AD_Reference_ID,AD_Client_ID,AD_Org_ID,IsActive,Created,CreatedBy,Updated,UpdatedBy,AD_Element_ID,IsUpdateable,IsSelectionColumn,EntityType,IsAlwaysUpdateable,AD_Column_UU,IsToolbarButton) VALUES (1134553,0.0,'lbr_citycodetaxdue',1120799,'lbr_citycodetaxdue',10,'N','N','N','N','N','N',10,0,0,'Y',TO_TIMESTAMP('2026-02-18 14:31:48','YYYY-MM-DD HH24:MI:SS'),100,TO_TIMESTAMP('2026-02-18 14:31:48','YYYY-MM-DD HH24:MI:SS'),100,1123553,'Y','N','LBRA','N','ef27f1d6-3b85-47d2-ae8a-f930911ad687','N')
;

-- 18 de fev de 2026 14:31:49 BRT
INSERT INTO AD_Column (AD_Column_ID,Version,Name,AD_Table_ID,ColumnName,FieldLength,IsKey,IsParent,IsMandatory,IsTranslated,IsIdentifier,IsEncrypted,AD_Reference_ID,AD_Reference_Value_ID,AD_Client_ID,AD_Org_ID,IsActive,Created,CreatedBy,Updated,UpdatedBy,AD_Element_ID,IsUpdateable,IsSelectionColumn,EntityType,IsAlwaysUpdateable,AD_Column_UU,IsToolbarButton,FKConstraintType) VALUES (1134554,0.0,'NFe Environment',1120799,'lbr_NFeEnv',1,'N','N','N','N','N','N',17,1100001,0,0,'Y',TO_TIMESTAMP('2026-02-18 14:31:48','YYYY-MM-DD HH24:MI:SS'),100,TO_TIMESTAMP('2026-02-18 14:31:48','YYYY-MM-DD HH24:MI:SS'),100,1100011,'Y','N','LBRA','N','1de56ce6-dfd5-437c-a086-5848a147aa96','N','N')
;

-- 18 de fev de 2026 14:31:49 BRT
INSERT INTO AD_Column (AD_Column_ID,Version,Name,Description,Help,AD_Table_ID,ColumnName,FieldLength,IsKey,IsParent,IsMandatory,IsTranslated,IsIdentifier,IsEncrypted,AD_Reference_ID,AD_Client_ID,AD_Org_ID,IsActive,Created,CreatedBy,Updated,UpdatedBy,AD_Element_ID,IsUpdateable,IsSelectionColumn,EntityType,IsAlwaysUpdateable,AD_Column_UU,IsToolbarButton) VALUES (1134555,0.0,'Processed','The document has been processed','The Processed checkbox indicates that a document has been processed.',1120799,'Processed',1,'N','N','Y','N','N','N',20,0,0,'Y',TO_TIMESTAMP('2026-02-18 14:31:49','YYYY-MM-DD HH24:MI:SS'),100,TO_TIMESTAMP('2026-02-18 14:31:49','YYYY-MM-DD HH24:MI:SS'),100,1047,'Y','N','LBRA','N','0a2302c3-dc42-4831-a75a-556c03a22771','N')
;

-- 18 de fev de 2026 14:31:49 BRT
INSERT INTO AD_Column (AD_Column_ID,Version,Name,AD_Table_ID,ColumnName,DefaultValue,FieldLength,IsKey,IsParent,IsMandatory,IsTranslated,IsIdentifier,IsEncrypted,AD_Reference_ID,AD_Client_ID,AD_Org_ID,IsActive,Created,CreatedBy,Updated,UpdatedBy,AD_Element_ID,IsUpdateable,IsSelectionColumn,EntityType,IsAlwaysUpdateable,AD_Column_UU,IsToolbarButton) VALUES (1134556,0.0,'XML Valid',1120799,'LBR_IsXMLValid','N',1,'N','N','N','N','N','N',20,0,0,'Y',TO_TIMESTAMP('2026-02-18 14:31:49','YYYY-MM-DD HH24:MI:SS'),100,TO_TIMESTAMP('2026-02-18 14:31:49','YYYY-MM-DD HH24:MI:SS'),100,1121802,'Y','N','LBRA','N','63ed3ec7-a2f8-4900-a93f-ab7d067b7859','N')
;

-- 18 de fev de 2026 14:31:50 BRT
INSERT INTO AD_Column (AD_Column_ID,Version,Name,Description,Help,AD_Table_ID,ColumnName,FieldLength,IsKey,IsParent,IsMandatory,IsTranslated,IsIdentifier,IsEncrypted,AD_Reference_ID,AD_Client_ID,AD_Org_ID,IsActive,Created,CreatedBy,Updated,UpdatedBy,AD_Element_ID,IsUpdateable,IsSelectionColumn,EntityType,IsAlwaysUpdateable,AD_Column_UU,IsToolbarButton) VALUES (1134557,0.0,'Sequence','Method of ordering records; lowest number comes first','The Sequence indicates the order of records',1120799,'SeqNo',10,'N','N','N','N','N','N',11,0,0,'Y',TO_TIMESTAMP('2026-02-18 14:31:49','YYYY-MM-DD HH24:MI:SS'),100,TO_TIMESTAMP('2026-02-18 14:31:49','YYYY-MM-DD HH24:MI:SS'),100,566,'Y','N','LBRA','N','67b8a8db-2772-4507-a499-781968b0865e','N')
;

-- 18 de fev de 2026 14:31:50 BRT
INSERT INTO AD_Column (AD_Column_ID,Version,Name,Description,Help,AD_Table_ID,ColumnName,FieldLength,IsKey,IsParent,IsMandatory,IsTranslated,IsIdentifier,IsEncrypted,AD_Reference_ID,AD_Client_ID,AD_Org_ID,IsActive,Created,CreatedBy,Updated,UpdatedBy,AD_Element_ID,IsUpdateable,IsSelectionColumn,EntityType,IsAlwaysUpdateable,AD_Column_UU,IsToolbarButton) VALUES (1134558,0.0,'Document Note','Additional information for a Document','The Document Note is used for recording any additional information regarding this product.',1120799,'DocumentNote',2000,'N','N','N','N','N','N',14,0,0,'Y',TO_TIMESTAMP('2026-02-18 14:31:50','YYYY-MM-DD HH24:MI:SS'),100,TO_TIMESTAMP('2026-02-18 14:31:50','YYYY-MM-DD HH24:MI:SS'),100,868,'N','N','LBRA','N','b04b9ed7-c4dc-4ed2-8708-cc4b2bca1de6','N')
;

-- 18 de fev de 2026 14:31:50 BRT
INSERT INTO AD_Column (AD_Column_ID,Version,Name,Description,Help,AD_Table_ID,ColumnName,FieldLength,IsKey,IsParent,IsMandatory,IsTranslated,IsIdentifier,IsEncrypted,AD_Reference_ID,AD_Client_ID,AD_Org_ID,IsActive,Created,CreatedBy,Updated,UpdatedBy,AD_Element_ID,IsUpdateable,IsSelectionColumn,EntityType,IsAlwaysUpdateable,AD_Column_UU,IsToolbarButton) VALUES (1134559,0.0,'Sales Transaction','This is a Sales Transaction','The Sales Transaction checkbox indicates if this item is a Sales Transaction.',1120799,'IsSOTrx',1,'N','N','N','N','N','N',20,0,0,'Y',TO_TIMESTAMP('2026-02-18 14:31:50','YYYY-MM-DD HH24:MI:SS'),100,TO_TIMESTAMP('2026-02-18 14:31:50','YYYY-MM-DD HH24:MI:SS'),100,1106,'N','N','LBRA','N','151c8fed-bd5e-46eb-a9f3-4dde887c50a6','N')
;

-- 18 de fev de 2026 14:31:51 BRT
INSERT INTO AD_Column (AD_Column_ID,Version,Name,Description,Help,AD_Table_ID,ColumnName,FieldLength,IsKey,IsParent,IsMandatory,IsTranslated,IsIdentifier,IsEncrypted,AD_Reference_ID,AD_Client_ID,AD_Org_ID,IsActive,Created,CreatedBy,Updated,UpdatedBy,AD_Element_ID,IsUpdateable,IsSelectionColumn,EntityType,IsAlwaysUpdateable,AD_Column_UU,SeqNoSelection,IsToolbarButton) VALUES (1134560,0.0,'Description','Optional short description of the record','A description is limited to 255 characters.',1120799,'Description',2000,'N','N','N','N','N','N',10,0,0,'Y',TO_TIMESTAMP('2026-02-18 14:31:50','YYYY-MM-DD HH24:MI:SS'),100,TO_TIMESTAMP('2026-02-18 14:31:50','YYYY-MM-DD HH24:MI:SS'),100,275,'Y','Y','LBRA','N','f79f491b-2a4f-486b-9fbf-9df6f5d1ed65',30,'N')
;

-- 18 de fev de 2026 14:32:25 BRT
UPDATE AD_Element SET ColumnName='LBR_CityCodeExecuted', Name='City Code Executed', PrintName='City Code Executed',Updated=TO_TIMESTAMP('2026-02-18 14:32:25','YYYY-MM-DD HH24:MI:SS'),UpdatedBy=100 WHERE AD_Element_ID=1123552
;

-- 18 de fev de 2026 14:32:25 BRT
UPDATE AD_Column SET ColumnName='LBR_CityCodeExecuted', Name='City Code Executed', Description=NULL, Help=NULL, Placeholder=NULL WHERE AD_Element_ID=1123552
;

-- 18 de fev de 2026 14:32:25 BRT
UPDATE AD_Process_Para SET ColumnName='LBR_CityCodeExecuted', Name='City Code Executed', Description=NULL, Help=NULL, AD_Element_ID=1123552 WHERE UPPER(ColumnName)='LBR_CITYCODEEXECUTED' AND IsCentrallyMaintained='Y' AND AD_Element_ID IS NULL
;

-- 18 de fev de 2026 14:32:25 BRT
UPDATE AD_Process_Para SET ColumnName='LBR_CityCodeExecuted', Name='City Code Executed', Description=NULL, Help=NULL, Placeholder=NULL WHERE AD_Element_ID=1123552 AND IsCentrallyMaintained='Y'
;

-- 18 de fev de 2026 14:32:25 BRT
UPDATE AD_InfoColumn SET ColumnName='LBR_CityCodeExecuted', Name='City Code Executed', Description=NULL, Help=NULL, Placeholder=NULL WHERE AD_Element_ID=1123552 AND IsCentrallyMaintained='Y'
;

-- 18 de fev de 2026 14:32:25 BRT
UPDATE AD_Field SET Name='City Code Executed', Description=NULL, Help=NULL, Placeholder=NULL WHERE AD_Column_ID IN (SELECT AD_Column_ID FROM AD_Column WHERE AD_Element_ID=1123552) AND IsCentrallyMaintained='Y'
;

-- 18 de fev de 2026 14:32:25 BRT
UPDATE AD_PrintFormatItem SET PrintName='City Code Executed', Name='City Code Executed' WHERE IsCentrallyMaintained='Y' AND EXISTS (SELECT * FROM AD_Column c WHERE c.AD_Column_ID=AD_PrintFormatItem.AD_Column_ID AND c.AD_Element_ID=1123552)
;

-- 18 de fev de 2026 14:33:02 BRT
UPDATE AD_Element SET ColumnName='LBR_CityCodeTaxDue', Name='City Code Tax Due', PrintName='City Code Tax Due',Updated=TO_TIMESTAMP('2026-02-18 14:33:02','YYYY-MM-DD HH24:MI:SS'),UpdatedBy=100 WHERE AD_Element_ID=1123553
;

-- 18 de fev de 2026 14:33:02 BRT
UPDATE AD_Column SET ColumnName='LBR_CityCodeTaxDue', Name='City Code Tax Due', Description=NULL, Help=NULL, Placeholder=NULL WHERE AD_Element_ID=1123553
;

-- 18 de fev de 2026 14:33:02 BRT
UPDATE AD_Process_Para SET ColumnName='LBR_CityCodeTaxDue', Name='City Code Tax Due', Description=NULL, Help=NULL, AD_Element_ID=1123553 WHERE UPPER(ColumnName)='LBR_CITYCODETAXDUE' AND IsCentrallyMaintained='Y' AND AD_Element_ID IS NULL
;

-- 18 de fev de 2026 14:33:02 BRT
UPDATE AD_Process_Para SET ColumnName='LBR_CityCodeTaxDue', Name='City Code Tax Due', Description=NULL, Help=NULL, Placeholder=NULL WHERE AD_Element_ID=1123553 AND IsCentrallyMaintained='Y'
;

-- 18 de fev de 2026 14:33:02 BRT
UPDATE AD_InfoColumn SET ColumnName='LBR_CityCodeTaxDue', Name='City Code Tax Due', Description=NULL, Help=NULL, Placeholder=NULL WHERE AD_Element_ID=1123553 AND IsCentrallyMaintained='Y'
;

-- 18 de fev de 2026 14:33:02 BRT
UPDATE AD_Field SET Name='City Code Tax Due', Description=NULL, Help=NULL, Placeholder=NULL WHERE AD_Column_ID IN (SELECT AD_Column_ID FROM AD_Column WHERE AD_Element_ID=1123553) AND IsCentrallyMaintained='Y'
;

-- 18 de fev de 2026 14:33:02 BRT
UPDATE AD_PrintFormatItem SET PrintName='City Code Tax Due', Name='City Code Tax Due' WHERE IsCentrallyMaintained='Y' AND EXISTS (SELECT * FROM AD_Column c WHERE c.AD_Column_ID=AD_PrintFormatItem.AD_Column_ID AND c.AD_Element_ID=1123553)
;

-- 18 de fev de 2026 14:33:42 BRT
UPDATE AD_Element SET ColumnName='LBR_CityServiceCode', Name='Service Code (City)', PrintName='Service Code (City)',Updated=TO_TIMESTAMP('2026-02-18 14:33:42','YYYY-MM-DD HH24:MI:SS'),UpdatedBy=100 WHERE AD_Element_ID=1123551
;

-- 18 de fev de 2026 14:33:42 BRT
UPDATE AD_Column SET ColumnName='LBR_CityServiceCode', Name='Service Code (City)', Description=NULL, Help=NULL, Placeholder=NULL WHERE AD_Element_ID=1123551
;

-- 18 de fev de 2026 14:33:42 BRT
UPDATE AD_Process_Para SET ColumnName='LBR_CityServiceCode', Name='Service Code (City)', Description=NULL, Help=NULL, AD_Element_ID=1123551 WHERE UPPER(ColumnName)='LBR_CITYSERVICECODE' AND IsCentrallyMaintained='Y' AND AD_Element_ID IS NULL
;

-- 18 de fev de 2026 14:33:42 BRT
UPDATE AD_Process_Para SET ColumnName='LBR_CityServiceCode', Name='Service Code (City)', Description=NULL, Help=NULL, Placeholder=NULL WHERE AD_Element_ID=1123551 AND IsCentrallyMaintained='Y'
;

-- 18 de fev de 2026 14:33:42 BRT
UPDATE AD_InfoColumn SET ColumnName='LBR_CityServiceCode', Name='Service Code (City)', Description=NULL, Help=NULL, Placeholder=NULL WHERE AD_Element_ID=1123551 AND IsCentrallyMaintained='Y'
;

-- 18 de fev de 2026 14:33:42 BRT
UPDATE AD_Field SET Name='Service Code (City)', Description=NULL, Help=NULL, Placeholder=NULL WHERE AD_Column_ID IN (SELECT AD_Column_ID FROM AD_Column WHERE AD_Element_ID=1123551) AND IsCentrallyMaintained='Y'
;

-- 18 de fev de 2026 14:33:42 BRT
UPDATE AD_PrintFormatItem SET PrintName='Service Code (City)', Name='Service Code (City)' WHERE IsCentrallyMaintained='Y' AND EXISTS (SELECT * FROM AD_Column c WHERE c.AD_Column_ID=AD_PrintFormatItem.AD_Column_ID AND c.AD_Element_ID=1123551)
;

-- 18 de fev de 2026 14:34:24 BRT
UPDATE AD_Element SET ColumnName='LBR_DPSKey', Name='DPS Key', PrintName='DPS Key',Updated=TO_TIMESTAMP('2026-02-18 14:34:24','YYYY-MM-DD HH24:MI:SS'),UpdatedBy=100 WHERE AD_Element_ID=1123549
;

-- 18 de fev de 2026 14:34:24 BRT
UPDATE AD_Column SET ColumnName='LBR_DPSKey', Name='DPS Key', Description=NULL, Help=NULL, Placeholder=NULL WHERE AD_Element_ID=1123549
;

-- 18 de fev de 2026 14:34:24 BRT
UPDATE AD_Process_Para SET ColumnName='LBR_DPSKey', Name='DPS Key', Description=NULL, Help=NULL, AD_Element_ID=1123549 WHERE UPPER(ColumnName)='LBR_DPSKEY' AND IsCentrallyMaintained='Y' AND AD_Element_ID IS NULL
;

-- 18 de fev de 2026 14:34:24 BRT
UPDATE AD_Process_Para SET ColumnName='LBR_DPSKey', Name='DPS Key', Description=NULL, Help=NULL, Placeholder=NULL WHERE AD_Element_ID=1123549 AND IsCentrallyMaintained='Y'
;

-- 18 de fev de 2026 14:34:24 BRT
UPDATE AD_InfoColumn SET ColumnName='LBR_DPSKey', Name='DPS Key', Description=NULL, Help=NULL, Placeholder=NULL WHERE AD_Element_ID=1123549 AND IsCentrallyMaintained='Y'
;

-- 18 de fev de 2026 14:34:24 BRT
UPDATE AD_Field SET Name='DPS Key', Description=NULL, Help=NULL, Placeholder=NULL WHERE AD_Column_ID IN (SELECT AD_Column_ID FROM AD_Column WHERE AD_Element_ID=1123549) AND IsCentrallyMaintained='Y'
;

-- 18 de fev de 2026 14:34:24 BRT
UPDATE AD_PrintFormatItem SET PrintName='DPS Key', Name='DPS Key' WHERE IsCentrallyMaintained='Y' AND EXISTS (SELECT * FROM AD_Column c WHERE c.AD_Column_ID=AD_PrintFormatItem.AD_Column_ID AND c.AD_Element_ID=1123549)
;

-- 18 de fev de 2026 14:35:20 BRT
UPDATE AD_Element SET ColumnName='LBR_nDFSe', Name='DFS-e Number', PrintName='DFS-e No.',Updated=TO_TIMESTAMP('2026-02-18 14:35:20','YYYY-MM-DD HH24:MI:SS'),UpdatedBy=100 WHERE AD_Element_ID=1123550
;

-- 18 de fev de 2026 14:35:20 BRT
UPDATE AD_Column SET ColumnName='LBR_nDFSe', Name='DFS-e Number', Description=NULL, Help=NULL, Placeholder=NULL WHERE AD_Element_ID=1123550
;

-- 18 de fev de 2026 14:35:20 BRT
UPDATE AD_Process_Para SET ColumnName='LBR_nDFSe', Name='DFS-e Number', Description=NULL, Help=NULL, AD_Element_ID=1123550 WHERE UPPER(ColumnName)='LBR_NDFSE' AND IsCentrallyMaintained='Y' AND AD_Element_ID IS NULL
;

-- 18 de fev de 2026 14:35:20 BRT
UPDATE AD_Process_Para SET ColumnName='LBR_nDFSe', Name='DFS-e Number', Description=NULL, Help=NULL, Placeholder=NULL WHERE AD_Element_ID=1123550 AND IsCentrallyMaintained='Y'
;

-- 18 de fev de 2026 14:35:20 BRT
UPDATE AD_InfoColumn SET ColumnName='LBR_nDFSe', Name='DFS-e Number', Description=NULL, Help=NULL, Placeholder=NULL WHERE AD_Element_ID=1123550 AND IsCentrallyMaintained='Y'
;

-- 18 de fev de 2026 14:35:20 BRT
UPDATE AD_Field SET Name='DFS-e Number', Description=NULL, Help=NULL, Placeholder=NULL WHERE AD_Column_ID IN (SELECT AD_Column_ID FROM AD_Column WHERE AD_Element_ID=1123550) AND IsCentrallyMaintained='Y'
;

-- 18 de fev de 2026 14:35:20 BRT
UPDATE AD_PrintFormatItem SET PrintName='DFS-e No.', Name='DFS-e Number' WHERE IsCentrallyMaintained='Y' AND EXISTS (SELECT * FROM AD_Column c WHERE c.AD_Column_ID=AD_PrintFormatItem.AD_Column_ID AND c.AD_Element_ID=1123550)
;

-- 18 de fev de 2026 14:35:47 BRT
UPDATE AD_Element SET ColumnName='LBR_NFSeKey', Name='NFSe Key', PrintName='NFSe Key',Updated=TO_TIMESTAMP('2026-02-18 14:35:47','YYYY-MM-DD HH24:MI:SS'),UpdatedBy=100 WHERE AD_Element_ID=1123548
;

-- 18 de fev de 2026 14:35:47 BRT
UPDATE AD_Column SET ColumnName='LBR_NFSeKey', Name='NFSe Key', Description=NULL, Help=NULL, Placeholder=NULL WHERE AD_Element_ID=1123548
;

-- 18 de fev de 2026 14:35:47 BRT
UPDATE AD_Process_Para SET ColumnName='LBR_NFSeKey', Name='NFSe Key', Description=NULL, Help=NULL, AD_Element_ID=1123548 WHERE UPPER(ColumnName)='LBR_NFSEKEY' AND IsCentrallyMaintained='Y' AND AD_Element_ID IS NULL
;

-- 18 de fev de 2026 14:35:47 BRT
UPDATE AD_Process_Para SET ColumnName='LBR_NFSeKey', Name='NFSe Key', Description=NULL, Help=NULL, Placeholder=NULL WHERE AD_Element_ID=1123548 AND IsCentrallyMaintained='Y'
;

-- 18 de fev de 2026 14:35:47 BRT
UPDATE AD_InfoColumn SET ColumnName='LBR_NFSeKey', Name='NFSe Key', Description=NULL, Help=NULL, Placeholder=NULL WHERE AD_Element_ID=1123548 AND IsCentrallyMaintained='Y'
;

-- 18 de fev de 2026 14:35:47 BRT
UPDATE AD_Field SET Name='NFSe Key', Description=NULL, Help=NULL, Placeholder=NULL WHERE AD_Column_ID IN (SELECT AD_Column_ID FROM AD_Column WHERE AD_Element_ID=1123548) AND IsCentrallyMaintained='Y'
;

-- 18 de fev de 2026 14:35:47 BRT
UPDATE AD_PrintFormatItem SET PrintName='NFSe Key', Name='NFSe Key' WHERE IsCentrallyMaintained='Y' AND EXISTS (SELECT * FROM AD_Column c WHERE c.AD_Column_ID=AD_PrintFormatItem.AD_Column_ID AND c.AD_Element_ID=1123548)
;

-- 18 de fev de 2026 14:36:27 BRT
INSERT INTO AD_Window (AD_Window_ID,Name,AD_Client_ID,AD_Org_ID,IsActive,Created,CreatedBy,Updated,UpdatedBy,WindowType,Processing,EntityType,IsSOTrx,IsDefault,WinHeight,WinWidth,IsBetaFunctionality,AD_Window_UU) VALUES (1120194,'NFS-e DF-e Type',0,0,'Y',TO_TIMESTAMP('2026-02-18 14:36:27','YYYY-MM-DD HH24:MI:SS'),100,TO_TIMESTAMP('2026-02-18 14:36:27','YYYY-MM-DD HH24:MI:SS'),100,'M','N','U','Y','N',0,0,'N','00db4da5-7068-4d48-8f49-c2cea71f8bd8')
;

-- 18 de fev de 2026 14:37:01 BRT
INSERT INTO AD_Tab (AD_Tab_ID,Name,AD_Window_ID,SeqNo,IsSingleRow,AD_Table_ID,AD_Client_ID,AD_Org_ID,IsActive,Created,CreatedBy,Updated,UpdatedBy,HasTree,IsInfoTab,IsTranslationTab,IsReadOnly,Processing,ImportFields,TabLevel,IsSortTab,EntityType,IsInsertRecord,IsAdvancedTab,AD_Tab_UU,TreeDisplayedOn) VALUES (1120550,'NFS-e DF-e Type',1120194,10,'Y',1120797,0,0,'Y',TO_TIMESTAMP('2026-02-18 14:37:01','YYYY-MM-DD HH24:MI:SS'),100,TO_TIMESTAMP('2026-02-18 14:37:01','YYYY-MM-DD HH24:MI:SS'),100,'N','N','N','N','N','N',0,'N','LBRA','Y','N','49eb6a8b-a6de-4bba-a047-068671efbf87','B')
;

-- 18 de fev de 2026 14:37:25 BRT
UPDATE AD_Window SET Name='NFS-e DF-e Config',Updated=TO_TIMESTAMP('2026-02-18 14:37:25','YYYY-MM-DD HH24:MI:SS'),UpdatedBy=100 WHERE AD_Window_ID=1120194
;

-- 18 de fev de 2026 14:37:40 BRT
UPDATE AD_Tab SET Name='Client', AD_Table_ID=112,Updated=TO_TIMESTAMP('2026-02-18 14:37:40','YYYY-MM-DD HH24:MI:SS'),UpdatedBy=100 WHERE AD_Tab_ID=1120550
;

-- 18 de fev de 2026 14:37:43 BRT
UPDATE AD_Tab SET IsReadOnly='Y', IsInsertRecord='N',Updated=TO_TIMESTAMP('2026-02-18 14:37:43','YYYY-MM-DD HH24:MI:SS'),UpdatedBy=100 WHERE AD_Tab_ID=1120550
;

-- 18 de fev de 2026 14:39:37 BRT
INSERT INTO AD_Tab (AD_Tab_ID,Name,AD_Window_ID,SeqNo,IsSingleRow,AD_Table_ID,AD_Client_ID,AD_Org_ID,IsActive,Created,CreatedBy,Updated,UpdatedBy,HasTree,IsInfoTab,IsTranslationTab,IsReadOnly,AD_Column_ID,Processing,ImportFields,TabLevel,IsSortTab,EntityType,IsInsertRecord,IsAdvancedTab,AD_Tab_UU,TreeDisplayedOn) VALUES (1120551,'NFS-e DF-e Type',1120194,20,'Y',1120797,0,0,'Y',TO_TIMESTAMP('2026-02-18 14:39:37','YYYY-MM-DD HH24:MI:SS'),100,TO_TIMESTAMP('2026-02-18 14:39:37','YYYY-MM-DD HH24:MI:SS'),100,'N','N','N','N',1134509,'N','N',1,'N','LBRA','Y','N','3e14dafa-0954-4fb6-8c7d-c644b87ed53c','B')
;

-- 18 de fev de 2026 14:40:25 BRT
INSERT INTO AD_Field (AD_Field_ID,Name,Description,Help,AD_Tab_ID,AD_Column_ID,IsDisplayed,DisplayLength,SeqNo,IsSameLine,IsHeading,IsFieldOnly,IsEncrypted,AD_Client_ID,AD_Org_ID,IsActive,Created,CreatedBy,Updated,UpdatedBy,IsReadOnly,IsCentrallyMaintained,EntityType,AD_Field_UU,IsDisplayedGrid,ColumnSpan) VALUES (1132394,'Client','Client/Tenant for this installation.','A Client is a company or a legal entity. You cannot share data between Clients. Tenant is a synonym for Client.',1120551,1134509,'Y',10,10,'N','N','N','N',0,0,'Y',TO_TIMESTAMP('2026-02-18 14:40:24','YYYY-MM-DD HH24:MI:SS'),100,TO_TIMESTAMP('2026-02-18 14:40:24','YYYY-MM-DD HH24:MI:SS'),100,'N','Y','LBRA','0983fa83-fdd2-4a9d-a7de-cf2bcf1bb72f','N',2)
;

-- 18 de fev de 2026 14:40:25 BRT
INSERT INTO AD_Field (AD_Field_ID,Name,Description,Help,AD_Tab_ID,AD_Column_ID,IsDisplayed,DisplayLength,SeqNo,IsSameLine,IsHeading,IsFieldOnly,IsEncrypted,AD_Client_ID,AD_Org_ID,IsActive,Created,CreatedBy,Updated,UpdatedBy,IsReadOnly,IsCentrallyMaintained,EntityType,AD_Field_UU,IsAllowCopy,IsDisplayedGrid,SeqNoGrid,XPosition,ColumnSpan) VALUES (1132395,'Organization','Organizational entity within client','An organization is a unit of your client or legal entity - examples are store, department. You can share data between organizations.',1120551,1134510,'Y',10,20,'N','N','N','N',0,0,'Y',TO_TIMESTAMP('2026-02-18 14:40:25','YYYY-MM-DD HH24:MI:SS'),100,TO_TIMESTAMP('2026-02-18 14:40:25','YYYY-MM-DD HH24:MI:SS'),100,'N','Y','LBRA','ff0dfbde-c5de-4292-bf28-51bb8c1d1ac4','Y','Y',10,4,2)
;

-- 18 de fev de 2026 14:40:26 BRT
INSERT INTO AD_Field (AD_Field_ID,Name,Description,Help,AD_Tab_ID,AD_Column_ID,IsDisplayed,DisplayLength,SeqNo,IsSameLine,IsHeading,IsFieldOnly,IsEncrypted,AD_Client_ID,AD_Org_ID,IsActive,Created,CreatedBy,Updated,UpdatedBy,IsReadOnly,IsCentrallyMaintained,EntityType,AD_Field_UU,IsDisplayedGrid,SeqNoGrid,ColumnSpan) VALUES (1132396,'Name','Alphanumeric identifier of the entity','The name of an entity (record) is used as an default search option in addition to the search key. The name is up to 60 characters in length.',1120551,1134516,'Y',120,30,'N','N','N','N',0,0,'Y',TO_TIMESTAMP('2026-02-18 14:40:25','YYYY-MM-DD HH24:MI:SS'),100,TO_TIMESTAMP('2026-02-18 14:40:25','YYYY-MM-DD HH24:MI:SS'),100,'N','Y','LBRA','0fba2da1-2cba-4144-acba-c790e75f7243','Y',20,5)
;

-- 18 de fev de 2026 14:40:26 BRT
INSERT INTO AD_Field (AD_Field_ID,Name,AD_Tab_ID,AD_Column_ID,IsDisplayed,DisplayLength,IsSameLine,IsHeading,IsFieldOnly,IsEncrypted,AD_Client_ID,AD_Org_ID,IsActive,Created,CreatedBy,Updated,UpdatedBy,IsReadOnly,IsCentrallyMaintained,EntityType,AD_Field_UU,IsDisplayedGrid,ColumnSpan) VALUES (1132397,'NFS-e DF-e Type',1120551,1134507,'N',10,'N','N','N','N',0,0,'Y',TO_TIMESTAMP('2026-02-18 14:40:26','YYYY-MM-DD HH24:MI:SS'),100,TO_TIMESTAMP('2026-02-18 14:40:26','YYYY-MM-DD HH24:MI:SS'),100,'N','Y','LBRA','b068238d-8ab2-4b9a-ac3a-8f7c860dafca','N',2)
;

-- 18 de fev de 2026 14:40:26 BRT
INSERT INTO AD_Field (AD_Field_ID,Name,AD_Tab_ID,AD_Column_ID,IsDisplayed,DisplayLength,IsSameLine,IsHeading,IsFieldOnly,IsEncrypted,AD_Client_ID,AD_Org_ID,IsActive,Created,CreatedBy,Updated,UpdatedBy,IsReadOnly,IsCentrallyMaintained,EntityType,AD_Field_UU,IsDisplayedGrid,ColumnSpan) VALUES (1132398,'LBR_NFSeDFeType_UU',1120551,1134508,'N',36,'N','N','N','N',0,0,'Y',TO_TIMESTAMP('2026-02-18 14:40:26','YYYY-MM-DD HH24:MI:SS'),100,TO_TIMESTAMP('2026-02-18 14:40:26','YYYY-MM-DD HH24:MI:SS'),100,'N','Y','LBRA','d165dfd6-a87d-4e49-b0fd-c911474e0a48','N',2)
;

-- 18 de fev de 2026 14:40:26 BRT
INSERT INTO AD_Field (AD_Field_ID,Name,Description,Help,AD_Tab_ID,AD_Column_ID,IsDisplayed,DisplayLength,SeqNo,IsSameLine,IsHeading,IsFieldOnly,IsEncrypted,AD_Client_ID,AD_Org_ID,IsActive,Created,CreatedBy,Updated,UpdatedBy,IsReadOnly,IsCentrallyMaintained,EntityType,AD_Field_UU,IsDisplayedGrid,SeqNoGrid,XPosition,ColumnSpan) VALUES (1132399,'Active','The record is active in the system','There are two methods of making records unavailable in the system: One is to delete the record, the other is to de-activate the record. A de-activated record is not available for selection, but available for reports.
There are two reasons for de-activating and not deleting records:
(1) The system requires the record for audit purposes.
(2) The record is referenced by other records. E.g., you cannot delete a Business Partner, if there are invoices for this partner record existing. You de-activate the Business Partner and prevent that this record is used for future entries.',1120551,1134511,'Y',1,40,'N','N','N','N',0,0,'Y',TO_TIMESTAMP('2026-02-18 14:40:26','YYYY-MM-DD HH24:MI:SS'),100,TO_TIMESTAMP('2026-02-18 14:40:26','YYYY-MM-DD HH24:MI:SS'),100,'N','Y','LBRA','471cdb8e-470f-42c1-a0e1-f75ac8a7c644','Y',30,2,2)
;

-- 18 de fev de 2026 14:40:37 BRT
UPDATE AD_Field SET SeqNo=0, AD_Reference_Value_ID=NULL, AD_Val_Rule_ID=NULL, IsToolbarButton=NULL,Updated=TO_TIMESTAMP('2026-02-18 14:40:37','YYYY-MM-DD HH24:MI:SS'),UpdatedBy=100 WHERE AD_Field_ID=1132398
;

-- 18 de fev de 2026 14:40:37 BRT
UPDATE AD_Field SET SeqNo=0, AD_Reference_Value_ID=NULL, AD_Val_Rule_ID=NULL, IsToolbarButton=NULL,Updated=TO_TIMESTAMP('2026-02-18 14:40:37','YYYY-MM-DD HH24:MI:SS'),UpdatedBy=100 WHERE AD_Field_ID=1132397
;

-- 18 de fev de 2026 14:40:57 BRT
INSERT INTO AD_Tab (AD_Tab_ID,Name,AD_Window_ID,SeqNo,IsSingleRow,AD_Table_ID,AD_Client_ID,AD_Org_ID,IsActive,Created,CreatedBy,Updated,UpdatedBy,HasTree,IsInfoTab,IsTranslationTab,IsReadOnly,Processing,ImportFields,TabLevel,IsSortTab,EntityType,IsInsertRecord,IsAdvancedTab,AD_Tab_UU,TreeDisplayedOn) VALUES (1120552,'NFS-e DF-e Event Type',1120194,30,'Y',1120798,0,0,'Y',TO_TIMESTAMP('2026-02-18 14:40:57','YYYY-MM-DD HH24:MI:SS'),100,TO_TIMESTAMP('2026-02-18 14:40:57','YYYY-MM-DD HH24:MI:SS'),100,'N','N','N','N','N','N',1,'N','LBRA','Y','N','14b4b19a-a905-465d-b3f9-920269faf428','B')
;

-- 18 de fev de 2026 14:41:02 BRT
INSERT INTO AD_Field (AD_Field_ID,Name,Description,Help,AD_Tab_ID,AD_Column_ID,IsDisplayed,DisplayLength,SeqNo,IsSameLine,IsHeading,IsFieldOnly,IsEncrypted,AD_Client_ID,AD_Org_ID,IsActive,Created,CreatedBy,Updated,UpdatedBy,IsReadOnly,IsCentrallyMaintained,EntityType,AD_Field_UU,IsDisplayedGrid,ColumnSpan) VALUES (1132400,'Client','Client/Tenant for this installation.','A Client is a company or a legal entity. You cannot share data between Clients. Tenant is a synonym for Client.',1120552,1134519,'Y',10,10,'N','N','N','N',0,0,'Y',TO_TIMESTAMP('2026-02-18 14:41:02','YYYY-MM-DD HH24:MI:SS'),100,TO_TIMESTAMP('2026-02-18 14:41:02','YYYY-MM-DD HH24:MI:SS'),100,'N','Y','LBRA','5fc31c1c-33e4-4658-ae10-b2e8fcd4979a','N',2)
;

-- 18 de fev de 2026 14:41:03 BRT
INSERT INTO AD_Field (AD_Field_ID,Name,Description,Help,AD_Tab_ID,AD_Column_ID,IsDisplayed,DisplayLength,SeqNo,IsSameLine,IsHeading,IsFieldOnly,IsEncrypted,AD_Client_ID,AD_Org_ID,IsActive,Created,CreatedBy,Updated,UpdatedBy,IsReadOnly,IsCentrallyMaintained,EntityType,AD_Field_UU,IsAllowCopy,IsDisplayedGrid,SeqNoGrid,XPosition,ColumnSpan) VALUES (1132401,'Organization','Organizational entity within client','An organization is a unit of your client or legal entity - examples are store, department. You can share data between organizations.',1120552,1134520,'Y',10,20,'N','N','N','N',0,0,'Y',TO_TIMESTAMP('2026-02-18 14:41:02','YYYY-MM-DD HH24:MI:SS'),100,TO_TIMESTAMP('2026-02-18 14:41:02','YYYY-MM-DD HH24:MI:SS'),100,'N','Y','LBRA','cb3d4c9b-1b38-4596-a0d4-ecb2c679fe78','Y','Y',10,4,2)
;

-- 18 de fev de 2026 14:41:03 BRT
INSERT INTO AD_Field (AD_Field_ID,Name,Description,Help,AD_Tab_ID,AD_Column_ID,IsDisplayed,DisplayLength,SeqNo,IsSameLine,IsHeading,IsFieldOnly,IsEncrypted,AD_Client_ID,AD_Org_ID,IsActive,Created,CreatedBy,Updated,UpdatedBy,IsReadOnly,IsCentrallyMaintained,EntityType,AD_Field_UU,IsDisplayedGrid,SeqNoGrid,ColumnSpan) VALUES (1132402,'Name','Alphanumeric identifier of the entity','The name of an entity (record) is used as an default search option in addition to the search key. The name is up to 60 characters in length.',1120552,1134526,'Y',120,30,'N','N','N','N',0,0,'Y',TO_TIMESTAMP('2026-02-18 14:41:03','YYYY-MM-DD HH24:MI:SS'),100,TO_TIMESTAMP('2026-02-18 14:41:03','YYYY-MM-DD HH24:MI:SS'),100,'N','Y','LBRA','8384a094-c029-4d3a-b456-131e3d344dcf','Y',20,5)
;

-- 18 de fev de 2026 14:41:03 BRT
INSERT INTO AD_Field (AD_Field_ID,Name,AD_Tab_ID,AD_Column_ID,IsDisplayed,DisplayLength,IsSameLine,IsHeading,IsFieldOnly,IsEncrypted,AD_Client_ID,AD_Org_ID,IsActive,Created,CreatedBy,Updated,UpdatedBy,IsReadOnly,IsCentrallyMaintained,EntityType,AD_Field_UU,IsDisplayedGrid,ColumnSpan) VALUES (1132403,'NFS-e DF-e Event Type',1120552,1134517,'N',10,'N','N','N','N',0,0,'Y',TO_TIMESTAMP('2026-02-18 14:41:03','YYYY-MM-DD HH24:MI:SS'),100,TO_TIMESTAMP('2026-02-18 14:41:03','YYYY-MM-DD HH24:MI:SS'),100,'N','Y','LBRA','659e23df-66fe-4c01-8018-e2056d633e6c','N',2)
;

-- 18 de fev de 2026 14:41:04 BRT
INSERT INTO AD_Field (AD_Field_ID,Name,AD_Tab_ID,AD_Column_ID,IsDisplayed,DisplayLength,IsSameLine,IsHeading,IsFieldOnly,IsEncrypted,AD_Client_ID,AD_Org_ID,IsActive,Created,CreatedBy,Updated,UpdatedBy,IsReadOnly,IsCentrallyMaintained,EntityType,AD_Field_UU,IsDisplayedGrid,ColumnSpan) VALUES (1132404,'LBR_NFSeDFeEvtType_UU',1120552,1134518,'N',36,'N','N','N','N',0,0,'Y',TO_TIMESTAMP('2026-02-18 14:41:03','YYYY-MM-DD HH24:MI:SS'),100,TO_TIMESTAMP('2026-02-18 14:41:03','YYYY-MM-DD HH24:MI:SS'),100,'N','Y','LBRA','9790c668-632e-47dd-81de-00b779b9817d','N',2)
;

-- 18 de fev de 2026 14:41:04 BRT
INSERT INTO AD_Field (AD_Field_ID,Name,Description,Help,AD_Tab_ID,AD_Column_ID,IsDisplayed,DisplayLength,SeqNo,IsSameLine,IsHeading,IsFieldOnly,IsEncrypted,AD_Client_ID,AD_Org_ID,IsActive,Created,CreatedBy,Updated,UpdatedBy,IsReadOnly,IsCentrallyMaintained,EntityType,AD_Field_UU,IsDisplayedGrid,SeqNoGrid,XPosition,ColumnSpan) VALUES (1132405,'Active','The record is active in the system','There are two methods of making records unavailable in the system: One is to delete the record, the other is to de-activate the record. A de-activated record is not available for selection, but available for reports.
There are two reasons for de-activating and not deleting records:
(1) The system requires the record for audit purposes.
(2) The record is referenced by other records. E.g., you cannot delete a Business Partner, if there are invoices for this partner record existing. You de-activate the Business Partner and prevent that this record is used for future entries.',1120552,1134521,'Y',1,40,'N','N','N','N',0,0,'Y',TO_TIMESTAMP('2026-02-18 14:41:04','YYYY-MM-DD HH24:MI:SS'),100,TO_TIMESTAMP('2026-02-18 14:41:04','YYYY-MM-DD HH24:MI:SS'),100,'N','Y','LBRA','1329668a-4fa6-4685-9827-846d9af2bcd4','Y',30,2,2)
;

-- 18 de fev de 2026 14:41:08 BRT
UPDATE AD_Tab SET AD_Column_ID=1134519,Updated=TO_TIMESTAMP('2026-02-18 14:41:08','YYYY-MM-DD HH24:MI:SS'),UpdatedBy=100 WHERE AD_Tab_ID=1120552
;

-- 18 de fev de 2026 14:41:27 BRT
UPDATE AD_Column SET DefaultValue='0', IsAllowCopy='N',Updated=TO_TIMESTAMP('2026-02-18 14:41:27','YYYY-MM-DD HH24:MI:SS'),UpdatedBy=100 WHERE AD_Column_ID=1134510
;

-- 18 de fev de 2026 14:41:28 BRT
INSERT INTO t_alter_column values('lbr_nfsedfetype','AD_Org_ID','NUMERIC(10)',null,'0')
;

-- 18 de fev de 2026 14:41:28 BRT
UPDATE LBR_NFSeDFeType SET AD_Org_ID=0 WHERE AD_Org_ID IS NULL
;

-- 18 de fev de 2026 14:41:40 BRT
UPDATE AD_Column SET DefaultValue='0', IsAllowCopy='N',Updated=TO_TIMESTAMP('2026-02-18 14:41:40','YYYY-MM-DD HH24:MI:SS'),UpdatedBy=100 WHERE AD_Column_ID=1134520
;

-- 18 de fev de 2026 14:41:41 BRT
INSERT INTO t_alter_column values('lbr_nfsedfeevttype','AD_Org_ID','NUMERIC(10)',null,'0')
;

-- 18 de fev de 2026 14:41:41 BRT
UPDATE LBR_NFSeDFeEvtType SET AD_Org_ID=0 WHERE AD_Org_ID IS NULL
;

-- 18 de fev de 2026 14:42:48 BRT
UPDATE AD_Table SET EntityType='LBRA',Updated=TO_TIMESTAMP('2026-02-18 14:42:48','YYYY-MM-DD HH24:MI:SS'),UpdatedBy=100 WHERE AD_Table_ID=1120798
;

-- 18 de fev de 2026 14:59:46 BRT
INSERT INTO AD_Menu (AD_Menu_ID,Name,"action",AD_Window_ID,AD_Client_ID,AD_Org_ID,IsActive,Created,CreatedBy,Updated,UpdatedBy,IsSummary,IsSOTrx,IsReadOnly,EntityType,IsCentrallyMaintained,AD_Menu_UU) VALUES (1120458,'Configurações da DF-e (NFS-e)','W',1120194,0,0,'Y',TO_TIMESTAMP('2026-02-18 14:59:46','YYYY-MM-DD HH24:MI:SS'),100,TO_TIMESTAMP('2026-02-18 14:59:46','YYYY-MM-DD HH24:MI:SS'),100,'N','Y','N','LBRA','Y','25298289-6c26-419c-b87e-7e0ebec2fb19')
;

-- 18 de fev de 2026 14:59:46 BRT
INSERT INTO AD_TreeNodeMM (AD_Client_ID,AD_Org_ID, IsActive,Created,CreatedBy,Updated,UpdatedBy, AD_Tree_ID, Node_ID, Parent_ID, SeqNo, AD_TreeNodeMM_UU) SELECT t.AD_Client_ID, 0, 'Y', statement_timestamp(), 100, statement_timestamp(), 100,t.AD_Tree_ID, 1120458, 0, 999, Generate_UUID() FROM AD_Tree t WHERE t.AD_Client_ID=0 AND t.IsActive='Y' AND t.IsAllNodes='Y' AND t.TreeType='MM' AND NOT EXISTS (SELECT * FROM AD_TreeNodeMM e WHERE e.AD_Tree_ID=t.AD_Tree_ID AND Node_ID=1120458)
;

-- 18 de fev de 2026 14:59:55 BRT
UPDATE AD_TreeNodeMM SET Parent_ID=0, SeqNo=0, Updated=statement_timestamp() WHERE AD_Tree_ID=10 AND Node_ID=218
;

-- 18 de fev de 2026 14:59:55 BRT
UPDATE AD_TreeNodeMM SET Parent_ID=0, SeqNo=1, Updated=statement_timestamp() WHERE AD_Tree_ID=10 AND Node_ID=153
;

-- 18 de fev de 2026 14:59:55 BRT
UPDATE AD_TreeNodeMM SET Parent_ID=0, SeqNo=2, Updated=statement_timestamp() WHERE AD_Tree_ID=10 AND Node_ID=263
;

-- 18 de fev de 2026 14:59:55 BRT
UPDATE AD_TreeNodeMM SET Parent_ID=0, SeqNo=3, Updated=statement_timestamp() WHERE AD_Tree_ID=10 AND Node_ID=166
;

-- 18 de fev de 2026 14:59:55 BRT
UPDATE AD_TreeNodeMM SET Parent_ID=0, SeqNo=4, Updated=statement_timestamp() WHERE AD_Tree_ID=10 AND Node_ID=203
;

-- 18 de fev de 2026 14:59:55 BRT
UPDATE AD_TreeNodeMM SET Parent_ID=0, SeqNo=5, Updated=statement_timestamp() WHERE AD_Tree_ID=10 AND Node_ID=53242
;

-- 18 de fev de 2026 14:59:55 BRT
UPDATE AD_TreeNodeMM SET Parent_ID=0, SeqNo=6, Updated=statement_timestamp() WHERE AD_Tree_ID=10 AND Node_ID=1120359
;

-- 18 de fev de 2026 14:59:55 BRT
UPDATE AD_TreeNodeMM SET Parent_ID=0, SeqNo=7, Updated=statement_timestamp() WHERE AD_Tree_ID=10 AND Node_ID=236
;

-- 18 de fev de 2026 14:59:55 BRT
UPDATE AD_TreeNodeMM SET Parent_ID=0, SeqNo=8, Updated=statement_timestamp() WHERE AD_Tree_ID=10 AND Node_ID=183
;

-- 18 de fev de 2026 14:59:55 BRT
UPDATE AD_TreeNodeMM SET Parent_ID=0, SeqNo=9, Updated=statement_timestamp() WHERE AD_Tree_ID=10 AND Node_ID=160
;

-- 18 de fev de 2026 14:59:55 BRT
UPDATE AD_TreeNodeMM SET Parent_ID=0, SeqNo=10, Updated=statement_timestamp() WHERE AD_Tree_ID=10 AND Node_ID=278
;

-- 18 de fev de 2026 14:59:55 BRT
UPDATE AD_TreeNodeMM SET Parent_ID=0, SeqNo=11, Updated=statement_timestamp() WHERE AD_Tree_ID=10 AND Node_ID=345
;

-- 18 de fev de 2026 14:59:55 BRT
UPDATE AD_TreeNodeMM SET Parent_ID=0, SeqNo=12, Updated=statement_timestamp() WHERE AD_Tree_ID=10 AND Node_ID=53296
;

-- 18 de fev de 2026 14:59:55 BRT
UPDATE AD_TreeNodeMM SET Parent_ID=0, SeqNo=13, Updated=statement_timestamp() WHERE AD_Tree_ID=10 AND Node_ID=53014
;

-- 18 de fev de 2026 14:59:55 BRT
UPDATE AD_TreeNodeMM SET Parent_ID=0, SeqNo=14, Updated=statement_timestamp() WHERE AD_Tree_ID=10 AND Node_ID=53108
;

-- 18 de fev de 2026 14:59:55 BRT
UPDATE AD_TreeNodeMM SET Parent_ID=0, SeqNo=15, Updated=statement_timestamp() WHERE AD_Tree_ID=10 AND Node_ID=1000000
;

-- 18 de fev de 2026 14:59:55 BRT
UPDATE AD_TreeNodeMM SET Parent_ID=1120451, SeqNo=0, Updated=statement_timestamp() WHERE AD_Tree_ID=10 AND Node_ID=1120449
;

-- 18 de fev de 2026 14:59:55 BRT
UPDATE AD_TreeNodeMM SET Parent_ID=1120451, SeqNo=1, Updated=statement_timestamp() WHERE AD_Tree_ID=10 AND Node_ID=1120450
;

-- 18 de fev de 2026 14:59:55 BRT
UPDATE AD_TreeNodeMM SET Parent_ID=1120451, SeqNo=2, Updated=statement_timestamp() WHERE AD_Tree_ID=10 AND Node_ID=1120458
;

-- 18 de fev de 2026 15:00:20 BRT
INSERT INTO AD_Window (AD_Window_ID,Name,AD_Client_ID,AD_Org_ID,IsActive,Created,CreatedBy,Updated,UpdatedBy,WindowType,Processing,EntityType,IsSOTrx,IsDefault,WinHeight,WinWidth,IsBetaFunctionality,AD_Window_UU) VALUES (1120195,'NFS-e DF-e',0,0,'Y',TO_TIMESTAMP('2026-02-18 15:00:19','YYYY-MM-DD HH24:MI:SS'),100,TO_TIMESTAMP('2026-02-18 15:00:19','YYYY-MM-DD HH24:MI:SS'),100,'M','N','LBRA','Y','N',0,0,'N','19df11d3-6b00-4717-8369-18fa056d03f5')
;

-- 18 de fev de 2026 15:00:49 BRT
INSERT INTO AD_Tab (AD_Tab_ID,Name,AD_Window_ID,SeqNo,IsSingleRow,AD_Table_ID,AD_Client_ID,AD_Org_ID,IsActive,Created,CreatedBy,Updated,UpdatedBy,HasTree,IsInfoTab,IsTranslationTab,IsReadOnly,Processing,ImportFields,TabLevel,IsSortTab,EntityType,IsInsertRecord,IsAdvancedTab,AD_Tab_UU,TreeDisplayedOn) VALUES (1120553,'NFS-e DF-e',1120195,10,'N',1120799,0,0,'Y',TO_TIMESTAMP('2026-02-18 15:00:49','YYYY-MM-DD HH24:MI:SS'),100,TO_TIMESTAMP('2026-02-18 15:00:49','YYYY-MM-DD HH24:MI:SS'),100,'N','N','N','N','N','N',0,'N','LBRA','Y','N','5b795b20-5dab-42b1-9a27-e7b3e358acda','B')
;

-- 18 de fev de 2026 15:01:12 BRT
INSERT INTO AD_Field (AD_Field_ID,Name,Description,Help,AD_Tab_ID,AD_Column_ID,IsDisplayed,DisplayLength,SeqNo,IsSameLine,IsHeading,IsFieldOnly,IsEncrypted,AD_Client_ID,AD_Org_ID,IsActive,Created,CreatedBy,Updated,UpdatedBy,IsReadOnly,IsCentrallyMaintained,EntityType,AD_Field_UU,IsDisplayedGrid,ColumnSpan) VALUES (1132406,'Client','Client/Tenant for this installation.','A Client is a company or a legal entity. You cannot share data between Clients. Tenant is a synonym for Client.',1120553,1134529,'Y',10,10,'N','N','N','N',0,0,'Y',TO_TIMESTAMP('2026-02-18 15:01:12','YYYY-MM-DD HH24:MI:SS'),100,TO_TIMESTAMP('2026-02-18 15:01:12','YYYY-MM-DD HH24:MI:SS'),100,'N','Y','LBRA','43ba6c14-26d3-49ca-b51b-8bb78cb08a74','N',2)
;

-- 18 de fev de 2026 15:01:12 BRT
INSERT INTO AD_Field (AD_Field_ID,Name,Description,Help,AD_Tab_ID,AD_Column_ID,IsDisplayed,DisplayLength,SeqNo,IsSameLine,IsHeading,IsFieldOnly,IsEncrypted,AD_Client_ID,AD_Org_ID,IsActive,Created,CreatedBy,Updated,UpdatedBy,IsReadOnly,IsCentrallyMaintained,EntityType,AD_Field_UU,IsAllowCopy,IsDisplayedGrid,SeqNoGrid,XPosition,ColumnSpan) VALUES (1132407,'Organization','Organizational entity within client','An organization is a unit of your client or legal entity - examples are store, department. You can share data between organizations.',1120553,1134530,'Y',10,20,'N','N','N','N',0,0,'Y',TO_TIMESTAMP('2026-02-18 15:01:12','YYYY-MM-DD HH24:MI:SS'),100,TO_TIMESTAMP('2026-02-18 15:01:12','YYYY-MM-DD HH24:MI:SS'),100,'N','Y','LBRA','96f2b591-59bd-44b6-b439-5128a4a62aff','Y','Y',10,4,2)
;

-- 18 de fev de 2026 15:01:13 BRT
INSERT INTO AD_Field (AD_Field_ID,Name,Description,Help,AD_Tab_ID,AD_Column_ID,IsDisplayed,DisplayLength,SeqNo,IsSameLine,IsHeading,IsFieldOnly,IsEncrypted,AD_Client_ID,AD_Org_ID,IsActive,Created,CreatedBy,Updated,UpdatedBy,IsReadOnly,IsCentrallyMaintained,EntityType,AD_Field_UU,IsDisplayedGrid,SeqNoGrid,ColumnSpan) VALUES (1132408,'Description','Optional short description of the record','A description is limited to 255 characters.',1120553,1134560,'Y',2000,30,'N','N','N','N',0,0,'Y',TO_TIMESTAMP('2026-02-18 15:01:12','YYYY-MM-DD HH24:MI:SS'),100,TO_TIMESTAMP('2026-02-18 15:01:12','YYYY-MM-DD HH24:MI:SS'),100,'N','Y','LBRA','916452d4-addb-47df-bd7a-af56821ea11f','Y',20,5)
;

-- 18 de fev de 2026 15:01:13 BRT
INSERT INTO AD_Field (AD_Field_ID,Name,AD_Tab_ID,AD_Column_ID,IsDisplayed,DisplayLength,IsSameLine,IsHeading,IsFieldOnly,IsEncrypted,AD_Client_ID,AD_Org_ID,IsActive,Created,CreatedBy,Updated,UpdatedBy,IsReadOnly,IsCentrallyMaintained,EntityType,AD_Field_UU,IsDisplayedGrid,ColumnSpan) VALUES (1132409,'NFS-e DF-e',1120553,1134527,'N',10,'N','N','N','N',0,0,'Y',TO_TIMESTAMP('2026-02-18 15:01:13','YYYY-MM-DD HH24:MI:SS'),100,TO_TIMESTAMP('2026-02-18 15:01:13','YYYY-MM-DD HH24:MI:SS'),100,'N','Y','LBRA','c371dab7-4c57-4588-ae20-4a06651ae4ab','N',2)
;

-- 18 de fev de 2026 15:01:13 BRT
INSERT INTO AD_Field (AD_Field_ID,Name,AD_Tab_ID,AD_Column_ID,IsDisplayed,DisplayLength,IsSameLine,IsHeading,IsFieldOnly,IsEncrypted,AD_Client_ID,AD_Org_ID,IsActive,Created,CreatedBy,Updated,UpdatedBy,IsReadOnly,IsCentrallyMaintained,EntityType,AD_Field_UU,IsDisplayedGrid,ColumnSpan) VALUES (1132410,'LBR_NFSeDFe_UU',1120553,1134528,'N',36,'N','N','N','N',0,0,'Y',TO_TIMESTAMP('2026-02-18 15:01:13','YYYY-MM-DD HH24:MI:SS'),100,TO_TIMESTAMP('2026-02-18 15:01:13','YYYY-MM-DD HH24:MI:SS'),100,'N','Y','LBRA','3ee6a1a0-5880-4fdb-8b67-8fd6352766f7','N',2)
;

-- 18 de fev de 2026 15:01:14 BRT
INSERT INTO AD_Field (AD_Field_ID,Name,Description,Help,AD_Tab_ID,AD_Column_ID,IsDisplayed,DisplayLength,SeqNo,IsSameLine,IsHeading,IsFieldOnly,IsEncrypted,AD_Client_ID,AD_Org_ID,IsActive,Created,CreatedBy,Updated,UpdatedBy,IsReadOnly,IsCentrallyMaintained,EntityType,AD_Field_UU,IsDisplayedGrid,SeqNoGrid,ColumnSpan) VALUES (1132411,'NSU','Unic Sequencial Number used on Manifest of Fiscal Documento','Unic Sequencial Number used on Manifest of Fiscal Documento',1120553,1134536,'Y',10,40,'N','N','N','N',0,0,'Y',TO_TIMESTAMP('2026-02-18 15:01:13','YYYY-MM-DD HH24:MI:SS'),100,TO_TIMESTAMP('2026-02-18 15:01:13','YYYY-MM-DD HH24:MI:SS'),100,'N','Y','LBRA','2fbfbfaa-60d7-455f-a0e6-5d85c03cbebc','Y',30,2)
;

-- 18 de fev de 2026 15:01:14 BRT
INSERT INTO AD_Field (AD_Field_ID,Name,AD_Tab_ID,AD_Column_ID,IsDisplayed,DisplayLength,SeqNo,IsSameLine,IsHeading,IsFieldOnly,IsEncrypted,AD_Client_ID,AD_Org_ID,IsActive,Created,CreatedBy,Updated,UpdatedBy,IsReadOnly,IsCentrallyMaintained,EntityType,AD_Field_UU,IsDisplayedGrid,SeqNoGrid,ColumnSpan) VALUES (1132412,'NFSe Key',1120553,1134537,'Y',50,50,'N','N','N','N',0,0,'Y',TO_TIMESTAMP('2026-02-18 15:01:14','YYYY-MM-DD HH24:MI:SS'),100,TO_TIMESTAMP('2026-02-18 15:01:14','YYYY-MM-DD HH24:MI:SS'),100,'N','Y','LBRA','2b52a301-90ba-403c-a826-744dbdfa2ffd','Y',40,2)
;

-- 18 de fev de 2026 15:01:14 BRT
INSERT INTO AD_Field (AD_Field_ID,Name,AD_Tab_ID,AD_Column_ID,IsDisplayed,DisplayLength,SeqNo,IsSameLine,IsHeading,IsFieldOnly,IsEncrypted,AD_Client_ID,AD_Org_ID,IsActive,Created,CreatedBy,Updated,UpdatedBy,IsReadOnly,IsCentrallyMaintained,EntityType,AD_Field_UU,IsDisplayedGrid,SeqNoGrid,ColumnSpan) VALUES (1132413,'DPS Key',1120553,1134538,'Y',42,60,'N','N','N','N',0,0,'Y',TO_TIMESTAMP('2026-02-18 15:01:14','YYYY-MM-DD HH24:MI:SS'),100,TO_TIMESTAMP('2026-02-18 15:01:14','YYYY-MM-DD HH24:MI:SS'),100,'N','Y','LBRA','47a37e33-5911-4076-a804-cef6d2a3061b','Y',50,2)
;

-- 18 de fev de 2026 15:01:15 BRT
INSERT INTO AD_Field (AD_Field_ID,Name,Description,Help,AD_Tab_ID,AD_Column_ID,IsDisplayed,DisplayLength,SeqNo,IsSameLine,IsHeading,IsFieldOnly,IsEncrypted,AD_Client_ID,AD_Org_ID,IsActive,Created,CreatedBy,Updated,UpdatedBy,IsReadOnly,IsCentrallyMaintained,EntityType,AD_Field_UU,IsDisplayedGrid,SeqNoGrid,ColumnSpan) VALUES (1132414,'Document No','Document sequence number of the document','The document number is usually automatically generated by the system and determined by the document type of the document. If the document is not saved, the preliminary number is displayed in "<>".

If the document type of your document has no automatic document sequence defined, the field is empty if you create a new document. This is for documents which usually have an external number (like vendor invoice).  If you leave the field empty, the system will generate a document number for you. The document sequence used for this fallback number is defined in the "Maintain Sequence" window with the name "DocumentNo_<TableName>", where TableName is the actual name of the table (e.g. C_Order).',1120553,1134539,'Y',30,70,'N','N','N','N',0,0,'Y',TO_TIMESTAMP('2026-02-18 15:01:14','YYYY-MM-DD HH24:MI:SS'),100,TO_TIMESTAMP('2026-02-18 15:01:14','YYYY-MM-DD HH24:MI:SS'),100,'N','Y','LBRA','3c61ee70-2878-461a-bcf1-079f19c5add3','Y',60,2)
;

-- 18 de fev de 2026 15:01:15 BRT
INSERT INTO AD_Field (AD_Field_ID,Name,AD_Tab_ID,AD_Column_ID,IsDisplayed,DisplayLength,SeqNo,IsSameLine,IsHeading,IsFieldOnly,IsEncrypted,AD_Client_ID,AD_Org_ID,IsActive,Created,CreatedBy,Updated,UpdatedBy,IsReadOnly,IsCentrallyMaintained,EntityType,AD_Field_UU,IsDisplayedGrid,SeqNoGrid,ColumnSpan) VALUES (1132415,'DFS-e Number',1120553,1134540,'Y',30,80,'N','N','N','N',0,0,'Y',TO_TIMESTAMP('2026-02-18 15:01:15','YYYY-MM-DD HH24:MI:SS'),100,TO_TIMESTAMP('2026-02-18 15:01:15','YYYY-MM-DD HH24:MI:SS'),100,'N','Y','LBRA','f53b4e5f-bf47-4a1d-b211-36b5226f7648','Y',70,2)
;

-- 18 de fev de 2026 15:01:15 BRT
INSERT INTO AD_Field (AD_Field_ID,Name,AD_Tab_ID,AD_Column_ID,IsDisplayed,DisplayLength,SeqNo,IsSameLine,IsHeading,IsFieldOnly,IsEncrypted,AD_Client_ID,AD_Org_ID,IsActive,Created,CreatedBy,Updated,UpdatedBy,IsReadOnly,IsCentrallyMaintained,EntityType,AD_Field_UU,IsDisplayedGrid,SeqNoGrid,ColumnSpan) VALUES (1132416,'NFS-e DF-e Type',1120553,1134541,'Y',10,90,'N','N','N','N',0,0,'Y',TO_TIMESTAMP('2026-02-18 15:01:15','YYYY-MM-DD HH24:MI:SS'),100,TO_TIMESTAMP('2026-02-18 15:01:15','YYYY-MM-DD HH24:MI:SS'),100,'N','Y','LBRA','9c225ae6-78fd-4544-9239-a577d63fd39c','Y',80,2)
;

-- 18 de fev de 2026 15:01:16 BRT
INSERT INTO AD_Field (AD_Field_ID,Name,AD_Tab_ID,AD_Column_ID,IsDisplayed,DisplayLength,SeqNo,IsSameLine,IsHeading,IsFieldOnly,IsEncrypted,AD_Client_ID,AD_Org_ID,IsActive,Created,CreatedBy,Updated,UpdatedBy,IsReadOnly,IsCentrallyMaintained,EntityType,AD_Field_UU,IsDisplayedGrid,SeqNoGrid,ColumnSpan) VALUES (1132417,'NFS-e DF-e Event Type',1120553,1134542,'Y',10,100,'N','N','N','N',0,0,'Y',TO_TIMESTAMP('2026-02-18 15:01:15','YYYY-MM-DD HH24:MI:SS'),100,TO_TIMESTAMP('2026-02-18 15:01:15','YYYY-MM-DD HH24:MI:SS'),100,'N','Y','LBRA','1e9bcbe1-6e96-4c7b-a11a-9067ed814b68','Y',90,2)
;

-- 18 de fev de 2026 15:01:16 BRT
INSERT INTO AD_Field (AD_Field_ID,Name,Description,Help,AD_Tab_ID,AD_Column_ID,IsDisplayed,DisplayLength,SeqNo,IsSameLine,IsHeading,IsFieldOnly,IsEncrypted,AD_Client_ID,AD_Org_ID,IsActive,Created,CreatedBy,Updated,UpdatedBy,IsReadOnly,IsCentrallyMaintained,EntityType,AD_Field_UU,IsDisplayedGrid,SeqNoGrid,ColumnSpan) VALUES (1132418,'CNPJ','Used to identify Legal Entities in Brazil','Used to identify Legal Entities in Brazil',1120553,1134543,'Y',18,110,'N','N','N','N',0,0,'Y',TO_TIMESTAMP('2026-02-18 15:01:16','YYYY-MM-DD HH24:MI:SS'),100,TO_TIMESTAMP('2026-02-18 15:01:16','YYYY-MM-DD HH24:MI:SS'),100,'N','Y','LBRA','d3d22364-a8d9-44b9-be16-cf176e131897','Y',100,2)
;

-- 18 de fev de 2026 15:01:16 BRT
INSERT INTO AD_Field (AD_Field_ID,Name,Description,Help,AD_Tab_ID,AD_Column_ID,IsDisplayed,DisplayLength,SeqNo,IsSameLine,IsHeading,IsFieldOnly,IsEncrypted,AD_Client_ID,AD_Org_ID,IsActive,Created,CreatedBy,Updated,UpdatedBy,IsReadOnly,IsCentrallyMaintained,EntityType,AD_Field_UU,IsDisplayedGrid,SeqNoGrid,ColumnSpan) VALUES (1132419,'CPF','Used to identify individuals in Brazil','Used to identify individuals in Brazil',1120553,1134544,'Y',14,120,'N','N','N','N',0,0,'Y',TO_TIMESTAMP('2026-02-18 15:01:16','YYYY-MM-DD HH24:MI:SS'),100,TO_TIMESTAMP('2026-02-18 15:01:16','YYYY-MM-DD HH24:MI:SS'),100,'N','Y','LBRA','80ebbc30-c4b6-453a-8d42-57cc7d6987b4','Y',110,2)
;

-- 18 de fev de 2026 15:01:17 BRT
INSERT INTO AD_Field (AD_Field_ID,Name,AD_Tab_ID,AD_Column_ID,IsDisplayed,DisplayLength,SeqNo,IsSameLine,IsHeading,IsFieldOnly,IsEncrypted,AD_Client_ID,AD_Org_ID,IsActive,Created,CreatedBy,Updated,UpdatedBy,IsReadOnly,IsCentrallyMaintained,EntityType,AD_Field_UU,IsDisplayedGrid,SeqNoGrid,ColumnSpan) VALUES (1132420,'BP Name',1120553,1134545,'Y',255,130,'N','N','N','N',0,0,'Y',TO_TIMESTAMP('2026-02-18 15:01:16','YYYY-MM-DD HH24:MI:SS'),100,TO_TIMESTAMP('2026-02-18 15:01:16','YYYY-MM-DD HH24:MI:SS'),100,'N','Y','LBRA','7e611488-ef3a-4f16-855e-406032a6c57e','Y',120,5)
;

-- 18 de fev de 2026 15:01:17 BRT
INSERT INTO AD_Field (AD_Field_ID,Name,Description,Help,AD_Tab_ID,AD_Column_ID,IsDisplayed,DisplayLength,SeqNo,IsSameLine,IsHeading,IsFieldOnly,IsEncrypted,AD_Client_ID,AD_Org_ID,IsActive,Created,CreatedBy,Updated,UpdatedBy,IsReadOnly,IsCentrallyMaintained,EntityType,AD_Field_UU,IsDisplayedGrid,SeqNoGrid,ColumnSpan) VALUES (1132421,'CCM','City Identification Code used in Brazil (City Tax ID)','City Identification Code used in Brazil (City Tax ID)',1120553,1134546,'Y',30,140,'N','N','N','N',0,0,'Y',TO_TIMESTAMP('2026-02-18 15:01:17','YYYY-MM-DD HH24:MI:SS'),100,TO_TIMESTAMP('2026-02-18 15:01:17','YYYY-MM-DD HH24:MI:SS'),100,'N','Y','LBRA','0e1e05d2-dc4d-44da-903d-1d46e6597731','Y',130,2)
;

-- 18 de fev de 2026 15:01:17 BRT
INSERT INTO AD_Field (AD_Field_ID,Name,Description,Help,AD_Tab_ID,AD_Column_ID,IsDisplayed,DisplayLength,SeqNo,IsSameLine,IsHeading,IsFieldOnly,IsEncrypted,AD_Client_ID,AD_Org_ID,IsActive,Created,CreatedBy,Updated,UpdatedBy,IsReadOnly,IsCentrallyMaintained,EntityType,AD_Field_UU,IsDisplayedGrid,SeqNoGrid,ColumnSpan) VALUES (1132422,'Document Date','Date of the Document','The Document Date indicates the date the document was generated.  It may or may not be the same as the accounting date.',1120553,1134547,'Y',29,150,'N','N','N','N',0,0,'Y',TO_TIMESTAMP('2026-02-18 15:01:17','YYYY-MM-DD HH24:MI:SS'),100,TO_TIMESTAMP('2026-02-18 15:01:17','YYYY-MM-DD HH24:MI:SS'),100,'N','Y','LBRA','2ff8c112-7b4b-42c2-a59c-fe08c35612c4','Y',140,2)
;

-- 18 de fev de 2026 15:01:18 BRT
INSERT INTO AD_Field (AD_Field_ID,Name,Description,Help,AD_Tab_ID,AD_Column_ID,IsDisplayed,DisplayLength,SeqNo,IsSameLine,IsHeading,IsFieldOnly,IsEncrypted,AD_Client_ID,AD_Org_ID,IsActive,Created,CreatedBy,Updated,UpdatedBy,IsReadOnly,IsCentrallyMaintained,EntityType,AD_Field_UU,IsDisplayedGrid,SeqNoGrid,ColumnSpan) VALUES (1132423,'Transaction Date','Transaction Date','The Transaction Date indicates the date of the transaction.',1120553,1134548,'Y',29,160,'N','N','N','N',0,0,'Y',TO_TIMESTAMP('2026-02-18 15:01:17','YYYY-MM-DD HH24:MI:SS'),100,TO_TIMESTAMP('2026-02-18 15:01:17','YYYY-MM-DD HH24:MI:SS'),100,'N','Y','LBRA','b78be2bf-3703-425c-b9c7-864cc282e88a','Y',150,2)
;

-- 18 de fev de 2026 15:01:18 BRT
INSERT INTO AD_Field (AD_Field_ID,Name,Description,Help,AD_Tab_ID,AD_Column_ID,IsDisplayed,DisplayLength,SeqNo,IsSameLine,IsHeading,IsFieldOnly,IsEncrypted,AD_Client_ID,AD_Org_ID,IsActive,Created,CreatedBy,Updated,UpdatedBy,IsReadOnly,IsCentrallyMaintained,EntityType,AD_Field_UU,IsDisplayedGrid,SeqNoGrid,ColumnSpan) VALUES (1132424,'Grand Total','Total amount of document','The Grand Total displays the total amount including Tax and Freight in document currency',1120553,1134549,'Y',131089,170,'N','N','N','N',0,0,'Y',TO_TIMESTAMP('2026-02-18 15:01:18','YYYY-MM-DD HH24:MI:SS'),100,TO_TIMESTAMP('2026-02-18 15:01:18','YYYY-MM-DD HH24:MI:SS'),100,'N','Y','LBRA','bc2ce5e6-8366-46a6-8410-323114604fd1','Y',160,5)
;

-- 18 de fev de 2026 15:01:18 BRT
INSERT INTO AD_Field (AD_Field_ID,Name,Description,Help,AD_Tab_ID,AD_Column_ID,IsDisplayed,DisplayLength,SeqNo,IsSameLine,IsHeading,IsFieldOnly,IsEncrypted,AD_Client_ID,AD_Org_ID,IsActive,Created,CreatedBy,Updated,UpdatedBy,IsReadOnly,IsCentrallyMaintained,EntityType,AD_Field_UU,IsDisplayedGrid,SeqNoGrid,ColumnSpan) VALUES (1132425,'Service Code','Service Code used for Nota Fiscal de Servicos Eletronica','Service Code used for Nota Fiscal de Servicos Eletronica',1120553,1134550,'Y',20,180,'N','N','N','N',0,0,'Y',TO_TIMESTAMP('2026-02-18 15:01:18','YYYY-MM-DD HH24:MI:SS'),100,TO_TIMESTAMP('2026-02-18 15:01:18','YYYY-MM-DD HH24:MI:SS'),100,'N','Y','LBRA','a5831106-c33b-487a-a94e-802d9641ec07','Y',170,2)
;

-- 18 de fev de 2026 15:01:19 BRT
INSERT INTO AD_Field (AD_Field_ID,Name,AD_Tab_ID,AD_Column_ID,IsDisplayed,DisplayLength,SeqNo,IsSameLine,IsHeading,IsFieldOnly,IsEncrypted,AD_Client_ID,AD_Org_ID,IsActive,Created,CreatedBy,Updated,UpdatedBy,IsReadOnly,IsCentrallyMaintained,EntityType,AD_Field_UU,IsDisplayedGrid,SeqNoGrid,ColumnSpan) VALUES (1132426,'Service Code (City)',1120553,1134551,'Y',20,190,'N','N','N','N',0,0,'Y',TO_TIMESTAMP('2026-02-18 15:01:18','YYYY-MM-DD HH24:MI:SS'),100,TO_TIMESTAMP('2026-02-18 15:01:18','YYYY-MM-DD HH24:MI:SS'),100,'N','Y','LBRA','5cfe5dc1-31a5-4b6d-ae76-0390832a3997','Y',180,2)
;

-- 18 de fev de 2026 15:01:19 BRT
INSERT INTO AD_Field (AD_Field_ID,Name,AD_Tab_ID,AD_Column_ID,IsDisplayed,DisplayLength,SeqNo,IsSameLine,IsHeading,IsFieldOnly,IsEncrypted,AD_Client_ID,AD_Org_ID,IsActive,Created,CreatedBy,Updated,UpdatedBy,IsReadOnly,IsCentrallyMaintained,EntityType,AD_Field_UU,IsDisplayedGrid,SeqNoGrid,ColumnSpan) VALUES (1132427,'City Code Executed',1120553,1134552,'Y',10,200,'N','N','N','N',0,0,'Y',TO_TIMESTAMP('2026-02-18 15:01:19','YYYY-MM-DD HH24:MI:SS'),100,TO_TIMESTAMP('2026-02-18 15:01:19','YYYY-MM-DD HH24:MI:SS'),100,'N','Y','LBRA','6458aa4b-a3ed-4430-a64c-d382a33c6a5f','Y',190,2)
;

-- 18 de fev de 2026 15:01:19 BRT
INSERT INTO AD_Field (AD_Field_ID,Name,AD_Tab_ID,AD_Column_ID,IsDisplayed,DisplayLength,SeqNo,IsSameLine,IsHeading,IsFieldOnly,IsEncrypted,AD_Client_ID,AD_Org_ID,IsActive,Created,CreatedBy,Updated,UpdatedBy,IsReadOnly,IsCentrallyMaintained,EntityType,AD_Field_UU,IsDisplayedGrid,SeqNoGrid,ColumnSpan) VALUES (1132428,'City Code Tax Due',1120553,1134553,'Y',10,210,'N','N','N','N',0,0,'Y',TO_TIMESTAMP('2026-02-18 15:01:19','YYYY-MM-DD HH24:MI:SS'),100,TO_TIMESTAMP('2026-02-18 15:01:19','YYYY-MM-DD HH24:MI:SS'),100,'N','Y','LBRA','f6c93b0c-a9c0-4138-82ac-9dfd414b8cad','Y',200,2)
;

-- 18 de fev de 2026 15:01:20 BRT
INSERT INTO AD_Field (AD_Field_ID,Name,AD_Tab_ID,AD_Column_ID,IsDisplayed,DisplayLength,SeqNo,IsSameLine,IsHeading,IsFieldOnly,IsEncrypted,AD_Client_ID,AD_Org_ID,IsActive,Created,CreatedBy,Updated,UpdatedBy,IsReadOnly,IsCentrallyMaintained,EntityType,AD_Field_UU,IsDisplayedGrid,SeqNoGrid,ColumnSpan) VALUES (1132429,'NFe Environment',1120553,1134554,'Y',1,220,'N','N','N','N',0,0,'Y',TO_TIMESTAMP('2026-02-18 15:01:19','YYYY-MM-DD HH24:MI:SS'),100,TO_TIMESTAMP('2026-02-18 15:01:19','YYYY-MM-DD HH24:MI:SS'),100,'N','Y','LBRA','eddd3ee6-b641-4233-bc0e-2be15a258af7','Y',210,2)
;

-- 18 de fev de 2026 15:01:20 BRT
INSERT INTO AD_Field (AD_Field_ID,Name,Description,Help,AD_Tab_ID,AD_Column_ID,IsDisplayed,DisplayLength,SeqNo,IsSameLine,IsHeading,IsFieldOnly,IsEncrypted,AD_Client_ID,AD_Org_ID,IsActive,Created,CreatedBy,Updated,UpdatedBy,IsReadOnly,IsCentrallyMaintained,EntityType,AD_Field_UU,IsDisplayedGrid,SeqNoGrid,XPosition,ColumnSpan) VALUES (1132430,'Processed','The document has been processed','The Processed checkbox indicates that a document has been processed.',1120553,1134555,'Y',1,230,'N','N','N','N',0,0,'Y',TO_TIMESTAMP('2026-02-18 15:01:20','YYYY-MM-DD HH24:MI:SS'),100,TO_TIMESTAMP('2026-02-18 15:01:20','YYYY-MM-DD HH24:MI:SS'),100,'N','Y','LBRA','8842a5c9-987f-44ef-b220-4ab28e4e4577','Y',220,2,2)
;

-- 18 de fev de 2026 15:01:20 BRT
INSERT INTO AD_Field (AD_Field_ID,Name,AD_Tab_ID,AD_Column_ID,IsDisplayed,DisplayLength,SeqNo,IsSameLine,IsHeading,IsFieldOnly,IsEncrypted,AD_Client_ID,AD_Org_ID,IsActive,Created,CreatedBy,Updated,UpdatedBy,IsReadOnly,IsCentrallyMaintained,EntityType,AD_Field_UU,IsDisplayedGrid,SeqNoGrid,XPosition,ColumnSpan) VALUES (1132431,'XML Valid',1120553,1134556,'Y',1,240,'N','N','N','N',0,0,'Y',TO_TIMESTAMP('2026-02-18 15:01:20','YYYY-MM-DD HH24:MI:SS'),100,TO_TIMESTAMP('2026-02-18 15:01:20','YYYY-MM-DD HH24:MI:SS'),100,'N','Y','LBRA','ae283848-1d6b-4e6b-bf49-21e3d1aad4a3','Y',230,2,2)
;

-- 18 de fev de 2026 15:01:21 BRT
INSERT INTO AD_Field (AD_Field_ID,Name,Description,Help,AD_Tab_ID,AD_Column_ID,IsDisplayed,DisplayLength,SeqNo,IsSameLine,IsHeading,IsFieldOnly,IsEncrypted,AD_Client_ID,AD_Org_ID,IsActive,Created,CreatedBy,Updated,UpdatedBy,IsReadOnly,IsCentrallyMaintained,EntityType,AD_Field_UU,IsDisplayedGrid,SeqNoGrid,ColumnSpan) VALUES (1132432,'Sequence','Method of ordering records; lowest number comes first','The Sequence indicates the order of records',1120553,1134557,'Y',10,250,'N','N','N','N',0,0,'Y',TO_TIMESTAMP('2026-02-18 15:01:20','YYYY-MM-DD HH24:MI:SS'),100,TO_TIMESTAMP('2026-02-18 15:01:20','YYYY-MM-DD HH24:MI:SS'),100,'N','Y','LBRA','c882b21c-55ca-4722-8c7f-81b731cc400f','Y',240,2)
;

-- 18 de fev de 2026 15:01:21 BRT
INSERT INTO AD_Field (AD_Field_ID,Name,Description,Help,AD_Tab_ID,AD_Column_ID,IsDisplayed,DisplayLength,SeqNo,IsSameLine,IsHeading,IsFieldOnly,IsEncrypted,AD_Client_ID,AD_Org_ID,IsActive,Created,CreatedBy,Updated,UpdatedBy,IsReadOnly,IsCentrallyMaintained,EntityType,AD_Field_UU,IsDisplayedGrid,SeqNoGrid,ColumnSpan,NumLines) VALUES (1132433,'Document Note','Additional information for a Document','The Document Note is used for recording any additional information regarding this product.',1120553,1134558,'Y',2000,260,'N','N','N','N',0,0,'Y',TO_TIMESTAMP('2026-02-18 15:01:21','YYYY-MM-DD HH24:MI:SS'),100,TO_TIMESTAMP('2026-02-18 15:01:21','YYYY-MM-DD HH24:MI:SS'),100,'N','Y','LBRA','6b3201a7-ffc4-4e0f-9ae4-0df90dcd4336','Y',250,5,3)
;

-- 18 de fev de 2026 15:01:21 BRT
INSERT INTO AD_Field (AD_Field_ID,Name,Description,Help,AD_Tab_ID,AD_Column_ID,IsDisplayed,DisplayLength,SeqNo,IsSameLine,IsHeading,IsFieldOnly,IsEncrypted,AD_Client_ID,AD_Org_ID,IsActive,Created,CreatedBy,Updated,UpdatedBy,IsReadOnly,IsCentrallyMaintained,EntityType,AD_Field_UU,IsDisplayedGrid,SeqNoGrid,XPosition,ColumnSpan) VALUES (1132434,'Sales Transaction','This is a Sales Transaction','The Sales Transaction checkbox indicates if this item is a Sales Transaction.',1120553,1134559,'Y',1,270,'N','N','N','N',0,0,'Y',TO_TIMESTAMP('2026-02-18 15:01:21','YYYY-MM-DD HH24:MI:SS'),100,TO_TIMESTAMP('2026-02-18 15:01:21','YYYY-MM-DD HH24:MI:SS'),100,'N','Y','LBRA','ffece8a9-5907-4202-b69c-7345a5189578','Y',260,2,2)
;

-- 18 de fev de 2026 15:01:22 BRT
INSERT INTO AD_Field (AD_Field_ID,Name,Description,Help,AD_Tab_ID,AD_Column_ID,IsDisplayed,DisplayLength,SeqNo,IsSameLine,IsHeading,IsFieldOnly,IsEncrypted,AD_Client_ID,AD_Org_ID,IsActive,Created,CreatedBy,Updated,UpdatedBy,IsReadOnly,IsCentrallyMaintained,EntityType,AD_Field_UU,IsDisplayedGrid,SeqNoGrid,XPosition,ColumnSpan) VALUES (1132435,'Active','The record is active in the system','There are two methods of making records unavailable in the system: One is to delete the record, the other is to de-activate the record. A de-activated record is not available for selection, but available for reports.
There are two reasons for de-activating and not deleting records:
(1) The system requires the record for audit purposes.
(2) The record is referenced by other records. E.g., you cannot delete a Business Partner, if there are invoices for this partner record existing. You de-activate the Business Partner and prevent that this record is used for future entries.',1120553,1134531,'Y',1,280,'N','N','N','N',0,0,'Y',TO_TIMESTAMP('2026-02-18 15:01:21','YYYY-MM-DD HH24:MI:SS'),100,TO_TIMESTAMP('2026-02-18 15:01:21','YYYY-MM-DD HH24:MI:SS'),100,'N','Y','LBRA','9d646538-c9f7-4086-b5c1-49c2502f8417','Y',270,2,2)
;

-- 18 de fev de 2026 15:04:09 BRT
UPDATE AD_Field SET IsDisplayed='Y', SeqNo=30, AD_Reference_Value_ID=NULL, AD_Val_Rule_ID=NULL, XPosition=8, IsToolbarButton=NULL,Updated=TO_TIMESTAMP('2026-02-18 15:04:09','YYYY-MM-DD HH24:MI:SS'),UpdatedBy=100 WHERE AD_Field_ID=1132430
;

-- 18 de fev de 2026 15:04:09 BRT
UPDATE AD_Field SET IsDisplayed='Y', SeqNo=40, AD_Reference_Value_ID=NULL, AD_Val_Rule_ID=NULL, XPosition=1, IsToolbarButton=NULL,Updated=TO_TIMESTAMP('2026-02-18 15:04:09','YYYY-MM-DD HH24:MI:SS'),UpdatedBy=100 WHERE AD_Field_ID=1132420
;

-- 18 de fev de 2026 15:04:09 BRT
UPDATE AD_Field SET IsDisplayed='Y', SeqNo=50, AD_Reference_Value_ID=NULL, AD_Val_Rule_ID=NULL, XPosition=8, IsToolbarButton=NULL,Updated=TO_TIMESTAMP('2026-02-18 15:04:09','YYYY-MM-DD HH24:MI:SS'),UpdatedBy=100 WHERE AD_Field_ID=1132434
;

-- 18 de fev de 2026 15:04:09 BRT
UPDATE AD_Field SET SeqNo=60, AD_Reference_Value_ID=NULL, AD_Val_Rule_ID=NULL, IsToolbarButton=NULL,Updated=TO_TIMESTAMP('2026-02-18 15:04:09','YYYY-MM-DD HH24:MI:SS'),UpdatedBy=100 WHERE AD_Field_ID=1132411
;

-- 18 de fev de 2026 15:04:09 BRT
UPDATE AD_Field SET IsDisplayed='Y', SeqNo=70, AD_Reference_Value_ID=NULL, AD_Val_Rule_ID=NULL, XPosition=4, IsToolbarButton=NULL,Updated=TO_TIMESTAMP('2026-02-18 15:04:09','YYYY-MM-DD HH24:MI:SS'),UpdatedBy=100 WHERE AD_Field_ID=1132429
;

-- 18 de fev de 2026 15:04:09 BRT
UPDATE AD_Field SET IsDisplayed='Y', SeqNo=80, AD_Reference_Value_ID=NULL, AD_Val_Rule_ID=NULL, XPosition=8, IsToolbarButton=NULL,Updated=TO_TIMESTAMP('2026-02-18 15:04:09','YYYY-MM-DD HH24:MI:SS'),UpdatedBy=100 WHERE AD_Field_ID=1132431
;

-- 18 de fev de 2026 15:04:09 BRT
UPDATE AD_Field SET IsDisplayed='Y', SeqNo=90, AD_Reference_Value_ID=NULL, AD_Val_Rule_ID=NULL, XPosition=1, IsToolbarButton=NULL,Updated=TO_TIMESTAMP('2026-02-18 15:04:09','YYYY-MM-DD HH24:MI:SS'),UpdatedBy=100 WHERE AD_Field_ID=1132422
;

-- 18 de fev de 2026 15:04:09 BRT
UPDATE AD_Field SET IsDisplayed='Y', SeqNo=100, AD_Reference_Value_ID=NULL, AD_Val_Rule_ID=NULL, XPosition=4, IsToolbarButton=NULL,Updated=TO_TIMESTAMP('2026-02-18 15:04:09','YYYY-MM-DD HH24:MI:SS'),UpdatedBy=100 WHERE AD_Field_ID=1132423
;

-- 18 de fev de 2026 15:04:09 BRT
UPDATE AD_Field SET IsDisplayed='Y', SeqNo=110, AD_Reference_Value_ID=NULL, AD_Val_Rule_ID=NULL, XPosition=7, ColumnSpan=2, IsToolbarButton=NULL,Updated=TO_TIMESTAMP('2026-02-18 15:04:09','YYYY-MM-DD HH24:MI:SS'),UpdatedBy=100 WHERE AD_Field_ID=1132424
;

-- 18 de fev de 2026 15:04:09 BRT
UPDATE AD_Field SET SeqNo=120, AD_Reference_Value_ID=NULL, AD_Val_Rule_ID=NULL, IsToolbarButton=NULL,Updated=TO_TIMESTAMP('2026-02-18 15:04:09','YYYY-MM-DD HH24:MI:SS'),UpdatedBy=100 WHERE AD_Field_ID=1132412
;

-- 18 de fev de 2026 15:04:09 BRT
UPDATE AD_Field SET IsDisplayed='Y', SeqNo=130, AD_Reference_Value_ID=NULL, AD_Val_Rule_ID=NULL, XPosition=4, IsToolbarButton=NULL,Updated=TO_TIMESTAMP('2026-02-18 15:04:09','YYYY-MM-DD HH24:MI:SS'),UpdatedBy=100 WHERE AD_Field_ID=1132413
;

-- 18 de fev de 2026 15:04:09 BRT
UPDATE AD_Field SET IsDisplayed='Y', SeqNo=140, AD_Reference_Value_ID=NULL, AD_Val_Rule_ID=NULL, XPosition=7, IsToolbarButton=NULL,Updated=TO_TIMESTAMP('2026-02-18 15:04:09','YYYY-MM-DD HH24:MI:SS'),UpdatedBy=100 WHERE AD_Field_ID=1132427
;

-- 18 de fev de 2026 15:04:09 BRT
UPDATE AD_Field SET SeqNo=150, AD_Reference_Value_ID=NULL, AD_Val_Rule_ID=NULL, IsToolbarButton=NULL,Updated=TO_TIMESTAMP('2026-02-18 15:04:09','YYYY-MM-DD HH24:MI:SS'),UpdatedBy=100 WHERE AD_Field_ID=1132414
;

-- 18 de fev de 2026 15:04:09 BRT
UPDATE AD_Field SET IsDisplayed='Y', SeqNo=160, AD_Reference_Value_ID=NULL, AD_Val_Rule_ID=NULL, XPosition=4, IsToolbarButton=NULL,Updated=TO_TIMESTAMP('2026-02-18 15:04:09','YYYY-MM-DD HH24:MI:SS'),UpdatedBy=100 WHERE AD_Field_ID=1132415
;

-- 18 de fev de 2026 15:04:09 BRT
UPDATE AD_Field SET IsDisplayed='Y', SeqNo=170, AD_Reference_Value_ID=NULL, AD_Val_Rule_ID=NULL, XPosition=7, IsToolbarButton=NULL,Updated=TO_TIMESTAMP('2026-02-18 15:04:09','YYYY-MM-DD HH24:MI:SS'),UpdatedBy=100 WHERE AD_Field_ID=1132428
;

-- 18 de fev de 2026 15:04:09 BRT
UPDATE AD_Field SET SeqNo=180, AD_Reference_Value_ID=NULL, AD_Val_Rule_ID=NULL, IsToolbarButton=NULL,Updated=TO_TIMESTAMP('2026-02-18 15:04:09','YYYY-MM-DD HH24:MI:SS'),UpdatedBy=100 WHERE AD_Field_ID=1132416
;

-- 18 de fev de 2026 15:04:09 BRT
UPDATE AD_Field SET IsDisplayed='Y', SeqNo=190, AD_Reference_Value_ID=NULL, AD_Val_Rule_ID=NULL, XPosition=4, IsToolbarButton=NULL,Updated=TO_TIMESTAMP('2026-02-18 15:04:09','YYYY-MM-DD HH24:MI:SS'),UpdatedBy=100 WHERE AD_Field_ID=1132417
;

-- 18 de fev de 2026 15:04:09 BRT
UPDATE AD_Field SET IsDisplayed='Y', SeqNo=200, AD_Reference_Value_ID=NULL, AD_Val_Rule_ID=NULL, XPosition=7, IsToolbarButton=NULL,Updated=TO_TIMESTAMP('2026-02-18 15:04:09','YYYY-MM-DD HH24:MI:SS'),UpdatedBy=100 WHERE AD_Field_ID=1132432
;

-- 18 de fev de 2026 15:04:09 BRT
UPDATE AD_Field SET SeqNo=210, AD_Reference_Value_ID=NULL, AD_Val_Rule_ID=NULL, IsToolbarButton=NULL,Updated=TO_TIMESTAMP('2026-02-18 15:04:09','YYYY-MM-DD HH24:MI:SS'),UpdatedBy=100 WHERE AD_Field_ID=1132418
;

-- 18 de fev de 2026 15:04:09 BRT
UPDATE AD_Field SET IsDisplayed='Y', SeqNo=220, AD_Reference_Value_ID=NULL, AD_Val_Rule_ID=NULL, XPosition=4, IsToolbarButton=NULL,Updated=TO_TIMESTAMP('2026-02-18 15:04:09','YYYY-MM-DD HH24:MI:SS'),UpdatedBy=100 WHERE AD_Field_ID=1132419
;

-- 18 de fev de 2026 15:04:09 BRT
UPDATE AD_Field SET IsDisplayed='Y', SeqNo=230, AD_Reference_Value_ID=NULL, AD_Val_Rule_ID=NULL, XPosition=7, IsToolbarButton=NULL,Updated=TO_TIMESTAMP('2026-02-18 15:04:09','YYYY-MM-DD HH24:MI:SS'),UpdatedBy=100 WHERE AD_Field_ID=1132421
;

-- 18 de fev de 2026 15:04:09 BRT
UPDATE AD_Field SET SeqNo=240, AD_Reference_Value_ID=NULL, AD_Val_Rule_ID=NULL, IsToolbarButton=NULL,Updated=TO_TIMESTAMP('2026-02-18 15:04:09','YYYY-MM-DD HH24:MI:SS'),UpdatedBy=100 WHERE AD_Field_ID=1132425
;

-- 18 de fev de 2026 15:04:09 BRT
UPDATE AD_Field SET IsDisplayed='Y', SeqNo=250, AD_Reference_Value_ID=NULL, AD_Val_Rule_ID=NULL, XPosition=4, IsToolbarButton=NULL,Updated=TO_TIMESTAMP('2026-02-18 15:04:09','YYYY-MM-DD HH24:MI:SS'),UpdatedBy=100 WHERE AD_Field_ID=1132426
;

-- 18 de fev de 2026 15:04:09 BRT
UPDATE AD_Field SET IsDisplayed='Y', SeqNo=260, AD_Reference_Value_ID=NULL, AD_Val_Rule_ID=NULL, XPosition=1, NumLines=3, IsToolbarButton=NULL,Updated=TO_TIMESTAMP('2026-02-18 15:04:09','YYYY-MM-DD HH24:MI:SS'),UpdatedBy=100 WHERE AD_Field_ID=1132408
;

-- 18 de fev de 2026 15:04:09 BRT
UPDATE AD_Field SET SeqNo=270, AD_Reference_Value_ID=NULL, AD_Val_Rule_ID=NULL, IsToolbarButton=NULL,Updated=TO_TIMESTAMP('2026-02-18 15:04:09','YYYY-MM-DD HH24:MI:SS'),UpdatedBy=100 WHERE AD_Field_ID=1132433
;

-- 18 de fev de 2026 15:04:09 BRT
UPDATE AD_Field SET IsDisplayed='N', SeqNo=0, AD_Reference_Value_ID=NULL, AD_Val_Rule_ID=NULL, XPosition=1, IsToolbarButton=NULL,Updated=TO_TIMESTAMP('2026-02-18 15:04:09','YYYY-MM-DD HH24:MI:SS'),UpdatedBy=100 WHERE AD_Field_ID=1132435
;

-- 18 de fev de 2026 15:04:09 BRT
UPDATE AD_Field SET SeqNo=0, AD_Reference_Value_ID=NULL, AD_Val_Rule_ID=NULL, IsToolbarButton=NULL,Updated=TO_TIMESTAMP('2026-02-18 15:04:09','YYYY-MM-DD HH24:MI:SS'),UpdatedBy=100 WHERE AD_Field_ID=1132410
;

-- 18 de fev de 2026 15:04:09 BRT
UPDATE AD_Field SET SeqNo=0, AD_Reference_Value_ID=NULL, AD_Val_Rule_ID=NULL, IsToolbarButton=NULL,Updated=TO_TIMESTAMP('2026-02-18 15:04:09','YYYY-MM-DD HH24:MI:SS'),UpdatedBy=100 WHERE AD_Field_ID=1132409
;

-- 18 de fev de 2026 15:04:14 BRT
UPDATE AD_Tab SET IsReadOnly='Y', IsInsertRecord='N',Updated=TO_TIMESTAMP('2026-02-18 15:04:14','YYYY-MM-DD HH24:MI:SS'),UpdatedBy=100 WHERE AD_Tab_ID=1120553
;

-- 18 de fev de 2026 15:05:24 BRT
UPDATE AD_Field SET SeqNoGrid=0,IsDisplayedGrid='N', Updated=statement_timestamp(), UpdatedBy=100 WHERE AD_Field_ID=1132408
;

-- 18 de fev de 2026 15:05:24 BRT
UPDATE AD_Field SET SeqNoGrid=0,IsDisplayedGrid='N', Updated=statement_timestamp(), UpdatedBy=100 WHERE AD_Field_ID=1132414
;

-- 18 de fev de 2026 15:05:24 BRT
UPDATE AD_Field SET SeqNoGrid=0,IsDisplayedGrid='N', Updated=statement_timestamp(), UpdatedBy=100 WHERE AD_Field_ID=1132415
;

-- 18 de fev de 2026 15:05:24 BRT
UPDATE AD_Field SET SeqNoGrid=0,IsDisplayedGrid='N', Updated=statement_timestamp(), UpdatedBy=100 WHERE AD_Field_ID=1132419
;

-- 18 de fev de 2026 15:05:24 BRT
UPDATE AD_Field SET SeqNoGrid=0,IsDisplayedGrid='N', Updated=statement_timestamp(), UpdatedBy=100 WHERE AD_Field_ID=1132421
;

-- 18 de fev de 2026 15:05:24 BRT
UPDATE AD_Field SET SeqNoGrid=0,IsDisplayedGrid='N', Updated=statement_timestamp(), UpdatedBy=100 WHERE AD_Field_ID=1132422
;

-- 18 de fev de 2026 15:05:24 BRT
UPDATE AD_Field SET SeqNoGrid=0,IsDisplayedGrid='N', Updated=statement_timestamp(), UpdatedBy=100 WHERE AD_Field_ID=1132426
;

-- 18 de fev de 2026 15:05:24 BRT
UPDATE AD_Field SET SeqNoGrid=0,IsDisplayedGrid='N', Updated=statement_timestamp(), UpdatedBy=100 WHERE AD_Field_ID=1132427
;

-- 18 de fev de 2026 15:05:24 BRT
UPDATE AD_Field SET SeqNoGrid=0,IsDisplayedGrid='N', Updated=statement_timestamp(), UpdatedBy=100 WHERE AD_Field_ID=1132428
;

-- 18 de fev de 2026 15:05:24 BRT
UPDATE AD_Field SET SeqNoGrid=0,IsDisplayedGrid='N', Updated=statement_timestamp(), UpdatedBy=100 WHERE AD_Field_ID=1132429
;

-- 18 de fev de 2026 15:05:24 BRT
UPDATE AD_Field SET SeqNoGrid=0,IsDisplayedGrid='N', Updated=statement_timestamp(), UpdatedBy=100 WHERE AD_Field_ID=1132430
;

-- 18 de fev de 2026 15:05:24 BRT
UPDATE AD_Field SET SeqNoGrid=0,IsDisplayedGrid='N', Updated=statement_timestamp(), UpdatedBy=100 WHERE AD_Field_ID=1132431
;

-- 18 de fev de 2026 15:05:24 BRT
UPDATE AD_Field SET SeqNoGrid=0,IsDisplayedGrid='N', Updated=statement_timestamp(), UpdatedBy=100 WHERE AD_Field_ID=1132432
;

-- 18 de fev de 2026 15:05:24 BRT
UPDATE AD_Field SET SeqNoGrid=0,IsDisplayedGrid='N', Updated=statement_timestamp(), UpdatedBy=100 WHERE AD_Field_ID=1132433
;

-- 18 de fev de 2026 15:05:24 BRT
UPDATE AD_Field SET SeqNoGrid=0,IsDisplayedGrid='N', Updated=statement_timestamp(), UpdatedBy=100 WHERE AD_Field_ID=1132434
;

-- 18 de fev de 2026 15:05:24 BRT
UPDATE AD_Field SET SeqNoGrid=0,IsDisplayedGrid='N', Updated=statement_timestamp(), UpdatedBy=100 WHERE AD_Field_ID=1132435
;

-- 18 de fev de 2026 15:05:24 BRT
UPDATE AD_Field SET SeqNoGrid=20,IsDisplayedGrid='Y', Updated=statement_timestamp(), UpdatedBy=100 WHERE AD_Field_ID=1132418
;

-- 18 de fev de 2026 15:05:24 BRT
UPDATE AD_Field SET SeqNoGrid=30,IsDisplayedGrid='Y', Updated=statement_timestamp(), UpdatedBy=100 WHERE AD_Field_ID=1132420
;

-- 18 de fev de 2026 15:05:24 BRT
UPDATE AD_Field SET SeqNoGrid=40,IsDisplayedGrid='Y', Updated=statement_timestamp(), UpdatedBy=100 WHERE AD_Field_ID=1132423
;

-- 18 de fev de 2026 15:05:24 BRT
UPDATE AD_Field SET SeqNoGrid=50,IsDisplayedGrid='Y', Updated=statement_timestamp(), UpdatedBy=100 WHERE AD_Field_ID=1132424
;

-- 18 de fev de 2026 15:05:24 BRT
UPDATE AD_Field SET SeqNoGrid=60,IsDisplayedGrid='Y', Updated=statement_timestamp(), UpdatedBy=100 WHERE AD_Field_ID=1132412
;

-- 18 de fev de 2026 15:05:24 BRT
UPDATE AD_Field SET SeqNoGrid=70,IsDisplayedGrid='Y', Updated=statement_timestamp(), UpdatedBy=100 WHERE AD_Field_ID=1132413
;

-- 18 de fev de 2026 15:05:24 BRT
UPDATE AD_Field SET SeqNoGrid=100,IsDisplayedGrid='Y', Updated=statement_timestamp(), UpdatedBy=100 WHERE AD_Field_ID=1132425
;

-- 18 de fev de 2026 15:05:24 BRT
UPDATE AD_Field SET SeqNoGrid=110,IsDisplayedGrid='Y', Updated=statement_timestamp(), UpdatedBy=100 WHERE AD_Field_ID=1132411
;

-- 18 de fev de 2026 15:05:42 BRT
INSERT INTO AD_Menu (AD_Menu_ID,Name,"action",AD_Window_ID,AD_Client_ID,AD_Org_ID,IsActive,Created,CreatedBy,Updated,UpdatedBy,IsSummary,IsSOTrx,IsReadOnly,EntityType,IsCentrallyMaintained,AD_Menu_UU) VALUES (1120459,'NFS-e DF-e','W',1120195,0,0,'Y',TO_TIMESTAMP('2026-02-18 15:05:42','YYYY-MM-DD HH24:MI:SS'),100,TO_TIMESTAMP('2026-02-18 15:05:42','YYYY-MM-DD HH24:MI:SS'),100,'N','Y','N','LBRA','Y','b3f30422-9bb4-485f-81ef-848f79a7dcef')
;

-- 18 de fev de 2026 15:05:42 BRT
INSERT INTO AD_TreeNodeMM (AD_Client_ID,AD_Org_ID, IsActive,Created,CreatedBy,Updated,UpdatedBy, AD_Tree_ID, Node_ID, Parent_ID, SeqNo, AD_TreeNodeMM_UU) SELECT t.AD_Client_ID, 0, 'Y', statement_timestamp(), 100, statement_timestamp(), 100,t.AD_Tree_ID, 1120459, 0, 999, Generate_UUID() FROM AD_Tree t WHERE t.AD_Client_ID=0 AND t.IsActive='Y' AND t.IsAllNodes='Y' AND t.TreeType='MM' AND NOT EXISTS (SELECT * FROM AD_TreeNodeMM e WHERE e.AD_Tree_ID=t.AD_Tree_ID AND Node_ID=1120459)
;

-- 18 de fev de 2026 15:05:47 BRT
UPDATE AD_TreeNodeMM SET Parent_ID=0, SeqNo=0, Updated=statement_timestamp() WHERE AD_Tree_ID=10 AND Node_ID=218
;

-- 18 de fev de 2026 15:05:47 BRT
UPDATE AD_TreeNodeMM SET Parent_ID=0, SeqNo=1, Updated=statement_timestamp() WHERE AD_Tree_ID=10 AND Node_ID=153
;

-- 18 de fev de 2026 15:05:47 BRT
UPDATE AD_TreeNodeMM SET Parent_ID=0, SeqNo=2, Updated=statement_timestamp() WHERE AD_Tree_ID=10 AND Node_ID=263
;

-- 18 de fev de 2026 15:05:47 BRT
UPDATE AD_TreeNodeMM SET Parent_ID=0, SeqNo=3, Updated=statement_timestamp() WHERE AD_Tree_ID=10 AND Node_ID=166
;

-- 18 de fev de 2026 15:05:47 BRT
UPDATE AD_TreeNodeMM SET Parent_ID=0, SeqNo=4, Updated=statement_timestamp() WHERE AD_Tree_ID=10 AND Node_ID=203
;

-- 18 de fev de 2026 15:05:47 BRT
UPDATE AD_TreeNodeMM SET Parent_ID=0, SeqNo=5, Updated=statement_timestamp() WHERE AD_Tree_ID=10 AND Node_ID=53242
;

-- 18 de fev de 2026 15:05:47 BRT
UPDATE AD_TreeNodeMM SET Parent_ID=0, SeqNo=6, Updated=statement_timestamp() WHERE AD_Tree_ID=10 AND Node_ID=1120359
;

-- 18 de fev de 2026 15:05:47 BRT
UPDATE AD_TreeNodeMM SET Parent_ID=0, SeqNo=7, Updated=statement_timestamp() WHERE AD_Tree_ID=10 AND Node_ID=236
;

-- 18 de fev de 2026 15:05:47 BRT
UPDATE AD_TreeNodeMM SET Parent_ID=0, SeqNo=8, Updated=statement_timestamp() WHERE AD_Tree_ID=10 AND Node_ID=183
;

-- 18 de fev de 2026 15:05:47 BRT
UPDATE AD_TreeNodeMM SET Parent_ID=0, SeqNo=9, Updated=statement_timestamp() WHERE AD_Tree_ID=10 AND Node_ID=160
;

-- 18 de fev de 2026 15:05:47 BRT
UPDATE AD_TreeNodeMM SET Parent_ID=0, SeqNo=10, Updated=statement_timestamp() WHERE AD_Tree_ID=10 AND Node_ID=278
;

-- 18 de fev de 2026 15:05:47 BRT
UPDATE AD_TreeNodeMM SET Parent_ID=0, SeqNo=11, Updated=statement_timestamp() WHERE AD_Tree_ID=10 AND Node_ID=345
;

-- 18 de fev de 2026 15:05:47 BRT
UPDATE AD_TreeNodeMM SET Parent_ID=0, SeqNo=12, Updated=statement_timestamp() WHERE AD_Tree_ID=10 AND Node_ID=53296
;

-- 18 de fev de 2026 15:05:47 BRT
UPDATE AD_TreeNodeMM SET Parent_ID=0, SeqNo=13, Updated=statement_timestamp() WHERE AD_Tree_ID=10 AND Node_ID=53014
;

-- 18 de fev de 2026 15:05:47 BRT
UPDATE AD_TreeNodeMM SET Parent_ID=0, SeqNo=14, Updated=statement_timestamp() WHERE AD_Tree_ID=10 AND Node_ID=53108
;

-- 18 de fev de 2026 15:05:47 BRT
UPDATE AD_TreeNodeMM SET Parent_ID=0, SeqNo=15, Updated=statement_timestamp() WHERE AD_Tree_ID=10 AND Node_ID=1000000
;

-- 18 de fev de 2026 15:05:47 BRT
UPDATE AD_TreeNodeMM SET Parent_ID=1120451, SeqNo=0, Updated=statement_timestamp() WHERE AD_Tree_ID=10 AND Node_ID=1120449
;

-- 18 de fev de 2026 15:05:47 BRT
UPDATE AD_TreeNodeMM SET Parent_ID=1120451, SeqNo=1, Updated=statement_timestamp() WHERE AD_Tree_ID=10 AND Node_ID=1120450
;

-- 18 de fev de 2026 15:05:47 BRT
UPDATE AD_TreeNodeMM SET Parent_ID=1120451, SeqNo=2, Updated=statement_timestamp() WHERE AD_Tree_ID=10 AND Node_ID=1120458
;

-- 18 de fev de 2026 15:05:47 BRT
UPDATE AD_TreeNodeMM SET Parent_ID=1120451, SeqNo=3, Updated=statement_timestamp() WHERE AD_Tree_ID=10 AND Node_ID=1120459
;

-- 18 de fev de 2026 15:44:25 BRT
INSERT INTO AD_Process (AD_Process_ID,AD_Client_ID,AD_Org_ID,IsActive,Created,CreatedBy,Updated,UpdatedBy,Name,Description,Help,IsReport,Value,IsDirectPrint,Classname,AccessLevel,EntityType,Statistic_Count,Statistic_Seconds,IsBetaFunctionality,IsServerProcess,ShowHelp,CopyFromProcess,AD_Process_UU,AllowMultipleExecution) VALUES (1120351,0,0,'Y',TO_TIMESTAMP('2026-02-18 15:44:25','YYYY-MM-DD HH24:MI:SS'),100,TO_TIMESTAMP('2026-02-18 15:44:25','YYYY-MM-DD HH24:MI:SS'),100,'Get Partner NFS-e DF-e','Get DFe','Consult CT-e Issued to you on government SeFaz','N','LBR_NFSeGetDFe','N','org.kenos.idempiere.lbr.nfse.process.GetNFSeDFe','3','U',0,0,'N','N','Y','N','6080248e-d7e1-489c-ac6f-0fbbbe9bc6ee','P')
;

-- 18 de fev de 2026 15:44:32 BRT
UPDATE AD_Process SET EntityType='LBRA',Updated=TO_TIMESTAMP('2026-02-18 15:44:32','YYYY-MM-DD HH24:MI:SS'),UpdatedBy=100 WHERE AD_Process_ID=1120351
;

-- 18 de fev de 2026 15:45:27 BRT
INSERT INTO AD_Process_Para (AD_Process_Para_ID,AD_Client_ID,AD_Org_ID,IsActive,Created,CreatedBy,Updated,UpdatedBy,Name,Description,Help,AD_Process_ID,SeqNo,AD_Reference_ID,AD_Reference_Value_ID,IsRange,FieldLength,IsMandatory,ColumnName,IsCentrallyMaintained,EntityType,AD_Element_ID,AD_Process_Para_UU,IsEncrypted) VALUES (1120686,0,0,'Y',TO_TIMESTAMP('2026-02-18 15:45:27','YYYY-MM-DD HH24:MI:SS'),100,TO_TIMESTAMP('2026-02-18 15:45:27','YYYY-MM-DD HH24:MI:SS'),100,'Organization','Organizational entity within client','An organization is a unit of your client or legal entity - examples are store, department. You can share data between organizations.',1120351,10,19,322,'N',0,'Y','AD_Org_ID','Y','LBRA',113,'3576d10c-2c4e-4d32-8b8a-e6eebcac1b6e','N')
;

-- 18 de fev de 2026 15:45:53 BRT
INSERT INTO AD_Process_Para (AD_Process_Para_ID,AD_Client_ID,AD_Org_ID,IsActive,Created,CreatedBy,Updated,UpdatedBy,Name,Description,Help,AD_Process_ID,SeqNo,AD_Reference_ID,IsRange,FieldLength,IsMandatory,ColumnName,IsCentrallyMaintained,EntityType,AD_Element_ID,AD_Process_Para_UU,IsEncrypted) VALUES (1120687,0,0,'Y',TO_TIMESTAMP('2026-02-18 15:45:53','YYYY-MM-DD HH24:MI:SS'),100,TO_TIMESTAMP('2026-02-18 15:45:53','YYYY-MM-DD HH24:MI:SS'),100,'NSU','Unic Sequencial Number used on Manifest of Fiscal Documento','Unic Sequencial Number used on Manifest of Fiscal Documento',1120351,20,10,'N',15,'N','LBR_NSU','Y','LBRA',1122885,'172a17d7-d259-4ea4-9180-69f3bc880be5','N')
;

-- 18 de fev de 2026 15:46:09 BRT
INSERT INTO AD_Process_Para (AD_Process_Para_ID,AD_Client_ID,AD_Org_ID,IsActive,Created,CreatedBy,Updated,UpdatedBy,Name,AD_Process_ID,SeqNo,AD_Reference_ID,IsRange,FieldLength,IsMandatory,DefaultValue,ColumnName,IsCentrallyMaintained,EntityType,AD_Element_ID,AD_Process_Para_UU,IsEncrypted) VALUES (1120688,0,0,'Y',TO_TIMESTAMP('2026-02-18 15:46:09','YYYY-MM-DD HH24:MI:SS'),100,TO_TIMESTAMP('2026-02-18 15:46:09','YYYY-MM-DD HH24:MI:SS'),100,'Force Execution',1120351,30,20,'N',0,'Y','N','LBR_ForceExec','Y','LBRA',1123218,'bc0807cc-4409-4bf0-8db1-5a8d34ba9c02','N')
;

-- 18 de fev de 2026 15:47:01 BRT
INSERT INTO AD_Process_Para (AD_Process_Para_ID,AD_Client_ID,AD_Org_ID,IsActive,Created,CreatedBy,Updated,UpdatedBy,Name,AD_Process_ID,SeqNo,AD_Reference_ID,AD_Reference_Value_ID,IsRange,FieldLength,IsMandatory,ColumnName,IsCentrallyMaintained,EntityType,AD_Element_ID,AD_Process_Para_UU,IsEncrypted) VALUES (1120689,0,0,'Y',TO_TIMESTAMP('2026-02-18 15:47:01','YYYY-MM-DD HH24:MI:SS'),100,TO_TIMESTAMP('2026-02-18 15:47:01','YYYY-MM-DD HH24:MI:SS'),100,'NFe Environment',1120351,40,17,1100001,'N',0,'Y','lbr_NFeEnv','Y','LBRA',1100011,'cecca072-8bd0-4f50-aec1-5192e8820d09','N')
;

-- 18 de fev de 2026 15:47:19 BRT
INSERT INTO AD_Process_Para (AD_Process_Para_ID,AD_Client_ID,AD_Org_ID,IsActive,Created,CreatedBy,Updated,UpdatedBy,Name,Description,Help,AD_Process_ID,SeqNo,AD_Reference_ID,IsRange,FieldLength,IsMandatory,DefaultValue,ColumnName,IsCentrallyMaintained,EntityType,AD_Element_ID,AD_Process_Para_UU,IsEncrypted) VALUES (1120690,0,0,'Y',TO_TIMESTAMP('2026-02-18 15:47:19','YYYY-MM-DD HH24:MI:SS'),100,TO_TIMESTAMP('2026-02-18 15:47:19','YYYY-MM-DD HH24:MI:SS'),100,'Pre Processing','Process SQL before executing the query','Could be Update/Delete/etc. statement',1120351,50,20,'N',0,'Y','N','PreProcessing','Y','LBRA',2086,'27735458-2461-4cdc-a76e-592b3cedc15a','N')
;

-- 18 de fev de 2026 15:47:46 BRT
INSERT INTO AD_Menu (AD_Menu_ID,Name,"action",AD_Client_ID,AD_Org_ID,IsActive,Created,CreatedBy,Updated,UpdatedBy,IsSummary,AD_Process_ID,IsSOTrx,IsReadOnly,EntityType,IsCentrallyMaintained,AD_Menu_UU) VALUES (1120460,'Get Partner NFS-e DF-e','P',0,0,'Y',TO_TIMESTAMP('2026-02-18 15:47:45','YYYY-MM-DD HH24:MI:SS'),100,TO_TIMESTAMP('2026-02-18 15:47:45','YYYY-MM-DD HH24:MI:SS'),100,'N',1120351,'Y','N','LBRA','Y','119ac9c5-c290-4398-9934-954078aeed37')
;

-- 18 de fev de 2026 15:47:46 BRT
INSERT INTO AD_TreeNodeMM (AD_Client_ID,AD_Org_ID, IsActive,Created,CreatedBy,Updated,UpdatedBy, AD_Tree_ID, Node_ID, Parent_ID, SeqNo, AD_TreeNodeMM_UU) SELECT t.AD_Client_ID, 0, 'Y', statement_timestamp(), 100, statement_timestamp(), 100,t.AD_Tree_ID, 1120460, 0, 999, Generate_UUID() FROM AD_Tree t WHERE t.AD_Client_ID=0 AND t.IsActive='Y' AND t.IsAllNodes='Y' AND t.TreeType='MM' AND NOT EXISTS (SELECT * FROM AD_TreeNodeMM e WHERE e.AD_Tree_ID=t.AD_Tree_ID AND Node_ID=1120460)
;

-- 18 de fev de 2026 15:47:50 BRT
UPDATE AD_TreeNodeMM SET Parent_ID=0, SeqNo=0, Updated=statement_timestamp() WHERE AD_Tree_ID=10 AND Node_ID=218
;

-- 18 de fev de 2026 15:47:50 BRT
UPDATE AD_TreeNodeMM SET Parent_ID=0, SeqNo=1, Updated=statement_timestamp() WHERE AD_Tree_ID=10 AND Node_ID=153
;

-- 18 de fev de 2026 15:47:50 BRT
UPDATE AD_TreeNodeMM SET Parent_ID=0, SeqNo=2, Updated=statement_timestamp() WHERE AD_Tree_ID=10 AND Node_ID=263
;

-- 18 de fev de 2026 15:47:50 BRT
UPDATE AD_TreeNodeMM SET Parent_ID=0, SeqNo=3, Updated=statement_timestamp() WHERE AD_Tree_ID=10 AND Node_ID=166
;

-- 18 de fev de 2026 15:47:50 BRT
UPDATE AD_TreeNodeMM SET Parent_ID=0, SeqNo=4, Updated=statement_timestamp() WHERE AD_Tree_ID=10 AND Node_ID=203
;

-- 18 de fev de 2026 15:47:50 BRT
UPDATE AD_TreeNodeMM SET Parent_ID=0, SeqNo=5, Updated=statement_timestamp() WHERE AD_Tree_ID=10 AND Node_ID=53242
;

-- 18 de fev de 2026 15:47:50 BRT
UPDATE AD_TreeNodeMM SET Parent_ID=0, SeqNo=6, Updated=statement_timestamp() WHERE AD_Tree_ID=10 AND Node_ID=1120359
;

-- 18 de fev de 2026 15:47:50 BRT
UPDATE AD_TreeNodeMM SET Parent_ID=0, SeqNo=7, Updated=statement_timestamp() WHERE AD_Tree_ID=10 AND Node_ID=236
;

-- 18 de fev de 2026 15:47:50 BRT
UPDATE AD_TreeNodeMM SET Parent_ID=0, SeqNo=8, Updated=statement_timestamp() WHERE AD_Tree_ID=10 AND Node_ID=183
;

-- 18 de fev de 2026 15:47:50 BRT
UPDATE AD_TreeNodeMM SET Parent_ID=0, SeqNo=9, Updated=statement_timestamp() WHERE AD_Tree_ID=10 AND Node_ID=160
;

-- 18 de fev de 2026 15:47:50 BRT
UPDATE AD_TreeNodeMM SET Parent_ID=0, SeqNo=10, Updated=statement_timestamp() WHERE AD_Tree_ID=10 AND Node_ID=278
;

-- 18 de fev de 2026 15:47:50 BRT
UPDATE AD_TreeNodeMM SET Parent_ID=0, SeqNo=11, Updated=statement_timestamp() WHERE AD_Tree_ID=10 AND Node_ID=345
;

-- 18 de fev de 2026 15:47:50 BRT
UPDATE AD_TreeNodeMM SET Parent_ID=0, SeqNo=12, Updated=statement_timestamp() WHERE AD_Tree_ID=10 AND Node_ID=53296
;

-- 18 de fev de 2026 15:47:50 BRT
UPDATE AD_TreeNodeMM SET Parent_ID=0, SeqNo=13, Updated=statement_timestamp() WHERE AD_Tree_ID=10 AND Node_ID=53014
;

-- 18 de fev de 2026 15:47:50 BRT
UPDATE AD_TreeNodeMM SET Parent_ID=0, SeqNo=14, Updated=statement_timestamp() WHERE AD_Tree_ID=10 AND Node_ID=53108
;

-- 18 de fev de 2026 15:47:50 BRT
UPDATE AD_TreeNodeMM SET Parent_ID=0, SeqNo=15, Updated=statement_timestamp() WHERE AD_Tree_ID=10 AND Node_ID=1000000
;

-- 18 de fev de 2026 15:47:50 BRT
UPDATE AD_TreeNodeMM SET Parent_ID=1120451, SeqNo=0, Updated=statement_timestamp() WHERE AD_Tree_ID=10 AND Node_ID=1120449
;

-- 18 de fev de 2026 15:47:50 BRT
UPDATE AD_TreeNodeMM SET Parent_ID=1120451, SeqNo=1, Updated=statement_timestamp() WHERE AD_Tree_ID=10 AND Node_ID=1120450
;

-- 18 de fev de 2026 15:47:50 BRT
UPDATE AD_TreeNodeMM SET Parent_ID=1120451, SeqNo=2, Updated=statement_timestamp() WHERE AD_Tree_ID=10 AND Node_ID=1120458
;

-- 18 de fev de 2026 15:47:50 BRT
UPDATE AD_TreeNodeMM SET Parent_ID=1120451, SeqNo=3, Updated=statement_timestamp() WHERE AD_Tree_ID=10 AND Node_ID=1120459
;

-- 18 de fev de 2026 15:47:50 BRT
UPDATE AD_TreeNodeMM SET Parent_ID=1120451, SeqNo=4, Updated=statement_timestamp() WHERE AD_Tree_ID=10 AND Node_ID=1120460
;

-- 18 de fev de 2026 19:02:10 BRT
UPDATE AD_Column SET FieldLength=15, AD_Reference_ID=11,Updated=TO_TIMESTAMP('2026-02-18 19:02:10','YYYY-MM-DD HH24:MI:SS'),UpdatedBy=100 WHERE AD_Column_ID=1134536
;

-- 18 de fev de 2026 19:25:12 BRT
UPDATE AD_Window SET EntityType='LBRA',Updated=TO_TIMESTAMP('2026-02-18 19:25:12','YYYY-MM-DD HH24:MI:SS'),UpdatedBy=100 WHERE AD_Window_ID=1120194
;

-- 18 de fev de 2026 19:26:06 BRT
UPDATE AD_Tab SET AD_Table_ID=227,Updated=TO_TIMESTAMP('2026-02-18 19:26:06','YYYY-MM-DD HH24:MI:SS'),UpdatedBy=100 WHERE AD_Tab_ID=1120550
;

-- 18 de fev de 2026 19:26:21 BRT
UPDATE AD_Tab SET AD_Table_ID=112,Updated=TO_TIMESTAMP('2026-02-18 19:26:21','YYYY-MM-DD HH24:MI:SS'),UpdatedBy=100 WHERE AD_Tab_ID=1120550
;

-- 18 de fev de 2026 19:26:47 BRT
INSERT INTO AD_Field (AD_Field_ID,Name,Description,Help,AD_Tab_ID,AD_Column_ID,IsDisplayed,DisplayLength,SeqNo,SortNo,IsSameLine,IsHeading,IsFieldOnly,IsEncrypted,AD_Client_ID,AD_Org_ID,IsActive,Created,CreatedBy,Updated,UpdatedBy,IsReadOnly,IsCentrallyMaintained,EntityType,AD_Field_UU,IsDisplayedGrid,SeqNoGrid,XPosition,ColumnSpan,NumLines,IsQuickEntry,IsDefaultFocus,IsAdvancedField) VALUES (1132436,'Client','Client/Tenant for this installation.','A Client is a company or a legal entity. You cannot share data between Clients. Tenant is a synonym for Client.',1120550,207,'Y',0,10,0,'N','N','N','N',0,0,'Y',TO_TIMESTAMP('2026-02-18 19:26:46','YYYY-MM-DD HH24:MI:SS'),100,TO_TIMESTAMP('2026-02-18 19:26:46','YYYY-MM-DD HH24:MI:SS'),100,'N','Y','LBRA','c4867e09-737a-41b3-958e-4fd2e7d4c6bf','Y',10,1,1,1,'N','N','N')
;

-- 18 de fev de 2026 19:27:00 BRT
INSERT INTO AD_Field (AD_Field_ID,Name,Description,Help,AD_Tab_ID,AD_Column_ID,IsDisplayed,DisplayLength,SeqNo,SortNo,IsSameLine,IsHeading,IsFieldOnly,IsEncrypted,AD_Client_ID,AD_Org_ID,IsActive,Created,CreatedBy,Updated,UpdatedBy,IsReadOnly,IsCentrallyMaintained,EntityType,AD_Field_UU,IsDisplayedGrid,SeqNoGrid,XPosition,ColumnSpan,NumLines,IsQuickEntry,IsDefaultFocus,IsAdvancedField) VALUES (1132437,'Search Key','Search key for the record in the format required - must be unique','A search key allows you a fast method of finding a particular record.
If you leave the search key empty, the system automatically creates a numeric number.  The document sequence used for this fallback number is defined in the "Maintain Sequence" window with the name "DocumentNo_<TableName>", where TableName is the actual name of the table (e.g. C_Order).',1120550,4773,'Y',0,20,0,'N','N','N','N',0,0,'Y',TO_TIMESTAMP('2026-02-18 19:27:00','YYYY-MM-DD HH24:MI:SS'),100,TO_TIMESTAMP('2026-02-18 19:27:00','YYYY-MM-DD HH24:MI:SS'),100,'N','Y','LBRA','aeb6450e-55a1-4c32-bf8e-d5075642db3c','Y',20,1,1,1,'N','N','N')
;

-- 18 de fev de 2026 19:27:13 BRT
INSERT INTO AD_Field (AD_Field_ID,Name,Description,Help,AD_Tab_ID,AD_Column_ID,IsDisplayed,DisplayLength,SeqNo,SortNo,IsSameLine,IsHeading,IsFieldOnly,IsEncrypted,AD_Client_ID,AD_Org_ID,IsActive,Created,CreatedBy,Updated,UpdatedBy,IsReadOnly,IsCentrallyMaintained,EntityType,AD_Field_UU,IsDisplayedGrid,SeqNoGrid,XPosition,ColumnSpan,NumLines,IsQuickEntry,IsDefaultFocus,IsAdvancedField) VALUES (1132438,'Name','Alphanumeric identifier of the entity','The name of an entity (record) is used as an default search option in addition to the search key. The name is up to 60 characters in length.',1120550,208,'Y',0,30,0,'N','N','N','N',0,0,'Y',TO_TIMESTAMP('2026-02-18 19:27:12','YYYY-MM-DD HH24:MI:SS'),100,TO_TIMESTAMP('2026-02-18 19:27:12','YYYY-MM-DD HH24:MI:SS'),100,'N','Y','LBRA','71fcd467-c479-44f8-80ad-e5b409b13363','Y',20,1,1,1,'N','N','N')
;

-- 18 de fev de 2026 19:27:33 BRT
UPDATE AD_Field SET IsDisplayed='Y', SeqNo=20, AD_Reference_Value_ID=NULL, AD_Val_Rule_ID=NULL, XPosition=3, IsToolbarButton=NULL,Updated=TO_TIMESTAMP('2026-02-18 19:27:33','YYYY-MM-DD HH24:MI:SS'),UpdatedBy=100 WHERE AD_Field_ID=1132437
;

-- 18 de fev de 2026 19:27:33 BRT
UPDATE AD_Field SET SeqNo=30, AD_Reference_Value_ID=NULL, AD_Val_Rule_ID=NULL, ColumnSpan=3, IsToolbarButton=NULL,Updated=TO_TIMESTAMP('2026-02-18 19:27:33','YYYY-MM-DD HH24:MI:SS'),UpdatedBy=100 WHERE AD_Field_ID=1132438
;

-- 18 de fev de 2026 19:27:48 BRT
UPDATE AD_Field SET SeqNoGrid=0,IsDisplayedGrid='N', Updated=statement_timestamp(), UpdatedBy=100 WHERE AD_Field_ID=1132395
;

-- 18 de fev de 2026 19:27:48 BRT
UPDATE AD_Field SET SeqNoGrid=10,IsDisplayedGrid='Y', Updated=statement_timestamp(), UpdatedBy=100 WHERE AD_Field_ID=1132396
;

-- 18 de fev de 2026 19:27:48 BRT
UPDATE AD_Field SET SeqNoGrid=20,IsDisplayedGrid='Y', Updated=statement_timestamp(), UpdatedBy=100 WHERE AD_Field_ID=1132399
;

-- 18 de fev de 2026 19:27:51 BRT
UPDATE AD_Field SET SeqNoGrid=0,IsDisplayedGrid='N', Updated=statement_timestamp(), UpdatedBy=100 WHERE AD_Field_ID=1132401
;

-- 18 de fev de 2026 19:27:51 BRT
UPDATE AD_Field SET SeqNoGrid=10,IsDisplayedGrid='Y', Updated=statement_timestamp(), UpdatedBy=100 WHERE AD_Field_ID=1132402
;

-- 18 de fev de 2026 19:27:51 BRT
UPDATE AD_Field SET SeqNoGrid=20,IsDisplayedGrid='Y', Updated=statement_timestamp(), UpdatedBy=100 WHERE AD_Field_ID=1132405
;

-- 18 de fev de 2026 19:28:10 BRT
UPDATE AD_Table SET AD_Window_ID=1120194,Updated=TO_TIMESTAMP('2026-02-18 19:28:10','YYYY-MM-DD HH24:MI:SS'),UpdatedBy=100 WHERE AD_Table_ID=1120797
;

-- 18 de fev de 2026 19:28:21 BRT
UPDATE AD_Table SET AD_Window_ID=1120194,Updated=TO_TIMESTAMP('2026-02-18 19:28:21','YYYY-MM-DD HH24:MI:SS'),UpdatedBy=100 WHERE AD_Table_ID=1120798
;

-- 18 de fev de 2026 19:28:45 BRT
UPDATE AD_Table SET AD_Window_ID=1120195,Updated=TO_TIMESTAMP('2026-02-18 19:28:45','YYYY-MM-DD HH24:MI:SS'),UpdatedBy=100 WHERE AD_Table_ID=1120799
;

-- 18 de fev de 2026 19:29:04 BRT
UPDATE AD_Tab SET WhereClause='AD_Client.AD_Client_ID=@#AD_Client_ID@',Updated=TO_TIMESTAMP('2026-02-18 19:29:04','YYYY-MM-DD HH24:MI:SS'),UpdatedBy=100 WHERE AD_Tab_ID=1120550
;

-- 18 de fev de 2026 19:29:04 BRT
SELECT Register_Migration_Script ('202602171000_NFSeDFe.sql') FROM DUAL
;