-- 5 de jul de 2026
-- CNPJ is now alphanumeric (12 alphanumeric characters + 2 numeric check digits,
-- per Receita Federal / SERPRO). The AD_Column VFormat mask '00.000.000/0000-00'
-- only accepts digits, so it would reject valid alphanumeric CNPJs. Change the
-- 12 base positions to 'A' (letters & digits, forced to upper case); the two
-- check digits remain numeric.
UPDATE AD_Column SET VFormat='AA.AAA.AAA/AAAA-00', Updated=TO_TIMESTAMP('2026-07-05 12:30:00','YYYY-MM-DD HH24:MI:SS'), UpdatedBy=100 WHERE VFormat='00.000.000/0000-00' AND UPPER(ColumnName) LIKE '%CNPJ%'
;

SELECT Register_Migration_Script('202607051230_AlphanumericCNPJVFormat.sql') FROM DUAL
;
