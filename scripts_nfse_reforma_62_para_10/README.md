# Scripts NFSe / Reforma Tributária (LBR 6.2 → aplicados na LBR 10)

13 scripts de migração portados da LBR 6.2 para uma base LBR 10 (NFSe nacional, IBS/CBS, DF-e,
provedores, reforma tributária). Use para **replicar/testar em outro banco**.

> Detalhes do que cada script faz e riscos de upgrade: ver
> `../SCRIPTS_LBR62_APLICADOS_NA_10.md`.

## ⚠️ Atenção: 3 scripts já podem estar aplicados no banco de destino

Bancos que vieram de um dump com o **porte de base** já contêm os **3 primeiros** scripts
(o "grupo base"). Reaplicá-los causa erro (ex.: `relation "lbr_taxclass" already exists`).

Verificado no banco de teste `db_idemp_56_lbr` (2026-07-27):

| Script | Situação nesse banco |
|---|---|
| `202512021542_IBS_CBS.sql` | ✅ **JÁ APLICADO** (tabela `lbr_taxclass` existe, 145 linhas) |
| `202512171912_NFSeNacional.sql` | ✅ **JÁ APLICADO** (`lbr_nfseservicecode` existe) |
| `202512191500_NFSe_NatOp.sql` | ✅ **JÁ APLICADO** (`lbr_nfseoperation` com 16 registros) |
| os demais 10 | ❌ **faltam aplicar** |

**Antes de aplicar, confira no banco de destino** quais dos 13 já existem:
```sql
-- registrados
SELECT name FROM ad_migrationscript WHERE name IN (
 '202512021542_IBS_CBS.sql','202512171912_NFSeNacional.sql','202512191500_NFSe_NatOp.sql',
 '202601081541_DSF.sql','202601081541_NFSESPv01.sql','202602041325_TrxTypeProductionGroup.sql',
 '202602171000_NFSeDFe.sql','202603032011_DPSNoToDFeTable.sql','202603161236_NFSeNacionalGlobalCfg.sql',
 '202603161935_ReconcileNFSeDFe.sql','202603271330_TaxReformMapping.sql','202604231211_NFSeABRASFV203.sql',
 '202607042352_TaxBenefit.sql') ORDER BY name;
```
Aplique **somente os que faltam** (remova os já aplicados do `apply_order.txt`, ou aplique o
`rollback.sql` num banco descartável para reaplicar tudo do zero).

## Ordem de aplicação (cronológica — respeitar!)

```
202512021542_IBS_CBS.sql              # (base — normalmente já aplicado)
202512171912_NFSeNacional.sql         # (base — normalmente já aplicado)
202512191500_NFSe_NatOp.sql           # (base — normalmente já aplicado)
202601081541_DSF.sql
202601081541_NFSESPv01.sql
202602041325_TrxTypeProductionGroup.sql
202602171000_NFSeDFe.sql
202603032011_DPSNoToDFeTable.sql
202603161236_NFSeNacionalGlobalCfg.sql
202603161935_ReconcileNFSeDFe.sql
202603271330_TaxReformMapping.sql
202604231211_NFSeABRASFV203.sql
202607042352_TaxBenefit.sql
```

Essa é a ordem do arquivo `apply_order.txt` (uma por linha).

## Como aplicar em outro banco

1. **Backup** do banco de destino antes de tudo.
2. Rodar o script auxiliar (para/erro no primeiro problema):

```bash
./apply.sh <host> <porta> <usuario> <database>
# ex.: ./apply.sh 192.168.12.99 5432 postgres db_teste
```

O `apply.sh` aplica cada arquivo em transação (`-1 -v ON_ERROR_STOP=1`) na ordem de
`apply_order.txt` e **para** no primeiro erro. Os scripts se registram sozinhos em
`ad_migrationscript`.

## Rollback (para repetir o teste no MESMO banco)

O arquivo **`rollback.sql`** desfaz o que os scripts criaram, permitindo reaplicar sem restaurar
backup. Ele roda em transação única (`BEGIN/COMMIT`) e remove, nesta ordem:

1. **Tabelas físicas** criadas (`DROP TABLE ... CASCADE`): `lbr_taxclass`, `lbr_nfseservicecode`,
   `lbr_nfseprovider`, `lbr_nfseproviderurl`, `lbr_nfseoperation`, `lbr_nfsedfe`, `lbr_nfsedfetype`,
   `lbr_nfsedfeevttype`, `lbr_taxreformmapping`, `lbr_taxbenefit`.
2. **Colunas adicionadas** em tabelas pré-existentes (`M_Product`, `LBR_NotaFiscalLine`, `LBR_TaxLine`,
   `LBR_NFLineTax`, `LBR_NFConfig`, `LBR_ProductionGroup`, `LBR_NBS`).
3. **Metadados de dicionário** (`AD_Field`, `AD_Column`, `AD_Tab`, `AD_Window`, `AD_Process`,
   `AD_Process_Para`, `AD_Menu`, `AD_Ref_List`, `AD_Reference`, `AD_Val_Rule`, `AD_Table`,
   `AD_Element`) — **pelos IDs exatos** inseridos pelos scripts.
4. Os registros em **`ad_migrationscript`** (para permitir reaplicar).

```bash
export PGPASSWORD='<senha>'
psql -h <host> -p <porta> -U <usuario> -d <database> -v ON_ERROR_STOP=1 -f rollback.sql
```

### ⚠️ Avisos do rollback
- **Destrutivo. FAÇA BACKUP antes.** Use apenas em banco de **teste/descartável**.
- Remove por **ID de dicionário** — válido para um banco que recebeu **exatamente estes** scripts.
  Não use num banco onde a LBR 10 oficial já tenha portado esses recursos (os IDs seriam outros).
- As colunas `m_product.c_country_id` e `m_product.c_location_id` são removidas por terem sido criadas
  por estes scripts. Se o seu ambiente as usa para outra finalidade, revise antes de rodar.
- O `DROP ... CASCADE` remove também dados e dependências (constraints/índices) dessas tabelas.

## Observações importantes

- **Base de destino deve ser LBR 10** (mesma origem do porte). Aplicar numa 6.2 pura ou numa 10 já
  atualizada oficialmente pode colidir.
- Se um script já tiver sido aplicado, o registro em `ad_migrationscript` **não** impede a
  reexecução automaticamente aqui (o `apply.sh` roda todos) — para reteste, use um banco limpo ou o
  `rollback.sql`.
- Estes são scripts **PostgreSQL**. Não incluídos os equivalentes Oracle.
