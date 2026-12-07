-- 16 de mar de 2026 12:24:22 BRT
UPDATE AD_Table SET AccessLevel='6',Updated=TO_TIMESTAMP('2026-03-16 12:24:22','YYYY-MM-DD HH24:MI:SS'),UpdatedBy=100 WHERE AD_Table_ID=1120547
;

-- 16 de mar de 2026 12:25:17 BRT
INSERT INTO AD_Ref_List (AD_Ref_List_ID,Name,AD_Reference_ID,Value,AD_Client_ID,AD_Org_ID,IsActive,Created,CreatedBy,Updated,UpdatedBy,EntityType,AD_Ref_List_UU) VALUES (1123155,'NFS-e Nacional',1120257,'NN',0,0,'Y',TO_TIMESTAMP('2026-03-16 12:25:16','YYYY-MM-DD HH24:MI:SS'),100,TO_TIMESTAMP('2026-03-16 12:25:16','YYYY-MM-DD HH24:MI:SS'),100,'LBRA','6fcaf943-570a-43f2-93b4-3aab93a4f778')
;

-- 16 de mar de 2026 12:29:23 BRT
INSERT INTO AD_Val_Rule (AD_Val_Rule_ID,Name,Type,Code,AD_Client_ID,AD_Org_ID,IsActive,Created,CreatedBy,Updated,UpdatedBy,EntityType,AD_Val_Rule_UU) VALUES (1120215,'LBR_NFConfig Not NFS-e Nacional','S','NOT (AD_Ref_List.Value = ''NN'' AND AD_Ref_List.AD_Client_ID <> 0)',0,0,'Y',TO_TIMESTAMP('2026-03-16 12:29:22','YYYY-MM-DD HH24:MI:SS'),100,TO_TIMESTAMP('2026-03-16 12:29:22','YYYY-MM-DD HH24:MI:SS'),100,'LBRA','056f75ff-b661-4547-b18e-8b8473d273b0')
;

-- 16 de mar de 2026 12:29:31 BRT
UPDATE AD_Column SET AD_Val_Rule_ID=1120215, AD_Reference_Value_ID=1120257,Updated=TO_TIMESTAMP('2026-03-16 12:29:31','YYYY-MM-DD HH24:MI:SS'),UpdatedBy=100 WHERE AD_Column_ID=1129713
;

-- 16 de mar de 2026 12:32:53 BRT
INSERT INTO AD_Val_Rule (AD_Val_Rule_ID,Name,Description,Type,Code,AD_Client_ID,AD_Org_ID,IsActive,Created,CreatedBy,Updated,UpdatedBy,EntityType,AD_Val_Rule_UU) VALUES (1120216,'AD_Org of Client (excl 0 for client)','All not 0','S','AD_Org.AD_Client_ID=@AD_Client_ID@ AND NOT (AD_Org.AD_Client_ID>0 AND AD_Org.AD_Org_ID=0)',0,0,'Y',TO_TIMESTAMP('2026-03-16 12:32:53','YYYY-MM-DD HH24:MI:SS'),100,TO_TIMESTAMP('2026-03-16 12:32:53','YYYY-MM-DD HH24:MI:SS'),100,'U','d98ddd1f-4113-47ff-8457-77d8e025d324')
;

-- 16 de mar de 2026 12:33:00 BRT
UPDATE AD_Column SET AD_Val_Rule_ID=1120216,Updated=TO_TIMESTAMP('2026-03-16 12:33:00','YYYY-MM-DD HH24:MI:SS'),UpdatedBy=100 WHERE AD_Column_ID=1128806
;

-- 16 de mar de 2026 12:33:51 BRT
UPDATE AD_Field SET DisplayLogic='@lbr_NFModel@=S1 | @lbr_NFModel@=NN', AD_Reference_Value_ID=NULL, AD_Val_Rule_ID=NULL, IsToolbarButton=NULL,Updated=TO_TIMESTAMP('2026-03-16 12:33:51','YYYY-MM-DD HH24:MI:SS'),UpdatedBy=100 WHERE AD_Field_ID=1132343
;

-- 16 de mar de 2026 12:35:09 BRT
INSERT INTO LBR_NFConfig (LBR_NFConfig_ID,AD_Client_ID,AD_Org_ID,IsActive,Created,CreatedBy,Updated,UpdatedBy,lbr_NFeEnv,lbr_DANFEFormat,LBR_ReverseInOut,LBR_ReverseInvoice,LBR_TPEmis,lbr_NFModel,LBR_NFConfig_UU,LBR_IBPTConfiguration,LBR_CSRTID,LBR_ConfigSystemResp,LBR_ISSQNAgreement,LBR_ReverseMovement,SendEMail,DeliveryConfirmation,LBR_DFeAutoRetrieve,LBR_NFSeProvider_ID) VALUES (1120000,0,0,'Y',TO_TIMESTAMP('2026-03-16 12:35:08','YYYY-MM-DD HH24:MI:SS'),100,TO_TIMESTAMP('2026-03-16 12:35:08','YYYY-MM-DD HH24:MI:SS'),100,'1','1','N','N','1','NN','39152d0c-03da-4611-845b-8eceda71592c','C',0,'N','N','N','N','N','N',1120000)
;

SELECT Register_Migration_Script ('202603161236_NFSeNacionalGlobalCfg.sql') FROM DUAL
;
