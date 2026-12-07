-- 13 de jan de 2026 00:42:40 BRT
UPDATE LBR_NFSeProvider SET Name='NFS-e São Paulo (v02)',Updated=TO_TIMESTAMP('2026-01-13 00:42:40','YYYY-MM-DD HH24:MI:SS'),UpdatedBy=100 WHERE LBR_NFSeProvider_ID=1120001
;

-- 13 de jan de 2026 00:42:47 BRT
INSERT INTO LBR_NFSeProvider (LBR_NFSeProvider_ID,LBR_NFSeProvider_UU,AD_Client_ID,AD_Org_ID,IsActive,Created,CreatedBy,Updated,UpdatedBy,Name,Classname) VALUES (1120003,'c25d2186-1db8-488a-b591-5cc5ef2be6aa',0,0,'Y',TO_TIMESTAMP('2026-01-13 00:42:46','YYYY-MM-DD HH24:MI:SS'),100,TO_TIMESTAMP('2026-01-13 00:42:46','YYYY-MM-DD HH24:MI:SS'),100,'NFS-e São Paulo (v01)','org.kenos.idempiere.lbr.nfse.NFSeSaoPauloV01')
;

-- 13 de jan de 2026 00:43:15 BRT
INSERT INTO LBR_NFSeProviderURL (LBR_NFSeProviderURL_ID,LBR_NFSeProviderURL_UU,AD_Client_ID,AD_Org_ID,IsActive,Created,CreatedBy,Updated,UpdatedBy,URL,ValidFrom,lbr_NFeEnv,LBR_NFSeProvider_ID) VALUES (1120005,'7dac961d-c4ee-4e8a-bfcf-7fe7486daba1',0,0,'Y',TO_TIMESTAMP('2026-01-13 00:43:15','YYYY-MM-DD HH24:MI:SS'),100,TO_TIMESTAMP('2026-01-13 00:43:15','YYYY-MM-DD HH24:MI:SS'),100,'https://nfews.prefeitura.sp.gov.br',TO_TIMESTAMP('2000-01-01','YYYY-MM-DD'),'1',1120003)
;

-- 13 de jan de 2026 00:43:21 BRT
UPDATE LBR_NFSeProviderURL SET ValidFrom=TO_TIMESTAMP('2000-01-02','YYYY-MM-DD'),Updated=TO_TIMESTAMP('2026-01-13 00:43:21','YYYY-MM-DD HH24:MI:SS'),UpdatedBy=100 WHERE LBR_NFSeProviderURL_ID=1120005
;

-- 13 de jan de 2026 00:43:25 BRT
INSERT INTO LBR_NFSeProviderURL (LBR_NFSeProviderURL_ID,LBR_NFSeProviderURL_UU,AD_Client_ID,AD_Org_ID,IsActive,Created,CreatedBy,Updated,UpdatedBy,URL,ValidFrom,lbr_NFeEnv,LBR_NFSeProvider_ID) VALUES (1120006,'10f633e9-f552-41f6-8020-88134ee5a4c1',0,0,'Y',TO_TIMESTAMP('2026-01-13 00:43:25','YYYY-MM-DD HH24:MI:SS'),100,TO_TIMESTAMP('2026-01-13 00:43:25','YYYY-MM-DD HH24:MI:SS'),100,'https://nfews.prefeitura.sp.gov.br',TO_TIMESTAMP('2000-01-02','YYYY-MM-DD'),'2',1120003)
;

-- 13 de jan de 2026 00:43:25 BRT
SELECT Register_Migration_Script ('202601081541_NFSESPv01.sql') FROM DUAL
;

