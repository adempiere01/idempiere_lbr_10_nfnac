-- ============================================================================
-- Configuração IBS/CBS na NFS-e — destrava o cálculo que JÁ existe
-- Banco alvo: db_idemp_56 (192.168.12.118)
-- ATENÇÃO: altera configuração de imposto. Aplique e valide primeiro em TESTE.
-- ============================================================================
--
-- Diagnóstico:
--   O CBS/IBS já é calculado na linha do pedido/fatura (LBR_TaxLine tipo "I"),
--   mas NÃO chega à Nota Fiscal (LBR_NFLineTax) porque os C_Tax filhos do
--   imposto-resumo "Taxa" (C_Tax 2000001) apontam para LBR_TaxName ANTIGOS
--   (tipo P), que não casam com o LBR_TaxName das linhas de imposto (tipo I).
--   O "portão" MLBRNotaFiscalLine.setInvoiceLine casa por LBR_TaxName_ID; sem
--   match, o imposto é descartado e o payload cai no default (CST 000/000001).
--
-- Estado atual confirmado no banco:
--   C_Tax 2000104 (CBS)    -> LBR_TaxName 1120069 (P)  | deve ser 1120015 (I)
--   C_Tax 2000103 (IBSUF)  -> LBR_TaxName 1120097 (P)  | deve ser 1120017 (I)
--   C_Tax 2000106 (IBSMun) -> LBR_TaxName 1120099 (P)  | deve ser 1120016 (I)
--   (os LBR_TaxGroup dos filhos já estão corretos: CBS/IBSUF/IBSMun)
--
-- Obs.: o C_Tax 2000001 é o imposto de serviço padrão — a correção vale para
--       TODAS as NFS-e que o utilizam (Fortaleza e demais). É o comportamento
--       desejado. Notas JÁ geradas precisam ser regeradas para pegar o CBS/IBS.
-- ============================================================================

BEGIN;

-- ---------------------------------------------------------------------------
-- PASSO A (OBRIGATÓRIO): repontar os C_Tax filhos para os TaxName da reforma
--   Os WHERE incluem o taxname antigo esperado — se já estiver corrigido,
--   o UPDATE simplesmente não afeta linhas (idempotente).
-- ---------------------------------------------------------------------------
UPDATE c_tax SET lbr_taxname_id = 1120015, updated = now(), updatedby = 100
 WHERE c_tax_id = 2000104 AND lbr_taxname_id = 1120069;   -- CBS

UPDATE c_tax SET lbr_taxname_id = 1120017, updated = now(), updatedby = 100
 WHERE c_tax_id = 2000103 AND lbr_taxname_id = 1120097;   -- IBSUF

UPDATE c_tax SET lbr_taxname_id = 1120016, updated = now(), updatedby = 100
 WHERE c_tax_id = 2000106 AND lbr_taxname_id = 1120099;   -- IBSMun

-- ---------------------------------------------------------------------------
-- PASSO B (OPCIONAL / REVISAR VALORES FISCAIS): completar CST e Classe
--   Tributária do IBS no template de imposto da Linha de CFOP de Fortaleza
--   (LBR_Tax 4112510). O CBS já tem CST 000 (LBR_TaxStatus 20211) e classe
--   000001 (LBR_TaxClass 1120000); IBSUF/IBSMun estão em branco.
--   >> Os valores abaixo replicam os do CBS (transição). Confirme com a
--      contabilidade os valores corretos de CST/classe do IBS antes de aplicar.
-- ---------------------------------------------------------------------------
UPDATE lbr_taxline
   SET lbr_taxstatus_id = 20211,      -- CST 000
       lbr_taxclass_id  = 1120000,    -- classe 000001
       updated = now(), updatedby = 100
 WHERE lbr_tax_id = 4112510
   AND lbr_taxname_id IN (1120016, 1120017)             -- IBSMun, IBSUF
   AND (lbr_taxstatus_id IS NULL OR lbr_taxclass_id IS NULL);

-- ---------------------------------------------------------------------------
-- CONFERÊNCIA (rode e revise antes do COMMIT)
-- ---------------------------------------------------------------------------
SELECT ct.c_tax_id, ct.name, ct.lbr_taxname_id, tn.name AS taxname, tn.lbr_taxtype
  FROM c_tax ct JOIN lbr_taxname tn ON tn.lbr_taxname_id = ct.lbr_taxname_id
 WHERE ct.c_tax_id IN (2000103, 2000104, 2000106)
 ORDER BY ct.c_tax_id;
-- Esperado: 2000103->1120017(I), 2000104->1120015(I), 2000106->1120016(I)

SELECT tl.lbr_taxname_id, tn.name, tl.lbr_taxrate, tl.lbr_taxstatus_id, tl.lbr_taxclass_id
  FROM lbr_taxline tl JOIN lbr_taxname tn ON tn.lbr_taxname_id = tl.lbr_taxname_id
 WHERE tl.lbr_tax_id = 4112510 AND tn.name IN ('CBS','IBSUF','IBSMun')
 ORDER BY tn.name;

COMMIT;
-- Em caso de dúvida na conferência: ROLLBACK;
