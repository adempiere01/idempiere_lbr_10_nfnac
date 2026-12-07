# Scripts da LBR 6.2 aplicados na LBR 10 (banco `db_idemp_56`)

Este documento descreve os scripts de migração da **LBR 6.2** que foram aplicados sobre uma base
**LBR 10** (porte das funcionalidades de **NFSe nacional / reforma tributária IBS-CBS**), o que cada
um faz, e o **risco em um upgrade futuro da LBR 10**.

Origem: `org.kenos.idempiere.lbr.migration/migration/i6.2/postgresql/`.
Registro de aplicação: tabela `ad_migrationscript` do `db_idemp_56`.

---

## 1. Linha do tempo do que foi aplicado

| Data aplicação | Scripts | Observação |
|---|---|---|
| **2026-01-14** | `202512021542_IBS_CBS.sql`, `202512171912_NFSeNacional.sql`, `202512191500_NFSe_NatOp.sql` | Porte **anterior** (base IBS/CBS + NFSe nacional) |
| **2026-07-20 10:36** | `202601081541_DSF.sql`, `202601081541_NFSESPv01.sql`, `202602041325_TrxTypeProductionGroup.sql`, `202602171000_NFSeDFe.sql`, `202603032011_DPSNoToDFeTable.sql`, `202603161236_NFSeNacionalGlobalCfg.sql`, `202603161935_ReconcileNFSeDFe.sql`, `202604231211_NFSeABRASFV203.sql` | Lote principal do merge |
| **2026-07-20 14:36** | `202603271330_TaxReformMapping.sql`, `202607042352_TaxBenefit.sql` | Complemento (reforma tributária) |

> Todos aplicados com sucesso (`exit=0`) e registrados em `ad_migrationscript`.

---

## 2. O que cada script faz

### Base (aplicados em 14/01)

**`202512021542_IBS_CBS.sql`** — Reforma Tributária (IBS/CBS)
- Cria a tabela **`LBR_TaxClass`** (Classe Tributária / `cClassTrib`) e adiciona a coluna
  **`LBR_TaxClass_ID`** em `LBR_TaxLine` e `LBR_NFLineTax` (com constraints).
- Popula os cadastros: **`LBR_TaxClass`** (138 classes), **`LBR_TaxStatus`** (18 CSTs),
  **`LBR_TaxName` / `LBR_TaxGroup` / `LBR_Tax`** (impostos CBS/IBS).
- Dicionário: `AD_Table`, `AD_Column` (14), `AD_Field` (11), `AD_Element` (2), `AD_Process` (3),
  `AD_Tab`, `AD_Ref_List`, `AD_Val_Rule`.

**`202512171912_NFSeNacional.sql`** — Padrão Nacional da NFSe (o maior, ~2.170 linhas)
- Cria as tabelas **`LBR_NFSeServiceCode`** (código de serviço), **`LBR_NFSeProvider`**,
  **`LBR_NFSeProviderURL`** e **`LBR_NFSeOperation`** (operação de serviço).
- Adiciona colunas em **`M_Product`** (5: ex. `LBR_NFSeServiceCode_ID`, `LBR_NBS_ID`,
  `LBR_NFSeOperation_ID`), **`LBR_NotaFiscalLine`** (2), **`LBR_NFConfig`**, `LBR_NFSeProvider`,
  `LBR_NFSeProviderURL` (11). Cria índice único `NFSeURL_Uniq`.
- Dicionário: `AD_Table` (5), `AD_Window` (3), `AD_Tab` (4), `AD_Column` (64), `AD_Field` (63),
  `AD_Element` (13), `AD_Reference`, `AD_Ref_List` (4).

**`202512191500_NFSe_NatOp.sql`** — Naturezas de Operação NFSe
- Popula **`LBR_NFSeOperation`** com 16 registros (ex.: `030101`, `020101`…), gerado de `natOp.csv`.

### Merge (aplicados em 20/07)

**`202601081541_DSF.sql`** — Provedor NFSe **DSF**
- Insere `LBR_NFSeProvider` + `LBR_NFSeProviderURL` do provedor DSF; adiciona 1 coluna em
  `LBR_NFSeProvider` (+ `AD_Column`/`AD_Field`).

**`202601081541_NFSESPv01.sql`** — Provedor NFSe **São Paulo v01**
- Insere 1 `LBR_NFSeProvider` + 2 `LBR_NFSeProviderURL` (produção/homologação de SP).

**`202602041325_TrxTypeProductionGroup.sql`** — Tipo de transação no Grupo de Produção
- Adiciona coluna em **`LBR_ProductionGroup`** (+ `AD_Column`/`AD_Field`). *(Não é NFSe — veio junto no
  mesmo intervalo de commits.)*

**`202602171000_NFSeDFe.sql`** — Recepção/Distribuição de NFSe (DF-e) (~1.420 linhas)
- Cria as tabelas **`LBR_NFSeDFe`**, **`LBR_NFSeDFeType`** e **`LBR_NFSeDFeEvtType`**.
- Dicionário: `AD_Table` (3), `AD_Window` (2), `AD_Tab` (4), `AD_Column` (54), `AD_Field` (45),
  `AD_Element` (12), `AD_Process` (6).

**`202603032011_DPSNoToDFeTable.sql`** — Nº da DPS na tabela DF-e
- Adiciona 2 colunas em **`LBR_NFSeDFe`** (número da DPS) + dicionário.

**`202603161236_NFSeNacionalGlobalCfg.sql`** — Configuração global NFSe nacional
- Insere um registro em **`LBR_NFConfig`** + `AD_Ref_List` + 2 `AD_Val_Rule`.

**`202603161935_ReconcileNFSeDFe.sql`** — Reconciliação de NFSe DF-e
- Insere 5 `AD_Process` (processos de reconciliação/consulta de documentos NFSe).

**`202604231211_NFSeABRASFV203.sql`** — Provedor NFSe **ABRASF v2.03**
- Insere 1 `LBR_NFSeProvider` (padrão ABRASF 2.03).

**`202603271330_TaxReformMapping.sql`** — De-para da Reforma Tributária
- Cria a tabela **`LBR_TaxReformMapping`** + janela/aba/campos (`AD_Window`, `AD_Tab`, `AD_Table`,
  `AD_Column` (15), `AD_Field` (11), `AD_Element` (3)).

**`202607042352_TaxBenefit.sql`** — Benefícios Fiscais
- Cria a tabela **`LBR_TaxBenefit`** + janelas/abas/campos (`AD_Window` (2), `AD_Tab` (2), `AD_Table`,
  `AD_Column` (19), `AD_Field` (15), `AD_Element` (10)).

---

## 3. Objetos criados/alterados no banco (inventário)

**Tabelas físicas novas:**
`LBR_TaxClass`, `LBR_NFSeServiceCode`, `LBR_NFSeProvider`, `LBR_NFSeProviderURL`,
`LBR_NFSeOperation`, `LBR_NFSeDFe`, `LBR_NFSeDFeType`, `LBR_NFSeDFeEvtType`,
`LBR_TaxReformMapping`, `LBR_TaxBenefit`.

**Colunas adicionadas em tabelas existentes:**
`LBR_TaxLine.LBR_TaxClass_ID`, `LBR_NFLineTax.LBR_TaxClass_ID`,
`M_Product` (código de serviço NFSe, NBS, operação de serviço, etc.),
`LBR_NotaFiscalLine` (NBS/operação e colunas de valor), `LBR_NFConfig`,
`LBR_NFSeProvider`/`LBR_NFSeProviderURL`, `LBR_ProductionGroup`, `LBR_NFSeDFe` (nº DPS).

**Entradas de dicionário (Application Dictionary):**
Novas `AD_Table`, `AD_Column`, `AD_Field`, `AD_Element`, `AD_Window`, `AD_Tab`, `AD_Process`,
`AD_Reference`, `AD_Ref_List`, `AD_Val_Rule` — todas com **IDs atribuídos na linha 6.2** da LBR.

---

## 4. ⚠️ Risco em um upgrade futuro da LBR 10

O ponto crítico é que estes scripts pertencem à **linha 6.2** da LBR, mas foram aplicados numa base
**10**. As funcionalidades (NFSe nacional, IBS/CBS, DF-e, reforma) provavelmente serão portadas
**oficialmente para a LBR 10** com **scripts diferentes** (outros nomes/timestamps) e, muito
provavelmente, **outros IDs de dicionário** para os mesmos objetos. Isso gera conflito.

**Como o conflito acontece:**
1. `ad_migrationscript` controla o "já aplicado" **pelo nome do arquivo**. Os scripts oficiais da 10
   terão **nomes diferentes** → o framework **não** saberá que a funcionalidade já existe e **vai
   rodar de novo**.
2. Ao rodar, os scripts oficiais tentam:
   - `CREATE TABLE`/`ADD COLUMN` de objetos que **já existem** → erro (ou "já existe");
   - `INSERT` no dicionário (`AD_Table`, `AD_Column`, `AD_Element`…) dos **mesmos** objetos com **IDs
     diferentes** → violação de unicidade (ex.: `AD_Element.ColumnName`, `AD_Table.TableName`,
     `(AD_Table_ID, ColumnName)` em `AD_Column`) **ou** duplicação de metadados que quebra a janela/aba.
3. Resultado: migração oficial falha no meio (**banco fica inconsistente / "sujo"**) ou cria
   colunas/campos duplicados no dicionário.

**Recomendações antes de qualquer upgrade da LBR 10:**
- **Backup completo** do `db_idemp_56` antes de aplicar qualquer migração nova.
- **Inventariar** o que foi portado (tabelas/colunas da seção 3 e os 13 scripts deste documento).
- **Comparar por chave natural, não por ID**: para cada objeto (por `AD_Table.TableName`,
  `AD_Element.ColumnName`), verificar se o pacote oficial da 10 cria o mesmo. Onde já existir,
  **pular/reconciliar** em vez de reinserir.
- Se a LBR oficial disponibilizar esses recursos, avaliar **registrar os scripts oficiais como já
  aplicados** (inserir o nome deles em `ad_migrationscript`) para o framework não reexecutá-los —
  **somente** após confirmar que os objetos/dados equivalem.
- Preferir aplicar upgrades **primeiro em um clone** do `db_idemp_56` e validar antes de produção.
- Manter esta lista de 13 scripts documentada — é o "delta" que diferencia este banco de uma LBR 10
  limpa.

**Objetos de maior atenção (mais propensos a colidir):** `LBR_TaxClass`, `LBR_NFSeServiceCode`,
`LBR_NFSeProvider(URL)`, `LBR_NFSeOperation`, `LBR_NFSeDFe*`, `LBR_TaxReformMapping`, `LBR_TaxBenefit`
e as colunas novas em `M_Product`, `LBR_NotaFiscalLine`, `LBR_TaxLine`, `LBR_NFLineTax`.

---

## 5. Como verificar o estado atual no banco

```sql
-- Scripts de migração NFSe/reforma registrados
SELECT name, to_char(updated,'YYYY-MM-DD HH24:MI') AS aplicado
FROM ad_migrationscript
WHERE name ~ '^(2025|2026)[0-9]{8}_'
  AND (name ILIKE '%NFSe%' OR name ILIKE '%DFe%' OR name ILIKE '%DSF%' OR name ILIKE '%DPS%'
    OR name ILIKE '%IBS%' OR name ILIKE '%CBS%' OR name ILIKE '%TaxReform%' OR name ILIKE '%TaxBenefit%'
    OR name ILIKE '%ABRASF%' OR name ILIKE '%TrxType%' OR name ILIKE '%Reconcile%' OR name ILIKE '%Nacional%')
ORDER BY name;

-- Tabelas físicas criadas pelo porte
SELECT table_name FROM information_schema.tables
WHERE table_name IN ('lbr_taxclass','lbr_nfseservicecode','lbr_nfseprovider','lbr_nfseproviderurl',
  'lbr_nfseoperation','lbr_nfsedfe','lbr_nfsedfetype','lbr_nfsedfeevttype',
  'lbr_taxreformmapping','lbr_taxbenefit')
ORDER BY table_name;
```

---

## 6. Ports de CÓDIGO complementares (não são script de banco)

Além dos scripts SQL, o porte da reforma 6.2→10 envolve alterações de **código** (`.java`). Nem tudo
foi trazido no merge inicial. Registro aqui o que foi tratado depois, para não se perder.

### 6.1 `WTaxesDialog.java` — campo Classe Tributária (portado em 2026-07-28)

- **Módulo:** `org.kenos.idempiere.lbr.tax.zk`
- **Arquivo:** `src/org/adempierelbr/webui/window/WTaxesDialog.java`
- **Commits de origem (branch `kenos-6.2`):**
  - `929ce73a` "Reforma Tributária" — adiciona o campo **Classe Tributária** (`f_LBR_TaxClass_ID`) ao
    diálogo de impostos: editor, gravação (SQL + `setLBR_TaxClass_ID`), reset e `dynamicDisplay`.
  - `70e7bb12` "Ticket#789996 - UI Fix, update context when class trib is filled" — implementa
    `DataStatusListener`/`dataStatusChanged` para atualizar o contexto e fazer o **filtro da Classe
    Tributária por CST** funcionar ao navegar entre as linhas.
- **Por que ficou de fora do merge inicial:** decisão deliberada — o `WTaxesDialog` da 6.2 é UI **ZK 8.6**
  e a v10 usa **ZK 9.x**; copiar o arquivo inteiro quebraria. Foi marcado como pendência.
- **Como foi portado (forma segura):** aplicado o **diff** dos dois commits sobre a versão 10 já
  existente (mantendo a base ZK 9.x), em vez de copiar o arquivo da 6.2. Compila limpo; o conteúdo das
  linhas de `LBR_TaxClass` ficou idêntico ao da 6.2.
- **Sem migração de banco:** a coluna `LBR_TaxClass_ID`, a tabela `LBR_TaxClass` e o campo do dicionário
  já vieram no script `202512021542_IBS_CBS.sql` (§1). Este item é **só código** → exige rebuild + restart.
- **Efeito:** restaura a UI para escolher a Classe Tributária (`cClassTrib`) numa linha de imposto
  (`LBR_TaxLine`) — sem ele, o IBS/CBS caía sempre no default `000001`.

> Observação de upgrade: como este port reproduz manualmente os commits da 6.2, um upgrade oficial
> futuro da LBR 10 que traga o mesmo recurso pode **conflitar** com estas linhas. Ao atualizar, comparar
> o `WTaxesDialog.java` e manter apenas uma origem das alterações de Classe Tributária.
