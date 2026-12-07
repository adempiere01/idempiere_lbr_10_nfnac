-- 23 de abr de 2026 12:10:00 BRT
INSERT INTO LBR_NFSeProvider (LBR_NFSeProvider_ID,LBR_NFSeProvider_UU,AD_Client_ID,AD_Org_ID,IsActive,Created,CreatedBy,Updated,UpdatedBy,Name,Classname) VALUES (1120004,'37fd8819-1b9a-4888-ba69-5c909f300b38',0,0,'Y',TO_TIMESTAMP('2026-04-23 12:10:00','YYYY-MM-DD HH24:MI:SS'),100,TO_TIMESTAMP('2026-04-23 12:10:00','YYYY-MM-DD HH24:MI:SS'),100,'NFS-e ABRASF (v2.03)','org.kenos.idempiere.lbr.nfse.NFSeABRASFV203')
;

SELECT Register_Migration_Script ('202604231211_NFSeABRASFV203.sql') FROM DUAL
;
