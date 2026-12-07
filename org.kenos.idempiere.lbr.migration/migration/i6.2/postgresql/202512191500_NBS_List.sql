-- NBS (Nomenclatura Brasileira de Serviços) Migration Script
-- Generated from NBS.csv
-- 
-- This script:
-- 1. Creates temporary backup tables for M_Product and LBR_NotaFiscalLine
-- 2. Updates those tables to set LBR_NBS_ID to NULL
-- 3. Deletes all LBR_NBS records (ad_client_id = 0)
-- 4. Inserts new records with formatted values (with dots)
-- 5. Restores references using temp tables (matching by normalized value)
-- 6. Drops temp tables
-- 
-- NOTE: Value format includes dots (e.g., '1.0101', '1.0101.11.00')
--       5-digit codes are formatted as X.XXXX (e.g., '10101' → '1.0101')

-- Step 1: Create temporary backup tables
CREATE TEMP TABLE tmp_product_nbs AS
SELECT p.m_product_id, p.lbr_nbs_id, n.value as old_nbs_value
FROM m_product p
INNER JOIN lbr_nbs n ON p.lbr_nbs_id = n.lbr_nbs_id
WHERE p.lbr_nbs_id IS NOT NULL AND n.ad_client_id = 0;

CREATE TEMP TABLE tmp_notafiscalline_nbs AS
SELECT nfl.lbr_notafiscalline_id, nfl.lbr_nbs_id, n.value as old_nbs_value
FROM lbr_notafiscalline nfl
INNER JOIN lbr_nbs n ON nfl.lbr_nbs_id = n.lbr_nbs_id
WHERE nfl.lbr_nbs_id IS NOT NULL AND n.ad_client_id = 0;

-- Check backup table counts
SELECT 'M_Product backups' as table_name, COUNT(*) as record_count FROM tmp_product_nbs
UNION ALL
SELECT 'LBR_NotaFiscalLine backups', COUNT(*) FROM tmp_notafiscalline_nbs;

-- Step 2: Set LBR_NBS_ID to NULL in referencing tables
UPDATE m_product SET lbr_nbs_id = NULL
WHERE lbr_nbs_id IN (SELECT lbr_nbs_id FROM lbr_nbs WHERE ad_client_id = 0);

UPDATE lbr_notafiscalline SET lbr_nbs_id = NULL
WHERE lbr_nbs_id IN (SELECT lbr_nbs_id FROM lbr_nbs WHERE ad_client_id = 0);

-- Step 3: Delete old LBR_NBS records (ad_client_id = 0 only)
DELETE FROM lbr_nbs WHERE ad_client_id = 0;

-- Step 4: Insert new LBR_NBS records with formatted values
INSERT INTO lbr_nbs (
    lbr_nbs_id,
    lbr_nbs_uu,
    ad_client_id,
    ad_org_id,
    isactive,
    created,
    createdby,
    updated,
    updatedby,
    value,
    name,
    description
) VALUES (
    10000,
    'b9e0ffa4-1ebd-466c-a442-54d6c53b0083',
    0,
    0,
    'Y',
    NOW(),
    100,
    NOW(),
    100,
    '1.0101',
    'Serviços de construção de edificações',
    ''
); -- 1.0101 (normalized: 10101)

INSERT INTO lbr_nbs (
    lbr_nbs_id,
    lbr_nbs_uu,
    ad_client_id,
    ad_org_id,
    isactive,
    created,
    createdby,
    updated,
    updatedby,
    value,
    name,
    description
) VALUES (
    10001,
    '0f751ae6-a33f-424a-ac46-712e012a4bf8',
    0,
    0,
    'Y',
    NOW(),
    100,
    NOW(),
    100,
    '1.0101.1',
    'Serviços de construção de edificações residenciais',
    'Serviços de construção de edificações'
); -- 1.0101.1 (normalized: 101011)

INSERT INTO lbr_nbs (
    lbr_nbs_id,
    lbr_nbs_uu,
    ad_client_id,
    ad_org_id,
    isactive,
    created,
    createdby,
    updated,
    updatedby,
    value,
    name,
    description
) VALUES (
    10002,
    'f7789445-9e20-42c1-b373-39d6015654d5',
    0,
    0,
    'Y',
    NOW(),
    100,
    NOW(),
    100,
    '1.0101.11.00',
    'Serviços de construção de edificações residenciais de um e dois pavimentos',
    'Serviços de construção de edificações'
); -- 1.0101.11.00 (normalized: 101011100)

INSERT INTO lbr_nbs (
    lbr_nbs_id,
    lbr_nbs_uu,
    ad_client_id,
    ad_org_id,
    isactive,
    created,
    createdby,
    updated,
    updatedby,
    value,
    name,
    description
) VALUES (
    10003,
    '718e46be-d739-4f1e-988b-89ac9423a41a',
    0,
    0,
    'Y',
    NOW(),
    100,
    NOW(),
    100,
    '1.0101.12.00',
    'Serviços de construção de edificações residenciais com mais de dois pavimentos',
    'Serviços de construção de edificações'
); -- 1.0101.12.00 (normalized: 101011200)

INSERT INTO lbr_nbs (
    lbr_nbs_id,
    lbr_nbs_uu,
    ad_client_id,
    ad_org_id,
    isactive,
    created,
    createdby,
    updated,
    updatedby,
    value,
    name,
    description
) VALUES (
    10004,
    'b97b3915-2672-415e-ad83-a2ae1a3978cf',
    0,
    0,
    'Y',
    NOW(),
    100,
    NOW(),
    100,
    '1.0101.2',
    'Serviços de construção de edificações não residenciais',
    'Serviços de construção de edificações'
); -- 1.0101.2 (normalized: 101012)

INSERT INTO lbr_nbs (
    lbr_nbs_id,
    lbr_nbs_uu,
    ad_client_id,
    ad_org_id,
    isactive,
    created,
    createdby,
    updated,
    updatedby,
    value,
    name,
    description
) VALUES (
    10005,
    'ba160648-971c-4c04-a5e3-c61fdc01f38f',
    0,
    0,
    'Y',
    NOW(),
    100,
    NOW(),
    100,
    '1.0101.21.00',
    'Serviços de construção de edificações industriais',
    'Serviços de construção de edificações'
); -- 1.0101.21.00 (normalized: 101012100)

INSERT INTO lbr_nbs (
    lbr_nbs_id,
    lbr_nbs_uu,
    ad_client_id,
    ad_org_id,
    isactive,
    created,
    createdby,
    updated,
    updatedby,
    value,
    name,
    description
) VALUES (
    10006,
    '59e29aa1-88c7-4556-8324-35d841fd9705',
    0,
    0,
    'Y',
    NOW(),
    100,
    NOW(),
    100,
    '1.0101.22.00',
    'Serviços de construção de edificações comerciais',
    'Serviços de construção de edificações'
); -- 1.0101.22.00 (normalized: 101012200)

INSERT INTO lbr_nbs (
    lbr_nbs_id,
    lbr_nbs_uu,
    ad_client_id,
    ad_org_id,
    isactive,
    created,
    createdby,
    updated,
    updatedby,
    value,
    name,
    description
) VALUES (
    10007,
    'eedd6dca-0c76-42c4-b370-aa7f66900a6d',
    0,
    0,
    'Y',
    NOW(),
    100,
    NOW(),
    100,
    '1.0101.29.00',
    'Serviços de construção de edificações não residenciais não classificados em subposições anteriores',
    'Serviços de construção de edificações'
); -- 1.0101.29.00 (normalized: 101012900)

INSERT INTO lbr_nbs (
    lbr_nbs_id,
    lbr_nbs_uu,
    ad_client_id,
    ad_org_id,
    isactive,
    created,
    createdby,
    updated,
    updatedby,
    value,
    name,
    description
) VALUES (
    10008,
    '5dfb686c-5c97-4a50-8bc6-0d9741f27030',
    0,
    0,
    'Y',
    NOW(),
    100,
    NOW(),
    100,
    '1.0101.30.00',
    'Serviços de construção de edificações de uso misto (residencial e não residencial)',
    'Serviços de construção de edificações'
); -- 1.0101.30.00 (normalized: 101013000)

INSERT INTO lbr_nbs (
    lbr_nbs_id,
    lbr_nbs_uu,
    ad_client_id,
    ad_org_id,
    isactive,
    created,
    createdby,
    updated,
    updatedby,
    value,
    name,
    description
) VALUES (
    10009,
    '42c05eb3-6034-4f49-aa9a-d0a13885e1d5',
    0,
    0,
    'Y',
    NOW(),
    100,
    NOW(),
    100,
    '1.0102',
    'Serviços de construção de obras de engenharia civil',
    ''
); -- 1.0102 (normalized: 10102)

INSERT INTO lbr_nbs (
    lbr_nbs_id,
    lbr_nbs_uu,
    ad_client_id,
    ad_org_id,
    isactive,
    created,
    createdby,
    updated,
    updatedby,
    value,
    name,
    description
) VALUES (
    10010,
    '14aad183-748d-4fbb-8a83-cf09a87d3e26',
    0,
    0,
    'Y',
    NOW(),
    100,
    NOW(),
    100,
    '1.0102.1',
    'Serviços de construção de autoestradas (exceto autoestradas elevadas), ruas, estradas, estradas férreas, pistas de pouso e de decolagem em aeroportos e infraestrutura aeroportuária',
    'Serviços de construção de obras de engenharia civil'
); -- 1.0102.1 (normalized: 101021)

INSERT INTO lbr_nbs (
    lbr_nbs_id,
    lbr_nbs_uu,
    ad_client_id,
    ad_org_id,
    isactive,
    created,
    createdby,
    updated,
    updatedby,
    value,
    name,
    description
) VALUES (
    10011,
    'f73e6bef-3f7c-4f8a-8a9f-34d54b354ebd',
    0,
    0,
    'Y',
    NOW(),
    100,
    NOW(),
    100,
    '1.0102.11.00',
    'Serviços de construção de autoestradas (exceto autoestradas elevadas), ruas e estradas',
    'Serviços de construção de obras de engenharia civil'
); -- 1.0102.11.00 (normalized: 101021100)

INSERT INTO lbr_nbs (
    lbr_nbs_id,
    lbr_nbs_uu,
    ad_client_id,
    ad_org_id,
    isactive,
    created,
    createdby,
    updated,
    updatedby,
    value,
    name,
    description
) VALUES (
    10012,
    '34eaa01b-5012-4023-ac62-39a1ef277c91',
    0,
    0,
    'Y',
    NOW(),
    100,
    NOW(),
    100,
    '1.0102.12.00',
    'Serviços de construção de ferrovias',
    'Serviços de construção de obras de engenharia civil'
); -- 1.0102.12.00 (normalized: 101021200)

INSERT INTO lbr_nbs (
    lbr_nbs_id,
    lbr_nbs_uu,
    ad_client_id,
    ad_org_id,
    isactive,
    created,
    createdby,
    updated,
    updatedby,
    value,
    name,
    description
) VALUES (
    10013,
    '40da834a-18a3-4b77-9a83-35f34e447568',
    0,
    0,
    'Y',
    NOW(),
    100,
    NOW(),
    100,
    '1.0102.13.00',
    'Serviços de construção de pistas de pouso e decolagem em aeroportos e de infraestrutura aeroportuária',
    'Serviços de construção de obras de engenharia civil'
); -- 1.0102.13.00 (normalized: 101021300)

INSERT INTO lbr_nbs (
    lbr_nbs_id,
    lbr_nbs_uu,
    ad_client_id,
    ad_org_id,
    isactive,
    created,
    createdby,
    updated,
    updatedby,
    value,
    name,
    description
) VALUES (
    10014,
    '1877e1db-6145-41df-8428-0b6ac8d8533c',
    0,
    0,
    'Y',
    NOW(),
    100,
    NOW(),
    100,
    '1.0102.20.00',
    'Serviços de construção de pontes, autoestradas elevadas e túneis',
    'Serviços de construção de obras de engenharia civil'
); -- 1.0102.20.00 (normalized: 101022000)

INSERT INTO lbr_nbs (
    lbr_nbs_id,
    lbr_nbs_uu,
    ad_client_id,
    ad_org_id,
    isactive,
    created,
    createdby,
    updated,
    updatedby,
    value,
    name,
    description
) VALUES (
    10015,
    'f77fc60c-623d-4ec1-8f3a-75374b863a63',
    0,
    0,
    'Y',
    NOW(),
    100,
    NOW(),
    100,
    '1.0102.3',
    'Serviços de construção de portos, vias navegáveis, represas, irrigação e outras obras hídricas',
    'Serviços de construção de obras de engenharia civil'
); -- 1.0102.3 (normalized: 101023)

INSERT INTO lbr_nbs (
    lbr_nbs_id,
    lbr_nbs_uu,
    ad_client_id,
    ad_org_id,
    isactive,
    created,
    createdby,
    updated,
    updatedby,
    value,
    name,
    description
) VALUES (
    10016,
    '4b469dce-f3d1-4965-95cd-31024d77267d',
    0,
    0,
    'Y',
    NOW(),
    100,
    NOW(),
    100,
    '1.0102.31.00',
    'Serviços de construção de infraestrutura de proteção e acesso aquaviário',
    'Serviços de construção de obras de engenharia civil'
); -- 1.0102.31.00 (normalized: 101023100)

INSERT INTO lbr_nbs (
    lbr_nbs_id,
    lbr_nbs_uu,
    ad_client_id,
    ad_org_id,
    isactive,
    created,
    createdby,
    updated,
    updatedby,
    value,
    name,
    description
) VALUES (
    10017,
    'a2c934dc-1944-433a-9a19-bb39ca23343f',
    0,
    0,
    'Y',
    NOW(),
    100,
    NOW(),
    100,
    '1.0102.32.00',
    'Serviços de construção de infraestrutura de acostagem aquaviária',
    'Serviços de construção de obras de engenharia civil'
); -- 1.0102.32.00 (normalized: 101023200)

INSERT INTO lbr_nbs (
    lbr_nbs_id,
    lbr_nbs_uu,
    ad_client_id,
    ad_org_id,
    isactive,
    created,
    createdby,
    updated,
    updatedby,
    value,
    name,
    description
) VALUES (
    10018,
    'f95e6aae-e2d7-4a3d-ad79-2f69019d6914',
    0,
    0,
    'Y',
    NOW(),
    100,
    NOW(),
    100,
    '1.0102.33.00',
    'Serviços de construção de infraestrutura terrestre e de obras de engenharia afins nos portos',
    'Serviços de construção de obras de engenharia civil'
); -- 1.0102.33.00 (normalized: 101023300)

INSERT INTO lbr_nbs (
    lbr_nbs_id,
    lbr_nbs_uu,
    ad_client_id,
    ad_org_id,
    isactive,
    created,
    createdby,
    updated,
    updatedby,
    value,
    name,
    description
) VALUES (
    10019,
    '957f7d6a-a071-4f50-82ea-22325b66cd0a',
    0,
    0,
    'Y',
    NOW(),
    100,
    NOW(),
    100,
    '1.0102.34.00',
    'Serviços de construção de barragens',
    'Serviços de construção de obras de engenharia civil'
); -- 1.0102.34.00 (normalized: 101023400)

INSERT INTO lbr_nbs (
    lbr_nbs_id,
    lbr_nbs_uu,
    ad_client_id,
    ad_org_id,
    isactive,
    created,
    createdby,
    updated,
    updatedby,
    value,
    name,
    description
) VALUES (
    10020,
    'e908741d-909c-4b25-a531-3ede29191ad5',
    0,
    0,
    'Y',
    NOW(),
    100,
    NOW(),
    100,
    '1.0102.35',
    'Serviços de construção de adutoras em conduto livre, de sistemas de irrigação e relacionados ao controle dos cursos de água',
    'Serviços de construção de obras de engenharia civil'
); -- 1.0102.35 (normalized: 1010235)

INSERT INTO lbr_nbs (
    lbr_nbs_id,
    lbr_nbs_uu,
    ad_client_id,
    ad_org_id,
    isactive,
    created,
    createdby,
    updated,
    updatedby,
    value,
    name,
    description
) VALUES (
    10021,
    '189d8cd8-ace1-4592-9572-3648cdbcb51d',
    0,
    0,
    'Y',
    NOW(),
    100,
    NOW(),
    100,
    '1.0102.35.10',
    'Serviços de construção de adutoras em conduto livre',
    'Serviços de construção de obras de engenharia civil'
); -- 1.0102.35.10 (normalized: 101023510)

INSERT INTO lbr_nbs (
    lbr_nbs_id,
    lbr_nbs_uu,
    ad_client_id,
    ad_org_id,
    isactive,
    created,
    createdby,
    updated,
    updatedby,
    value,
    name,
    description
) VALUES (
    10022,
    'cb28221f-8c58-41a4-9cbe-5c71c3f098a3',
    0,
    0,
    'Y',
    NOW(),
    100,
    NOW(),
    100,
    '1.0102.35.20',
    'Serviços de construção de sistemas de irrigação',
    'Serviços de construção de obras de engenharia civil'
); -- 1.0102.35.20 (normalized: 101023520)

INSERT INTO lbr_nbs (
    lbr_nbs_id,
    lbr_nbs_uu,
    ad_client_id,
    ad_org_id,
    isactive,
    created,
    createdby,
    updated,
    updatedby,
    value,
    name,
    description
) VALUES (
    10023,
    '5bb4e6c8-af29-4315-b3d9-673a24665855',
    0,
    0,
    'Y',
    NOW(),
    100,
    NOW(),
    100,
    '1.0102.35.30',
    'Serviços de construção relacionada ao controle dos cursos de água, inclusive canalização',
    'Serviços de construção de obras de engenharia civil'
); -- 1.0102.35.30 (normalized: 101023530)

INSERT INTO lbr_nbs (
    lbr_nbs_id,
    lbr_nbs_uu,
    ad_client_id,
    ad_org_id,
    isactive,
    created,
    createdby,
    updated,
    updatedby,
    value,
    name,
    description
) VALUES (
    10024,
    '3022664a-2968-4bfb-816f-3387d118be12',
    0,
    0,
    'Y',
    NOW(),
    100,
    NOW(),
    100,
    '1.0102.4',
    'Serviços de construção de dutos e de linhas de comunicação, ambos de longo curso, e de linhas de transmissão de alta tensão',
    'Serviços de construção de obras de engenharia civil'
); -- 1.0102.4 (normalized: 101024)

INSERT INTO lbr_nbs (
    lbr_nbs_id,
    lbr_nbs_uu,
    ad_client_id,
    ad_org_id,
    isactive,
    created,
    createdby,
    updated,
    updatedby,
    value,
    name,
    description
) VALUES (
    10025,
    '7067d976-7c36-47c9-82ca-996a9c3e1c03',
    0,
    0,
    'Y',
    NOW(),
    100,
    NOW(),
    100,
    '1.0102.41',
    'Serviços de construção de dutos de longo curso',
    'Serviços de construção de obras de engenharia civil'
); -- 1.0102.41 (normalized: 1010241)

INSERT INTO lbr_nbs (
    lbr_nbs_id,
    lbr_nbs_uu,
    ad_client_id,
    ad_org_id,
    isactive,
    created,
    createdby,
    updated,
    updatedby,
    value,
    name,
    description
) VALUES (
    10026,
    '87721536-2ffc-484d-81b0-657299ad4e56',
    0,
    0,
    'Y',
    NOW(),
    100,
    NOW(),
    100,
    '1.0102.41.10',
    'Serviços de construção de dutos de longo curso para o transporte de petróleo, seus derivados, e gás',
    'Serviços de construção de obras de engenharia civil'
); -- 1.0102.41.10 (normalized: 101024110)

INSERT INTO lbr_nbs (
    lbr_nbs_id,
    lbr_nbs_uu,
    ad_client_id,
    ad_org_id,
    isactive,
    created,
    createdby,
    updated,
    updatedby,
    value,
    name,
    description
) VALUES (
    10027,
    '6193d808-683f-4b1a-b90f-58696a3a10ba',
    0,
    0,
    'Y',
    NOW(),
    100,
    NOW(),
    100,
    '1.0102.41.20',
    'Serviços de construção de dutos de longo curso para o transporte e escoamento de águas',
    'Serviços de construção de obras de engenharia civil'
); -- 1.0102.41.20 (normalized: 101024120)

INSERT INTO lbr_nbs (
    lbr_nbs_id,
    lbr_nbs_uu,
    ad_client_id,
    ad_org_id,
    isactive,
    created,
    createdby,
    updated,
    updatedby,
    value,
    name,
    description
) VALUES (
    10028,
    'b91214f5-3158-444e-b71b-145db91e5e0c',
    0,
    0,
    'Y',
    NOW(),
    100,
    NOW(),
    100,
    '1.0102.41.90',
    'Serviços de construção de dutos de longo curso não classificados em subposições anteriores',
    'Serviços de construção de obras de engenharia civil'
); -- 1.0102.41.90 (normalized: 101024190)

INSERT INTO lbr_nbs (
    lbr_nbs_id,
    lbr_nbs_uu,
    ad_client_id,
    ad_org_id,
    isactive,
    created,
    createdby,
    updated,
    updatedby,
    value,
    name,
    description
) VALUES (
    10029,
    '9d9d4571-be33-433e-a99e-bf39d77237a9',
    0,
    0,
    'Y',
    NOW(),
    100,
    NOW(),
    100,
    '1.0102.42',
    'Serviços de construção de linhas de comunicação de longo curso e linhas de transmissão de alta tensão',
    'Serviços de construção de obras de engenharia civil'
); -- 1.0102.42 (normalized: 1010242)

INSERT INTO lbr_nbs (
    lbr_nbs_id,
    lbr_nbs_uu,
    ad_client_id,
    ad_org_id,
    isactive,
    created,
    createdby,
    updated,
    updatedby,
    value,
    name,
    description
) VALUES (
    10030,
    '70415f72-105b-4abf-9dba-e794a0a9354e',
    0,
    0,
    'Y',
    NOW(),
    100,
    NOW(),
    100,
    '1.0102.42.10',
    'Serviços de construção de linhas de comunicação de longo curso',
    'Serviços de construção de obras de engenharia civil'
); -- 1.0102.42.10 (normalized: 101024210)

INSERT INTO lbr_nbs (
    lbr_nbs_id,
    lbr_nbs_uu,
    ad_client_id,
    ad_org_id,
    isactive,
    created,
    createdby,
    updated,
    updatedby,
    value,
    name,
    description
) VALUES (
    10031,
    'dc02c226-7fad-4e4b-a7ac-3309cb48d018',
    0,
    0,
    'Y',
    NOW(),
    100,
    NOW(),
    100,
    '1.0102.42.20',
    'Serviços de construção de linhas de transmissão de alta tensão',
    'Serviços de construção de obras de engenharia civil'
); -- 1.0102.42.20 (normalized: 101024220)

INSERT INTO lbr_nbs (
    lbr_nbs_id,
    lbr_nbs_uu,
    ad_client_id,
    ad_org_id,
    isactive,
    created,
    createdby,
    updated,
    updatedby,
    value,
    name,
    description
) VALUES (
    10032,
    'f6c58c10-53d1-46e4-8f5f-674e879f368b',
    0,
    0,
    'Y',
    NOW(),
    100,
    NOW(),
    100,
    '1.0102.5',
    'Serviços de construção de dutos locais e de linhas locais de comunicação e de transmissão de baixa e média tensão e outros serviços de construção relacionados',
    'Serviços de construção de obras de engenharia civil'
); -- 1.0102.5 (normalized: 101025)

INSERT INTO lbr_nbs (
    lbr_nbs_id,
    lbr_nbs_uu,
    ad_client_id,
    ad_org_id,
    isactive,
    created,
    createdby,
    updated,
    updatedby,
    value,
    name,
    description
) VALUES (
    10033,
    '4c811add-67c8-49c1-b840-857a53fb87c1',
    0,
    0,
    'Y',
    NOW(),
    100,
    NOW(),
    100,
    '1.0102.51.00',
    'Serviços de construção de dutos locais',
    'Serviços de construção de obras de engenharia civil'
); -- 1.0102.51.00 (normalized: 101025100)

INSERT INTO lbr_nbs (
    lbr_nbs_id,
    lbr_nbs_uu,
    ad_client_id,
    ad_org_id,
    isactive,
    created,
    createdby,
    updated,
    updatedby,
    value,
    name,
    description
) VALUES (
    10034,
    '20668ade-cade-46ef-a1b7-a5e20583f4d3',
    0,
    0,
    'Y',
    NOW(),
    100,
    NOW(),
    100,
    '1.0102.52',
    'Serviços de construção de linhas locais de comunicação e de transmissão de baixa e média tensão e outros serviços de construção relacionados',
    'Serviços de construção de obras de engenharia civil'
); -- 1.0102.52 (normalized: 1010252)

INSERT INTO lbr_nbs (
    lbr_nbs_id,
    lbr_nbs_uu,
    ad_client_id,
    ad_org_id,
    isactive,
    created,
    createdby,
    updated,
    updatedby,
    value,
    name,
    description
) VALUES (
    10035,
    '021ab837-99db-45db-91ec-c952942940d6',
    0,
    0,
    'Y',
    NOW(),
    100,
    NOW(),
    100,
    '1.0102.52.10',
    'Serviços de construção de linhas locais de comunicação',
    'Serviços de construção de obras de engenharia civil'
); -- 1.0102.52.10 (normalized: 101025210)

INSERT INTO lbr_nbs (
    lbr_nbs_id,
    lbr_nbs_uu,
    ad_client_id,
    ad_org_id,
    isactive,
    created,
    createdby,
    updated,
    updatedby,
    value,
    name,
    description
) VALUES (
    10036,
    '0b4baf11-d9da-4b7f-aa9c-34cf2387ac9a',
    0,
    0,
    'Y',
    NOW(),
    100,
    NOW(),
    100,
    '1.0102.52.20',
    'Serviços de construção de linhas locais de transmissão de baixa e média tensão',
    'Serviços de construção de obras de engenharia civil'
); -- 1.0102.52.20 (normalized: 101025220)

INSERT INTO lbr_nbs (
    lbr_nbs_id,
    lbr_nbs_uu,
    ad_client_id,
    ad_org_id,
    isactive,
    created,
    createdby,
    updated,
    updatedby,
    value,
    name,
    description
) VALUES (
    10037,
    '3b535019-d910-47f4-9e49-b7a5a3d0c6fd',
    0,
    0,
    'Y',
    NOW(),
    100,
    NOW(),
    100,
    '1.0102.53',
    'Serviços de construção de sistemas de esgotos e de sistemas de estações para elevação, tratamento e purificação de água',
    'Serviços de construção de obras de engenharia civil'
); -- 1.0102.53 (normalized: 1010253)

INSERT INTO lbr_nbs (
    lbr_nbs_id,
    lbr_nbs_uu,
    ad_client_id,
    ad_org_id,
    isactive,
    created,
    createdby,
    updated,
    updatedby,
    value,
    name,
    description
) VALUES (
    10038,
    '7f138cee-e7a1-4d50-8ba6-77db308e8e01',
    0,
    0,
    'Y',
    NOW(),
    100,
    NOW(),
    100,
    '1.0102.53.10',
    'Serviços de construção de sistemas de esgotos',
    'Serviços de construção de obras de engenharia civil'
); -- 1.0102.53.10 (normalized: 101025310)

INSERT INTO lbr_nbs (
    lbr_nbs_id,
    lbr_nbs_uu,
    ad_client_id,
    ad_org_id,
    isactive,
    created,
    createdby,
    updated,
    updatedby,
    value,
    name,
    description
) VALUES (
    10039,
    '7f1b46b4-9cb0-45c1-90c7-7e71515d2010',
    0,
    0,
    'Y',
    NOW(),
    100,
    NOW(),
    100,
    '1.0102.53.20',
    'Serviços de construção de sistemas de estações para elevação, tratamento e purificação de água',
    'Serviços de construção de obras de engenharia civil'
); -- 1.0102.53.20 (normalized: 101025320)

INSERT INTO lbr_nbs (
    lbr_nbs_id,
    lbr_nbs_uu,
    ad_client_id,
    ad_org_id,
    isactive,
    created,
    createdby,
    updated,
    updatedby,
    value,
    name,
    description
) VALUES (
    10040,
    '1a768b10-cfbf-4e39-83e6-d338c0eeba16',
    0,
    0,
    'Y',
    NOW(),
    100,
    NOW(),
    100,
    '1.0102.6',
    'Serviços de construção de instalações industriais',
    'Serviços de construção de obras de engenharia civil'
); -- 1.0102.6 (normalized: 101026)

INSERT INTO lbr_nbs (
    lbr_nbs_id,
    lbr_nbs_uu,
    ad_client_id,
    ad_org_id,
    isactive,
    created,
    createdby,
    updated,
    updatedby,
    value,
    name,
    description
) VALUES (
    10041,
    '05b5fb66-7c25-4caf-86e9-25433b676342',
    0,
    0,
    'Y',
    NOW(),
    100,
    NOW(),
    100,
    '1.0102.61.00',
    'Serviços de construção de usinas de geração de energia',
    'Serviços de construção de obras de engenharia civil'
); -- 1.0102.61.00 (normalized: 101026100)

INSERT INTO lbr_nbs (
    lbr_nbs_id,
    lbr_nbs_uu,
    ad_client_id,
    ad_org_id,
    isactive,
    created,
    createdby,
    updated,
    updatedby,
    value,
    name,
    description
) VALUES (
    10042,
    'e32788f1-b4a7-4a38-98a5-25b5ec6982ba',
    0,
    0,
    'Y',
    NOW(),
    100,
    NOW(),
    100,
    '1.0102.69.00',
    'Serviços de construção de instalações industriais não classificados em subposições anteriores',
    'Serviços de construção de obras de engenharia civil'
); -- 1.0102.69.00 (normalized: 101026900)

INSERT INTO lbr_nbs (
    lbr_nbs_id,
    lbr_nbs_uu,
    ad_client_id,
    ad_org_id,
    isactive,
    created,
    createdby,
    updated,
    updatedby,
    value,
    name,
    description
) VALUES (
    10043,
    'a99329be-20e5-491c-b8dc-ca92115bfb7e',
    0,
    0,
    'Y',
    NOW(),
    100,
    NOW(),
    100,
    '1.0102.70.00',
    'Serviços de construção de minas e suas unidades industriais',
    'Serviços de construção de obras de engenharia civil'
); -- 1.0102.70.00 (normalized: 101027000)

INSERT INTO lbr_nbs (
    lbr_nbs_id,
    lbr_nbs_uu,
    ad_client_id,
    ad_org_id,
    isactive,
    created,
    createdby,
    updated,
    updatedby,
    value,
    name,
    description
) VALUES (
    10044,
    '4b2a983f-c6cc-4b29-95f6-927ecb156f8f',
    0,
    0,
    'Y',
    NOW(),
    100,
    NOW(),
    100,
    '1.0102.80.00',
    'Serviços de construção de instalações para recreação e atividades desportivas ao ar livre',
    'Serviços de construção de obras de engenharia civil'
); -- 1.0102.80.00 (normalized: 101028000)

INSERT INTO lbr_nbs (
    lbr_nbs_id,
    lbr_nbs_uu,
    ad_client_id,
    ad_org_id,
    isactive,
    created,
    createdby,
    updated,
    updatedby,
    value,
    name,
    description
) VALUES (
    10045,
    'b789ccd6-dca5-4734-aea7-b91ce268eec2',
    0,
    0,
    'Y',
    NOW(),
    100,
    NOW(),
    100,
    '1.0102.90.00',
    'Serviços de construção de obras de engenharia civil não classificados em subposições anteriores',
    'Serviços de construção de obras de engenharia civil'
); -- 1.0102.90.00 (normalized: 101029000)

INSERT INTO lbr_nbs (
    lbr_nbs_id,
    lbr_nbs_uu,
    ad_client_id,
    ad_org_id,
    isactive,
    created,
    createdby,
    updated,
    updatedby,
    value,
    name,
    description
) VALUES (
    10046,
    '31299007-0076-4f8e-b1e0-c2ddc2ff8037',
    0,
    0,
    'Y',
    NOW(),
    100,
    NOW(),
    100,
    '1.0103',
    'Serviços de preparação do local da obra',
    ''
); -- 1.0103 (normalized: 10103)

INSERT INTO lbr_nbs (
    lbr_nbs_id,
    lbr_nbs_uu,
    ad_client_id,
    ad_org_id,
    isactive,
    created,
    createdby,
    updated,
    updatedby,
    value,
    name,
    description
) VALUES (
    10047,
    '0e0b9da7-a9d8-40b6-acd4-c4fdad8eb02c',
    0,
    0,
    'Y',
    NOW(),
    100,
    NOW(),
    100,
    '1.0103.10.00',
    'Serviços de demolição',
    'Serviços de preparação do local da obra'
); -- 1.0103.10.00 (normalized: 101031000)

INSERT INTO lbr_nbs (
    lbr_nbs_id,
    lbr_nbs_uu,
    ad_client_id,
    ad_org_id,
    isactive,
    created,
    createdby,
    updated,
    updatedby,
    value,
    name,
    description
) VALUES (
    10048,
    'cb126545-a81f-4064-9a1f-ea2ff5c44de6',
    0,
    0,
    'Y',
    NOW(),
    100,
    NOW(),
    100,
    '1.0103.20.00',
    'Serviços de preparação de terrenos e de canteiros de obras',
    'Serviços de preparação do local da obra'
); -- 1.0103.20.00 (normalized: 101032000)

INSERT INTO lbr_nbs (
    lbr_nbs_id,
    lbr_nbs_uu,
    ad_client_id,
    ad_org_id,
    isactive,
    created,
    createdby,
    updated,
    updatedby,
    value,
    name,
    description
) VALUES (
    10049,
    'c52b6a83-b9de-4c45-8fca-7164dde46002',
    0,
    0,
    'Y',
    NOW(),
    100,
    NOW(),
    100,
    '1.0103.30.00',
    'Serviços de escavação e remoção de terra',
    'Serviços de preparação do local da obra'
); -- 1.0103.30.00 (normalized: 101033000)

INSERT INTO lbr_nbs (
    lbr_nbs_id,
    lbr_nbs_uu,
    ad_client_id,
    ad_org_id,
    isactive,
    created,
    createdby,
    updated,
    updatedby,
    value,
    name,
    description
) VALUES (
    10050,
    '1f793137-ac22-4d01-8b1a-b2ed8ab4392c',
    0,
    0,
    'Y',
    NOW(),
    100,
    NOW(),
    100,
    '1.0103.4',
    'Serviços de perfuração de poços de água e de instalação de sistemas sépticos',
    'Serviços de preparação do local da obra'
); -- 1.0103.4 (normalized: 101034)

INSERT INTO lbr_nbs (
    lbr_nbs_id,
    lbr_nbs_uu,
    ad_client_id,
    ad_org_id,
    isactive,
    created,
    createdby,
    updated,
    updatedby,
    value,
    name,
    description
) VALUES (
    10051,
    'be841a75-2b5f-4810-a2e9-80c8e9f2cb77',
    0,
    0,
    'Y',
    NOW(),
    100,
    NOW(),
    100,
    '1.0103.41.00',
    'Serviços de perfuração de poços de água',
    'Serviços de preparação do local da obra'
); -- 1.0103.41.00 (normalized: 101034100)

INSERT INTO lbr_nbs (
    lbr_nbs_id,
    lbr_nbs_uu,
    ad_client_id,
    ad_org_id,
    isactive,
    created,
    createdby,
    updated,
    updatedby,
    value,
    name,
    description
) VALUES (
    10052,
    '5c3a4c78-e850-44d2-9680-472cfffc186f',
    0,
    0,
    'Y',
    NOW(),
    100,
    NOW(),
    100,
    '1.0103.42.00',
    'Serviços de instalação de sistemas sépticos',
    'Serviços de preparação do local da obra'
); -- 1.0103.42.00 (normalized: 101034200)

INSERT INTO lbr_nbs (
    lbr_nbs_id,
    lbr_nbs_uu,
    ad_client_id,
    ad_org_id,
    isactive,
    created,
    createdby,
    updated,
    updatedby,
    value,
    name,
    description
) VALUES (
    10053,
    '8cc6711e-047b-4ecd-9324-6bde3d22dfae',
    0,
    0,
    'Y',
    NOW(),
    100,
    NOW(),
    100,
    '1.0104.00.00',
    'Serviços de montagem e de edificação de construções pré-fabricadas',
    'Serviços de preparação do local da obra'
); -- 1.0104.00.00 (normalized: 101040000)

INSERT INTO lbr_nbs (
    lbr_nbs_id,
    lbr_nbs_uu,
    ad_client_id,
    ad_org_id,
    isactive,
    created,
    createdby,
    updated,
    updatedby,
    value,
    name,
    description
) VALUES (
    10054,
    '5417d936-2d1a-4a71-9a36-560901dc3006',
    0,
    0,
    'Y',
    NOW(),
    100,
    NOW(),
    100,
    '1.0105',
    'Serviços especializados de construção',
    ''
); -- 1.0105 (normalized: 10105)

INSERT INTO lbr_nbs (
    lbr_nbs_id,
    lbr_nbs_uu,
    ad_client_id,
    ad_org_id,
    isactive,
    created,
    createdby,
    updated,
    updatedby,
    value,
    name,
    description
) VALUES (
    10055,
    '606ce85d-c120-46f2-9ac6-cb5f864a9084',
    0,
    0,
    'Y',
    NOW(),
    100,
    NOW(),
    100,
    '1.0105.1',
    'Serviços de estaqueamento e de fundação',
    'Serviços especializados de construção'
); -- 1.0105.1 (normalized: 101051)

INSERT INTO lbr_nbs (
    lbr_nbs_id,
    lbr_nbs_uu,
    ad_client_id,
    ad_org_id,
    isactive,
    created,
    createdby,
    updated,
    updatedby,
    value,
    name,
    description
) VALUES (
    10056,
    '36402f24-d4a8-4fa4-9e5a-919c504b720e',
    0,
    0,
    'Y',
    NOW(),
    100,
    NOW(),
    100,
    '1.0105.11.00',
    'Serviços de estaqueamento',
    'Serviços especializados de construção'
); -- 1.0105.11.00 (normalized: 101051100)

INSERT INTO lbr_nbs (
    lbr_nbs_id,
    lbr_nbs_uu,
    ad_client_id,
    ad_org_id,
    isactive,
    created,
    createdby,
    updated,
    updatedby,
    value,
    name,
    description
) VALUES (
    10057,
    'e789e18c-007d-418a-a71c-44edbe80e854',
    0,
    0,
    'Y',
    NOW(),
    100,
    NOW(),
    100,
    '1.0105.12.00',
    'Serviços de fundação',
    'Serviços especializados de construção'
); -- 1.0105.12.00 (normalized: 101051200)

INSERT INTO lbr_nbs (
    lbr_nbs_id,
    lbr_nbs_uu,
    ad_client_id,
    ad_org_id,
    isactive,
    created,
    createdby,
    updated,
    updatedby,
    value,
    name,
    description
) VALUES (
    10058,
    '9b403430-6570-4e97-b285-af34c86ecf06',
    0,
    0,
    'Y',
    NOW(),
    100,
    NOW(),
    100,
    '1.0105.2',
    'Serviços de construção de estruturas',
    'Serviços especializados de construção'
); -- 1.0105.2 (normalized: 101052)

INSERT INTO lbr_nbs (
    lbr_nbs_id,
    lbr_nbs_uu,
    ad_client_id,
    ad_org_id,
    isactive,
    created,
    createdby,
    updated,
    updatedby,
    value,
    name,
    description
) VALUES (
    10059,
    'a0d9bdd8-100b-4a38-b14a-76647b342c3e',
    0,
    0,
    'Y',
    NOW(),
    100,
    NOW(),
    100,
    '1.0105.21.00',
    'Serviços de construção de estruturas de edificações',
    'Serviços especializados de construção'
); -- 1.0105.21.00 (normalized: 101052100)

INSERT INTO lbr_nbs (
    lbr_nbs_id,
    lbr_nbs_uu,
    ad_client_id,
    ad_org_id,
    isactive,
    created,
    createdby,
    updated,
    updatedby,
    value,
    name,
    description
) VALUES (
    10060,
    '55da97b7-b548-402f-a925-1b412d2742ae',
    0,
    0,
    'Y',
    NOW(),
    100,
    NOW(),
    100,
    '1.0105.22.00',
    'Serviços de construção de estruturas de telhados e coberturas',
    'Serviços especializados de construção'
); -- 1.0105.22.00 (normalized: 101052200)

INSERT INTO lbr_nbs (
    lbr_nbs_id,
    lbr_nbs_uu,
    ad_client_id,
    ad_org_id,
    isactive,
    created,
    createdby,
    updated,
    updatedby,
    value,
    name,
    description
) VALUES (
    10061,
    '1e54d0f0-3d01-4eb2-b907-f2e6460802c5',
    0,
    0,
    'Y',
    NOW(),
    100,
    NOW(),
    100,
    '1.0105.30.00',
    'Serviços de construção de telhados e coberturas e serviços de impermeabilização',
    'Serviços especializados de construção'
); -- 1.0105.30.00 (normalized: 101053000)

INSERT INTO lbr_nbs (
    lbr_nbs_id,
    lbr_nbs_uu,
    ad_client_id,
    ad_org_id,
    isactive,
    created,
    createdby,
    updated,
    updatedby,
    value,
    name,
    description
) VALUES (
    10062,
    'b84c29f7-dfc5-4cf3-8bf2-2fb479a7ddac',
    0,
    0,
    'Y',
    NOW(),
    100,
    NOW(),
    100,
    '1.0105.40.00',
    'Serviços de concretagem',
    'Serviços especializados de construção'
); -- 1.0105.40.00 (normalized: 101054000)

INSERT INTO lbr_nbs (
    lbr_nbs_id,
    lbr_nbs_uu,
    ad_client_id,
    ad_org_id,
    isactive,
    created,
    createdby,
    updated,
    updatedby,
    value,
    name,
    description
) VALUES (
    10063,
    '085d67bc-4581-4c41-a836-d091135aae15',
    0,
    0,
    'Y',
    NOW(),
    100,
    NOW(),
    100,
    '1.0105.50.00',
    'Serviços de montagem de estruturas de aço',
    'Serviços especializados de construção'
); -- 1.0105.50.00 (normalized: 101055000)

INSERT INTO lbr_nbs (
    lbr_nbs_id,
    lbr_nbs_uu,
    ad_client_id,
    ad_org_id,
    isactive,
    created,
    createdby,
    updated,
    updatedby,
    value,
    name,
    description
) VALUES (
    10064,
    '6e8ef621-4909-4e49-8435-945cc2865e67',
    0,
    0,
    'Y',
    NOW(),
    100,
    NOW(),
    100,
    '1.0105.60.00',
    'Serviços de alvenaria',
    'Serviços especializados de construção'
); -- 1.0105.60.00 (normalized: 101056000)

INSERT INTO lbr_nbs (
    lbr_nbs_id,
    lbr_nbs_uu,
    ad_client_id,
    ad_org_id,
    isactive,
    created,
    createdby,
    updated,
    updatedby,
    value,
    name,
    description
) VALUES (
    10065,
    'f87fa0b3-7c56-4bae-b399-992da37e482d',
    0,
    0,
    'Y',
    NOW(),
    100,
    NOW(),
    100,
    '1.0105.70.00',
    'Serviços de andaimes',
    'Serviços especializados de construção'
); -- 1.0105.70.00 (normalized: 101057000)

INSERT INTO lbr_nbs (
    lbr_nbs_id,
    lbr_nbs_uu,
    ad_client_id,
    ad_org_id,
    isactive,
    created,
    createdby,
    updated,
    updatedby,
    value,
    name,
    description
) VALUES (
    10066,
    '49ed6d07-88eb-4b7a-bc86-6474951a5b52',
    0,
    0,
    'Y',
    NOW(),
    100,
    NOW(),
    100,
    '1.0105.90.00',
    'Serviços especializados de construção não classificados em subposições anteriores',
    'Serviços especializados de construção'
); -- 1.0105.90.00 (normalized: 101059000)

INSERT INTO lbr_nbs (
    lbr_nbs_id,
    lbr_nbs_uu,
    ad_client_id,
    ad_org_id,
    isactive,
    created,
    createdby,
    updated,
    updatedby,
    value,
    name,
    description
) VALUES (
    10067,
    '3d8dac96-3765-422c-960b-c5f9b3678441',
    0,
    0,
    'Y',
    NOW(),
    100,
    NOW(),
    100,
    '1.0106',
    'Serviços de instalação',
    ''
); -- 1.0106 (normalized: 10106)

INSERT INTO lbr_nbs (
    lbr_nbs_id,
    lbr_nbs_uu,
    ad_client_id,
    ad_org_id,
    isactive,
    created,
    createdby,
    updated,
    updatedby,
    value,
    name,
    description
) VALUES (
    10068,
    'd7397f19-7f7f-4002-accb-b57571b0b1e3',
    0,
    0,
    'Y',
    NOW(),
    100,
    NOW(),
    100,
    '1.0106.1',
    'Serviços de instalação elétrica',
    'Serviços de instalação'
); -- 1.0106.1 (normalized: 101061)

INSERT INTO lbr_nbs (
    lbr_nbs_id,
    lbr_nbs_uu,
    ad_client_id,
    ad_org_id,
    isactive,
    created,
    createdby,
    updated,
    updatedby,
    value,
    name,
    description
) VALUES (
    10069,
    '5b8cbb7a-031c-4079-9516-91f48f9da8c7',
    0,
    0,
    'Y',
    NOW(),
    100,
    NOW(),
    100,
    '1.0106.11.00',
    'Serviços de instalação de fiação elétrica e componentes',
    'Serviços de instalação'
); -- 1.0106.11.00 (normalized: 101061100)

INSERT INTO lbr_nbs (
    lbr_nbs_id,
    lbr_nbs_uu,
    ad_client_id,
    ad_org_id,
    isactive,
    created,
    createdby,
    updated,
    updatedby,
    value,
    name,
    description
) VALUES (
    10070,
    'f4f434e9-4599-4404-9801-353f762c0b1c',
    0,
    0,
    'Y',
    NOW(),
    100,
    NOW(),
    100,
    '1.0106.12.00',
    'Serviços de instalação de alarmes contra incêndio',
    'Serviços de instalação'
); -- 1.0106.12.00 (normalized: 101061200)

INSERT INTO lbr_nbs (
    lbr_nbs_id,
    lbr_nbs_uu,
    ad_client_id,
    ad_org_id,
    isactive,
    created,
    createdby,
    updated,
    updatedby,
    value,
    name,
    description
) VALUES (
    10071,
    'bf895da1-cc0c-4bf0-987e-5a3000efacb4',
    0,
    0,
    'Y',
    NOW(),
    100,
    NOW(),
    100,
    '1.0106.13.00',
    'Serviços de instalação de sistemas de alarmes antifurto',
    'Serviços de instalação'
); -- 1.0106.13.00 (normalized: 101061300)

INSERT INTO lbr_nbs (
    lbr_nbs_id,
    lbr_nbs_uu,
    ad_client_id,
    ad_org_id,
    isactive,
    created,
    createdby,
    updated,
    updatedby,
    value,
    name,
    description
) VALUES (
    10072,
    'ab686fb0-20af-41a5-9ff4-0cb6e98aecf9',
    0,
    0,
    'Y',
    NOW(),
    100,
    NOW(),
    100,
    '1.0106.14.00',
    'Serviços de instalação de antenas residenciais',
    'Serviços de instalação'
); -- 1.0106.14.00 (normalized: 101061400)

INSERT INTO lbr_nbs (
    lbr_nbs_id,
    lbr_nbs_uu,
    ad_client_id,
    ad_org_id,
    isactive,
    created,
    createdby,
    updated,
    updatedby,
    value,
    name,
    description
) VALUES (
    10073,
    '093d431a-3e90-4796-8747-d8279d960299',
    0,
    0,
    'Y',
    NOW(),
    100,
    NOW(),
    100,
    '1.0106.19.00',
    'Serviços de instalação elétrica não classificados em subposições anteriores',
    'Serviços de instalação'
); -- 1.0106.19.00 (normalized: 101061900)

INSERT INTO lbr_nbs (
    lbr_nbs_id,
    lbr_nbs_uu,
    ad_client_id,
    ad_org_id,
    isactive,
    created,
    createdby,
    updated,
    updatedby,
    value,
    name,
    description
) VALUES (
    10074,
    '0c05797f-1a42-4d88-9933-aa1f49a4bbf7',
    0,
    0,
    'Y',
    NOW(),
    100,
    NOW(),
    100,
    '1.0106.2',
    'Serviços de instalação de tubulação para fornecimento e escoamento de água',
    'Serviços de instalação'
); -- 1.0106.2 (normalized: 101062)

INSERT INTO lbr_nbs (
    lbr_nbs_id,
    lbr_nbs_uu,
    ad_client_id,
    ad_org_id,
    isactive,
    created,
    createdby,
    updated,
    updatedby,
    value,
    name,
    description
) VALUES (
    10075,
    '867be86e-0764-405d-a6fb-2baf0c7790ba',
    0,
    0,
    'Y',
    NOW(),
    100,
    NOW(),
    100,
    '1.0106.21.00',
    'Serviços de instalação de tubulação para fornecimento de água',
    'Serviços de instalação'
); -- 1.0106.21.00 (normalized: 101062100)

INSERT INTO lbr_nbs (
    lbr_nbs_id,
    lbr_nbs_uu,
    ad_client_id,
    ad_org_id,
    isactive,
    created,
    createdby,
    updated,
    updatedby,
    value,
    name,
    description
) VALUES (
    10076,
    'dd29c252-a919-411a-94de-20285260edf0',
    0,
    0,
    'Y',
    NOW(),
    100,
    NOW(),
    100,
    '1.0106.22.00',
    'Serviços de instalação de tubulação para escoamento de água',
    'Serviços de instalação'
); -- 1.0106.22.00 (normalized: 101062200)

INSERT INTO lbr_nbs (
    lbr_nbs_id,
    lbr_nbs_uu,
    ad_client_id,
    ad_org_id,
    isactive,
    created,
    createdby,
    updated,
    updatedby,
    value,
    name,
    description
) VALUES (
    10077,
    '78997301-e0ec-480a-8a77-402dc49b15da',
    0,
    0,
    'Y',
    NOW(),
    100,
    NOW(),
    100,
    '1.0106.3',
    'Serviços de instalação de equipamentos de aquecimento, de ventilação e de ar condicionado',
    'Serviços de instalação'
); -- 1.0106.3 (normalized: 101063)

INSERT INTO lbr_nbs (
    lbr_nbs_id,
    lbr_nbs_uu,
    ad_client_id,
    ad_org_id,
    isactive,
    created,
    createdby,
    updated,
    updatedby,
    value,
    name,
    description
) VALUES (
    10078,
    '73acadb4-81af-466a-a696-29324c5336f1',
    0,
    0,
    'Y',
    NOW(),
    100,
    NOW(),
    100,
    '1.0106.31.00',
    'Serviços de instalação de equipamentos de aquecimento',
    'Serviços de instalação'
); -- 1.0106.31.00 (normalized: 101063100)

INSERT INTO lbr_nbs (
    lbr_nbs_id,
    lbr_nbs_uu,
    ad_client_id,
    ad_org_id,
    isactive,
    created,
    createdby,
    updated,
    updatedby,
    value,
    name,
    description
) VALUES (
    10079,
    'ff05b955-85f1-423b-b0a8-4ad0e2b4004e',
    0,
    0,
    'Y',
    NOW(),
    100,
    NOW(),
    100,
    '1.0106.32.00',
    'Serviços de instalação de equipamentos de ventilação e de ar condicionado',
    'Serviços de instalação'
); -- 1.0106.32.00 (normalized: 101063200)

INSERT INTO lbr_nbs (
    lbr_nbs_id,
    lbr_nbs_uu,
    ad_client_id,
    ad_org_id,
    isactive,
    created,
    createdby,
    updated,
    updatedby,
    value,
    name,
    description
) VALUES (
    10080,
    'abe7996e-8559-46fa-a594-32eda69abec6',
    0,
    0,
    'Y',
    NOW(),
    100,
    NOW(),
    100,
    '1.0106.40.00',
    'Serviços de instalação de gás',
    'Serviços de instalação'
); -- 1.0106.40.00 (normalized: 101064000)

INSERT INTO lbr_nbs (
    lbr_nbs_id,
    lbr_nbs_uu,
    ad_client_id,
    ad_org_id,
    isactive,
    created,
    createdby,
    updated,
    updatedby,
    value,
    name,
    description
) VALUES (
    10081,
    '0292c2c0-2cc4-442f-9307-845a94a55582',
    0,
    0,
    'Y',
    NOW(),
    100,
    NOW(),
    100,
    '1.0106.50.00',
    'Serviços de instalação de isolamentos',
    'Serviços de instalação'
); -- 1.0106.50.00 (normalized: 101065000)

INSERT INTO lbr_nbs (
    lbr_nbs_id,
    lbr_nbs_uu,
    ad_client_id,
    ad_org_id,
    isactive,
    created,
    createdby,
    updated,
    updatedby,
    value,
    name,
    description
) VALUES (
    10082,
    '09fadd58-f336-484f-902e-7baec72d3900',
    0,
    0,
    'Y',
    NOW(),
    100,
    NOW(),
    100,
    '1.0106.60.00',
    'Serviços de instalação de elevadores, esteiras e escadas rolantes',
    'Serviços de instalação'
); -- 1.0106.60.00 (normalized: 101066000)

INSERT INTO lbr_nbs (
    lbr_nbs_id,
    lbr_nbs_uu,
    ad_client_id,
    ad_org_id,
    isactive,
    created,
    createdby,
    updated,
    updatedby,
    value,
    name,
    description
) VALUES (
    10083,
    '94cbf98d-cbbf-49c7-8b7a-c30b03041ca4',
    0,
    0,
    'Y',
    NOW(),
    100,
    NOW(),
    100,
    '1.0106.90.00',
    'Serviços de instalação não classificados em subposições anteriores',
    'Serviços de instalação'
); -- 1.0106.90.00 (normalized: 101069000)

INSERT INTO lbr_nbs (
    lbr_nbs_id,
    lbr_nbs_uu,
    ad_client_id,
    ad_org_id,
    isactive,
    created,
    createdby,
    updated,
    updatedby,
    value,
    name,
    description
) VALUES (
    10084,
    '4aeb65ee-e359-4652-bcc8-883f1387373d',
    0,
    0,
    'Y',
    NOW(),
    100,
    NOW(),
    100,
    '1.0107',
    'Serviços de acabamento',
    ''
); -- 1.0107 (normalized: 10107)

INSERT INTO lbr_nbs (
    lbr_nbs_id,
    lbr_nbs_uu,
    ad_client_id,
    ad_org_id,
    isactive,
    created,
    createdby,
    updated,
    updatedby,
    value,
    name,
    description
) VALUES (
    10085,
    '74a821bf-e926-4908-8273-3c2656a0d309',
    0,
    0,
    'Y',
    NOW(),
    100,
    NOW(),
    100,
    '1.0107.10.00',
    'Serviços de vidraçaria',
    'Serviços de acabamento'
); -- 1.0107.10.00 (normalized: 101071000)

INSERT INTO lbr_nbs (
    lbr_nbs_id,
    lbr_nbs_uu,
    ad_client_id,
    ad_org_id,
    isactive,
    created,
    createdby,
    updated,
    updatedby,
    value,
    name,
    description
) VALUES (
    10086,
    '56511205-fe3e-4655-9a84-196289dd7c8a',
    0,
    0,
    'Y',
    NOW(),
    100,
    NOW(),
    100,
    '1.0107.20.00',
    'Serviços de gesso e de estuque',
    'Serviços de acabamento'
); -- 1.0107.20.00 (normalized: 101072000)

INSERT INTO lbr_nbs (
    lbr_nbs_id,
    lbr_nbs_uu,
    ad_client_id,
    ad_org_id,
    isactive,
    created,
    createdby,
    updated,
    updatedby,
    value,
    name,
    description
) VALUES (
    10087,
    '7d65863d-c7eb-4eb8-96eb-a9d6deeba570',
    0,
    0,
    'Y',
    NOW(),
    100,
    NOW(),
    100,
    '1.0107.30.00',
    'Serviços de pintura',
    'Serviços de acabamento'
); -- 1.0107.30.00 (normalized: 101073000)

INSERT INTO lbr_nbs (
    lbr_nbs_id,
    lbr_nbs_uu,
    ad_client_id,
    ad_org_id,
    isactive,
    created,
    createdby,
    updated,
    updatedby,
    value,
    name,
    description
) VALUES (
    10088,
    '558e1a12-2ab6-4fd1-9ca6-57880f884724',
    0,
    0,
    'Y',
    NOW(),
    100,
    NOW(),
    100,
    '1.0107.40.00',
    'Serviços de revestimento de pisos e de paredes',
    'Serviços de acabamento'
); -- 1.0107.40.00 (normalized: 101074000)

INSERT INTO lbr_nbs (
    lbr_nbs_id,
    lbr_nbs_uu,
    ad_client_id,
    ad_org_id,
    isactive,
    created,
    createdby,
    updated,
    updatedby,
    value,
    name,
    description
) VALUES (
    10089,
    'ea6c6d21-1b8e-4095-af92-4c65689ae128',
    0,
    0,
    'Y',
    NOW(),
    100,
    NOW(),
    100,
    '1.0107.50.00',
    'Serviços de carpintaria e de serralharia',
    'Serviços de acabamento'
); -- 1.0107.50.00 (normalized: 101075000)

INSERT INTO lbr_nbs (
    lbr_nbs_id,
    lbr_nbs_uu,
    ad_client_id,
    ad_org_id,
    isactive,
    created,
    createdby,
    updated,
    updatedby,
    value,
    name,
    description
) VALUES (
    10090,
    '52d991ad-2e28-4636-8f06-41e42403a067',
    0,
    0,
    'Y',
    NOW(),
    100,
    NOW(),
    100,
    '1.0107.60.00',
    'Serviços de instalação de cercas e grades',
    'Serviços de acabamento'
); -- 1.0107.60.00 (normalized: 101076000)

INSERT INTO lbr_nbs (
    lbr_nbs_id,
    lbr_nbs_uu,
    ad_client_id,
    ad_org_id,
    isactive,
    created,
    createdby,
    updated,
    updatedby,
    value,
    name,
    description
) VALUES (
    10091,
    'b84e18ab-5cf7-4251-a516-a27377f7623f',
    0,
    0,
    'Y',
    NOW(),
    100,
    NOW(),
    100,
    '1.0107.90.00',
    'Serviços de acabamento não classificados em subposições anteriores',
    'Serviços de acabamento'
); -- 1.0107.90.00 (normalized: 101079000)

INSERT INTO lbr_nbs (
    lbr_nbs_id,
    lbr_nbs_uu,
    ad_client_id,
    ad_org_id,
    isactive,
    created,
    createdby,
    updated,
    updatedby,
    value,
    name,
    description
) VALUES (
    10092,
    'e636aba0-0dfe-42cf-a638-cda8b2fe08f9',
    0,
    0,
    'Y',
    NOW(),
    100,
    NOW(),
    100,
    '1.0201.00.00',
    'Serviços de intermediação na distribuição de mercadorias',
    'Serviços de acabamento'
); -- 1.0201.00.00 (normalized: 102010000)

INSERT INTO lbr_nbs (
    lbr_nbs_id,
    lbr_nbs_uu,
    ad_client_id,
    ad_org_id,
    isactive,
    created,
    createdby,
    updated,
    updatedby,
    value,
    name,
    description
) VALUES (
    10093,
    '06cd201a-90eb-4492-a7cc-58665e4be126',
    0,
    0,
    'Y',
    NOW(),
    100,
    NOW(),
    100,
    '1.0202.00.00',
    'Comércio atacadista',
    'Serviços de acabamento'
); -- 1.0202.00.00 (normalized: 102020000)

INSERT INTO lbr_nbs (
    lbr_nbs_id,
    lbr_nbs_uu,
    ad_client_id,
    ad_org_id,
    isactive,
    created,
    createdby,
    updated,
    updatedby,
    value,
    name,
    description
) VALUES (
    10094,
    'd1fb9e32-6d6c-4546-868d-cc755b4b52a2',
    0,
    0,
    'Y',
    NOW(),
    100,
    NOW(),
    100,
    '1.0203.00.00',
    'Comércio varejista',
    'Serviços de acabamento'
); -- 1.0203.00.00 (normalized: 102030000)

INSERT INTO lbr_nbs (
    lbr_nbs_id,
    lbr_nbs_uu,
    ad_client_id,
    ad_org_id,
    isactive,
    created,
    createdby,
    updated,
    updatedby,
    value,
    name,
    description
) VALUES (
    10095,
    '212e723c-6589-4ec3-85fc-8af82ddd0b5c',
    0,
    0,
    'Y',
    NOW(),
    100,
    NOW(),
    100,
    '1.0204.00.00',
    'Serviços de despacho aduaneiro',
    'Serviços de acabamento'
); -- 1.0204.00.00 (normalized: 102040000)

INSERT INTO lbr_nbs (
    lbr_nbs_id,
    lbr_nbs_uu,
    ad_client_id,
    ad_org_id,
    isactive,
    created,
    createdby,
    updated,
    updatedby,
    value,
    name,
    description
) VALUES (
    10096,
    '48bdf5bc-d2ca-45e6-8817-805c47c2db76',
    0,
    0,
    'Y',
    NOW(),
    100,
    NOW(),
    100,
    '1.0205.00.00',
    'Serviços de intermediação na comercialização de energia elétrica',
    'Serviços de acabamento'
); -- 1.0205.00.00 (normalized: 102050000)

INSERT INTO lbr_nbs (
    lbr_nbs_id,
    lbr_nbs_uu,
    ad_client_id,
    ad_org_id,
    isactive,
    created,
    createdby,
    updated,
    updatedby,
    value,
    name,
    description
) VALUES (
    10097,
    '898a1b39-aa32-477d-82c5-9af249377071',
    0,
    0,
    'Y',
    NOW(),
    100,
    NOW(),
    100,
    '1.0301',
    'Fornecimento de alimentação, incluindo refeições',
    ''
); -- 1.0301 (normalized: 10301)

INSERT INTO lbr_nbs (
    lbr_nbs_id,
    lbr_nbs_uu,
    ad_client_id,
    ad_org_id,
    isactive,
    created,
    createdby,
    updated,
    updatedby,
    value,
    name,
    description
) VALUES (
    10098,
    '5270446a-fbce-4ba8-adcb-78b05d1d5ef8',
    0,
    0,
    'Y',
    NOW(),
    100,
    NOW(),
    100,
    '1.0301.10.00',
    'Fornecimento de refeições acompanhado de serviços de restaurante',
    'Fornecimento de alimentação, incluindo refeições'
); -- 1.0301.10.00 (normalized: 103011000)

INSERT INTO lbr_nbs (
    lbr_nbs_id,
    lbr_nbs_uu,
    ad_client_id,
    ad_org_id,
    isactive,
    created,
    createdby,
    updated,
    updatedby,
    value,
    name,
    description
) VALUES (
    10099,
    'dfdb985c-fd25-40d1-aa50-f46cb401fb25',
    0,
    0,
    'Y',
    NOW(),
    100,
    NOW(),
    100,
    '1.0301.2',
    'Fornecimento de refeições com serviços limitados de restaurante',
    'Fornecimento de alimentação, incluindo refeições'
); -- 1.0301.2 (normalized: 103012)

INSERT INTO lbr_nbs (
    lbr_nbs_id,
    lbr_nbs_uu,
    ad_client_id,
    ad_org_id,
    isactive,
    created,
    createdby,
    updated,
    updatedby,
    value,
    name,
    description
) VALUES (
    10100,
    'c184058f-4944-4f5a-b6a9-523d2d5ac2af',
    0,
    0,
    'Y',
    NOW(),
    100,
    NOW(),
    100,
    '1.0301.21.00',
    'Fornecimento de refeições pelo sistema de autosserviço (self-service)',
    'Fornecimento de alimentação, incluindo refeições'
); -- 1.0301.21.00 (normalized: 103012100)

INSERT INTO lbr_nbs (
    lbr_nbs_id,
    lbr_nbs_uu,
    ad_client_id,
    ad_org_id,
    isactive,
    created,
    createdby,
    updated,
    updatedby,
    value,
    name,
    description
) VALUES (
    10101,
    'ef665903-9c06-4f9d-864e-6a97259a51aa',
    0,
    0,
    'Y',
    NOW(),
    100,
    NOW(),
    100,
    '1.0301.22.00',
    'Fornecimento de comidas rápidas (fast-food)',
    'Fornecimento de alimentação, incluindo refeições'
); -- 1.0301.22.00 (normalized: 103012200)

INSERT INTO lbr_nbs (
    lbr_nbs_id,
    lbr_nbs_uu,
    ad_client_id,
    ad_org_id,
    isactive,
    created,
    createdby,
    updated,
    updatedby,
    value,
    name,
    description
) VALUES (
    10102,
    '1efc02ea-b374-409c-8a4d-2c1aee1992a8',
    0,
    0,
    'Y',
    NOW(),
    100,
    NOW(),
    100,
    '1.0301.29.00',
    'Fornecimento de refeições com serviços limitados de restaurante não classificado em subposições anteriores',
    'Fornecimento de alimentação, incluindo refeições'
); -- 1.0301.29.00 (normalized: 103012900)

INSERT INTO lbr_nbs (
    lbr_nbs_id,
    lbr_nbs_uu,
    ad_client_id,
    ad_org_id,
    isactive,
    created,
    createdby,
    updated,
    updatedby,
    value,
    name,
    description
) VALUES (
    10103,
    '652cebc9-7e42-47d7-80ca-eac737884073',
    0,
    0,
    'Y',
    NOW(),
    100,
    NOW(),
    100,
    '1.0301.3',
    'Fornecimento de alimentação, incluindo refeições, sob contrato',
    'Fornecimento de alimentação, incluindo refeições'
); -- 1.0301.3 (normalized: 103013)

INSERT INTO lbr_nbs (
    lbr_nbs_id,
    lbr_nbs_uu,
    ad_client_id,
    ad_org_id,
    isactive,
    created,
    createdby,
    updated,
    updatedby,
    value,
    name,
    description
) VALUES (
    10104,
    'fcd0ae6c-3532-4a99-87f0-69f730805896',
    0,
    0,
    'Y',
    NOW(),
    100,
    NOW(),
    100,
    '1.0301.31.00',
    'Fornecimento de alimentação para eventos',
    'Fornecimento de alimentação, incluindo refeições'
); -- 1.0301.31.00 (normalized: 103013100)

INSERT INTO lbr_nbs (
    lbr_nbs_id,
    lbr_nbs_uu,
    ad_client_id,
    ad_org_id,
    isactive,
    created,
    createdby,
    updated,
    updatedby,
    value,
    name,
    description
) VALUES (
    10105,
    '575be866-0bc6-42a8-aab9-ea408dad20d7',
    0,
    0,
    'Y',
    NOW(),
    100,
    NOW(),
    100,
    '1.0301.32.00',
    'Fornecimento de alimentação para operadores de transportes (comissaria ou catering)',
    'Fornecimento de alimentação, incluindo refeições'
); -- 1.0301.32.00 (normalized: 103013200)

INSERT INTO lbr_nbs (
    lbr_nbs_id,
    lbr_nbs_uu,
    ad_client_id,
    ad_org_id,
    isactive,
    created,
    createdby,
    updated,
    updatedby,
    value,
    name,
    description
) VALUES (
    10106,
    '40d7ab33-88c0-4ac3-9cf7-7dd867ef70b5',
    0,
    0,
    'Y',
    NOW(),
    100,
    NOW(),
    100,
    '1.0301.39.00',
    'Fornecimento de alimentação, incluindo refeições, sob contrato, não classificados em subposições anteriores',
    'Fornecimento de alimentação, incluindo refeições'
); -- 1.0301.39.00 (normalized: 103013900)

INSERT INTO lbr_nbs (
    lbr_nbs_id,
    lbr_nbs_uu,
    ad_client_id,
    ad_org_id,
    isactive,
    created,
    createdby,
    updated,
    updatedby,
    value,
    name,
    description
) VALUES (
    10107,
    'a85562c9-1dde-4531-b9b4-aeef25baa80c',
    0,
    0,
    'Y',
    NOW(),
    100,
    NOW(),
    100,
    '1.0301.90.00',
    'Fornecimento de alimentação não classificado em subposições anteriores',
    'Fornecimento de alimentação, incluindo refeições'
); -- 1.0301.90.00 (normalized: 103019000)

INSERT INTO lbr_nbs (
    lbr_nbs_id,
    lbr_nbs_uu,
    ad_client_id,
    ad_org_id,
    isactive,
    created,
    createdby,
    updated,
    updatedby,
    value,
    name,
    description
) VALUES (
    10108,
    'c7cb283f-9825-42f9-a720-a001b5f97e93',
    0,
    0,
    'Y',
    NOW(),
    100,
    NOW(),
    100,
    '1.0302.00.00',
    'Fornecimento de bebidas em bares, cervejarias e outros',
    'Fornecimento de alimentação, incluindo refeições'
); -- 1.0302.00.00 (normalized: 103020000)

INSERT INTO lbr_nbs (
    lbr_nbs_id,
    lbr_nbs_uu,
    ad_client_id,
    ad_org_id,
    isactive,
    created,
    createdby,
    updated,
    updatedby,
    value,
    name,
    description
) VALUES (
    10109,
    '584ecb7a-1916-408e-b46c-fdde75040342',
    0,
    0,
    'Y',
    NOW(),
    100,
    NOW(),
    100,
    '1.0303',
    'Serviços de hospedagem para visitantes',
    ''
); -- 1.0303 (normalized: 10303)

INSERT INTO lbr_nbs (
    lbr_nbs_id,
    lbr_nbs_uu,
    ad_client_id,
    ad_org_id,
    isactive,
    created,
    createdby,
    updated,
    updatedby,
    value,
    name,
    description
) VALUES (
    10110,
    'cae011a1-0b43-4629-8cad-bc761a8e7c45',
    0,
    0,
    'Y',
    NOW(),
    100,
    NOW(),
    100,
    '1.0303.1',
    'Serviços de hospedagem em quartos ou unidades de hospedagem para visitantes',
    'Serviços de hospedagem para visitantes'
); -- 1.0303.1 (normalized: 103031)

INSERT INTO lbr_nbs (
    lbr_nbs_id,
    lbr_nbs_uu,
    ad_client_id,
    ad_org_id,
    isactive,
    created,
    createdby,
    updated,
    updatedby,
    value,
    name,
    description
) VALUES (
    10111,
    'eb4b35f1-be51-4863-a59d-7575b6cd4bfb',
    0,
    0,
    'Y',
    NOW(),
    100,
    NOW(),
    100,
    '1.0303.11.00',
    'Serviços de hospedagem em quartos ou unidades de hospedagem para visitantes, com serviços diários de faxina',
    'Serviços de hospedagem para visitantes'
); -- 1.0303.11.00 (normalized: 103031100)

INSERT INTO lbr_nbs (
    lbr_nbs_id,
    lbr_nbs_uu,
    ad_client_id,
    ad_org_id,
    isactive,
    created,
    createdby,
    updated,
    updatedby,
    value,
    name,
    description
) VALUES (
    10112,
    '337e8bfb-0199-4c56-b776-16c8a3e0df7e',
    0,
    0,
    'Y',
    NOW(),
    100,
    NOW(),
    100,
    '1.0303.12.00',
    'Serviços de hospedagem em quartos ou unidades de hospedagem para visitantes, sem serviços diários de faxina',
    'Serviços de hospedagem para visitantes'
); -- 1.0303.12.00 (normalized: 103031200)

INSERT INTO lbr_nbs (
    lbr_nbs_id,
    lbr_nbs_uu,
    ad_client_id,
    ad_org_id,
    isactive,
    created,
    createdby,
    updated,
    updatedby,
    value,
    name,
    description
) VALUES (
    10113,
    '99e7d3f8-f643-4ccc-93ec-11814afea9b5',
    0,
    0,
    'Y',
    NOW(),
    100,
    NOW(),
    100,
    '1.0303.13.00',
    'Serviços de hospedagem em quartos ou unidades de hospedagem para visitantes, em propriedades partilhadas',
    'Serviços de hospedagem para visitantes'
); -- 1.0303.13.00 (normalized: 103031300)

INSERT INTO lbr_nbs (
    lbr_nbs_id,
    lbr_nbs_uu,
    ad_client_id,
    ad_org_id,
    isactive,
    created,
    createdby,
    updated,
    updatedby,
    value,
    name,
    description
) VALUES (
    10114,
    'fcf588e1-725c-427d-86f0-337e708c397e',
    0,
    0,
    'Y',
    NOW(),
    100,
    NOW(),
    100,
    '1.0303.14.00',
    'Serviços de hospedagem para visitantes, em quartos de múltipla ocupação',
    'Serviços de hospedagem para visitantes'
); -- 1.0303.14.00 (normalized: 103031400)

INSERT INTO lbr_nbs (
    lbr_nbs_id,
    lbr_nbs_uu,
    ad_client_id,
    ad_org_id,
    isactive,
    created,
    createdby,
    updated,
    updatedby,
    value,
    name,
    description
) VALUES (
    10115,
    '80c784e8-ac8d-44ef-bd75-d440d6566252',
    0,
    0,
    'Y',
    NOW(),
    100,
    NOW(),
    100,
    '1.0303.20.00',
    'Serviços de acampamentos turísticos (camping)',
    'Serviços de hospedagem para visitantes'
); -- 1.0303.20.00 (normalized: 103032000)

INSERT INTO lbr_nbs (
    lbr_nbs_id,
    lbr_nbs_uu,
    ad_client_id,
    ad_org_id,
    isactive,
    created,
    createdby,
    updated,
    updatedby,
    value,
    name,
    description
) VALUES (
    10116,
    'd4361887-16df-403b-ae50-c65cf85bb41d',
    0,
    0,
    'Y',
    NOW(),
    100,
    NOW(),
    100,
    '1.0303.90.00',
    'Serviços de hospedagem para visitantes não classificados em subposições anteriores',
    'Serviços de hospedagem para visitantes'
); -- 1.0303.90.00 (normalized: 103039000)

INSERT INTO lbr_nbs (
    lbr_nbs_id,
    lbr_nbs_uu,
    ad_client_id,
    ad_org_id,
    isactive,
    created,
    createdby,
    updated,
    updatedby,
    value,
    name,
    description
) VALUES (
    10117,
    '8e8248b3-a8fc-4ea7-a247-331b63aab324',
    0,
    0,
    'Y',
    NOW(),
    100,
    NOW(),
    100,
    '1.0304',
    'Serviços de hospedagem, exceto para visitantes',
    ''
); -- 1.0304 (normalized: 10304)

INSERT INTO lbr_nbs (
    lbr_nbs_id,
    lbr_nbs_uu,
    ad_client_id,
    ad_org_id,
    isactive,
    created,
    createdby,
    updated,
    updatedby,
    value,
    name,
    description
) VALUES (
    10118,
    '6caa350c-f78b-4155-99e1-0e6a1e93d6fe',
    0,
    0,
    'Y',
    NOW(),
    100,
    NOW(),
    100,
    '1.0304.10.00',
    'Serviços de hospedagem em quartos ou unidades de hospedagem para estudantes em residências estudantis',
    'Serviços de hospedagem, exceto para visitantes'
); -- 1.0304.10.00 (normalized: 103041000)

INSERT INTO lbr_nbs (
    lbr_nbs_id,
    lbr_nbs_uu,
    ad_client_id,
    ad_org_id,
    isactive,
    created,
    createdby,
    updated,
    updatedby,
    value,
    name,
    description
) VALUES (
    10119,
    '5c995c0c-0ef4-4ac1-9829-401e1b2d577e',
    0,
    0,
    'Y',
    NOW(),
    100,
    NOW(),
    100,
    '1.0304.20.00',
    'Serviços de hospedagem em quartos ou unidades de hospedagem para trabalhadores em hotéis ou campos',
    'Serviços de hospedagem, exceto para visitantes'
); -- 1.0304.20.00 (normalized: 103042000)

INSERT INTO lbr_nbs (
    lbr_nbs_id,
    lbr_nbs_uu,
    ad_client_id,
    ad_org_id,
    isactive,
    created,
    createdby,
    updated,
    updatedby,
    value,
    name,
    description
) VALUES (
    10120,
    '04e72b86-2466-4d5c-88c8-177bb469ab99',
    0,
    0,
    'Y',
    NOW(),
    100,
    NOW(),
    100,
    '1.0304.90.00',
    'Serviços de hospedagem, exceto para visitantes, não classificados em subposições anteriores',
    'Serviços de hospedagem, exceto para visitantes'
); -- 1.0304.90.00 (normalized: 103049000)

INSERT INTO lbr_nbs (
    lbr_nbs_id,
    lbr_nbs_uu,
    ad_client_id,
    ad_org_id,
    isactive,
    created,
    createdby,
    updated,
    updatedby,
    value,
    name,
    description
) VALUES (
    10121,
    '83287dac-4bb7-4df8-88fb-b68f12468d1d',
    0,
    0,
    'Y',
    NOW(),
    100,
    NOW(),
    100,
    '1.0401',
    'Serviços de transporte local de passageiros',
    ''
); -- 1.0401 (normalized: 10401)

INSERT INTO lbr_nbs (
    lbr_nbs_id,
    lbr_nbs_uu,
    ad_client_id,
    ad_org_id,
    isactive,
    created,
    createdby,
    updated,
    updatedby,
    value,
    name,
    description
) VALUES (
    10122,
    'baf54225-626b-47df-bde1-0b8d93f8091a',
    0,
    0,
    'Y',
    NOW(),
    100,
    NOW(),
    100,
    '1.0401.1',
    'Serviços de transporte terrestre local de passageiros',
    'Serviços de transporte local de passageiros'
); -- 1.0401.1 (normalized: 104011)

INSERT INTO lbr_nbs (
    lbr_nbs_id,
    lbr_nbs_uu,
    ad_client_id,
    ad_org_id,
    isactive,
    created,
    createdby,
    updated,
    updatedby,
    value,
    name,
    description
) VALUES (
    10123,
    '2db22586-1bf3-4f14-8a2d-deab8eb2976b',
    0,
    0,
    'Y',
    NOW(),
    100,
    NOW(),
    100,
    '1.0401.11',
    'Serviços de transporte rodoviário local regular de passageiros',
    'Serviços de transporte local de passageiros'
); -- 1.0401.11 (normalized: 1040111)

INSERT INTO lbr_nbs (
    lbr_nbs_id,
    lbr_nbs_uu,
    ad_client_id,
    ad_org_id,
    isactive,
    created,
    createdby,
    updated,
    updatedby,
    value,
    name,
    description
) VALUES (
    10124,
    'e811bd38-3c4d-4bb6-9fd3-df8eb709a68c',
    0,
    0,
    'Y',
    NOW(),
    100,
    NOW(),
    100,
    '1.0401.11.1',
    'Serviços de transporte rodoviário local regular de passageiros, exceto em áreas metropolitanas',
    'Serviços de transporte local de passageiros'
); -- 1.0401.11.1 (normalized: 10401111)

INSERT INTO lbr_nbs (
    lbr_nbs_id,
    lbr_nbs_uu,
    ad_client_id,
    ad_org_id,
    isactive,
    created,
    createdby,
    updated,
    updatedby,
    value,
    name,
    description
) VALUES (
    10125,
    'da2e7fce-2e76-4d03-a181-2732918cae08',
    0,
    0,
    'Y',
    NOW(),
    100,
    NOW(),
    100,
    '1.0401.11.11',
    'Serviços de transporte rodoviário local prestados exclusivamente por meio de ônibus',
    'Serviços de transporte local de passageiros'
); -- 1.0401.11.11 (normalized: 104011111)

INSERT INTO lbr_nbs (
    lbr_nbs_id,
    lbr_nbs_uu,
    ad_client_id,
    ad_org_id,
    isactive,
    created,
    createdby,
    updated,
    updatedby,
    value,
    name,
    description
) VALUES (
    10126,
    '9bbd9ac3-d197-4538-8b44-62779fdf1132',
    0,
    0,
    'Y',
    NOW(),
    100,
    NOW(),
    100,
    '1.0401.11.19',
    'Serviços de transporte rodoviário local regular de passageiros, exceto em áreas metropolitanas, não classificados em subitens anteriores',
    'Serviços de transporte local de passageiros'
); -- 1.0401.11.19 (normalized: 104011119)

INSERT INTO lbr_nbs (
    lbr_nbs_id,
    lbr_nbs_uu,
    ad_client_id,
    ad_org_id,
    isactive,
    created,
    createdby,
    updated,
    updatedby,
    value,
    name,
    description
) VALUES (
    10127,
    'c328b380-78aa-41af-9100-32e34477df3f',
    0,
    0,
    'Y',
    NOW(),
    100,
    NOW(),
    100,
    '1.0401.11.20',
    'Serviços de transporte rodoviário local regular de passageiros, em áreas metropolitanas',
    'Serviços de transporte local de passageiros'
); -- 1.0401.11.20 (normalized: 104011120)

INSERT INTO lbr_nbs (
    lbr_nbs_id,
    lbr_nbs_uu,
    ad_client_id,
    ad_org_id,
    isactive,
    created,
    createdby,
    updated,
    updatedby,
    value,
    name,
    description
) VALUES (
    10128,
    'a84726ec-098b-48a9-a5a2-688c3f0820cc',
    0,
    0,
    'Y',
    NOW(),
    100,
    NOW(),
    100,
    '1.0401.12',
    'Serviços especiais de transporte rodoviário local regular de passageiros',
    'Serviços de transporte local de passageiros'
); -- 1.0401.12 (normalized: 1040112)

INSERT INTO lbr_nbs (
    lbr_nbs_id,
    lbr_nbs_uu,
    ad_client_id,
    ad_org_id,
    isactive,
    created,
    createdby,
    updated,
    updatedby,
    value,
    name,
    description
) VALUES (
    10129,
    'ece26366-e736-4c6e-abc0-acfa5eecc802',
    0,
    0,
    'Y',
    NOW(),
    100,
    NOW(),
    100,
    '1.0401.12.10',
    'Serviços de transporte escolar',
    'Serviços de transporte local de passageiros'
); -- 1.0401.12.10 (normalized: 104011210)

INSERT INTO lbr_nbs (
    lbr_nbs_id,
    lbr_nbs_uu,
    ad_client_id,
    ad_org_id,
    isactive,
    created,
    createdby,
    updated,
    updatedby,
    value,
    name,
    description
) VALUES (
    10130,
    '48f33780-3d62-4bc4-a9cf-6fc11590f964',
    0,
    0,
    'Y',
    NOW(),
    100,
    NOW(),
    100,
    '1.0401.12.20',
    'Serviços de transporte para aeroportos (shuttle)',
    'Serviços de transporte local de passageiros'
); -- 1.0401.12.20 (normalized: 104011220)

INSERT INTO lbr_nbs (
    lbr_nbs_id,
    lbr_nbs_uu,
    ad_client_id,
    ad_org_id,
    isactive,
    created,
    createdby,
    updated,
    updatedby,
    value,
    name,
    description
) VALUES (
    10131,
    '0215fc1f-52b6-41dd-8a46-68327fdddf5f',
    0,
    0,
    'Y',
    NOW(),
    100,
    NOW(),
    100,
    '1.0401.12.90',
    'Serviços especiais de transporte rodoviário local regular de passageiros não classificados em itens anteriores',
    'Serviços de transporte local de passageiros'
); -- 1.0401.12.90 (normalized: 104011290)

INSERT INTO lbr_nbs (
    lbr_nbs_id,
    lbr_nbs_uu,
    ad_client_id,
    ad_org_id,
    isactive,
    created,
    createdby,
    updated,
    updatedby,
    value,
    name,
    description
) VALUES (
    10132,
    'f76b4e3a-1d17-4314-a13e-f7d3edf4750b',
    0,
    0,
    'Y',
    NOW(),
    100,
    NOW(),
    100,
    '1.0401.13.00',
    'Serviços de táxi',
    'Serviços de transporte local de passageiros'
); -- 1.0401.13.00 (normalized: 104011300)

INSERT INTO lbr_nbs (
    lbr_nbs_id,
    lbr_nbs_uu,
    ad_client_id,
    ad_org_id,
    isactive,
    created,
    createdby,
    updated,
    updatedby,
    value,
    name,
    description
) VALUES (
    10133,
    '2136ac04-613b-45fb-9acd-3947cc022296',
    0,
    0,
    'Y',
    NOW(),
    100,
    NOW(),
    100,
    '1.0401.14.00',
    'Serviços de carro com motorista, exceto táxi',
    'Serviços de transporte local de passageiros'
); -- 1.0401.14.00 (normalized: 104011400)

INSERT INTO lbr_nbs (
    lbr_nbs_id,
    lbr_nbs_uu,
    ad_client_id,
    ad_org_id,
    isactive,
    created,
    createdby,
    updated,
    updatedby,
    value,
    name,
    description
) VALUES (
    10134,
    '83540d1e-b080-4112-bbe6-755418f29487',
    0,
    0,
    'Y',
    NOW(),
    100,
    NOW(),
    100,
    '1.0401.15',
    'Serviços de transporte rodoviário local de passageiros por fretamento',
    'Serviços de transporte local de passageiros'
); -- 1.0401.15 (normalized: 1040115)

INSERT INTO lbr_nbs (
    lbr_nbs_id,
    lbr_nbs_uu,
    ad_client_id,
    ad_org_id,
    isactive,
    created,
    createdby,
    updated,
    updatedby,
    value,
    name,
    description
) VALUES (
    10135,
    '9fba4191-9cf9-46df-a321-8eba95bfd82f',
    0,
    0,
    'Y',
    NOW(),
    100,
    NOW(),
    100,
    '1.0401.15.10',
    'Serviços de fretamento contínuo, local',
    'Serviços de transporte local de passageiros'
); -- 1.0401.15.10 (normalized: 104011510)

INSERT INTO lbr_nbs (
    lbr_nbs_id,
    lbr_nbs_uu,
    ad_client_id,
    ad_org_id,
    isactive,
    created,
    createdby,
    updated,
    updatedby,
    value,
    name,
    description
) VALUES (
    10136,
    '72b6cdad-947f-4f87-b9b9-a5142148aa98',
    0,
    0,
    'Y',
    NOW(),
    100,
    NOW(),
    100,
    '1.0401.15.20',
    'Serviços de fretamento eventual ou turístico, local',
    'Serviços de transporte local de passageiros'
); -- 1.0401.15.20 (normalized: 104011520)

INSERT INTO lbr_nbs (
    lbr_nbs_id,
    lbr_nbs_uu,
    ad_client_id,
    ad_org_id,
    isactive,
    created,
    createdby,
    updated,
    updatedby,
    value,
    name,
    description
) VALUES (
    10137,
    '75403e3a-8314-4cba-82a7-30f6b8a2f5a9',
    0,
    0,
    'Y',
    NOW(),
    100,
    NOW(),
    100,
    '1.0401.16',
    'Serviços de transporte local de passageiros por veículos sobre trilhos',
    'Serviços de transporte local de passageiros'
); -- 1.0401.16 (normalized: 1040116)

INSERT INTO lbr_nbs (
    lbr_nbs_id,
    lbr_nbs_uu,
    ad_client_id,
    ad_org_id,
    isactive,
    created,
    createdby,
    updated,
    updatedby,
    value,
    name,
    description
) VALUES (
    10138,
    '9a6c6b24-9a93-480e-a133-ca529b563758',
    0,
    0,
    'Y',
    NOW(),
    100,
    NOW(),
    100,
    '1.0401.16.10',
    'Serviços de transporte ferroviário local de passageiros',
    'Serviços de transporte local de passageiros'
); -- 1.0401.16.10 (normalized: 104011610)

INSERT INTO lbr_nbs (
    lbr_nbs_id,
    lbr_nbs_uu,
    ad_client_id,
    ad_org_id,
    isactive,
    created,
    createdby,
    updated,
    updatedby,
    value,
    name,
    description
) VALUES (
    10139,
    '10d4e4c9-fa3a-43e5-ac5b-8d489bcca48d',
    0,
    0,
    'Y',
    NOW(),
    100,
    NOW(),
    100,
    '1.0401.16.20',
    'Serviços de transporte metroviário (metrô) local de passageiros',
    'Serviços de transporte local de passageiros'
); -- 1.0401.16.20 (normalized: 104011620)

INSERT INTO lbr_nbs (
    lbr_nbs_id,
    lbr_nbs_uu,
    ad_client_id,
    ad_org_id,
    isactive,
    created,
    createdby,
    updated,
    updatedby,
    value,
    name,
    description
) VALUES (
    10140,
    '6c62f03b-89d5-414a-b7fb-7638f3573c7b',
    0,
    0,
    'Y',
    NOW(),
    100,
    NOW(),
    100,
    '1.0401.16.90',
    'Serviços de transporte local de passageiros por veículos sobre trilhos não classificados em itens anteriores',
    'Serviços de transporte local de passageiros'
); -- 1.0401.16.90 (normalized: 104011690)

INSERT INTO lbr_nbs (
    lbr_nbs_id,
    lbr_nbs_uu,
    ad_client_id,
    ad_org_id,
    isactive,
    created,
    createdby,
    updated,
    updatedby,
    value,
    name,
    description
) VALUES (
    10141,
    '05386c10-fdbf-4159-9de0-b0c1a873ed89',
    0,
    0,
    'Y',
    NOW(),
    100,
    NOW(),
    100,
    '1.0401.17',
    'Serviços de transporte terrestre para passeios turísticos (sightseeing)',
    'Serviços de transporte local de passageiros'
); -- 1.0401.17 (normalized: 1040117)

INSERT INTO lbr_nbs (
    lbr_nbs_id,
    lbr_nbs_uu,
    ad_client_id,
    ad_org_id,
    isactive,
    created,
    createdby,
    updated,
    updatedby,
    value,
    name,
    description
) VALUES (
    10142,
    'a9b74f12-8cf7-46e0-a979-abcba9e18782',
    0,
    0,
    'Y',
    NOW(),
    100,
    NOW(),
    100,
    '1.0401.17.10',
    'Serviços de transporte rodoviário para passeios turísticos (sightseeing)',
    'Serviços de transporte local de passageiros'
); -- 1.0401.17.10 (normalized: 104011710)

INSERT INTO lbr_nbs (
    lbr_nbs_id,
    lbr_nbs_uu,
    ad_client_id,
    ad_org_id,
    isactive,
    created,
    createdby,
    updated,
    updatedby,
    value,
    name,
    description
) VALUES (
    10143,
    '9328cb6e-3425-4b49-a1e5-471c0c2cc963',
    0,
    0,
    'Y',
    NOW(),
    100,
    NOW(),
    100,
    '1.0401.17.20',
    'Serviços de transporte ferroviário para passeios turísticos (sightseeing)',
    'Serviços de transporte local de passageiros'
); -- 1.0401.17.20 (normalized: 104011720)

INSERT INTO lbr_nbs (
    lbr_nbs_id,
    lbr_nbs_uu,
    ad_client_id,
    ad_org_id,
    isactive,
    created,
    createdby,
    updated,
    updatedby,
    value,
    name,
    description
) VALUES (
    10144,
    '64951d8b-43aa-4b55-b0f7-d8f8010218a2',
    0,
    0,
    'Y',
    NOW(),
    100,
    NOW(),
    100,
    '1.0401.17.90',
    'Serviços de transporte terrestre para passeios turísticos (sightseeing), não classificados em itens anteriores',
    'Serviços de transporte local de passageiros'
); -- 1.0401.17.90 (normalized: 104011790)

INSERT INTO lbr_nbs (
    lbr_nbs_id,
    lbr_nbs_uu,
    ad_client_id,
    ad_org_id,
    isactive,
    created,
    createdby,
    updated,
    updatedby,
    value,
    name,
    description
) VALUES (
    10145,
    'a749fc58-0d6a-4a6d-82f7-44b3ea5bb3c3',
    0,
    0,
    'Y',
    NOW(),
    100,
    NOW(),
    100,
    '1.0401.19.00',
    'Serviços de transporte terrestre local de passageiros, não classificados em subposições anteriores',
    'Serviços de transporte local de passageiros'
); -- 1.0401.19.00 (normalized: 104011900)

INSERT INTO lbr_nbs (
    lbr_nbs_id,
    lbr_nbs_uu,
    ad_client_id,
    ad_org_id,
    isactive,
    created,
    createdby,
    updated,
    updatedby,
    value,
    name,
    description
) VALUES (
    10146,
    '7eb2137c-7d7d-4c51-8c8d-37fe15da9022',
    0,
    0,
    'Y',
    NOW(),
    100,
    NOW(),
    100,
    '1.0401.2',
    'Serviços de transporte aquaviário local de passageiros',
    'Serviços de transporte local de passageiros'
); -- 1.0401.2 (normalized: 104012)

INSERT INTO lbr_nbs (
    lbr_nbs_id,
    lbr_nbs_uu,
    ad_client_id,
    ad_org_id,
    isactive,
    created,
    createdby,
    updated,
    updatedby,
    value,
    name,
    description
) VALUES (
    10147,
    'a2f60e75-9358-4d0b-bc73-05b151d0e644',
    0,
    0,
    'Y',
    NOW(),
    100,
    NOW(),
    100,
    '1.0401.21',
    'Serviços de transporte aquaviário local de passageiros, por navegação interior',
    'Serviços de transporte local de passageiros'
); -- 1.0401.21 (normalized: 1040121)

INSERT INTO lbr_nbs (
    lbr_nbs_id,
    lbr_nbs_uu,
    ad_client_id,
    ad_org_id,
    isactive,
    created,
    createdby,
    updated,
    updatedby,
    value,
    name,
    description
) VALUES (
    10148,
    'e2706141-1d4c-4323-82b6-8ccb4b00acd2',
    0,
    0,
    'Y',
    NOW(),
    100,
    NOW(),
    100,
    '1.0401.21.10',
    'Serviços de transporte aquaviário local de passageiros, por navegação interior, em embarcações para travessia',
    'Serviços de transporte local de passageiros'
); -- 1.0401.21.10 (normalized: 104012110)

INSERT INTO lbr_nbs (
    lbr_nbs_id,
    lbr_nbs_uu,
    ad_client_id,
    ad_org_id,
    isactive,
    created,
    createdby,
    updated,
    updatedby,
    value,
    name,
    description
) VALUES (
    10149,
    '2af42436-4912-4c24-b607-fc34e1653219',
    0,
    0,
    'Y',
    NOW(),
    100,
    NOW(),
    100,
    '1.0401.21.20',
    'Serviços de transporte aquaviário local de passageiros, por navegação interior, em embarcações para cruzeiros',
    'Serviços de transporte local de passageiros'
); -- 1.0401.21.20 (normalized: 104012120)

INSERT INTO lbr_nbs (
    lbr_nbs_id,
    lbr_nbs_uu,
    ad_client_id,
    ad_org_id,
    isactive,
    created,
    createdby,
    updated,
    updatedby,
    value,
    name,
    description
) VALUES (
    10150,
    '3b770c9f-a408-4f7a-be3b-4b939db3a487',
    0,
    0,
    'Y',
    NOW(),
    100,
    NOW(),
    100,
    '1.0401.21.90',
    'Serviços de transporte aquaviário local de passageiros, por navegação interior, não classificados em itens anteriores',
    'Serviços de transporte local de passageiros'
); -- 1.0401.21.90 (normalized: 104012190)

INSERT INTO lbr_nbs (
    lbr_nbs_id,
    lbr_nbs_uu,
    ad_client_id,
    ad_org_id,
    isactive,
    created,
    createdby,
    updated,
    updatedby,
    value,
    name,
    description
) VALUES (
    10151,
    '0207bbc6-26a8-4c12-8a2b-143a54340076',
    0,
    0,
    'Y',
    NOW(),
    100,
    NOW(),
    100,
    '1.0401.22.00',
    'Serviços de transporte aquaviário local de passageiros por fretamento',
    'Serviços de transporte local de passageiros'
); -- 1.0401.22.00 (normalized: 104012200)

INSERT INTO lbr_nbs (
    lbr_nbs_id,
    lbr_nbs_uu,
    ad_client_id,
    ad_org_id,
    isactive,
    created,
    createdby,
    updated,
    updatedby,
    value,
    name,
    description
) VALUES (
    10152,
    'f6af81c1-edf1-4657-a0ab-928950f6f10d',
    0,
    0,
    'Y',
    NOW(),
    100,
    NOW(),
    100,
    '1.0401.23.00',
    'Serviços de transporte aquaviário para passeios turísticos (sightseeing)',
    'Serviços de transporte local de passageiros'
); -- 1.0401.23.00 (normalized: 104012300)

INSERT INTO lbr_nbs (
    lbr_nbs_id,
    lbr_nbs_uu,
    ad_client_id,
    ad_org_id,
    isactive,
    created,
    createdby,
    updated,
    updatedby,
    value,
    name,
    description
) VALUES (
    10153,
    '9d3454b2-7346-4808-859a-8fa50c1320d3',
    0,
    0,
    'Y',
    NOW(),
    100,
    NOW(),
    100,
    '1.0401.29.00',
    'Serviços de transporte aquaviário local de passageiros, não classificados em subposições anteriores',
    'Serviços de transporte local de passageiros'
); -- 1.0401.29.00 (normalized: 104012900)

INSERT INTO lbr_nbs (
    lbr_nbs_id,
    lbr_nbs_uu,
    ad_client_id,
    ad_org_id,
    isactive,
    created,
    createdby,
    updated,
    updatedby,
    value,
    name,
    description
) VALUES (
    10154,
    'e4054145-edbf-49d6-9ab4-1d53a1623f4e',
    0,
    0,
    'Y',
    NOW(),
    100,
    NOW(),
    100,
    '1.0401.30.00',
    'Serviços de transporte integrado local de passageiros',
    'Serviços de transporte local de passageiros'
); -- 1.0401.30.00 (normalized: 104013000)

INSERT INTO lbr_nbs (
    lbr_nbs_id,
    lbr_nbs_uu,
    ad_client_id,
    ad_org_id,
    isactive,
    created,
    createdby,
    updated,
    updatedby,
    value,
    name,
    description
) VALUES (
    10155,
    '31e68f52-569d-43f7-ae99-43de59bc9c5a',
    0,
    0,
    'Y',
    NOW(),
    100,
    NOW(),
    100,
    '1.0401.4',
    'Serviços de transporte aéreo local de passageiros',
    'Serviços de transporte local de passageiros'
); -- 1.0401.4 (normalized: 104014)

INSERT INTO lbr_nbs (
    lbr_nbs_id,
    lbr_nbs_uu,
    ad_client_id,
    ad_org_id,
    isactive,
    created,
    createdby,
    updated,
    updatedby,
    value,
    name,
    description
) VALUES (
    10156,
    'e992f56b-ac83-4e22-9814-38d35dd4eaee',
    0,
    0,
    'Y',
    NOW(),
    100,
    NOW(),
    100,
    '1.0401.41.00',
    'Serviços de táxi aéreo local',
    'Serviços de transporte local de passageiros'
); -- 1.0401.41.00 (normalized: 104014100)

INSERT INTO lbr_nbs (
    lbr_nbs_id,
    lbr_nbs_uu,
    ad_client_id,
    ad_org_id,
    isactive,
    created,
    createdby,
    updated,
    updatedby,
    value,
    name,
    description
) VALUES (
    10157,
    'c061696b-c0ff-4b1a-b04d-2cbb9f98634b',
    0,
    0,
    'Y',
    NOW(),
    100,
    NOW(),
    100,
    '1.0401.42.00',
    'Serviços de transporte aéreo local de passageiros por fretamento',
    'Serviços de transporte local de passageiros'
); -- 1.0401.42.00 (normalized: 104014200)

INSERT INTO lbr_nbs (
    lbr_nbs_id,
    lbr_nbs_uu,
    ad_client_id,
    ad_org_id,
    isactive,
    created,
    createdby,
    updated,
    updatedby,
    value,
    name,
    description
) VALUES (
    10158,
    '6f5a3c8e-eabf-460b-b185-9a60a5eac8d1',
    0,
    0,
    'Y',
    NOW(),
    100,
    NOW(),
    100,
    '1.0401.43.00',
    'Serviços de transporte aéreo para passeios turísticos (sightseeing)',
    'Serviços de transporte local de passageiros'
); -- 1.0401.43.00 (normalized: 104014300)

INSERT INTO lbr_nbs (
    lbr_nbs_id,
    lbr_nbs_uu,
    ad_client_id,
    ad_org_id,
    isactive,
    created,
    createdby,
    updated,
    updatedby,
    value,
    name,
    description
) VALUES (
    10159,
    '80189ecc-4be5-4858-ad9c-5748d7e81504',
    0,
    0,
    'Y',
    NOW(),
    100,
    NOW(),
    100,
    '1.0401.49.00',
    'Serviços de transporte aéreo local de passageiros, não classificados em subposições anteriores',
    'Serviços de transporte local de passageiros'
); -- 1.0401.49.00 (normalized: 104014900)

INSERT INTO lbr_nbs (
    lbr_nbs_id,
    lbr_nbs_uu,
    ad_client_id,
    ad_org_id,
    isactive,
    created,
    createdby,
    updated,
    updatedby,
    value,
    name,
    description
) VALUES (
    10160,
    'f5d26635-926b-4e26-a3b9-dc0882a31d60',
    0,
    0,
    'Y',
    NOW(),
    100,
    NOW(),
    100,
    '1.0401.90.00',
    'Serviços de transporte local de passageiros, não classificados em subposições anteriores',
    'Serviços de transporte local de passageiros'
); -- 1.0401.90.00 (normalized: 104019000)

INSERT INTO lbr_nbs (
    lbr_nbs_id,
    lbr_nbs_uu,
    ad_client_id,
    ad_org_id,
    isactive,
    created,
    createdby,
    updated,
    updatedby,
    value,
    name,
    description
) VALUES (
    10161,
    'ee97563c-415b-4f2c-b6d7-2245f4e3fdfc',
    0,
    0,
    'Y',
    NOW(),
    100,
    NOW(),
    100,
    '1.0402',
    'Serviços de transporte nacional, exceto local, de passageiros',
    ''
); -- 1.0402 (normalized: 10402)

INSERT INTO lbr_nbs (
    lbr_nbs_id,
    lbr_nbs_uu,
    ad_client_id,
    ad_org_id,
    isactive,
    created,
    createdby,
    updated,
    updatedby,
    value,
    name,
    description
) VALUES (
    10162,
    'e2691dfa-028b-426a-9986-ed549a0e53a8',
    0,
    0,
    'Y',
    NOW(),
    100,
    NOW(),
    100,
    '1.0402.1',
    'Serviços de transporte terrestre nacional, exceto local, de passageiros',
    'Serviços de transporte nacional, exceto local, de passageiros'
); -- 1.0402.1 (normalized: 104021)

INSERT INTO lbr_nbs (
    lbr_nbs_id,
    lbr_nbs_uu,
    ad_client_id,
    ad_org_id,
    isactive,
    created,
    createdby,
    updated,
    updatedby,
    value,
    name,
    description
) VALUES (
    10163,
    '696f39c9-342a-4979-89b3-b6b9029c54e8',
    0,
    0,
    'Y',
    NOW(),
    100,
    NOW(),
    100,
    '1.0402.11',
    'Serviços de transporte rodoviário nacional, exceto local, regular de passageiros',
    'Serviços de transporte nacional, exceto local, de passageiros'
); -- 1.0402.11 (normalized: 1040211)

INSERT INTO lbr_nbs (
    lbr_nbs_id,
    lbr_nbs_uu,
    ad_client_id,
    ad_org_id,
    isactive,
    created,
    createdby,
    updated,
    updatedby,
    value,
    name,
    description
) VALUES (
    10164,
    '57596066-fba9-4644-9a08-0346aea52f59',
    0,
    0,
    'Y',
    NOW(),
    100,
    NOW(),
    100,
    '1.0402.11.10',
    'Serviços de transporte rodoviário nacional, exceto local, prestados exclusivamente por meio de ônibus',
    'Serviços de transporte nacional, exceto local, de passageiros'
); -- 1.0402.11.10 (normalized: 104021110)

INSERT INTO lbr_nbs (
    lbr_nbs_id,
    lbr_nbs_uu,
    ad_client_id,
    ad_org_id,
    isactive,
    created,
    createdby,
    updated,
    updatedby,
    value,
    name,
    description
) VALUES (
    10165,
    'c457d8f3-4ae7-4bef-aa5d-42c0fbbeb751',
    0,
    0,
    'Y',
    NOW(),
    100,
    NOW(),
    100,
    '1.0402.11.90',
    'Serviços de transporte rodoviário nacional, exceto local, de passageiros, não classificados em subitens anteriores',
    'Serviços de transporte nacional, exceto local, de passageiros'
); -- 1.0402.11.90 (normalized: 104021190)

INSERT INTO lbr_nbs (
    lbr_nbs_id,
    lbr_nbs_uu,
    ad_client_id,
    ad_org_id,
    isactive,
    created,
    createdby,
    updated,
    updatedby,
    value,
    name,
    description
) VALUES (
    10166,
    '23764962-6328-410a-98e3-8cf15f0c72c2',
    0,
    0,
    'Y',
    NOW(),
    100,
    NOW(),
    100,
    '1.0402.12.00',
    'Serviços especiais de transporte rodoviário nacional, exceto local, regular de passageiros',
    'Serviços de transporte nacional, exceto local, de passageiros'
); -- 1.0402.12.00 (normalized: 104021200)

INSERT INTO lbr_nbs (
    lbr_nbs_id,
    lbr_nbs_uu,
    ad_client_id,
    ad_org_id,
    isactive,
    created,
    createdby,
    updated,
    updatedby,
    value,
    name,
    description
) VALUES (
    10167,
    '520af574-126a-47d8-9a14-c4c2ca7b9c28',
    0,
    0,
    'Y',
    NOW(),
    100,
    NOW(),
    100,
    '1.0402.13',
    'Serviços de transporte rodoviário nacional, exceto local, de passageiros, por fretamento',
    'Serviços de transporte nacional, exceto local, de passageiros'
); -- 1.0402.13 (normalized: 1040213)

INSERT INTO lbr_nbs (
    lbr_nbs_id,
    lbr_nbs_uu,
    ad_client_id,
    ad_org_id,
    isactive,
    created,
    createdby,
    updated,
    updatedby,
    value,
    name,
    description
) VALUES (
    10168,
    'f88f9293-55c1-4b9e-a1cc-aa04e171920b',
    0,
    0,
    'Y',
    NOW(),
    100,
    NOW(),
    100,
    '1.0402.13.10',
    'Serviços de fretamento contínuo, nacional, exceto local',
    'Serviços de transporte nacional, exceto local, de passageiros'
); -- 1.0402.13.10 (normalized: 104021310)

INSERT INTO lbr_nbs (
    lbr_nbs_id,
    lbr_nbs_uu,
    ad_client_id,
    ad_org_id,
    isactive,
    created,
    createdby,
    updated,
    updatedby,
    value,
    name,
    description
) VALUES (
    10169,
    'fb143489-02eb-4e9a-8499-b23cdf9e7b46',
    0,
    0,
    'Y',
    NOW(),
    100,
    NOW(),
    100,
    '1.0402.13.20',
    'Serviços de fretamento eventual ou turístico, nacional, exceto local',
    'Serviços de transporte nacional, exceto local, de passageiros'
); -- 1.0402.13.20 (normalized: 104021320)

INSERT INTO lbr_nbs (
    lbr_nbs_id,
    lbr_nbs_uu,
    ad_client_id,
    ad_org_id,
    isactive,
    created,
    createdby,
    updated,
    updatedby,
    value,
    name,
    description
) VALUES (
    10170,
    '1aab12d9-0130-4ca2-857e-4bea3315de45',
    0,
    0,
    'Y',
    NOW(),
    100,
    NOW(),
    100,
    '1.0402.14.00',
    'Serviços de transporte ferroviário nacional, exceto local, de passageiros',
    'Serviços de transporte nacional, exceto local, de passageiros'
); -- 1.0402.14.00 (normalized: 104021400)

INSERT INTO lbr_nbs (
    lbr_nbs_id,
    lbr_nbs_uu,
    ad_client_id,
    ad_org_id,
    isactive,
    created,
    createdby,
    updated,
    updatedby,
    value,
    name,
    description
) VALUES (
    10171,
    'ca23843b-f202-41b2-9c18-f5a89d4631e5',
    0,
    0,
    'Y',
    NOW(),
    100,
    NOW(),
    100,
    '1.0402.19.00',
    'Serviços de transporte terrestre nacional, exceto local, de passageiros, não classificados em subposições anteriores',
    'Serviços de transporte nacional, exceto local, de passageiros'
); -- 1.0402.19.00 (normalized: 104021900)

INSERT INTO lbr_nbs (
    lbr_nbs_id,
    lbr_nbs_uu,
    ad_client_id,
    ad_org_id,
    isactive,
    created,
    createdby,
    updated,
    updatedby,
    value,
    name,
    description
) VALUES (
    10172,
    '42aa84d7-f86b-4bd8-ac8f-8f84e1d8c569',
    0,
    0,
    'Y',
    NOW(),
    100,
    NOW(),
    100,
    '1.0402.2',
    'Serviços de transporte aquaviário nacional, exceto local, de passageiros',
    'Serviços de transporte nacional, exceto local, de passageiros'
); -- 1.0402.2 (normalized: 104022)

INSERT INTO lbr_nbs (
    lbr_nbs_id,
    lbr_nbs_uu,
    ad_client_id,
    ad_org_id,
    isactive,
    created,
    createdby,
    updated,
    updatedby,
    value,
    name,
    description
) VALUES (
    10173,
    'c0dbe273-c3b6-45b3-8e76-b32939b78442',
    0,
    0,
    'Y',
    NOW(),
    100,
    NOW(),
    100,
    '1.0402.21',
    'Serviços de transporte aquaviário nacional, exceto local, de passageiros, por navegação interior',
    'Serviços de transporte nacional, exceto local, de passageiros'
); -- 1.0402.21 (normalized: 1040221)

INSERT INTO lbr_nbs (
    lbr_nbs_id,
    lbr_nbs_uu,
    ad_client_id,
    ad_org_id,
    isactive,
    created,
    createdby,
    updated,
    updatedby,
    value,
    name,
    description
) VALUES (
    10174,
    'fe7bd748-231f-49ca-8c12-a9ef54c670bf',
    0,
    0,
    'Y',
    NOW(),
    100,
    NOW(),
    100,
    '1.0402.21.10',
    'Serviços de transporte aquaviário de passageiros, por navegação interior, em embarcações para travessia',
    'Serviços de transporte nacional, exceto local, de passageiros'
); -- 1.0402.21.10 (normalized: 104022110)

INSERT INTO lbr_nbs (
    lbr_nbs_id,
    lbr_nbs_uu,
    ad_client_id,
    ad_org_id,
    isactive,
    created,
    createdby,
    updated,
    updatedby,
    value,
    name,
    description
) VALUES (
    10175,
    '868a1685-ddef-4767-8377-e709580f2339',
    0,
    0,
    'Y',
    NOW(),
    100,
    NOW(),
    100,
    '1.0402.21.20',
    'Serviços de transporte aquaviário de passageiros, por navegação interior, em embarcações para cruzeiros',
    'Serviços de transporte nacional, exceto local, de passageiros'
); -- 1.0402.21.20 (normalized: 104022120)

INSERT INTO lbr_nbs (
    lbr_nbs_id,
    lbr_nbs_uu,
    ad_client_id,
    ad_org_id,
    isactive,
    created,
    createdby,
    updated,
    updatedby,
    value,
    name,
    description
) VALUES (
    10176,
    'b1c10562-b77b-4bd2-ad6b-48c560028f0d',
    0,
    0,
    'Y',
    NOW(),
    100,
    NOW(),
    100,
    '1.0402.21.90',
    'Serviços de transporte aquaviário nacional, exceto local, de passageiros, por navegação interior, não classificados em itens anteriores',
    'Serviços de transporte nacional, exceto local, de passageiros'
); -- 1.0402.21.90 (normalized: 104022190)

INSERT INTO lbr_nbs (
    lbr_nbs_id,
    lbr_nbs_uu,
    ad_client_id,
    ad_org_id,
    isactive,
    created,
    createdby,
    updated,
    updatedby,
    value,
    name,
    description
) VALUES (
    10177,
    '6f9b854b-9ffb-4c70-b4d9-f80992d1e5a7',
    0,
    0,
    'Y',
    NOW(),
    100,
    NOW(),
    100,
    '1.0402.22.00',
    'Serviços de transporte aquaviário nacional costeiro de passageiros',
    'Serviços de transporte nacional, exceto local, de passageiros'
); -- 1.0402.22.00 (normalized: 104022200)

INSERT INTO lbr_nbs (
    lbr_nbs_id,
    lbr_nbs_uu,
    ad_client_id,
    ad_org_id,
    isactive,
    created,
    createdby,
    updated,
    updatedby,
    value,
    name,
    description
) VALUES (
    10178,
    '988946c4-259d-4eb4-90cb-c37e2e2db60a',
    0,
    0,
    'Y',
    NOW(),
    100,
    NOW(),
    100,
    '1.0402.23.00',
    'Serviços de transporte aquaviário nacional, exceto local, de passageiros, por fretamento',
    'Serviços de transporte nacional, exceto local, de passageiros'
); -- 1.0402.23.00 (normalized: 104022300)

INSERT INTO lbr_nbs (
    lbr_nbs_id,
    lbr_nbs_uu,
    ad_client_id,
    ad_org_id,
    isactive,
    created,
    createdby,
    updated,
    updatedby,
    value,
    name,
    description
) VALUES (
    10179,
    '9a2e53d5-e3e6-4fae-8a81-83893907fa7f',
    0,
    0,
    'Y',
    NOW(),
    100,
    NOW(),
    100,
    '1.0402.3',
    'Serviços de transporte aéreo nacional, exceto local, de passageiros',
    'Serviços de transporte nacional, exceto local, de passageiros'
); -- 1.0402.3 (normalized: 104023)

INSERT INTO lbr_nbs (
    lbr_nbs_id,
    lbr_nbs_uu,
    ad_client_id,
    ad_org_id,
    isactive,
    created,
    createdby,
    updated,
    updatedby,
    value,
    name,
    description
) VALUES (
    10180,
    'c9b55e79-3ef7-4947-8a8e-5d77e61f0bb3',
    0,
    0,
    'Y',
    NOW(),
    100,
    NOW(),
    100,
    '1.0402.31.00',
    'Serviços de transporte aéreo nacional, exceto local, regular de passageiros',
    'Serviços de transporte nacional, exceto local, de passageiros'
); -- 1.0402.31.00 (normalized: 104023100)

INSERT INTO lbr_nbs (
    lbr_nbs_id,
    lbr_nbs_uu,
    ad_client_id,
    ad_org_id,
    isactive,
    created,
    createdby,
    updated,
    updatedby,
    value,
    name,
    description
) VALUES (
    10181,
    '38d79240-74bc-4bfe-bbef-d8ca04795605',
    0,
    0,
    'Y',
    NOW(),
    100,
    NOW(),
    100,
    '1.0402.32.00',
    'Serviços de táxi aéreo nacional, exceto local',
    'Serviços de transporte nacional, exceto local, de passageiros'
); -- 1.0402.32.00 (normalized: 104023200)

INSERT INTO lbr_nbs (
    lbr_nbs_id,
    lbr_nbs_uu,
    ad_client_id,
    ad_org_id,
    isactive,
    created,
    createdby,
    updated,
    updatedby,
    value,
    name,
    description
) VALUES (
    10182,
    '49915690-d911-4834-b7f5-f2eb3d6fc27b',
    0,
    0,
    'Y',
    NOW(),
    100,
    NOW(),
    100,
    '1.0402.33.00',
    'Serviços de transporte aéreo nacional, exceto local, de passageiros, por fretamento',
    'Serviços de transporte nacional, exceto local, de passageiros'
); -- 1.0402.33.00 (normalized: 104023300)

INSERT INTO lbr_nbs (
    lbr_nbs_id,
    lbr_nbs_uu,
    ad_client_id,
    ad_org_id,
    isactive,
    created,
    createdby,
    updated,
    updatedby,
    value,
    name,
    description
) VALUES (
    10183,
    '6bedc5bb-f962-407c-9001-f0f7bf05f238',
    0,
    0,
    'Y',
    NOW(),
    100,
    NOW(),
    100,
    '1.0402.39.00',
    'Serviços de transporte aéreo nacional, exceto local, de passageiros, não classificados em subposições anteriores',
    'Serviços de transporte nacional, exceto local, de passageiros'
); -- 1.0402.39.00 (normalized: 104023900)

INSERT INTO lbr_nbs (
    lbr_nbs_id,
    lbr_nbs_uu,
    ad_client_id,
    ad_org_id,
    isactive,
    created,
    createdby,
    updated,
    updatedby,
    value,
    name,
    description
) VALUES (
    10184,
    '757ebe94-093c-4d7a-be93-242133543cc3',
    0,
    0,
    'Y',
    NOW(),
    100,
    NOW(),
    100,
    '1.0402.90.00',
    'Serviços de transporte nacional, exceto local, de passageiros, não classificados em subposições anteriores',
    'Serviços de transporte nacional, exceto local, de passageiros'
); -- 1.0402.90.00 (normalized: 104029000)

INSERT INTO lbr_nbs (
    lbr_nbs_id,
    lbr_nbs_uu,
    ad_client_id,
    ad_org_id,
    isactive,
    created,
    createdby,
    updated,
    updatedby,
    value,
    name,
    description
) VALUES (
    10185,
    '360dacd1-e66b-452c-aac0-65422995575f',
    0,
    0,
    'Y',
    NOW(),
    100,
    NOW(),
    100,
    '1.0403',
    'Serviços de transporte internacional de passageiros',
    ''
); -- 1.0403 (normalized: 10403)

INSERT INTO lbr_nbs (
    lbr_nbs_id,
    lbr_nbs_uu,
    ad_client_id,
    ad_org_id,
    isactive,
    created,
    createdby,
    updated,
    updatedby,
    value,
    name,
    description
) VALUES (
    10186,
    'feb06734-2139-4bbe-a686-190b0885714e',
    0,
    0,
    'Y',
    NOW(),
    100,
    NOW(),
    100,
    '1.0403.1',
    'Serviços regulares de transporte terrestre internacional de passageiros',
    'Serviços de transporte internacional de passageiros'
); -- 1.0403.1 (normalized: 104031)

INSERT INTO lbr_nbs (
    lbr_nbs_id,
    lbr_nbs_uu,
    ad_client_id,
    ad_org_id,
    isactive,
    created,
    createdby,
    updated,
    updatedby,
    value,
    name,
    description
) VALUES (
    10187,
    '1297b1dd-bb18-473a-9c90-69d49ea294d9',
    0,
    0,
    'Y',
    NOW(),
    100,
    NOW(),
    100,
    '1.0403.11',
    'Serviços de transporte rodoviário internacional regular de passageiros',
    'Serviços de transporte internacional de passageiros'
); -- 1.0403.11 (normalized: 1040311)

INSERT INTO lbr_nbs (
    lbr_nbs_id,
    lbr_nbs_uu,
    ad_client_id,
    ad_org_id,
    isactive,
    created,
    createdby,
    updated,
    updatedby,
    value,
    name,
    description
) VALUES (
    10188,
    'ece3f8de-a7f5-4f1e-91a6-0c6ee597a583',
    0,
    0,
    'Y',
    NOW(),
    100,
    NOW(),
    100,
    '1.0403.11.10',
    'Serviços de transporte de passageiros prestados exclusivamente por meio de ônibus',
    'Serviços de transporte internacional de passageiros'
); -- 1.0403.11.10 (normalized: 104031110)

INSERT INTO lbr_nbs (
    lbr_nbs_id,
    lbr_nbs_uu,
    ad_client_id,
    ad_org_id,
    isactive,
    created,
    createdby,
    updated,
    updatedby,
    value,
    name,
    description
) VALUES (
    10189,
    'fba9ff9d-7260-4b08-95e9-b214e1ee5c91',
    0,
    0,
    'Y',
    NOW(),
    100,
    NOW(),
    100,
    '1.0403.11.90',
    'Serviços de transporte rodoviário internacional de passageiros não classificados em itens anteriores',
    'Serviços de transporte internacional de passageiros'
); -- 1.0403.11.90 (normalized: 104031190)

INSERT INTO lbr_nbs (
    lbr_nbs_id,
    lbr_nbs_uu,
    ad_client_id,
    ad_org_id,
    isactive,
    created,
    createdby,
    updated,
    updatedby,
    value,
    name,
    description
) VALUES (
    10190,
    '6f16b007-72e9-4603-bc40-a54988bd620a',
    0,
    0,
    'Y',
    NOW(),
    100,
    NOW(),
    100,
    '1.0403.12.00',
    'Serviços de transporte rodoviário internacional de passageiros por fretamento',
    'Serviços de transporte internacional de passageiros'
); -- 1.0403.12.00 (normalized: 104031200)

INSERT INTO lbr_nbs (
    lbr_nbs_id,
    lbr_nbs_uu,
    ad_client_id,
    ad_org_id,
    isactive,
    created,
    createdby,
    updated,
    updatedby,
    value,
    name,
    description
) VALUES (
    10191,
    'b89d8745-e023-470b-a5c5-7098f49e1525',
    0,
    0,
    'Y',
    NOW(),
    100,
    NOW(),
    100,
    '1.0403.13',
    'Serviços de transporte internacional de passageiros por veículos sobre trilhos',
    'Serviços de transporte internacional de passageiros'
); -- 1.0403.13 (normalized: 1040313)

INSERT INTO lbr_nbs (
    lbr_nbs_id,
    lbr_nbs_uu,
    ad_client_id,
    ad_org_id,
    isactive,
    created,
    createdby,
    updated,
    updatedby,
    value,
    name,
    description
) VALUES (
    10192,
    '281224f1-f3f1-477f-8a3a-bcc1556b4288',
    0,
    0,
    'Y',
    NOW(),
    100,
    NOW(),
    100,
    '1.0403.13.10',
    'Serviços de transporte internacional ferroviário de passageiros',
    'Serviços de transporte internacional de passageiros'
); -- 1.0403.13.10 (normalized: 104031310)

INSERT INTO lbr_nbs (
    lbr_nbs_id,
    lbr_nbs_uu,
    ad_client_id,
    ad_org_id,
    isactive,
    created,
    createdby,
    updated,
    updatedby,
    value,
    name,
    description
) VALUES (
    10193,
    'e0d0fb32-8a4b-43be-8d9c-aa1411336fff',
    0,
    0,
    'Y',
    NOW(),
    100,
    NOW(),
    100,
    '1.0403.13.90',
    'Serviços de transporte internacional de passageiros por veículos sobre trilhos não classificados em itens anteriores',
    'Serviços de transporte internacional de passageiros'
); -- 1.0403.13.90 (normalized: 104031390)

INSERT INTO lbr_nbs (
    lbr_nbs_id,
    lbr_nbs_uu,
    ad_client_id,
    ad_org_id,
    isactive,
    created,
    createdby,
    updated,
    updatedby,
    value,
    name,
    description
) VALUES (
    10194,
    '9762d92c-6346-44fa-aa40-5b85985c449e',
    0,
    0,
    'Y',
    NOW(),
    100,
    NOW(),
    100,
    '1.0403.19.00',
    'Serviços de transporte terrestre internacional de passageiros, não classificados em subposições anteriores',
    'Serviços de transporte internacional de passageiros'
); -- 1.0403.19.00 (normalized: 104031900)

INSERT INTO lbr_nbs (
    lbr_nbs_id,
    lbr_nbs_uu,
    ad_client_id,
    ad_org_id,
    isactive,
    created,
    createdby,
    updated,
    updatedby,
    value,
    name,
    description
) VALUES (
    10195,
    '0a063cda-e140-4d94-851e-a7aee52feb7b',
    0,
    0,
    'Y',
    NOW(),
    100,
    NOW(),
    100,
    '1.0403.2',
    'Serviços de transporte aquaviário internacional de passageiros',
    'Serviços de transporte internacional de passageiros'
); -- 1.0403.2 (normalized: 104032)

INSERT INTO lbr_nbs (
    lbr_nbs_id,
    lbr_nbs_uu,
    ad_client_id,
    ad_org_id,
    isactive,
    created,
    createdby,
    updated,
    updatedby,
    value,
    name,
    description
) VALUES (
    10196,
    '361884ed-1ca8-4dbb-83c7-4f942feba2fe',
    0,
    0,
    'Y',
    NOW(),
    100,
    NOW(),
    100,
    '1.0403.21',
    'Serviços de transporte aquaviário internacional de passageiros, por navegação interior',
    'Serviços de transporte internacional de passageiros'
); -- 1.0403.21 (normalized: 1040321)

INSERT INTO lbr_nbs (
    lbr_nbs_id,
    lbr_nbs_uu,
    ad_client_id,
    ad_org_id,
    isactive,
    created,
    createdby,
    updated,
    updatedby,
    value,
    name,
    description
) VALUES (
    10197,
    '3b343dd6-d9f1-4668-9039-c7ffa19b3abe',
    0,
    0,
    'Y',
    NOW(),
    100,
    NOW(),
    100,
    '1.0403.21.10',
    'Serviços de transporte aquaviário internacional de passageiros, por navegação interior, em embarcações para travessia',
    'Serviços de transporte internacional de passageiros'
); -- 1.0403.21.10 (normalized: 104032110)

INSERT INTO lbr_nbs (
    lbr_nbs_id,
    lbr_nbs_uu,
    ad_client_id,
    ad_org_id,
    isactive,
    created,
    createdby,
    updated,
    updatedby,
    value,
    name,
    description
) VALUES (
    10198,
    'fca8aa29-079b-441c-b49f-814301bc7561',
    0,
    0,
    'Y',
    NOW(),
    100,
    NOW(),
    100,
    '1.0403.21.20',
    'Serviços de transporte aquaviário internacional de passageiros, por navegação interior, em embarcações para cruzeiros',
    'Serviços de transporte internacional de passageiros'
); -- 1.0403.21.20 (normalized: 104032120)

INSERT INTO lbr_nbs (
    lbr_nbs_id,
    lbr_nbs_uu,
    ad_client_id,
    ad_org_id,
    isactive,
    created,
    createdby,
    updated,
    updatedby,
    value,
    name,
    description
) VALUES (
    10199,
    'efbfca10-8bae-4156-8034-4d5ce29e3059',
    0,
    0,
    'Y',
    NOW(),
    100,
    NOW(),
    100,
    '1.0403.21.90',
    'Serviços de transporte aquaviário internacional de passageiros, por navegação interior, não classificados em itens anteriores',
    'Serviços de transporte internacional de passageiros'
); -- 1.0403.21.90 (normalized: 104032190)

INSERT INTO lbr_nbs (
    lbr_nbs_id,
    lbr_nbs_uu,
    ad_client_id,
    ad_org_id,
    isactive,
    created,
    createdby,
    updated,
    updatedby,
    value,
    name,
    description
) VALUES (
    10200,
    '37a9c26e-2615-4bd9-92d5-14841d6b6d93',
    0,
    0,
    'Y',
    NOW(),
    100,
    NOW(),
    100,
    '1.0403.22.00',
    'Serviços de transporte aquaviário internacional costeiro de passageiros',
    'Serviços de transporte internacional de passageiros'
); -- 1.0403.22.00 (normalized: 104032200)

INSERT INTO lbr_nbs (
    lbr_nbs_id,
    lbr_nbs_uu,
    ad_client_id,
    ad_org_id,
    isactive,
    created,
    createdby,
    updated,
    updatedby,
    value,
    name,
    description
) VALUES (
    10201,
    '2e4048cf-2f2a-4c5c-9e59-6210a94a70a9',
    0,
    0,
    'Y',
    NOW(),
    100,
    NOW(),
    100,
    '1.0403.23.00',
    'Serviços de transporte aquaviário internacional transoceânico de passageiros',
    'Serviços de transporte internacional de passageiros'
); -- 1.0403.23.00 (normalized: 104032300)

INSERT INTO lbr_nbs (
    lbr_nbs_id,
    lbr_nbs_uu,
    ad_client_id,
    ad_org_id,
    isactive,
    created,
    createdby,
    updated,
    updatedby,
    value,
    name,
    description
) VALUES (
    10202,
    '34f123ba-3332-4ab8-afcf-f7d6f5eb2553',
    0,
    0,
    'Y',
    NOW(),
    100,
    NOW(),
    100,
    '1.0403.24.00',
    'Serviços de transporte aquaviário internacional de passageiros por fretamento',
    'Serviços de transporte internacional de passageiros'
); -- 1.0403.24.00 (normalized: 104032400)

INSERT INTO lbr_nbs (
    lbr_nbs_id,
    lbr_nbs_uu,
    ad_client_id,
    ad_org_id,
    isactive,
    created,
    createdby,
    updated,
    updatedby,
    value,
    name,
    description
) VALUES (
    10203,
    'bce532ae-9f26-47a0-9422-96a8b6f7a29e',
    0,
    0,
    'Y',
    NOW(),
    100,
    NOW(),
    100,
    '1.0403.3',
    'Serviços de transporte aéreo internacional de passageiros',
    'Serviços de transporte internacional de passageiros'
); -- 1.0403.3 (normalized: 104033)

INSERT INTO lbr_nbs (
    lbr_nbs_id,
    lbr_nbs_uu,
    ad_client_id,
    ad_org_id,
    isactive,
    created,
    createdby,
    updated,
    updatedby,
    value,
    name,
    description
) VALUES (
    10204,
    '191bd120-b22b-4c75-89bf-024e62572f19',
    0,
    0,
    'Y',
    NOW(),
    100,
    NOW(),
    100,
    '1.0403.31.00',
    'Serviços de transporte aéreo internacional regular de passageiros',
    'Serviços de transporte internacional de passageiros'
); -- 1.0403.31.00 (normalized: 104033100)

INSERT INTO lbr_nbs (
    lbr_nbs_id,
    lbr_nbs_uu,
    ad_client_id,
    ad_org_id,
    isactive,
    created,
    createdby,
    updated,
    updatedby,
    value,
    name,
    description
) VALUES (
    10205,
    '1728c193-d76b-4ef1-885b-5601c65a1d14',
    0,
    0,
    'Y',
    NOW(),
    100,
    NOW(),
    100,
    '1.0403.32.00',
    'Serviços de táxi aéreo internacional',
    'Serviços de transporte internacional de passageiros'
); -- 1.0403.32.00 (normalized: 104033200)

INSERT INTO lbr_nbs (
    lbr_nbs_id,
    lbr_nbs_uu,
    ad_client_id,
    ad_org_id,
    isactive,
    created,
    createdby,
    updated,
    updatedby,
    value,
    name,
    description
) VALUES (
    10206,
    '06cd48f9-e7c2-48e6-999d-8e9be3809f2b',
    0,
    0,
    'Y',
    NOW(),
    100,
    NOW(),
    100,
    '1.0403.33.00',
    'Serviços de transporte aéreo internacional de passageiros por fretamento',
    'Serviços de transporte internacional de passageiros'
); -- 1.0403.33.00 (normalized: 104033300)

INSERT INTO lbr_nbs (
    lbr_nbs_id,
    lbr_nbs_uu,
    ad_client_id,
    ad_org_id,
    isactive,
    created,
    createdby,
    updated,
    updatedby,
    value,
    name,
    description
) VALUES (
    10207,
    '51eb68d0-4ca0-4064-85d9-152b1d0af603',
    0,
    0,
    'Y',
    NOW(),
    100,
    NOW(),
    100,
    '1.0403.39.00',
    'Serviços de transporte aéreo internacional de passageiros, não classificados em subposições anteriores',
    'Serviços de transporte internacional de passageiros'
); -- 1.0403.39.00 (normalized: 104033900)

INSERT INTO lbr_nbs (
    lbr_nbs_id,
    lbr_nbs_uu,
    ad_client_id,
    ad_org_id,
    isactive,
    created,
    createdby,
    updated,
    updatedby,
    value,
    name,
    description
) VALUES (
    10208,
    'bc064dc8-585d-42e8-8730-17204fb67045',
    0,
    0,
    'Y',
    NOW(),
    100,
    NOW(),
    100,
    '1.0403.90.00',
    'Serviços de transporte internacional de passageiros, não classificados em subposições anteriores',
    'Serviços de transporte internacional de passageiros'
); -- 1.0403.90.00 (normalized: 104039000)

INSERT INTO lbr_nbs (
    lbr_nbs_id,
    lbr_nbs_uu,
    ad_client_id,
    ad_org_id,
    isactive,
    created,
    createdby,
    updated,
    updatedby,
    value,
    name,
    description
) VALUES (
    10209,
    '7842c324-d329-43cc-aa39-d8d4347b55a2',
    0,
    0,
    'Y',
    NOW(),
    100,
    NOW(),
    100,
    '1.0404',
    'Locação de veículos de passageiros com operador',
    ''
); -- 1.0404 (normalized: 10404)

INSERT INTO lbr_nbs (
    lbr_nbs_id,
    lbr_nbs_uu,
    ad_client_id,
    ad_org_id,
    isactive,
    created,
    createdby,
    updated,
    updatedby,
    value,
    name,
    description
) VALUES (
    10210,
    'debd9ff5-9d0f-47cc-8a91-5419bbaeb821',
    0,
    0,
    'Y',
    NOW(),
    100,
    NOW(),
    100,
    '1.0404.10.00',
    'Locação de veículos rodoviários de passageiros com motorista',
    'Locação de veículos de passageiros com operador'
); -- 1.0404.10.00 (normalized: 104041000)

INSERT INTO lbr_nbs (
    lbr_nbs_id,
    lbr_nbs_uu,
    ad_client_id,
    ad_org_id,
    isactive,
    created,
    createdby,
    updated,
    updatedby,
    value,
    name,
    description
) VALUES (
    10211,
    '9ff7eb88-2334-4495-bad5-96aa71383974',
    0,
    0,
    'Y',
    NOW(),
    100,
    NOW(),
    100,
    '1.0404.20.00',
    'Locação de embarcações de passageiros com tripulação',
    'Locação de veículos de passageiros com operador'
); -- 1.0404.20.00 (normalized: 104042000)

INSERT INTO lbr_nbs (
    lbr_nbs_id,
    lbr_nbs_uu,
    ad_client_id,
    ad_org_id,
    isactive,
    created,
    createdby,
    updated,
    updatedby,
    value,
    name,
    description
) VALUES (
    10212,
    '00fbe801-56e7-4653-84ca-86e6881c9784',
    0,
    0,
    'Y',
    NOW(),
    100,
    NOW(),
    100,
    '1.0404.30.00',
    'Locação de aeronaves de passageiros com tripulação',
    'Locação de veículos de passageiros com operador'
); -- 1.0404.30.00 (normalized: 104043000)

INSERT INTO lbr_nbs (
    lbr_nbs_id,
    lbr_nbs_uu,
    ad_client_id,
    ad_org_id,
    isactive,
    created,
    createdby,
    updated,
    updatedby,
    value,
    name,
    description
) VALUES (
    10213,
    'd61c8c9c-0436-4d71-8e2a-8fc86cd5cef7',
    0,
    0,
    'Y',
    NOW(),
    100,
    NOW(),
    100,
    '1.0405.00.00',
    'Afretamento de embarcações de passageiros por tempo',
    'Locação de veículos de passageiros com operador'
); -- 1.0405.00.00 (normalized: 104050000)

INSERT INTO lbr_nbs (
    lbr_nbs_id,
    lbr_nbs_uu,
    ad_client_id,
    ad_org_id,
    isactive,
    created,
    createdby,
    updated,
    updatedby,
    value,
    name,
    description
) VALUES (
    10214,
    'ea1f1e9b-ceaa-4c99-85e8-437c3aee25b5',
    0,
    0,
    'Y',
    NOW(),
    100,
    NOW(),
    100,
    '1.0501',
    'Serviços de transporte terrestre de cargas',
    ''
); -- 1.0501 (normalized: 10501)

INSERT INTO lbr_nbs (
    lbr_nbs_id,
    lbr_nbs_uu,
    ad_client_id,
    ad_org_id,
    isactive,
    created,
    createdby,
    updated,
    updatedby,
    value,
    name,
    description
) VALUES (
    10215,
    'dbda3b14-6a2f-4a96-a1a5-d227b96e1c92',
    0,
    0,
    'Y',
    NOW(),
    100,
    NOW(),
    100,
    '1.0501.1',
    'Serviços de transporte rodoviário de cargas',
    'Serviços de transporte terrestre de cargas'
); -- 1.0501.1 (normalized: 105011)

INSERT INTO lbr_nbs (
    lbr_nbs_id,
    lbr_nbs_uu,
    ad_client_id,
    ad_org_id,
    isactive,
    created,
    createdby,
    updated,
    updatedby,
    value,
    name,
    description
) VALUES (
    10216,
    '8d7670ac-0262-4eb5-8e40-92e55882ac34',
    0,
    0,
    'Y',
    NOW(),
    100,
    NOW(),
    100,
    '1.0501.11',
    'Serviços de transporte rodoviário de cargas a granel',
    'Serviços de transporte terrestre de cargas'
); -- 1.0501.11 (normalized: 1050111)

INSERT INTO lbr_nbs (
    lbr_nbs_id,
    lbr_nbs_uu,
    ad_client_id,
    ad_org_id,
    isactive,
    created,
    createdby,
    updated,
    updatedby,
    value,
    name,
    description
) VALUES (
    10217,
    '52555b7a-da1b-4333-94bd-3de609563aaf',
    0,
    0,
    'Y',
    NOW(),
    100,
    NOW(),
    100,
    '1.0501.11.10',
    'Serviços de transporte rodoviário de cargas sólidas a granel',
    'Serviços de transporte terrestre de cargas'
); -- 1.0501.11.10 (normalized: 105011110)

INSERT INTO lbr_nbs (
    lbr_nbs_id,
    lbr_nbs_uu,
    ad_client_id,
    ad_org_id,
    isactive,
    created,
    createdby,
    updated,
    updatedby,
    value,
    name,
    description
) VALUES (
    10218,
    '7ae8eb71-feef-40cf-aae3-af40dcebd4d3',
    0,
    0,
    'Y',
    NOW(),
    100,
    NOW(),
    100,
    '1.0501.11.20',
    'Serviços de transporte rodoviário de cargas líquidas, ou liquefeitas, a granel',
    'Serviços de transporte terrestre de cargas'
); -- 1.0501.11.20 (normalized: 105011120)

INSERT INTO lbr_nbs (
    lbr_nbs_id,
    lbr_nbs_uu,
    ad_client_id,
    ad_org_id,
    isactive,
    created,
    createdby,
    updated,
    updatedby,
    value,
    name,
    description
) VALUES (
    10219,
    'a7f8a32f-27fe-4953-a7ac-fdeefbb190b3',
    0,
    0,
    'Y',
    NOW(),
    100,
    NOW(),
    100,
    '1.0501.11.30',
    'Serviços de transporte rodoviário de cargas gasosas a granel',
    'Serviços de transporte terrestre de cargas'
); -- 1.0501.11.30 (normalized: 105011130)

INSERT INTO lbr_nbs (
    lbr_nbs_id,
    lbr_nbs_uu,
    ad_client_id,
    ad_org_id,
    isactive,
    created,
    createdby,
    updated,
    updatedby,
    value,
    name,
    description
) VALUES (
    10220,
    '2229b3a5-83d7-4a84-b46e-c6457efdc25e',
    0,
    0,
    'Y',
    NOW(),
    100,
    NOW(),
    100,
    '1.0501.12',
    'Serviços de transporte rodoviário de carga geral, exceto em contêineres',
    'Serviços de transporte terrestre de cargas'
); -- 1.0501.12 (normalized: 1050112)

INSERT INTO lbr_nbs (
    lbr_nbs_id,
    lbr_nbs_uu,
    ad_client_id,
    ad_org_id,
    isactive,
    created,
    createdby,
    updated,
    updatedby,
    value,
    name,
    description
) VALUES (
    10221,
    '63f49e72-567a-48e8-bcf8-740591650698',
    0,
    0,
    'Y',
    NOW(),
    100,
    NOW(),
    100,
    '1.0501.12.10',
    'Serviços de transporte rodoviário de carga solta, não unitizada',
    'Serviços de transporte terrestre de cargas'
); -- 1.0501.12.10 (normalized: 105011210)

INSERT INTO lbr_nbs (
    lbr_nbs_id,
    lbr_nbs_uu,
    ad_client_id,
    ad_org_id,
    isactive,
    created,
    createdby,
    updated,
    updatedby,
    value,
    name,
    description
) VALUES (
    10222,
    '3d91bbdd-f16b-4cff-aa65-8ae32d9b8710',
    0,
    0,
    'Y',
    NOW(),
    100,
    NOW(),
    100,
    '1.0501.12.20',
    'Serviços de transporte rodoviário de carga unitizada',
    'Serviços de transporte terrestre de cargas'
); -- 1.0501.12.20 (normalized: 105011220)

INSERT INTO lbr_nbs (
    lbr_nbs_id,
    lbr_nbs_uu,
    ad_client_id,
    ad_org_id,
    isactive,
    created,
    createdby,
    updated,
    updatedby,
    value,
    name,
    description
) VALUES (
    10223,
    '651ea295-615f-470c-b9e6-a15c485a69d9',
    0,
    0,
    'Y',
    NOW(),
    100,
    NOW(),
    100,
    '1.0501.12.30',
    'Serviços de transporte rodoviário de carga frigorificada ou climatizada',
    'Serviços de transporte terrestre de cargas'
); -- 1.0501.12.30 (normalized: 105011230)

INSERT INTO lbr_nbs (
    lbr_nbs_id,
    lbr_nbs_uu,
    ad_client_id,
    ad_org_id,
    isactive,
    created,
    createdby,
    updated,
    updatedby,
    value,
    name,
    description
) VALUES (
    10224,
    'f89a8862-75e4-4889-9cc0-e11287b0731d',
    0,
    0,
    'Y',
    NOW(),
    100,
    NOW(),
    100,
    '1.0501.13',
    'Serviços de transporte rodoviário de cargas em contêineres',
    'Serviços de transporte terrestre de cargas'
); -- 1.0501.13 (normalized: 1050113)

INSERT INTO lbr_nbs (
    lbr_nbs_id,
    lbr_nbs_uu,
    ad_client_id,
    ad_org_id,
    isactive,
    created,
    createdby,
    updated,
    updatedby,
    value,
    name,
    description
) VALUES (
    10225,
    'd31a24b9-1d3b-4816-9430-b0ebc2b3dfe9',
    0,
    0,
    'Y',
    NOW(),
    100,
    NOW(),
    100,
    '1.0501.13.10',
    'Serviços de transporte rodoviário de cargas em contêineres frigorificados ou climatizados',
    'Serviços de transporte terrestre de cargas'
); -- 1.0501.13.10 (normalized: 105011310)

INSERT INTO lbr_nbs (
    lbr_nbs_id,
    lbr_nbs_uu,
    ad_client_id,
    ad_org_id,
    isactive,
    created,
    createdby,
    updated,
    updatedby,
    value,
    name,
    description
) VALUES (
    10226,
    '557fefeb-ebf2-4ffe-9802-c408fd5d17dd',
    0,
    0,
    'Y',
    NOW(),
    100,
    NOW(),
    100,
    '1.0501.13.20',
    'Serviços de transporte rodoviário de cargas em contêineres não frigorificados ou climatizados',
    'Serviços de transporte terrestre de cargas'
); -- 1.0501.13.20 (normalized: 105011320)

INSERT INTO lbr_nbs (
    lbr_nbs_id,
    lbr_nbs_uu,
    ad_client_id,
    ad_org_id,
    isactive,
    created,
    createdby,
    updated,
    updatedby,
    value,
    name,
    description
) VALUES (
    10227,
    '0bbbcd03-daa0-42ed-99f0-e4b8120741ab',
    0,
    0,
    'Y',
    NOW(),
    100,
    NOW(),
    100,
    '1.0501.14',
    'Serviços de transporte rodoviário de cargas especiais',
    'Serviços de transporte terrestre de cargas'
); -- 1.0501.14 (normalized: 1050114)

INSERT INTO lbr_nbs (
    lbr_nbs_id,
    lbr_nbs_uu,
    ad_client_id,
    ad_org_id,
    isactive,
    created,
    createdby,
    updated,
    updatedby,
    value,
    name,
    description
) VALUES (
    10228,
    'a31ad2a2-0ecb-4d99-b275-0c1cbbd71199',
    0,
    0,
    'Y',
    NOW(),
    100,
    NOW(),
    100,
    '1.0501.14.10',
    'Serviços de transporte rodoviário de cargas vivas',
    'Serviços de transporte terrestre de cargas'
); -- 1.0501.14.10 (normalized: 105011410)

INSERT INTO lbr_nbs (
    lbr_nbs_id,
    lbr_nbs_uu,
    ad_client_id,
    ad_org_id,
    isactive,
    created,
    createdby,
    updated,
    updatedby,
    value,
    name,
    description
) VALUES (
    10229,
    'b8f13949-7e5c-462f-920f-d6fb86a47ab4',
    0,
    0,
    'Y',
    NOW(),
    100,
    NOW(),
    100,
    '1.0501.14.20',
    'Serviços de transporte rodoviário de mudanças domésticas e de mobília e outros objetos de escritório',
    'Serviços de transporte terrestre de cargas'
); -- 1.0501.14.20 (normalized: 105011420)

INSERT INTO lbr_nbs (
    lbr_nbs_id,
    lbr_nbs_uu,
    ad_client_id,
    ad_org_id,
    isactive,
    created,
    createdby,
    updated,
    updatedby,
    value,
    name,
    description
) VALUES (
    10230,
    'c7d748f8-892a-41ad-813a-96f30b9b4314',
    0,
    0,
    'Y',
    NOW(),
    100,
    NOW(),
    100,
    '1.0501.14.30',
    'Serviços de transporte rodoviário de cargas de grande porte',
    'Serviços de transporte terrestre de cargas'
); -- 1.0501.14.30 (normalized: 105011430)

INSERT INTO lbr_nbs (
    lbr_nbs_id,
    lbr_nbs_uu,
    ad_client_id,
    ad_org_id,
    isactive,
    created,
    createdby,
    updated,
    updatedby,
    value,
    name,
    description
) VALUES (
    10231,
    'ddc74095-68de-4416-89b6-dfc47c628f31',
    0,
    0,
    'Y',
    NOW(),
    100,
    NOW(),
    100,
    '1.0501.14.40',
    'Serviços de transporte rodoviário de veículos',
    'Serviços de transporte terrestre de cargas'
); -- 1.0501.14.40 (normalized: 105011440)

INSERT INTO lbr_nbs (
    lbr_nbs_id,
    lbr_nbs_uu,
    ad_client_id,
    ad_org_id,
    isactive,
    created,
    createdby,
    updated,
    updatedby,
    value,
    name,
    description
) VALUES (
    10232,
    '48444006-b59c-4181-ba09-36a46e92f04d',
    0,
    0,
    'Y',
    NOW(),
    100,
    NOW(),
    100,
    '1.0501.14.5',
    'Serviços de transporte rodoviário de produtos perigosos',
    'Serviços de transporte terrestre de cargas'
); -- 1.0501.14.5 (normalized: 10501145)

INSERT INTO lbr_nbs (
    lbr_nbs_id,
    lbr_nbs_uu,
    ad_client_id,
    ad_org_id,
    isactive,
    created,
    createdby,
    updated,
    updatedby,
    value,
    name,
    description
) VALUES (
    10233,
    '461676c2-5d54-4165-8d07-36fe8121cfe8',
    0,
    0,
    'Y',
    NOW(),
    100,
    NOW(),
    100,
    '1.0501.14.51',
    'Serviços de transporte rodoviário de combustíveis, lubrificantes e GLP, inclusive apresentados em botijões metálicos',
    'Serviços de transporte terrestre de cargas'
); -- 1.0501.14.51 (normalized: 105011451)

INSERT INTO lbr_nbs (
    lbr_nbs_id,
    lbr_nbs_uu,
    ad_client_id,
    ad_org_id,
    isactive,
    created,
    createdby,
    updated,
    updatedby,
    value,
    name,
    description
) VALUES (
    10234,
    '0134ad64-ae94-40ad-80c7-e79a29c57c3a',
    0,
    0,
    'Y',
    NOW(),
    100,
    NOW(),
    100,
    '1.0501.14.52',
    'Serviços de transporte rodoviário de produtos químicos perigosos, exceto lubrificantes e GLP',
    'Serviços de transporte terrestre de cargas'
); -- 1.0501.14.52 (normalized: 105011452)

INSERT INTO lbr_nbs (
    lbr_nbs_id,
    lbr_nbs_uu,
    ad_client_id,
    ad_org_id,
    isactive,
    created,
    createdby,
    updated,
    updatedby,
    value,
    name,
    description
) VALUES (
    10235,
    '659357ac-4991-44c3-a0c8-88a9dab27672',
    0,
    0,
    'Y',
    NOW(),
    100,
    NOW(),
    100,
    '1.0501.14.59',
    'Serviços de transporte rodoviário de produtos perigosos não classificados em subitens anteriores',
    'Serviços de transporte terrestre de cargas'
); -- 1.0501.14.59 (normalized: 105011459)

INSERT INTO lbr_nbs (
    lbr_nbs_id,
    lbr_nbs_uu,
    ad_client_id,
    ad_org_id,
    isactive,
    created,
    createdby,
    updated,
    updatedby,
    value,
    name,
    description
) VALUES (
    10236,
    '3193aa0d-39b3-4728-9404-f96804b37c11',
    0,
    0,
    'Y',
    NOW(),
    100,
    NOW(),
    100,
    '1.0501.15.00',
    'Serviços de transporte rodoviário de cargas postais e malotes',
    'Serviços de transporte terrestre de cargas'
); -- 1.0501.15.00 (normalized: 105011500)

INSERT INTO lbr_nbs (
    lbr_nbs_id,
    lbr_nbs_uu,
    ad_client_id,
    ad_org_id,
    isactive,
    created,
    createdby,
    updated,
    updatedby,
    value,
    name,
    description
) VALUES (
    10237,
    'e650f17b-c9ac-421f-9801-f21580d0e15a',
    0,
    0,
    'Y',
    NOW(),
    100,
    NOW(),
    100,
    '1.0501.19.00',
    'Serviços de transporte rodoviário de cargas não classificados em subposições anteriores',
    'Serviços de transporte terrestre de cargas'
); -- 1.0501.19.00 (normalized: 105011900)

INSERT INTO lbr_nbs (
    lbr_nbs_id,
    lbr_nbs_uu,
    ad_client_id,
    ad_org_id,
    isactive,
    created,
    createdby,
    updated,
    updatedby,
    value,
    name,
    description
) VALUES (
    10238,
    'fef02002-a1c3-4212-9dff-98b042e65124',
    0,
    0,
    'Y',
    NOW(),
    100,
    NOW(),
    100,
    '1.0501.2',
    'Serviços de transporte ferroviário de cargas',
    'Serviços de transporte terrestre de cargas'
); -- 1.0501.2 (normalized: 105012)

INSERT INTO lbr_nbs (
    lbr_nbs_id,
    lbr_nbs_uu,
    ad_client_id,
    ad_org_id,
    isactive,
    created,
    createdby,
    updated,
    updatedby,
    value,
    name,
    description
) VALUES (
    10239,
    'd9a66eec-a105-4062-861d-23ca076fadc7',
    0,
    0,
    'Y',
    NOW(),
    100,
    NOW(),
    100,
    '1.0501.21',
    'Serviços de transporte ferroviário de cargas a granel',
    'Serviços de transporte terrestre de cargas'
); -- 1.0501.21 (normalized: 1050121)

INSERT INTO lbr_nbs (
    lbr_nbs_id,
    lbr_nbs_uu,
    ad_client_id,
    ad_org_id,
    isactive,
    created,
    createdby,
    updated,
    updatedby,
    value,
    name,
    description
) VALUES (
    10240,
    '09ef4344-dbd7-4f69-b7f0-8295d5a5ab50',
    0,
    0,
    'Y',
    NOW(),
    100,
    NOW(),
    100,
    '1.0501.21.10',
    'Serviços de transporte ferroviário de cargas sólidas a granel',
    'Serviços de transporte terrestre de cargas'
); -- 1.0501.21.10 (normalized: 105012110)

INSERT INTO lbr_nbs (
    lbr_nbs_id,
    lbr_nbs_uu,
    ad_client_id,
    ad_org_id,
    isactive,
    created,
    createdby,
    updated,
    updatedby,
    value,
    name,
    description
) VALUES (
    10241,
    '3cdf2bfe-9369-4e64-a5a0-02f33086f7f0',
    0,
    0,
    'Y',
    NOW(),
    100,
    NOW(),
    100,
    '1.0501.21.20',
    'Serviços de transporte ferroviário de cargas líquidas, ou liquefeitas, a granel',
    'Serviços de transporte terrestre de cargas'
); -- 1.0501.21.20 (normalized: 105012120)

INSERT INTO lbr_nbs (
    lbr_nbs_id,
    lbr_nbs_uu,
    ad_client_id,
    ad_org_id,
    isactive,
    created,
    createdby,
    updated,
    updatedby,
    value,
    name,
    description
) VALUES (
    10242,
    'c989041d-7311-4f33-bb1d-8205f6051de7',
    0,
    0,
    'Y',
    NOW(),
    100,
    NOW(),
    100,
    '1.0501.21.30',
    'Serviços de transporte ferroviário de cargas gasosas a granel',
    'Serviços de transporte terrestre de cargas'
); -- 1.0501.21.30 (normalized: 105012130)

INSERT INTO lbr_nbs (
    lbr_nbs_id,
    lbr_nbs_uu,
    ad_client_id,
    ad_org_id,
    isactive,
    created,
    createdby,
    updated,
    updatedby,
    value,
    name,
    description
) VALUES (
    10243,
    '6d6e9d22-7602-4619-b35d-b04f97ec2723',
    0,
    0,
    'Y',
    NOW(),
    100,
    NOW(),
    100,
    '1.0501.22',
    'Serviços de transporte ferroviário de cargas geral, exceto em contêineres',
    'Serviços de transporte terrestre de cargas'
); -- 1.0501.22 (normalized: 1050122)

INSERT INTO lbr_nbs (
    lbr_nbs_id,
    lbr_nbs_uu,
    ad_client_id,
    ad_org_id,
    isactive,
    created,
    createdby,
    updated,
    updatedby,
    value,
    name,
    description
) VALUES (
    10244,
    '68659711-28ba-4672-8e28-5ed4482594cf',
    0,
    0,
    'Y',
    NOW(),
    100,
    NOW(),
    100,
    '1.0501.22.10',
    'Serviços de transporte ferroviário de carga solta, não unitizada',
    'Serviços de transporte terrestre de cargas'
); -- 1.0501.22.10 (normalized: 105012210)

INSERT INTO lbr_nbs (
    lbr_nbs_id,
    lbr_nbs_uu,
    ad_client_id,
    ad_org_id,
    isactive,
    created,
    createdby,
    updated,
    updatedby,
    value,
    name,
    description
) VALUES (
    10245,
    '2142d533-a236-4f88-b292-a15fe4824d14',
    0,
    0,
    'Y',
    NOW(),
    100,
    NOW(),
    100,
    '1.0501.22.20',
    'Serviços de transporte ferroviário de carga unitizada',
    'Serviços de transporte terrestre de cargas'
); -- 1.0501.22.20 (normalized: 105012220)

INSERT INTO lbr_nbs (
    lbr_nbs_id,
    lbr_nbs_uu,
    ad_client_id,
    ad_org_id,
    isactive,
    created,
    createdby,
    updated,
    updatedby,
    value,
    name,
    description
) VALUES (
    10246,
    'e825a027-cb19-4a71-b59f-da1e36f1cc44',
    0,
    0,
    'Y',
    NOW(),
    100,
    NOW(),
    100,
    '1.0501.22.30',
    'Serviços de transporte ferroviário de carga frigorificada ou climatizada',
    'Serviços de transporte terrestre de cargas'
); -- 1.0501.22.30 (normalized: 105012230)

INSERT INTO lbr_nbs (
    lbr_nbs_id,
    lbr_nbs_uu,
    ad_client_id,
    ad_org_id,
    isactive,
    created,
    createdby,
    updated,
    updatedby,
    value,
    name,
    description
) VALUES (
    10247,
    'b0fe3fd3-7434-45ab-aaaf-0585bd5bf19f',
    0,
    0,
    'Y',
    NOW(),
    100,
    NOW(),
    100,
    '1.0501.23',
    'Serviços de transporte ferroviário de cargas em contêineres',
    'Serviços de transporte terrestre de cargas'
); -- 1.0501.23 (normalized: 1050123)

INSERT INTO lbr_nbs (
    lbr_nbs_id,
    lbr_nbs_uu,
    ad_client_id,
    ad_org_id,
    isactive,
    created,
    createdby,
    updated,
    updatedby,
    value,
    name,
    description
) VALUES (
    10248,
    '34190e52-d675-4067-861b-6eb9756d7037',
    0,
    0,
    'Y',
    NOW(),
    100,
    NOW(),
    100,
    '1.0501.23.10',
    'Serviços de transporte ferroviário de cargas em contêineres frigorificados ou climatizados',
    'Serviços de transporte terrestre de cargas'
); -- 1.0501.23.10 (normalized: 105012310)

INSERT INTO lbr_nbs (
    lbr_nbs_id,
    lbr_nbs_uu,
    ad_client_id,
    ad_org_id,
    isactive,
    created,
    createdby,
    updated,
    updatedby,
    value,
    name,
    description
) VALUES (
    10249,
    '01cc0f25-aad8-4b2b-9df8-4094533e94ee',
    0,
    0,
    'Y',
    NOW(),
    100,
    NOW(),
    100,
    '1.0501.23.20',
    'Serviços de transporte ferroviário de cargas em contêineres não frigorificados ou climatizados',
    'Serviços de transporte terrestre de cargas'
); -- 1.0501.23.20 (normalized: 105012320)

INSERT INTO lbr_nbs (
    lbr_nbs_id,
    lbr_nbs_uu,
    ad_client_id,
    ad_org_id,
    isactive,
    created,
    createdby,
    updated,
    updatedby,
    value,
    name,
    description
) VALUES (
    10250,
    '2553da50-2555-42f8-8994-31fcfcdba886',
    0,
    0,
    'Y',
    NOW(),
    100,
    NOW(),
    100,
    '1.0501.24',
    'Serviços de transporte ferroviário de cargas especiais',
    'Serviços de transporte terrestre de cargas'
); -- 1.0501.24 (normalized: 1050124)

INSERT INTO lbr_nbs (
    lbr_nbs_id,
    lbr_nbs_uu,
    ad_client_id,
    ad_org_id,
    isactive,
    created,
    createdby,
    updated,
    updatedby,
    value,
    name,
    description
) VALUES (
    10251,
    'a50dc686-022c-4551-aeaa-04c5f291ae6d',
    0,
    0,
    'Y',
    NOW(),
    100,
    NOW(),
    100,
    '1.0501.24.10',
    'Serviços de transporte ferroviário de cargas vivas',
    'Serviços de transporte terrestre de cargas'
); -- 1.0501.24.10 (normalized: 105012410)

INSERT INTO lbr_nbs (
    lbr_nbs_id,
    lbr_nbs_uu,
    ad_client_id,
    ad_org_id,
    isactive,
    created,
    createdby,
    updated,
    updatedby,
    value,
    name,
    description
) VALUES (
    10252,
    '0caac42a-5fe2-4293-8d13-13ed85ef296e',
    0,
    0,
    'Y',
    NOW(),
    100,
    NOW(),
    100,
    '1.0501.24.2',
    'Serviços de transporte ferroviário de produtos perigosos',
    'Serviços de transporte terrestre de cargas'
); -- 1.0501.24.2 (normalized: 10501242)

INSERT INTO lbr_nbs (
    lbr_nbs_id,
    lbr_nbs_uu,
    ad_client_id,
    ad_org_id,
    isactive,
    created,
    createdby,
    updated,
    updatedby,
    value,
    name,
    description
) VALUES (
    10253,
    'e9d16cdd-dfad-4615-a9ac-050686a02891',
    0,
    0,
    'Y',
    NOW(),
    100,
    NOW(),
    100,
    '1.0501.24.21',
    'Serviços de transporte ferroviário de combustíveis, lubrificantes e GLP, inclusive apresentados em botijões metálicos',
    'Serviços de transporte terrestre de cargas'
); -- 1.0501.24.21 (normalized: 105012421)

INSERT INTO lbr_nbs (
    lbr_nbs_id,
    lbr_nbs_uu,
    ad_client_id,
    ad_org_id,
    isactive,
    created,
    createdby,
    updated,
    updatedby,
    value,
    name,
    description
) VALUES (
    10254,
    '7398954c-0787-4b7c-b61d-f13a4212d5be',
    0,
    0,
    'Y',
    NOW(),
    100,
    NOW(),
    100,
    '1.0501.24.22',
    'Serviços de transporte ferroviário de produtos químicos perigosos, exceto lubrificantes e GLP',
    'Serviços de transporte terrestre de cargas'
); -- 1.0501.24.22 (normalized: 105012422)

INSERT INTO lbr_nbs (
    lbr_nbs_id,
    lbr_nbs_uu,
    ad_client_id,
    ad_org_id,
    isactive,
    created,
    createdby,
    updated,
    updatedby,
    value,
    name,
    description
) VALUES (
    10255,
    '3618bd94-e8b9-4855-b05f-172a7ed6410b',
    0,
    0,
    'Y',
    NOW(),
    100,
    NOW(),
    100,
    '1.0501.24.29',
    'Serviços de transporte ferroviário de produtos perigosos não classificados em subposições anteriores',
    'Serviços de transporte terrestre de cargas'
); -- 1.0501.24.29 (normalized: 105012429)

INSERT INTO lbr_nbs (
    lbr_nbs_id,
    lbr_nbs_uu,
    ad_client_id,
    ad_org_id,
    isactive,
    created,
    createdby,
    updated,
    updatedby,
    value,
    name,
    description
) VALUES (
    10256,
    'ad897546-6423-4661-820e-6a94115460b4',
    0,
    0,
    'Y',
    NOW(),
    100,
    NOW(),
    100,
    '1.0501.25.00',
    'Serviços de transporte ferroviário de bens e valores',
    'Serviços de transporte terrestre de cargas'
); -- 1.0501.25.00 (normalized: 105012500)

INSERT INTO lbr_nbs (
    lbr_nbs_id,
    lbr_nbs_uu,
    ad_client_id,
    ad_org_id,
    isactive,
    created,
    createdby,
    updated,
    updatedby,
    value,
    name,
    description
) VALUES (
    10257,
    'e8dd5e6f-e321-4a3d-81d2-401bb4e87fe6',
    0,
    0,
    'Y',
    NOW(),
    100,
    NOW(),
    100,
    '1.0501.29.00',
    'Serviços de transporte ferroviário de cargas não classificados em subposições anteriores',
    'Serviços de transporte terrestre de cargas'
); -- 1.0501.29.00 (normalized: 105012900)

INSERT INTO lbr_nbs (
    lbr_nbs_id,
    lbr_nbs_uu,
    ad_client_id,
    ad_org_id,
    isactive,
    created,
    createdby,
    updated,
    updatedby,
    value,
    name,
    description
) VALUES (
    10258,
    '238a96a0-635d-4c40-b7e0-d589d3abf886',
    0,
    0,
    'Y',
    NOW(),
    100,
    NOW(),
    100,
    '1.0501.3',
    'Serviços de transporte de cargas por meio de dutos',
    'Serviços de transporte terrestre de cargas'
); -- 1.0501.3 (normalized: 105013)

INSERT INTO lbr_nbs (
    lbr_nbs_id,
    lbr_nbs_uu,
    ad_client_id,
    ad_org_id,
    isactive,
    created,
    createdby,
    updated,
    updatedby,
    value,
    name,
    description
) VALUES (
    10259,
    'f7fe2bcf-61aa-414a-b9c6-81f1fd7da5fa',
    0,
    0,
    'Y',
    NOW(),
    100,
    NOW(),
    100,
    '1.0501.31.00',
    'Serviços de transporte de petróleo, gás natural e combustível por meio de dutos',
    'Serviços de transporte terrestre de cargas'
); -- 1.0501.31.00 (normalized: 105013100)

INSERT INTO lbr_nbs (
    lbr_nbs_id,
    lbr_nbs_uu,
    ad_client_id,
    ad_org_id,
    isactive,
    created,
    createdby,
    updated,
    updatedby,
    value,
    name,
    description
) VALUES (
    10260,
    '2dbd5f0b-82b4-47cf-adb9-e0ebe6c739fc',
    0,
    0,
    'Y',
    NOW(),
    100,
    NOW(),
    100,
    '1.0501.32.00',
    'Serviços de transporte de minérios por meio de dutos',
    'Serviços de transporte terrestre de cargas'
); -- 1.0501.32.00 (normalized: 105013200)

INSERT INTO lbr_nbs (
    lbr_nbs_id,
    lbr_nbs_uu,
    ad_client_id,
    ad_org_id,
    isactive,
    created,
    createdby,
    updated,
    updatedby,
    value,
    name,
    description
) VALUES (
    10261,
    '7a8ce582-487b-4b42-b2d5-8b4a0380a7bb',
    0,
    0,
    'Y',
    NOW(),
    100,
    NOW(),
    100,
    '1.0501.39.00',
    'Serviços de transporte de cargas por meio de dutos não classificados em subposições anteriores',
    'Serviços de transporte terrestre de cargas'
); -- 1.0501.39.00 (normalized: 105013900)

INSERT INTO lbr_nbs (
    lbr_nbs_id,
    lbr_nbs_uu,
    ad_client_id,
    ad_org_id,
    isactive,
    created,
    createdby,
    updated,
    updatedby,
    value,
    name,
    description
) VALUES (
    10262,
    'd20536bf-e1c8-4947-b589-66899b9625c7',
    0,
    0,
    'Y',
    NOW(),
    100,
    NOW(),
    100,
    '1.0502',
    'Serviços de transporte aquaviário de cargas',
    ''
); -- 1.0502 (normalized: 10502)

INSERT INTO lbr_nbs (
    lbr_nbs_id,
    lbr_nbs_uu,
    ad_client_id,
    ad_org_id,
    isactive,
    created,
    createdby,
    updated,
    updatedby,
    value,
    name,
    description
) VALUES (
    10263,
    '4e089d7e-10b0-4cbe-a7f2-43c68391b0f5',
    0,
    0,
    'Y',
    NOW(),
    100,
    NOW(),
    100,
    '1.0502.1',
    'Serviços de transporte aquaviário por navegação interior de cargas',
    'Serviços de transporte aquaviário de cargas'
); -- 1.0502.1 (normalized: 105021)

INSERT INTO lbr_nbs (
    lbr_nbs_id,
    lbr_nbs_uu,
    ad_client_id,
    ad_org_id,
    isactive,
    created,
    createdby,
    updated,
    updatedby,
    value,
    name,
    description
) VALUES (
    10264,
    'a048f1ee-ecc5-4840-9886-01c598e34fa3',
    0,
    0,
    'Y',
    NOW(),
    100,
    NOW(),
    100,
    '1.0502.11',
    'Serviços de transporte aquaviário por navegação interior de cargas a granel',
    'Serviços de transporte aquaviário de cargas'
); -- 1.0502.11 (normalized: 1050211)

INSERT INTO lbr_nbs (
    lbr_nbs_id,
    lbr_nbs_uu,
    ad_client_id,
    ad_org_id,
    isactive,
    created,
    createdby,
    updated,
    updatedby,
    value,
    name,
    description
) VALUES (
    10265,
    '357ae5a6-f29f-4716-be0c-2da1a4aec357',
    0,
    0,
    'Y',
    NOW(),
    100,
    NOW(),
    100,
    '1.0502.11.10',
    'Serviços de transporte aquaviário por navegação interior de cargas sólidas, a granel',
    'Serviços de transporte aquaviário de cargas'
); -- 1.0502.11.10 (normalized: 105021110)

INSERT INTO lbr_nbs (
    lbr_nbs_id,
    lbr_nbs_uu,
    ad_client_id,
    ad_org_id,
    isactive,
    created,
    createdby,
    updated,
    updatedby,
    value,
    name,
    description
) VALUES (
    10266,
    '340c4dea-b865-49cd-970c-38328ab4867c',
    0,
    0,
    'Y',
    NOW(),
    100,
    NOW(),
    100,
    '1.0502.11.20',
    'Serviços de transporte aquaviário por navegação interior de cargas líquidas, ou liquefeitas, a granel',
    'Serviços de transporte aquaviário de cargas'
); -- 1.0502.11.20 (normalized: 105021120)

INSERT INTO lbr_nbs (
    lbr_nbs_id,
    lbr_nbs_uu,
    ad_client_id,
    ad_org_id,
    isactive,
    created,
    createdby,
    updated,
    updatedby,
    value,
    name,
    description
) VALUES (
    10267,
    '06975da9-6f80-4f16-a3e8-49adb675bc91',
    0,
    0,
    'Y',
    NOW(),
    100,
    NOW(),
    100,
    '1.0502.11.30',
    'Serviços de transporte aquaviário por navegação interior de cargas gasosas a granel',
    'Serviços de transporte aquaviário de cargas'
); -- 1.0502.11.30 (normalized: 105021130)

INSERT INTO lbr_nbs (
    lbr_nbs_id,
    lbr_nbs_uu,
    ad_client_id,
    ad_org_id,
    isactive,
    created,
    createdby,
    updated,
    updatedby,
    value,
    name,
    description
) VALUES (
    10268,
    'f38b9086-37e4-4da4-a51b-16d118df9577',
    0,
    0,
    'Y',
    NOW(),
    100,
    NOW(),
    100,
    '1.0502.12',
    'Serviços de transporte aquaviário por navegação interior de carga geral, exceto em contêineres',
    'Serviços de transporte aquaviário de cargas'
); -- 1.0502.12 (normalized: 1050212)

INSERT INTO lbr_nbs (
    lbr_nbs_id,
    lbr_nbs_uu,
    ad_client_id,
    ad_org_id,
    isactive,
    created,
    createdby,
    updated,
    updatedby,
    value,
    name,
    description
) VALUES (
    10269,
    'b8ff5fcb-8c6e-4a52-8e09-7f252a292e7a',
    0,
    0,
    'Y',
    NOW(),
    100,
    NOW(),
    100,
    '1.0502.12.10',
    'Serviços de transporte aquaviário por navegação interior de carga solta, não unitizada',
    'Serviços de transporte aquaviário de cargas'
); -- 1.0502.12.10 (normalized: 105021210)

INSERT INTO lbr_nbs (
    lbr_nbs_id,
    lbr_nbs_uu,
    ad_client_id,
    ad_org_id,
    isactive,
    created,
    createdby,
    updated,
    updatedby,
    value,
    name,
    description
) VALUES (
    10270,
    '2e669e9c-6605-4635-9e7c-ac900a37b316',
    0,
    0,
    'Y',
    NOW(),
    100,
    NOW(),
    100,
    '1.0502.12.20',
    'Serviços de transporte aquaviário por navegação interior de carga unitizada',
    'Serviços de transporte aquaviário de cargas'
); -- 1.0502.12.20 (normalized: 105021220)

INSERT INTO lbr_nbs (
    lbr_nbs_id,
    lbr_nbs_uu,
    ad_client_id,
    ad_org_id,
    isactive,
    created,
    createdby,
    updated,
    updatedby,
    value,
    name,
    description
) VALUES (
    10271,
    '590b7e17-f572-4ba4-9618-b39559b80437',
    0,
    0,
    'Y',
    NOW(),
    100,
    NOW(),
    100,
    '1.0502.12.30',
    'Serviços de transporte aquaviário por navegação interior de carga frigorificada ou climatizada',
    'Serviços de transporte aquaviário de cargas'
); -- 1.0502.12.30 (normalized: 105021230)

INSERT INTO lbr_nbs (
    lbr_nbs_id,
    lbr_nbs_uu,
    ad_client_id,
    ad_org_id,
    isactive,
    created,
    createdby,
    updated,
    updatedby,
    value,
    name,
    description
) VALUES (
    10272,
    '32f46357-a577-44fa-ab93-54d35a8764a5',
    0,
    0,
    'Y',
    NOW(),
    100,
    NOW(),
    100,
    '1.0502.13',
    'Serviços de transporte aquaviário por navegação interior de cargas em contêineres',
    'Serviços de transporte aquaviário de cargas'
); -- 1.0502.13 (normalized: 1050213)

INSERT INTO lbr_nbs (
    lbr_nbs_id,
    lbr_nbs_uu,
    ad_client_id,
    ad_org_id,
    isactive,
    created,
    createdby,
    updated,
    updatedby,
    value,
    name,
    description
) VALUES (
    10273,
    '906db25a-4f57-444d-b613-b8e4daae663e',
    0,
    0,
    'Y',
    NOW(),
    100,
    NOW(),
    100,
    '1.0502.13.10',
    'Serviços de transporte aquaviário por navegação interior de cargas em contêineres frigorificados ou climatizados',
    'Serviços de transporte aquaviário de cargas'
); -- 1.0502.13.10 (normalized: 105021310)

INSERT INTO lbr_nbs (
    lbr_nbs_id,
    lbr_nbs_uu,
    ad_client_id,
    ad_org_id,
    isactive,
    created,
    createdby,
    updated,
    updatedby,
    value,
    name,
    description
) VALUES (
    10274,
    '9d08f7e1-34c8-47c1-8e9e-345eb875bb96',
    0,
    0,
    'Y',
    NOW(),
    100,
    NOW(),
    100,
    '1.0502.13.20',
    'Serviços de transporte aquaviário por navegação interior de cargas em contêineres não frigorificados ou climatizados',
    'Serviços de transporte aquaviário de cargas'
); -- 1.0502.13.20 (normalized: 105021320)

INSERT INTO lbr_nbs (
    lbr_nbs_id,
    lbr_nbs_uu,
    ad_client_id,
    ad_org_id,
    isactive,
    created,
    createdby,
    updated,
    updatedby,
    value,
    name,
    description
) VALUES (
    10275,
    'ca9535f6-e294-451a-a039-869f51124cbf',
    0,
    0,
    'Y',
    NOW(),
    100,
    NOW(),
    100,
    '1.0502.14',
    'Serviços de transporte aquaviário por navegação interior de cargas especiais',
    'Serviços de transporte aquaviário de cargas'
); -- 1.0502.14 (normalized: 1050214)

INSERT INTO lbr_nbs (
    lbr_nbs_id,
    lbr_nbs_uu,
    ad_client_id,
    ad_org_id,
    isactive,
    created,
    createdby,
    updated,
    updatedby,
    value,
    name,
    description
) VALUES (
    10276,
    '5447fbb9-e8ab-4e32-a179-7456a2830aee',
    0,
    0,
    'Y',
    NOW(),
    100,
    NOW(),
    100,
    '1.0502.14.10',
    'Serviços de transporte aquaviário por navegação interior de cargas vivas',
    'Serviços de transporte aquaviário de cargas'
); -- 1.0502.14.10 (normalized: 105021410)

INSERT INTO lbr_nbs (
    lbr_nbs_id,
    lbr_nbs_uu,
    ad_client_id,
    ad_org_id,
    isactive,
    created,
    createdby,
    updated,
    updatedby,
    value,
    name,
    description
) VALUES (
    10277,
    '649f85be-6dff-420d-9f41-223b7c219e8d',
    0,
    0,
    'Y',
    NOW(),
    100,
    NOW(),
    100,
    '1.0502.14.20',
    'Serviços de transporte aquaviário por navegação interior de mudanças domésticas e de mobília e outros objetos de escritório',
    'Serviços de transporte aquaviário de cargas'
); -- 1.0502.14.20 (normalized: 105021420)

INSERT INTO lbr_nbs (
    lbr_nbs_id,
    lbr_nbs_uu,
    ad_client_id,
    ad_org_id,
    isactive,
    created,
    createdby,
    updated,
    updatedby,
    value,
    name,
    description
) VALUES (
    10278,
    '480c7e6b-6491-4732-97c1-8d86870fd75f',
    0,
    0,
    'Y',
    NOW(),
    100,
    NOW(),
    100,
    '1.0502.14.30',
    'Serviços de transporte aquaviário por navegação interior de cargas de grande porte',
    'Serviços de transporte aquaviário de cargas'
); -- 1.0502.14.30 (normalized: 105021430)

INSERT INTO lbr_nbs (
    lbr_nbs_id,
    lbr_nbs_uu,
    ad_client_id,
    ad_org_id,
    isactive,
    created,
    createdby,
    updated,
    updatedby,
    value,
    name,
    description
) VALUES (
    10279,
    '03998807-23c1-4f2b-881f-a75cc8f5415c',
    0,
    0,
    'Y',
    NOW(),
    100,
    NOW(),
    100,
    '1.0502.14.40',
    'Serviços de transporte aquaviário por navegação interior de veículos',
    'Serviços de transporte aquaviário de cargas'
); -- 1.0502.14.40 (normalized: 105021440)

INSERT INTO lbr_nbs (
    lbr_nbs_id,
    lbr_nbs_uu,
    ad_client_id,
    ad_org_id,
    isactive,
    created,
    createdby,
    updated,
    updatedby,
    value,
    name,
    description
) VALUES (
    10280,
    '9e26b782-822b-4a00-9332-78faa931a770',
    0,
    0,
    'Y',
    NOW(),
    100,
    NOW(),
    100,
    '1.0502.14.5',
    'Serviços de transporte aquaviário por navegação interior de produtos perigosos',
    'Serviços de transporte aquaviário de cargas'
); -- 1.0502.14.5 (normalized: 10502145)

INSERT INTO lbr_nbs (
    lbr_nbs_id,
    lbr_nbs_uu,
    ad_client_id,
    ad_org_id,
    isactive,
    created,
    createdby,
    updated,
    updatedby,
    value,
    name,
    description
) VALUES (
    10281,
    '74369424-3f1c-4ec6-b6ab-cf3f2d14bc02',
    0,
    0,
    'Y',
    NOW(),
    100,
    NOW(),
    100,
    '1.0502.14.51',
    'Serviços de transporte aquaviário por navegação interior de combustíveis, lubrificantes e GLP, inclusive apresentado em botijões metálicos',
    'Serviços de transporte aquaviário de cargas'
); -- 1.0502.14.51 (normalized: 105021451)

INSERT INTO lbr_nbs (
    lbr_nbs_id,
    lbr_nbs_uu,
    ad_client_id,
    ad_org_id,
    isactive,
    created,
    createdby,
    updated,
    updatedby,
    value,
    name,
    description
) VALUES (
    10282,
    '784fcc61-5e2e-4791-b569-a7a766fecee2',
    0,
    0,
    'Y',
    NOW(),
    100,
    NOW(),
    100,
    '1.0502.14.52',
    'Serviços de transporte aquaviário por navegação interior de produtos químicos perigosos, exceto lubrificantes e GLP',
    'Serviços de transporte aquaviário de cargas'
); -- 1.0502.14.52 (normalized: 105021452)

INSERT INTO lbr_nbs (
    lbr_nbs_id,
    lbr_nbs_uu,
    ad_client_id,
    ad_org_id,
    isactive,
    created,
    createdby,
    updated,
    updatedby,
    value,
    name,
    description
) VALUES (
    10283,
    '2a3e0670-cf83-4719-b48f-cb66cbaf885a',
    0,
    0,
    'Y',
    NOW(),
    100,
    NOW(),
    100,
    '1.0502.14.59',
    'Serviços de transporte aquaviário por navegação interior de produtos perigosos não classificados em subposições anteriores',
    'Serviços de transporte aquaviário de cargas'
); -- 1.0502.14.59 (normalized: 105021459)

INSERT INTO lbr_nbs (
    lbr_nbs_id,
    lbr_nbs_uu,
    ad_client_id,
    ad_org_id,
    isactive,
    created,
    createdby,
    updated,
    updatedby,
    value,
    name,
    description
) VALUES (
    10284,
    '91dbb350-7db6-4f64-8d27-4637f3525f00',
    0,
    0,
    'Y',
    NOW(),
    100,
    NOW(),
    100,
    '1.0502.14.90',
    'Serviços de transporte aquaviário por navegação interior de cargas especiais não classificados em subposições anteriores',
    'Serviços de transporte aquaviário de cargas'
); -- 1.0502.14.90 (normalized: 105021490)

INSERT INTO lbr_nbs (
    lbr_nbs_id,
    lbr_nbs_uu,
    ad_client_id,
    ad_org_id,
    isactive,
    created,
    createdby,
    updated,
    updatedby,
    value,
    name,
    description
) VALUES (
    10285,
    'ab9f2938-2b72-4aca-98d1-8a28a469363a',
    0,
    0,
    'Y',
    NOW(),
    100,
    NOW(),
    100,
    '1.0502.19.00',
    'Serviços de transporte aquaviário por navegação interior de cargas não classificados em subposições anteriores',
    'Serviços de transporte aquaviário de cargas'
); -- 1.0502.19.00 (normalized: 105021900)

INSERT INTO lbr_nbs (
    lbr_nbs_id,
    lbr_nbs_uu,
    ad_client_id,
    ad_org_id,
    isactive,
    created,
    createdby,
    updated,
    updatedby,
    value,
    name,
    description
) VALUES (
    10286,
    '115b8597-83d8-4dd4-95de-9b8583b612f4',
    0,
    0,
    'Y',
    NOW(),
    100,
    NOW(),
    100,
    '1.0502.2',
    'Serviços de transporte aquaviário costeiro de cargas',
    'Serviços de transporte aquaviário de cargas'
); -- 1.0502.2 (normalized: 105022)

INSERT INTO lbr_nbs (
    lbr_nbs_id,
    lbr_nbs_uu,
    ad_client_id,
    ad_org_id,
    isactive,
    created,
    createdby,
    updated,
    updatedby,
    value,
    name,
    description
) VALUES (
    10287,
    '2bd63a77-58b6-4d2e-a11c-5da656bfe3e1',
    0,
    0,
    'Y',
    NOW(),
    100,
    NOW(),
    100,
    '1.0502.21',
    'Serviços de transporte aquaviário costeiro de cargas a granel',
    'Serviços de transporte aquaviário de cargas'
); -- 1.0502.21 (normalized: 1050221)

INSERT INTO lbr_nbs (
    lbr_nbs_id,
    lbr_nbs_uu,
    ad_client_id,
    ad_org_id,
    isactive,
    created,
    createdby,
    updated,
    updatedby,
    value,
    name,
    description
) VALUES (
    10288,
    '66c0e4aa-1ccd-4c8a-9eab-1dbb2da97e7a',
    0,
    0,
    'Y',
    NOW(),
    100,
    NOW(),
    100,
    '1.0502.21.10',
    'Serviços de transporte aquaviário costeiro de cargas sólidas a granel',
    'Serviços de transporte aquaviário de cargas'
); -- 1.0502.21.10 (normalized: 105022110)

INSERT INTO lbr_nbs (
    lbr_nbs_id,
    lbr_nbs_uu,
    ad_client_id,
    ad_org_id,
    isactive,
    created,
    createdby,
    updated,
    updatedby,
    value,
    name,
    description
) VALUES (
    10289,
    '5ac7566f-ef96-4145-8703-29e73c18c57e',
    0,
    0,
    'Y',
    NOW(),
    100,
    NOW(),
    100,
    '1.0502.21.20',
    'Serviços de transporte aquaviário costeiro de cargas líquidas ou liquefeitas, a granel',
    'Serviços de transporte aquaviário de cargas'
); -- 1.0502.21.20 (normalized: 105022120)

INSERT INTO lbr_nbs (
    lbr_nbs_id,
    lbr_nbs_uu,
    ad_client_id,
    ad_org_id,
    isactive,
    created,
    createdby,
    updated,
    updatedby,
    value,
    name,
    description
) VALUES (
    10290,
    '8aa3af46-a2ae-4053-9364-c44b4e79ae30',
    0,
    0,
    'Y',
    NOW(),
    100,
    NOW(),
    100,
    '1.0502.21.30',
    'Serviços de transporte aquaviário costeiro de cargas gasosas a granel',
    'Serviços de transporte aquaviário de cargas'
); -- 1.0502.21.30 (normalized: 105022130)

INSERT INTO lbr_nbs (
    lbr_nbs_id,
    lbr_nbs_uu,
    ad_client_id,
    ad_org_id,
    isactive,
    created,
    createdby,
    updated,
    updatedby,
    value,
    name,
    description
) VALUES (
    10291,
    '7714b061-d8a5-468c-8ea6-3d182ace9123',
    0,
    0,
    'Y',
    NOW(),
    100,
    NOW(),
    100,
    '1.0502.22',
    'Serviços de transporte aquaviário costeiro de cargas em geral, exceto em contêineres',
    'Serviços de transporte aquaviário de cargas'
); -- 1.0502.22 (normalized: 1050222)

INSERT INTO lbr_nbs (
    lbr_nbs_id,
    lbr_nbs_uu,
    ad_client_id,
    ad_org_id,
    isactive,
    created,
    createdby,
    updated,
    updatedby,
    value,
    name,
    description
) VALUES (
    10292,
    'cd8378f6-06fd-45d3-99a1-9258f9041313',
    0,
    0,
    'Y',
    NOW(),
    100,
    NOW(),
    100,
    '1.0502.22.10',
    'Serviços de transporte aquaviário costeiro de carga solta, não unitizada',
    'Serviços de transporte aquaviário de cargas'
); -- 1.0502.22.10 (normalized: 105022210)

INSERT INTO lbr_nbs (
    lbr_nbs_id,
    lbr_nbs_uu,
    ad_client_id,
    ad_org_id,
    isactive,
    created,
    createdby,
    updated,
    updatedby,
    value,
    name,
    description
) VALUES (
    10293,
    'ee0621b3-45b6-41d5-86f0-3b9918beb374',
    0,
    0,
    'Y',
    NOW(),
    100,
    NOW(),
    100,
    '1.0502.22.20',
    'Serviços de transporte aquaviário costeiro de carga unitizada',
    'Serviços de transporte aquaviário de cargas'
); -- 1.0502.22.20 (normalized: 105022220)

INSERT INTO lbr_nbs (
    lbr_nbs_id,
    lbr_nbs_uu,
    ad_client_id,
    ad_org_id,
    isactive,
    created,
    createdby,
    updated,
    updatedby,
    value,
    name,
    description
) VALUES (
    10294,
    '4194481e-c087-479c-9162-91adb6af872c',
    0,
    0,
    'Y',
    NOW(),
    100,
    NOW(),
    100,
    '1.0502.22.30',
    'Serviços de transporte aquaviário costeiro de carga frigorificada ou climatizada',
    'Serviços de transporte aquaviário de cargas'
); -- 1.0502.22.30 (normalized: 105022230)

INSERT INTO lbr_nbs (
    lbr_nbs_id,
    lbr_nbs_uu,
    ad_client_id,
    ad_org_id,
    isactive,
    created,
    createdby,
    updated,
    updatedby,
    value,
    name,
    description
) VALUES (
    10295,
    '38f0f906-d799-4844-b234-d83a05fff4e4',
    0,
    0,
    'Y',
    NOW(),
    100,
    NOW(),
    100,
    '1.0502.23',
    'Serviços de transporte aquaviário costeiro de cargas em contêineres',
    'Serviços de transporte aquaviário de cargas'
); -- 1.0502.23 (normalized: 1050223)

INSERT INTO lbr_nbs (
    lbr_nbs_id,
    lbr_nbs_uu,
    ad_client_id,
    ad_org_id,
    isactive,
    created,
    createdby,
    updated,
    updatedby,
    value,
    name,
    description
) VALUES (
    10296,
    'c984d74f-2a1b-47eb-934e-531d9f48c62a',
    0,
    0,
    'Y',
    NOW(),
    100,
    NOW(),
    100,
    '1.0502.23.10',
    'Serviços de transporte aquaviário costeiro de cargas em contêineres frigorificados ou climatizados',
    'Serviços de transporte aquaviário de cargas'
); -- 1.0502.23.10 (normalized: 105022310)

INSERT INTO lbr_nbs (
    lbr_nbs_id,
    lbr_nbs_uu,
    ad_client_id,
    ad_org_id,
    isactive,
    created,
    createdby,
    updated,
    updatedby,
    value,
    name,
    description
) VALUES (
    10297,
    '4098514c-9f5a-408b-aff0-abd482ce79a0',
    0,
    0,
    'Y',
    NOW(),
    100,
    NOW(),
    100,
    '1.0502.23.20',
    'Serviços de transporte aquaviário costeiro de cargas em contêineres não classificados em subposições anteriores',
    'Serviços de transporte aquaviário de cargas'
); -- 1.0502.23.20 (normalized: 105022320)

INSERT INTO lbr_nbs (
    lbr_nbs_id,
    lbr_nbs_uu,
    ad_client_id,
    ad_org_id,
    isactive,
    created,
    createdby,
    updated,
    updatedby,
    value,
    name,
    description
) VALUES (
    10298,
    '99c7cf9f-565b-44ac-915f-7d46909fdf8f',
    0,
    0,
    'Y',
    NOW(),
    100,
    NOW(),
    100,
    '1.0502.24',
    'Serviços de transporte aquaviário costeiro de cargas especiais',
    'Serviços de transporte aquaviário de cargas'
); -- 1.0502.24 (normalized: 1050224)

INSERT INTO lbr_nbs (
    lbr_nbs_id,
    lbr_nbs_uu,
    ad_client_id,
    ad_org_id,
    isactive,
    created,
    createdby,
    updated,
    updatedby,
    value,
    name,
    description
) VALUES (
    10299,
    '79d6537e-e469-47aa-95ae-e4810f29f03a',
    0,
    0,
    'Y',
    NOW(),
    100,
    NOW(),
    100,
    '1.0502.24.10',
    'Serviços de transporte aquaviário costeiro de cargas vivas',
    'Serviços de transporte aquaviário de cargas'
); -- 1.0502.24.10 (normalized: 105022410)

INSERT INTO lbr_nbs (
    lbr_nbs_id,
    lbr_nbs_uu,
    ad_client_id,
    ad_org_id,
    isactive,
    created,
    createdby,
    updated,
    updatedby,
    value,
    name,
    description
) VALUES (
    10300,
    '3e4a39b3-c52c-4612-9819-b4fc0c6a976f',
    0,
    0,
    'Y',
    NOW(),
    100,
    NOW(),
    100,
    '1.0502.24.20',
    'Serviços de transporte aquaviário costeiro de mudanças domésticas e de mobília e outros objetos de escritório',
    'Serviços de transporte aquaviário de cargas'
); -- 1.0502.24.20 (normalized: 105022420)

INSERT INTO lbr_nbs (
    lbr_nbs_id,
    lbr_nbs_uu,
    ad_client_id,
    ad_org_id,
    isactive,
    created,
    createdby,
    updated,
    updatedby,
    value,
    name,
    description
) VALUES (
    10301,
    '6eaa538c-abbb-43c8-ad4b-a52b926aad33',
    0,
    0,
    'Y',
    NOW(),
    100,
    NOW(),
    100,
    '1.0502.24.30',
    'Serviços de transporte aquaviário costeiro de cargas de grande porte',
    'Serviços de transporte aquaviário de cargas'
); -- 1.0502.24.30 (normalized: 105022430)

INSERT INTO lbr_nbs (
    lbr_nbs_id,
    lbr_nbs_uu,
    ad_client_id,
    ad_org_id,
    isactive,
    created,
    createdby,
    updated,
    updatedby,
    value,
    name,
    description
) VALUES (
    10302,
    'a1123972-a2a5-412c-b6d0-b159c1d3fb0f',
    0,
    0,
    'Y',
    NOW(),
    100,
    NOW(),
    100,
    '1.0502.24.40',
    'Serviços de transporte aquaviário costeiro de veículos',
    'Serviços de transporte aquaviário de cargas'
); -- 1.0502.24.40 (normalized: 105022440)

INSERT INTO lbr_nbs (
    lbr_nbs_id,
    lbr_nbs_uu,
    ad_client_id,
    ad_org_id,
    isactive,
    created,
    createdby,
    updated,
    updatedby,
    value,
    name,
    description
) VALUES (
    10303,
    '75f3d8b6-433b-4226-93f2-531f75b7af8a',
    0,
    0,
    'Y',
    NOW(),
    100,
    NOW(),
    100,
    '1.0502.24.5',
    'Serviços de transporte aquaviário costeiro de produtos perigosos',
    'Serviços de transporte aquaviário de cargas'
); -- 1.0502.24.5 (normalized: 10502245)

INSERT INTO lbr_nbs (
    lbr_nbs_id,
    lbr_nbs_uu,
    ad_client_id,
    ad_org_id,
    isactive,
    created,
    createdby,
    updated,
    updatedby,
    value,
    name,
    description
) VALUES (
    10304,
    '9af232ff-ded5-4419-9777-febea2861700',
    0,
    0,
    'Y',
    NOW(),
    100,
    NOW(),
    100,
    '1.0502.24.51',
    'Serviços de transporte aquaviário costeiro de combustíveis, lubrificantes e GLP, inclusive apresentado em botijões metálicos',
    'Serviços de transporte aquaviário de cargas'
); -- 1.0502.24.51 (normalized: 105022451)

INSERT INTO lbr_nbs (
    lbr_nbs_id,
    lbr_nbs_uu,
    ad_client_id,
    ad_org_id,
    isactive,
    created,
    createdby,
    updated,
    updatedby,
    value,
    name,
    description
) VALUES (
    10305,
    '61e4021f-4f5d-4962-8c01-758ef2d9b9c1',
    0,
    0,
    'Y',
    NOW(),
    100,
    NOW(),
    100,
    '1.0502.24.52',
    'Serviços de transporte aquaviário costeiro de produtos químicos perigosos, exceto lubrificantes e GLP',
    'Serviços de transporte aquaviário de cargas'
); -- 1.0502.24.52 (normalized: 105022452)

INSERT INTO lbr_nbs (
    lbr_nbs_id,
    lbr_nbs_uu,
    ad_client_id,
    ad_org_id,
    isactive,
    created,
    createdby,
    updated,
    updatedby,
    value,
    name,
    description
) VALUES (
    10306,
    '661609ed-6d66-4221-a97f-c5cc9d1fb4b5',
    0,
    0,
    'Y',
    NOW(),
    100,
    NOW(),
    100,
    '1.0502.24.59',
    'Serviços de transporte aquaviário costeiro de produtos perigosos não classificados em subposições anteriores',
    'Serviços de transporte aquaviário de cargas'
); -- 1.0502.24.59 (normalized: 105022459)

INSERT INTO lbr_nbs (
    lbr_nbs_id,
    lbr_nbs_uu,
    ad_client_id,
    ad_org_id,
    isactive,
    created,
    createdby,
    updated,
    updatedby,
    value,
    name,
    description
) VALUES (
    10307,
    '702d5437-0d56-402a-ad55-ce4b66126c6c',
    0,
    0,
    'Y',
    NOW(),
    100,
    NOW(),
    100,
    '1.0502.29.00',
    'Serviços de transportes aquaviário costeiro de cargas não classificados em subposições anteriores',
    'Serviços de transporte aquaviário de cargas'
); -- 1.0502.29.00 (normalized: 105022900)

INSERT INTO lbr_nbs (
    lbr_nbs_id,
    lbr_nbs_uu,
    ad_client_id,
    ad_org_id,
    isactive,
    created,
    createdby,
    updated,
    updatedby,
    value,
    name,
    description
) VALUES (
    10308,
    'df0550a6-9b39-40cb-aac1-f1b923c4c8c1',
    0,
    0,
    'Y',
    NOW(),
    100,
    NOW(),
    100,
    '1.0502.3',
    'Serviços de transporte aquaviário transoceânico de cargas',
    'Serviços de transporte aquaviário de cargas'
); -- 1.0502.3 (normalized: 105023)

INSERT INTO lbr_nbs (
    lbr_nbs_id,
    lbr_nbs_uu,
    ad_client_id,
    ad_org_id,
    isactive,
    created,
    createdby,
    updated,
    updatedby,
    value,
    name,
    description
) VALUES (
    10309,
    'ea04ab8b-1a24-4302-8833-5aa13282dbba',
    0,
    0,
    'Y',
    NOW(),
    100,
    NOW(),
    100,
    '1.0502.31',
    'Serviços de transporte aquaviário transoceânico de cargas a granel',
    'Serviços de transporte aquaviário de cargas'
); -- 1.0502.31 (normalized: 1050231)

INSERT INTO lbr_nbs (
    lbr_nbs_id,
    lbr_nbs_uu,
    ad_client_id,
    ad_org_id,
    isactive,
    created,
    createdby,
    updated,
    updatedby,
    value,
    name,
    description
) VALUES (
    10310,
    '297cd49d-bc4f-4480-8121-d8b2dc13aad2',
    0,
    0,
    'Y',
    NOW(),
    100,
    NOW(),
    100,
    '1.0502.31.10',
    'Serviços de transporte aquaviário transoceânico de cargas sólidas a granel',
    'Serviços de transporte aquaviário de cargas'
); -- 1.0502.31.10 (normalized: 105023110)

INSERT INTO lbr_nbs (
    lbr_nbs_id,
    lbr_nbs_uu,
    ad_client_id,
    ad_org_id,
    isactive,
    created,
    createdby,
    updated,
    updatedby,
    value,
    name,
    description
) VALUES (
    10311,
    '2828f81b-3ef1-4407-b91c-47984cc7f83e',
    0,
    0,
    'Y',
    NOW(),
    100,
    NOW(),
    100,
    '1.0502.31.20',
    'Serviços de transporte aquaviário transoceânico de cargas líquidas, ou liquefeitas, a granel',
    'Serviços de transporte aquaviário de cargas'
); -- 1.0502.31.20 (normalized: 105023120)

INSERT INTO lbr_nbs (
    lbr_nbs_id,
    lbr_nbs_uu,
    ad_client_id,
    ad_org_id,
    isactive,
    created,
    createdby,
    updated,
    updatedby,
    value,
    name,
    description
) VALUES (
    10312,
    'e6823850-027d-4fec-b660-3b02fe2e6e38',
    0,
    0,
    'Y',
    NOW(),
    100,
    NOW(),
    100,
    '1.0502.31.30',
    'Serviços de transporte aquaviário transoceânico de cargas gasosas a granel',
    'Serviços de transporte aquaviário de cargas'
); -- 1.0502.31.30 (normalized: 105023130)

INSERT INTO lbr_nbs (
    lbr_nbs_id,
    lbr_nbs_uu,
    ad_client_id,
    ad_org_id,
    isactive,
    created,
    createdby,
    updated,
    updatedby,
    value,
    name,
    description
) VALUES (
    10313,
    'fb293441-a4cb-4dd3-99af-e1faf67ab4e7',
    0,
    0,
    'Y',
    NOW(),
    100,
    NOW(),
    100,
    '1.0502.32',
    'Serviços de transporte aquaviário transoceânico de carga geral, exceto em contêineres',
    'Serviços de transporte aquaviário de cargas'
); -- 1.0502.32 (normalized: 1050232)

INSERT INTO lbr_nbs (
    lbr_nbs_id,
    lbr_nbs_uu,
    ad_client_id,
    ad_org_id,
    isactive,
    created,
    createdby,
    updated,
    updatedby,
    value,
    name,
    description
) VALUES (
    10314,
    '964f3a56-ea99-46e7-b1cf-e691837a33bc',
    0,
    0,
    'Y',
    NOW(),
    100,
    NOW(),
    100,
    '1.0502.32.10',
    'Serviços de transporte aquaviário transoceânico de carga solta, não unitizada',
    'Serviços de transporte aquaviário de cargas'
); -- 1.0502.32.10 (normalized: 105023210)

INSERT INTO lbr_nbs (
    lbr_nbs_id,
    lbr_nbs_uu,
    ad_client_id,
    ad_org_id,
    isactive,
    created,
    createdby,
    updated,
    updatedby,
    value,
    name,
    description
) VALUES (
    10315,
    '1876ef68-6f9f-4c6a-9757-571b84c7fa47',
    0,
    0,
    'Y',
    NOW(),
    100,
    NOW(),
    100,
    '1.0502.32.20',
    'Serviços de transporte aquaviário transoceânico de carga unitizada',
    'Serviços de transporte aquaviário de cargas'
); -- 1.0502.32.20 (normalized: 105023220)

INSERT INTO lbr_nbs (
    lbr_nbs_id,
    lbr_nbs_uu,
    ad_client_id,
    ad_org_id,
    isactive,
    created,
    createdby,
    updated,
    updatedby,
    value,
    name,
    description
) VALUES (
    10316,
    '33190fe3-dc0c-4d95-9dc8-b262605947b3',
    0,
    0,
    'Y',
    NOW(),
    100,
    NOW(),
    100,
    '1.0502.32.30',
    'Serviços de transporte aquaviário transoceânico de carga frigorificada ou climatizada',
    'Serviços de transporte aquaviário de cargas'
); -- 1.0502.32.30 (normalized: 105023230)

INSERT INTO lbr_nbs (
    lbr_nbs_id,
    lbr_nbs_uu,
    ad_client_id,
    ad_org_id,
    isactive,
    created,
    createdby,
    updated,
    updatedby,
    value,
    name,
    description
) VALUES (
    10317,
    'aa98d8d2-e498-4714-a8fc-d143e99c6a3e',
    0,
    0,
    'Y',
    NOW(),
    100,
    NOW(),
    100,
    '1.0502.33',
    'Serviços de transporte aquaviário transoceânico de cargas em contêineres',
    'Serviços de transporte aquaviário de cargas'
); -- 1.0502.33 (normalized: 1050233)

INSERT INTO lbr_nbs (
    lbr_nbs_id,
    lbr_nbs_uu,
    ad_client_id,
    ad_org_id,
    isactive,
    created,
    createdby,
    updated,
    updatedby,
    value,
    name,
    description
) VALUES (
    10318,
    '91e1e5b4-2a40-47f0-9deb-2334c3e5cdfa',
    0,
    0,
    'Y',
    NOW(),
    100,
    NOW(),
    100,
    '1.0502.33.10',
    'Serviços de transporte aquaviário transoceânico de cargas em contêineres frigorificados ou climatizados',
    'Serviços de transporte aquaviário de cargas'
); -- 1.0502.33.10 (normalized: 105023310)

INSERT INTO lbr_nbs (
    lbr_nbs_id,
    lbr_nbs_uu,
    ad_client_id,
    ad_org_id,
    isactive,
    created,
    createdby,
    updated,
    updatedby,
    value,
    name,
    description
) VALUES (
    10319,
    'c2e46e9e-6e29-465e-bf86-7868119aeeda',
    0,
    0,
    'Y',
    NOW(),
    100,
    NOW(),
    100,
    '1.0502.33.20',
    'Serviços de transporte aquaviário transoceânico de cargas em contêineres não frigorificados ou climatizados',
    'Serviços de transporte aquaviário de cargas'
); -- 1.0502.33.20 (normalized: 105023320)

INSERT INTO lbr_nbs (
    lbr_nbs_id,
    lbr_nbs_uu,
    ad_client_id,
    ad_org_id,
    isactive,
    created,
    createdby,
    updated,
    updatedby,
    value,
    name,
    description
) VALUES (
    10320,
    'ac09f218-2e99-48ea-8b2b-5e907654f34d',
    0,
    0,
    'Y',
    NOW(),
    100,
    NOW(),
    100,
    '1.0502.34',
    'Serviços de transporte aquaviário transoceânico de cargas especiais',
    'Serviços de transporte aquaviário de cargas'
); -- 1.0502.34 (normalized: 1050234)

INSERT INTO lbr_nbs (
    lbr_nbs_id,
    lbr_nbs_uu,
    ad_client_id,
    ad_org_id,
    isactive,
    created,
    createdby,
    updated,
    updatedby,
    value,
    name,
    description
) VALUES (
    10321,
    'b3ea3320-7ff2-41e2-a93f-274d0bd57bdb',
    0,
    0,
    'Y',
    NOW(),
    100,
    NOW(),
    100,
    '1.0502.34.10',
    'Serviços de transporte aquaviário transoceânico de cargas vivas',
    'Serviços de transporte aquaviário de cargas'
); -- 1.0502.34.10 (normalized: 105023410)

INSERT INTO lbr_nbs (
    lbr_nbs_id,
    lbr_nbs_uu,
    ad_client_id,
    ad_org_id,
    isactive,
    created,
    createdby,
    updated,
    updatedby,
    value,
    name,
    description
) VALUES (
    10322,
    '6e4f5067-f3b2-43d7-b8fb-f9736e40794c',
    0,
    0,
    'Y',
    NOW(),
    100,
    NOW(),
    100,
    '1.0502.34.20',
    'Serviços de transporte aquaviário transoceânico de mudanças domésticas e de mobília e outros objetos de escritório',
    'Serviços de transporte aquaviário de cargas'
); -- 1.0502.34.20 (normalized: 105023420)

INSERT INTO lbr_nbs (
    lbr_nbs_id,
    lbr_nbs_uu,
    ad_client_id,
    ad_org_id,
    isactive,
    created,
    createdby,
    updated,
    updatedby,
    value,
    name,
    description
) VALUES (
    10323,
    'a32defb8-8633-4c93-8f80-296ffe713a76',
    0,
    0,
    'Y',
    NOW(),
    100,
    NOW(),
    100,
    '1.0502.34.30',
    'Serviços de transporte aquaviário transoceânico de cargas de grande porte',
    'Serviços de transporte aquaviário de cargas'
); -- 1.0502.34.30 (normalized: 105023430)

INSERT INTO lbr_nbs (
    lbr_nbs_id,
    lbr_nbs_uu,
    ad_client_id,
    ad_org_id,
    isactive,
    created,
    createdby,
    updated,
    updatedby,
    value,
    name,
    description
) VALUES (
    10324,
    '657381c0-0b71-4681-ba1f-8e3165c2a380',
    0,
    0,
    'Y',
    NOW(),
    100,
    NOW(),
    100,
    '1.0502.34.40',
    'Serviços de transporte aquaviário transoceânico de veículos',
    'Serviços de transporte aquaviário de cargas'
); -- 1.0502.34.40 (normalized: 105023440)

INSERT INTO lbr_nbs (
    lbr_nbs_id,
    lbr_nbs_uu,
    ad_client_id,
    ad_org_id,
    isactive,
    created,
    createdby,
    updated,
    updatedby,
    value,
    name,
    description
) VALUES (
    10325,
    '1c0fa962-3cb1-427e-9c69-75cc86e5c395',
    0,
    0,
    'Y',
    NOW(),
    100,
    NOW(),
    100,
    '1.0502.34.5',
    'Serviços de transporte aquaviário transoceânico de produtos perigosos',
    'Serviços de transporte aquaviário de cargas'
); -- 1.0502.34.5 (normalized: 10502345)

INSERT INTO lbr_nbs (
    lbr_nbs_id,
    lbr_nbs_uu,
    ad_client_id,
    ad_org_id,
    isactive,
    created,
    createdby,
    updated,
    updatedby,
    value,
    name,
    description
) VALUES (
    10326,
    '91f0d70b-3593-4628-b6bb-0c673b26b3f1',
    0,
    0,
    'Y',
    NOW(),
    100,
    NOW(),
    100,
    '1.0502.34.51',
    'Serviços de transporte aquaviário transoceânico de combustíveis, lubrificantes e GLP, inclusive apresentado em botijões metálicos',
    'Serviços de transporte aquaviário de cargas'
); -- 1.0502.34.51 (normalized: 105023451)

INSERT INTO lbr_nbs (
    lbr_nbs_id,
    lbr_nbs_uu,
    ad_client_id,
    ad_org_id,
    isactive,
    created,
    createdby,
    updated,
    updatedby,
    value,
    name,
    description
) VALUES (
    10327,
    '790f2a34-6b2e-4a80-957a-e4896833c688',
    0,
    0,
    'Y',
    NOW(),
    100,
    NOW(),
    100,
    '1.0502.34.52',
    'Serviços de transporte aquaviário transoceânico de produtos químicos perigosos, exceto lubrificantes e GLP',
    'Serviços de transporte aquaviário de cargas'
); -- 1.0502.34.52 (normalized: 105023452)

INSERT INTO lbr_nbs (
    lbr_nbs_id,
    lbr_nbs_uu,
    ad_client_id,
    ad_org_id,
    isactive,
    created,
    createdby,
    updated,
    updatedby,
    value,
    name,
    description
) VALUES (
    10328,
    'b35123dd-28f4-4c2b-9d2d-f8fd008a940a',
    0,
    0,
    'Y',
    NOW(),
    100,
    NOW(),
    100,
    '1.0502.34.59',
    'Serviços de transporte aquaviário transoceânico de produtos perigosos não classificados em subposições anteriores',
    'Serviços de transporte aquaviário de cargas'
); -- 1.0502.34.59 (normalized: 105023459)

INSERT INTO lbr_nbs (
    lbr_nbs_id,
    lbr_nbs_uu,
    ad_client_id,
    ad_org_id,
    isactive,
    created,
    createdby,
    updated,
    updatedby,
    value,
    name,
    description
) VALUES (
    10329,
    '3e90582d-675a-4ea2-9df9-53ad5f8b36c4',
    0,
    0,
    'Y',
    NOW(),
    100,
    NOW(),
    100,
    '1.0502.39.00',
    'Serviços de transporte aquaviário transoceânico de cargas não classificados em subposições anteriores',
    'Serviços de transporte aquaviário de cargas'
); -- 1.0502.39.00 (normalized: 105023900)

INSERT INTO lbr_nbs (
    lbr_nbs_id,
    lbr_nbs_uu,
    ad_client_id,
    ad_org_id,
    isactive,
    created,
    createdby,
    updated,
    updatedby,
    value,
    name,
    description
) VALUES (
    10330,
    'e15bbda8-1e7d-4537-bb85-c4677ff81baf',
    0,
    0,
    'Y',
    NOW(),
    100,
    NOW(),
    100,
    '1.0503',
    'Serviços de transporte aéreo de cargas',
    ''
); -- 1.0503 (normalized: 10503)

INSERT INTO lbr_nbs (
    lbr_nbs_id,
    lbr_nbs_uu,
    ad_client_id,
    ad_org_id,
    isactive,
    created,
    createdby,
    updated,
    updatedby,
    value,
    name,
    description
) VALUES (
    10331,
    '6190bf8d-d9fc-4f0a-acbb-661c84b4af2a',
    0,
    0,
    'Y',
    NOW(),
    100,
    NOW(),
    100,
    '1.0503.1',
    'Serviços de transporte aéreo de cargas em contêineres',
    'Serviços de transporte aéreo de cargas'
); -- 1.0503.1 (normalized: 105031)

INSERT INTO lbr_nbs (
    lbr_nbs_id,
    lbr_nbs_uu,
    ad_client_id,
    ad_org_id,
    isactive,
    created,
    createdby,
    updated,
    updatedby,
    value,
    name,
    description
) VALUES (
    10332,
    '80dd12eb-26c6-4e03-bf24-5a6467f25ede',
    0,
    0,
    'Y',
    NOW(),
    100,
    NOW(),
    100,
    '1.0503.11.00',
    'Serviços de transporte aéreo de cargas em contêineres frigorificados ou climatizados',
    'Serviços de transporte aéreo de cargas'
); -- 1.0503.11.00 (normalized: 105031100)

INSERT INTO lbr_nbs (
    lbr_nbs_id,
    lbr_nbs_uu,
    ad_client_id,
    ad_org_id,
    isactive,
    created,
    createdby,
    updated,
    updatedby,
    value,
    name,
    description
) VALUES (
    10333,
    '1422dd17-229e-46ea-ab60-61db82659131',
    0,
    0,
    'Y',
    NOW(),
    100,
    NOW(),
    100,
    '1.0503.12.00',
    'Serviços de transporte aéreo de cargas em contêineres não frigorificados ou climatizados',
    'Serviços de transporte aéreo de cargas'
); -- 1.0503.12.00 (normalized: 105031200)

INSERT INTO lbr_nbs (
    lbr_nbs_id,
    lbr_nbs_uu,
    ad_client_id,
    ad_org_id,
    isactive,
    created,
    createdby,
    updated,
    updatedby,
    value,
    name,
    description
) VALUES (
    10334,
    'be874a7c-1613-4174-ae83-72a446dd3ac1',
    0,
    0,
    'Y',
    NOW(),
    100,
    NOW(),
    100,
    '1.0503.2',
    'Serviços de transporte aéreo de cargas especiais',
    'Serviços de transporte aéreo de cargas'
); -- 1.0503.2 (normalized: 105032)

INSERT INTO lbr_nbs (
    lbr_nbs_id,
    lbr_nbs_uu,
    ad_client_id,
    ad_org_id,
    isactive,
    created,
    createdby,
    updated,
    updatedby,
    value,
    name,
    description
) VALUES (
    10335,
    '0e952bd3-9538-48bc-a80a-37b12474f20e',
    0,
    0,
    'Y',
    NOW(),
    100,
    NOW(),
    100,
    '1.0503.21.00',
    'Serviços de transporte aéreo de produtos perigosos',
    'Serviços de transporte aéreo de cargas'
); -- 1.0503.21.00 (normalized: 105032100)

INSERT INTO lbr_nbs (
    lbr_nbs_id,
    lbr_nbs_uu,
    ad_client_id,
    ad_org_id,
    isactive,
    created,
    createdby,
    updated,
    updatedby,
    value,
    name,
    description
) VALUES (
    10336,
    '1f7b1917-6848-4dac-8bf4-2bf9f777cdc9',
    0,
    0,
    'Y',
    NOW(),
    100,
    NOW(),
    100,
    '1.0503.22.00',
    'Serviços de transporte aéreo de animais vivos',
    'Serviços de transporte aéreo de cargas'
); -- 1.0503.22.00 (normalized: 105032200)

INSERT INTO lbr_nbs (
    lbr_nbs_id,
    lbr_nbs_uu,
    ad_client_id,
    ad_org_id,
    isactive,
    created,
    createdby,
    updated,
    updatedby,
    value,
    name,
    description
) VALUES (
    10337,
    '9c620915-bb91-444c-b3f1-f54dc43ff265',
    0,
    0,
    'Y',
    NOW(),
    100,
    NOW(),
    100,
    '1.0503.23.00',
    'Serviços de transporte aéreo de máquinas e veículos',
    'Serviços de transporte aéreo de cargas'
); -- 1.0503.23.00 (normalized: 105032300)

INSERT INTO lbr_nbs (
    lbr_nbs_id,
    lbr_nbs_uu,
    ad_client_id,
    ad_org_id,
    isactive,
    created,
    createdby,
    updated,
    updatedby,
    value,
    name,
    description
) VALUES (
    10338,
    'f675baae-5a5d-4610-8701-65d9e5032ca1',
    0,
    0,
    'Y',
    NOW(),
    100,
    NOW(),
    100,
    '1.0503.24.00',
    'Serviços de transporte aéreo de perecíveis',
    'Serviços de transporte aéreo de cargas'
); -- 1.0503.24.00 (normalized: 105032400)

INSERT INTO lbr_nbs (
    lbr_nbs_id,
    lbr_nbs_uu,
    ad_client_id,
    ad_org_id,
    isactive,
    created,
    createdby,
    updated,
    updatedby,
    value,
    name,
    description
) VALUES (
    10339,
    'deca27b8-7782-4fd2-9c35-1d76484d91dd',
    0,
    0,
    'Y',
    NOW(),
    100,
    NOW(),
    100,
    '1.0503.25.00',
    'Serviços de transporte aéreo de cargas frágeis',
    'Serviços de transporte aéreo de cargas'
); -- 1.0503.25.00 (normalized: 105032500)

INSERT INTO lbr_nbs (
    lbr_nbs_id,
    lbr_nbs_uu,
    ad_client_id,
    ad_org_id,
    isactive,
    created,
    createdby,
    updated,
    updatedby,
    value,
    name,
    description
) VALUES (
    10340,
    'b4685336-3fe7-4b7f-9ac1-6b20dd30c73e',
    0,
    0,
    'Y',
    NOW(),
    100,
    NOW(),
    100,
    '1.0503.26.00',
    'Serviços de transporte aéreo de cargas controladas',
    'Serviços de transporte aéreo de cargas'
); -- 1.0503.26.00 (normalized: 105032600)

INSERT INTO lbr_nbs (
    lbr_nbs_id,
    lbr_nbs_uu,
    ad_client_id,
    ad_org_id,
    isactive,
    created,
    createdby,
    updated,
    updatedby,
    value,
    name,
    description
) VALUES (
    10341,
    '904290fc-6ac6-490e-8558-378dea17f77b',
    0,
    0,
    'Y',
    NOW(),
    100,
    NOW(),
    100,
    '1.0503.27.00',
    'Serviços de transporte aéreo de valores',
    'Serviços de transporte aéreo de cargas'
); -- 1.0503.27.00 (normalized: 105032700)

INSERT INTO lbr_nbs (
    lbr_nbs_id,
    lbr_nbs_uu,
    ad_client_id,
    ad_org_id,
    isactive,
    created,
    createdby,
    updated,
    updatedby,
    value,
    name,
    description
) VALUES (
    10342,
    '55d501b7-110d-45b9-b9ee-3fa6b556d64e',
    0,
    0,
    'Y',
    NOW(),
    100,
    NOW(),
    100,
    '1.0503.28.00',
    'Serviços de transporte aéreo de cargas postais, remessas expressas e cargas congêneres',
    'Serviços de transporte aéreo de cargas'
); -- 1.0503.28.00 (normalized: 105032800)

INSERT INTO lbr_nbs (
    lbr_nbs_id,
    lbr_nbs_uu,
    ad_client_id,
    ad_org_id,
    isactive,
    created,
    createdby,
    updated,
    updatedby,
    value,
    name,
    description
) VALUES (
    10343,
    '4fac5646-4d46-4a20-8b47-7019a1b806fd',
    0,
    0,
    'Y',
    NOW(),
    100,
    NOW(),
    100,
    '1.0503.29.00',
    'Serviços de transporte aéreo de cargas especiais não classificados em subposições anteriores',
    'Serviços de transporte aéreo de cargas'
); -- 1.0503.29.00 (normalized: 105032900)

INSERT INTO lbr_nbs (
    lbr_nbs_id,
    lbr_nbs_uu,
    ad_client_id,
    ad_org_id,
    isactive,
    created,
    createdby,
    updated,
    updatedby,
    value,
    name,
    description
) VALUES (
    10344,
    '5d45834e-938a-4b03-bab0-aff7202a9f95',
    0,
    0,
    'Y',
    NOW(),
    100,
    NOW(),
    100,
    '1.0503.90.00',
    'Serviços de transporte aéreo de cargas não classificados em subposições anteriores',
    'Serviços de transporte aéreo de cargas'
); -- 1.0503.90.00 (normalized: 105039000)

INSERT INTO lbr_nbs (
    lbr_nbs_id,
    lbr_nbs_uu,
    ad_client_id,
    ad_org_id,
    isactive,
    created,
    createdby,
    updated,
    updatedby,
    value,
    name,
    description
) VALUES (
    10345,
    '6ca377f9-cc27-49d4-823d-5230a81f6f81',
    0,
    0,
    'Y',
    NOW(),
    100,
    NOW(),
    100,
    '1.0504',
    'Serviços de transporte multimodal de cargas',
    ''
); -- 1.0504 (normalized: 10504)

INSERT INTO lbr_nbs (
    lbr_nbs_id,
    lbr_nbs_uu,
    ad_client_id,
    ad_org_id,
    isactive,
    created,
    createdby,
    updated,
    updatedby,
    value,
    name,
    description
) VALUES (
    10346,
    'd40d027a-e16d-417a-b988-5f4f0f353310',
    0,
    0,
    'Y',
    NOW(),
    100,
    NOW(),
    100,
    '1.0504.1',
    'Serviços de transporte multimodal de cargas a granel',
    'Serviços de transporte multimodal de cargas'
); -- 1.0504.1 (normalized: 105041)

INSERT INTO lbr_nbs (
    lbr_nbs_id,
    lbr_nbs_uu,
    ad_client_id,
    ad_org_id,
    isactive,
    created,
    createdby,
    updated,
    updatedby,
    value,
    name,
    description
) VALUES (
    10347,
    'bd826a8c-1f04-4bf1-8f24-075bbb8d7d35',
    0,
    0,
    'Y',
    NOW(),
    100,
    NOW(),
    100,
    '1.0504.11.00',
    'Serviços de transporte multimodal de cargas sólidas a granel',
    'Serviços de transporte multimodal de cargas'
); -- 1.0504.11.00 (normalized: 105041100)

INSERT INTO lbr_nbs (
    lbr_nbs_id,
    lbr_nbs_uu,
    ad_client_id,
    ad_org_id,
    isactive,
    created,
    createdby,
    updated,
    updatedby,
    value,
    name,
    description
) VALUES (
    10348,
    'd7cb2464-ca17-49bc-a9d2-99e7a2c4c251',
    0,
    0,
    'Y',
    NOW(),
    100,
    NOW(),
    100,
    '1.0504.12.00',
    'Serviços de transporte multimodal de cargas líquidas, ou liquefeitas, a granel',
    'Serviços de transporte multimodal de cargas'
); -- 1.0504.12.00 (normalized: 105041200)

INSERT INTO lbr_nbs (
    lbr_nbs_id,
    lbr_nbs_uu,
    ad_client_id,
    ad_org_id,
    isactive,
    created,
    createdby,
    updated,
    updatedby,
    value,
    name,
    description
) VALUES (
    10349,
    'e43730f5-3f56-4a05-8739-84343e89bf17',
    0,
    0,
    'Y',
    NOW(),
    100,
    NOW(),
    100,
    '1.0504.13.00',
    'Serviços de transporte multimodal de cargas gasosas a granel',
    'Serviços de transporte multimodal de cargas'
); -- 1.0504.13.00 (normalized: 105041300)

INSERT INTO lbr_nbs (
    lbr_nbs_id,
    lbr_nbs_uu,
    ad_client_id,
    ad_org_id,
    isactive,
    created,
    createdby,
    updated,
    updatedby,
    value,
    name,
    description
) VALUES (
    10350,
    '55970fa8-9889-4b37-aad9-922d4952afa6',
    0,
    0,
    'Y',
    NOW(),
    100,
    NOW(),
    100,
    '1.0504.2',
    'Serviços de transporte multimodal de carga geral, exceto em contêineres',
    'Serviços de transporte multimodal de cargas'
); -- 1.0504.2 (normalized: 105042)

INSERT INTO lbr_nbs (
    lbr_nbs_id,
    lbr_nbs_uu,
    ad_client_id,
    ad_org_id,
    isactive,
    created,
    createdby,
    updated,
    updatedby,
    value,
    name,
    description
) VALUES (
    10351,
    '25e5f891-d515-4a9d-ac38-2a0181a2b392',
    0,
    0,
    'Y',
    NOW(),
    100,
    NOW(),
    100,
    '1.0504.21.00',
    'Serviços de transporte multimodal de carga solta, não unitizada',
    'Serviços de transporte multimodal de cargas'
); -- 1.0504.21.00 (normalized: 105042100)

INSERT INTO lbr_nbs (
    lbr_nbs_id,
    lbr_nbs_uu,
    ad_client_id,
    ad_org_id,
    isactive,
    created,
    createdby,
    updated,
    updatedby,
    value,
    name,
    description
) VALUES (
    10352,
    '4339c630-4ec2-4659-976d-e9be639a33de',
    0,
    0,
    'Y',
    NOW(),
    100,
    NOW(),
    100,
    '1.0504.22.00',
    'Serviços de transporte multimodal de carga unitizada',
    'Serviços de transporte multimodal de cargas'
); -- 1.0504.22.00 (normalized: 105042200)

INSERT INTO lbr_nbs (
    lbr_nbs_id,
    lbr_nbs_uu,
    ad_client_id,
    ad_org_id,
    isactive,
    created,
    createdby,
    updated,
    updatedby,
    value,
    name,
    description
) VALUES (
    10353,
    'a420f5ef-2ab7-47dc-a012-626d05323c77',
    0,
    0,
    'Y',
    NOW(),
    100,
    NOW(),
    100,
    '1.0504.23.00',
    'Serviços de transporte multimodal de carga frigorificada ou climatizada',
    'Serviços de transporte multimodal de cargas'
); -- 1.0504.23.00 (normalized: 105042300)

INSERT INTO lbr_nbs (
    lbr_nbs_id,
    lbr_nbs_uu,
    ad_client_id,
    ad_org_id,
    isactive,
    created,
    createdby,
    updated,
    updatedby,
    value,
    name,
    description
) VALUES (
    10354,
    'f66c8186-8374-4c84-8ee1-0b041b56ebbe',
    0,
    0,
    'Y',
    NOW(),
    100,
    NOW(),
    100,
    '1.0504.3',
    'Serviços de transporte multimodal de cargas em contêineres',
    'Serviços de transporte multimodal de cargas'
); -- 1.0504.3 (normalized: 105043)

INSERT INTO lbr_nbs (
    lbr_nbs_id,
    lbr_nbs_uu,
    ad_client_id,
    ad_org_id,
    isactive,
    created,
    createdby,
    updated,
    updatedby,
    value,
    name,
    description
) VALUES (
    10355,
    'c7da25ed-e827-4646-9789-873a8edc8b5a',
    0,
    0,
    'Y',
    NOW(),
    100,
    NOW(),
    100,
    '1.0504.31.00',
    'Serviços de transporte multimodal de cargas em contêineres frigorificados ou climatizados',
    'Serviços de transporte multimodal de cargas'
); -- 1.0504.31.00 (normalized: 105043100)

INSERT INTO lbr_nbs (
    lbr_nbs_id,
    lbr_nbs_uu,
    ad_client_id,
    ad_org_id,
    isactive,
    created,
    createdby,
    updated,
    updatedby,
    value,
    name,
    description
) VALUES (
    10356,
    'c1e57110-f02f-46ff-a541-e730ace2cf42',
    0,
    0,
    'Y',
    NOW(),
    100,
    NOW(),
    100,
    '1.0504.32.00',
    'Serviços de transporte multimodal de cargas em contêineres não frigorificados ou climatizados',
    'Serviços de transporte multimodal de cargas'
); -- 1.0504.32.00 (normalized: 105043200)

INSERT INTO lbr_nbs (
    lbr_nbs_id,
    lbr_nbs_uu,
    ad_client_id,
    ad_org_id,
    isactive,
    created,
    createdby,
    updated,
    updatedby,
    value,
    name,
    description
) VALUES (
    10357,
    '2126c7d1-8ad2-4066-a095-589e6577c30f',
    0,
    0,
    'Y',
    NOW(),
    100,
    NOW(),
    100,
    '1.0504.4',
    'Serviços de transporte multimodal de cargas especiais',
    'Serviços de transporte multimodal de cargas'
); -- 1.0504.4 (normalized: 105044)

INSERT INTO lbr_nbs (
    lbr_nbs_id,
    lbr_nbs_uu,
    ad_client_id,
    ad_org_id,
    isactive,
    created,
    createdby,
    updated,
    updatedby,
    value,
    name,
    description
) VALUES (
    10358,
    'de818610-e3d7-44e6-9b13-6502fda0b605',
    0,
    0,
    'Y',
    NOW(),
    100,
    NOW(),
    100,
    '1.0504.41.00',
    'Serviços de transporte multimodal de cargas vivas',
    'Serviços de transporte multimodal de cargas'
); -- 1.0504.41.00 (normalized: 105044100)

INSERT INTO lbr_nbs (
    lbr_nbs_id,
    lbr_nbs_uu,
    ad_client_id,
    ad_org_id,
    isactive,
    created,
    createdby,
    updated,
    updatedby,
    value,
    name,
    description
) VALUES (
    10359,
    '6b289a9e-0148-4f70-8095-98aca29c8e7d',
    0,
    0,
    'Y',
    NOW(),
    100,
    NOW(),
    100,
    '1.0504.42.00',
    'Serviços de transporte multimodal de mudanças domésticas e de mobília e outros objetos de escritório',
    'Serviços de transporte multimodal de cargas'
); -- 1.0504.42.00 (normalized: 105044200)

INSERT INTO lbr_nbs (
    lbr_nbs_id,
    lbr_nbs_uu,
    ad_client_id,
    ad_org_id,
    isactive,
    created,
    createdby,
    updated,
    updatedby,
    value,
    name,
    description
) VALUES (
    10360,
    'bacc10ad-69ac-4565-beb5-31458cdbba2c',
    0,
    0,
    'Y',
    NOW(),
    100,
    NOW(),
    100,
    '1.0504.43.00',
    'Serviços de transporte multimodal de cargas de grande porte',
    'Serviços de transporte multimodal de cargas'
); -- 1.0504.43.00 (normalized: 105044300)

INSERT INTO lbr_nbs (
    lbr_nbs_id,
    lbr_nbs_uu,
    ad_client_id,
    ad_org_id,
    isactive,
    created,
    createdby,
    updated,
    updatedby,
    value,
    name,
    description
) VALUES (
    10361,
    '547d641b-7082-4f88-a0f6-2352e575d5ed',
    0,
    0,
    'Y',
    NOW(),
    100,
    NOW(),
    100,
    '1.0504.44.00',
    'Serviços de transporte multimodal de veículos',
    'Serviços de transporte multimodal de cargas'
); -- 1.0504.44.00 (normalized: 105044400)

INSERT INTO lbr_nbs (
    lbr_nbs_id,
    lbr_nbs_uu,
    ad_client_id,
    ad_org_id,
    isactive,
    created,
    createdby,
    updated,
    updatedby,
    value,
    name,
    description
) VALUES (
    10362,
    'd48941b1-64bd-4fce-af4d-3842a5060e30',
    0,
    0,
    'Y',
    NOW(),
    100,
    NOW(),
    100,
    '1.0504.45',
    'Serviços de transporte multimodal de produtos perigosos',
    'Serviços de transporte multimodal de cargas'
); -- 1.0504.45 (normalized: 1050445)

INSERT INTO lbr_nbs (
    lbr_nbs_id,
    lbr_nbs_uu,
    ad_client_id,
    ad_org_id,
    isactive,
    created,
    createdby,
    updated,
    updatedby,
    value,
    name,
    description
) VALUES (
    10363,
    'e259e5e7-42e3-47fb-891b-74e9cc6cf153',
    0,
    0,
    'Y',
    NOW(),
    100,
    NOW(),
    100,
    '1.0504.45.10',
    'Serviços de transporte multimodal de combustíveis, lubrificantes e GLP, inclusive apresentado em botijões metálicos',
    'Serviços de transporte multimodal de cargas'
); -- 1.0504.45.10 (normalized: 105044510)

INSERT INTO lbr_nbs (
    lbr_nbs_id,
    lbr_nbs_uu,
    ad_client_id,
    ad_org_id,
    isactive,
    created,
    createdby,
    updated,
    updatedby,
    value,
    name,
    description
) VALUES (
    10364,
    '132f5cca-acf4-48af-bdde-ccf5c6849c3b',
    0,
    0,
    'Y',
    NOW(),
    100,
    NOW(),
    100,
    '1.0504.45.20',
    'Serviços de transporte multimodal de produtos químicos perigosos, exceto lubrificantes e GLP',
    'Serviços de transporte multimodal de cargas'
); -- 1.0504.45.20 (normalized: 105044520)

INSERT INTO lbr_nbs (
    lbr_nbs_id,
    lbr_nbs_uu,
    ad_client_id,
    ad_org_id,
    isactive,
    created,
    createdby,
    updated,
    updatedby,
    value,
    name,
    description
) VALUES (
    10365,
    'a2852efa-7ab0-4911-8e3d-8431f281941c',
    0,
    0,
    'Y',
    NOW(),
    100,
    NOW(),
    100,
    '1.0504.45.90',
    'Serviços de transporte multimodal de produtos perigosos não classificados em subposições anteriores',
    'Serviços de transporte multimodal de cargas'
); -- 1.0504.45.90 (normalized: 105044590)

INSERT INTO lbr_nbs (
    lbr_nbs_id,
    lbr_nbs_uu,
    ad_client_id,
    ad_org_id,
    isactive,
    created,
    createdby,
    updated,
    updatedby,
    value,
    name,
    description
) VALUES (
    10366,
    '0bb55f06-5ea4-4a31-ba81-79381a4a75ce',
    0,
    0,
    'Y',
    NOW(),
    100,
    NOW(),
    100,
    '1.0504.49.00',
    'Serviços de transporte multimodal de cargas especiais não classificados em subposições anteriores',
    'Serviços de transporte multimodal de cargas'
); -- 1.0504.49.00 (normalized: 105044900)

INSERT INTO lbr_nbs (
    lbr_nbs_id,
    lbr_nbs_uu,
    ad_client_id,
    ad_org_id,
    isactive,
    created,
    createdby,
    updated,
    updatedby,
    value,
    name,
    description
) VALUES (
    10367,
    'ec20af11-ea32-495f-acdb-25de9939958f',
    0,
    0,
    'Y',
    NOW(),
    100,
    NOW(),
    100,
    '1.0504.90.00',
    'Serviços de transporte multimodal de cargas não classificados em subposições anteriores',
    'Serviços de transporte multimodal de cargas'
); -- 1.0504.90.00 (normalized: 105049000)

INSERT INTO lbr_nbs (
    lbr_nbs_id,
    lbr_nbs_uu,
    ad_client_id,
    ad_org_id,
    isactive,
    created,
    createdby,
    updated,
    updatedby,
    value,
    name,
    description
) VALUES (
    10368,
    'c1dc088a-230d-4380-ac9e-920db0908bee',
    0,
    0,
    'Y',
    NOW(),
    100,
    NOW(),
    100,
    '1.0505',
    'Locação de veículos de cargas com operador',
    ''
); -- 1.0505 (normalized: 10505)

INSERT INTO lbr_nbs (
    lbr_nbs_id,
    lbr_nbs_uu,
    ad_client_id,
    ad_org_id,
    isactive,
    created,
    createdby,
    updated,
    updatedby,
    value,
    name,
    description
) VALUES (
    10369,
    '8ed7f580-b4c6-4b93-9b10-2f2b706755c9',
    0,
    0,
    'Y',
    NOW(),
    100,
    NOW(),
    100,
    '1.0505.10.00',
    'Locação de veículos rodoviários de carga com motorista',
    'Locação de veículos de cargas com operador'
); -- 1.0505.10.00 (normalized: 105051000)

INSERT INTO lbr_nbs (
    lbr_nbs_id,
    lbr_nbs_uu,
    ad_client_id,
    ad_org_id,
    isactive,
    created,
    createdby,
    updated,
    updatedby,
    value,
    name,
    description
) VALUES (
    10370,
    '1c7eff82-41b8-4864-bb1f-8df159d81ea0',
    0,
    0,
    'Y',
    NOW(),
    100,
    NOW(),
    100,
    '1.0505.20.00',
    'Locação de embarcações de carga com tripulação',
    'Locação de veículos de cargas com operador'
); -- 1.0505.20.00 (normalized: 105052000)

INSERT INTO lbr_nbs (
    lbr_nbs_id,
    lbr_nbs_uu,
    ad_client_id,
    ad_org_id,
    isactive,
    created,
    createdby,
    updated,
    updatedby,
    value,
    name,
    description
) VALUES (
    10371,
    '14b27c07-f168-4ff3-a395-44fc3a5fdea4',
    0,
    0,
    'Y',
    NOW(),
    100,
    NOW(),
    100,
    '1.0505.30.00',
    'Locação de aeronaves de carga com tripulação',
    'Locação de veículos de cargas com operador'
); -- 1.0505.30.00 (normalized: 105053000)

INSERT INTO lbr_nbs (
    lbr_nbs_id,
    lbr_nbs_uu,
    ad_client_id,
    ad_org_id,
    isactive,
    created,
    createdby,
    updated,
    updatedby,
    value,
    name,
    description
) VALUES (
    10372,
    '364b8c4f-04f4-4736-82bc-11de6b08934e',
    0,
    0,
    'Y',
    NOW(),
    100,
    NOW(),
    100,
    '1.0506.00.00',
    'Afretamento de embarcações de carga por tempo',
    'Locação de veículos de cargas com operador'
); -- 1.0506.00.00 (normalized: 105060000)

INSERT INTO lbr_nbs (
    lbr_nbs_id,
    lbr_nbs_uu,
    ad_client_id,
    ad_org_id,
    isactive,
    created,
    createdby,
    updated,
    updatedby,
    value,
    name,
    description
) VALUES (
    10373,
    '8812d836-55be-4054-8e36-a41e9a3c609b',
    0,
    0,
    'Y',
    NOW(),
    100,
    NOW(),
    100,
    '1.0601',
    'Serviços de manuseio de cargas',
    ''
); -- 1.0601 (normalized: 10601)

INSERT INTO lbr_nbs (
    lbr_nbs_id,
    lbr_nbs_uu,
    ad_client_id,
    ad_org_id,
    isactive,
    created,
    createdby,
    updated,
    updatedby,
    value,
    name,
    description
) VALUES (
    10374,
    'b719b524-4edb-4532-9208-1274153f319e',
    0,
    0,
    'Y',
    NOW(),
    100,
    NOW(),
    100,
    '1.0601.10.00',
    'Serviços de manuseio de contêineres',
    'Serviços de manuseio de cargas'
); -- 1.0601.10.00 (normalized: 106011000)

INSERT INTO lbr_nbs (
    lbr_nbs_id,
    lbr_nbs_uu,
    ad_client_id,
    ad_org_id,
    isactive,
    created,
    createdby,
    updated,
    updatedby,
    value,
    name,
    description
) VALUES (
    10375,
    'f64e5a48-bd6d-4cf1-a8c4-92e2852eb02b',
    0,
    0,
    'Y',
    NOW(),
    100,
    NOW(),
    100,
    '1.0601.90.00',
    'Serviços de manuseio de cargas não classificados em subposições anteriores',
    'Serviços de manuseio de cargas'
); -- 1.0601.90.00 (normalized: 106019000)

INSERT INTO lbr_nbs (
    lbr_nbs_id,
    lbr_nbs_uu,
    ad_client_id,
    ad_org_id,
    isactive,
    created,
    createdby,
    updated,
    updatedby,
    value,
    name,
    description
) VALUES (
    10376,
    'db0e98dd-79d5-4995-85fd-56411f44e8be',
    0,
    0,
    'Y',
    NOW(),
    100,
    NOW(),
    100,
    '1.0602',
    'Serviços de armazenagem',
    ''
); -- 1.0602 (normalized: 10602)

INSERT INTO lbr_nbs (
    lbr_nbs_id,
    lbr_nbs_uu,
    ad_client_id,
    ad_org_id,
    isactive,
    created,
    createdby,
    updated,
    updatedby,
    value,
    name,
    description
) VALUES (
    10377,
    '4cd14de2-8d13-4bec-b90b-7e11492b3a51',
    0,
    0,
    'Y',
    NOW(),
    100,
    NOW(),
    100,
    '1.0602.10.00',
    'Serviços de armazenagem frigorificada',
    'Serviços de armazenagem'
); -- 1.0602.10.00 (normalized: 106021000)

INSERT INTO lbr_nbs (
    lbr_nbs_id,
    lbr_nbs_uu,
    ad_client_id,
    ad_org_id,
    isactive,
    created,
    createdby,
    updated,
    updatedby,
    value,
    name,
    description
) VALUES (
    10378,
    '94aac0f1-bfd6-465f-8aab-53492eb0f73f',
    0,
    0,
    'Y',
    NOW(),
    100,
    NOW(),
    100,
    '1.0602.2',
    'Serviços de armazenagem de produtos perigosos',
    'Serviços de armazenagem'
); -- 1.0602.2 (normalized: 106022)

INSERT INTO lbr_nbs (
    lbr_nbs_id,
    lbr_nbs_uu,
    ad_client_id,
    ad_org_id,
    isactive,
    created,
    createdby,
    updated,
    updatedby,
    value,
    name,
    description
) VALUES (
    10379,
    '872ac5f1-76a8-4caa-932d-db272f54aee0',
    0,
    0,
    'Y',
    NOW(),
    100,
    NOW(),
    100,
    '1.0602.21.00',
    'Serviços de armazenagem de petróleo e seus derivados',
    'Serviços de armazenagem'
); -- 1.0602.21.00 (normalized: 106022100)

INSERT INTO lbr_nbs (
    lbr_nbs_id,
    lbr_nbs_uu,
    ad_client_id,
    ad_org_id,
    isactive,
    created,
    createdby,
    updated,
    updatedby,
    value,
    name,
    description
) VALUES (
    10380,
    'a05ef3f6-0b65-4a31-99c4-43e484ad4220',
    0,
    0,
    'Y',
    NOW(),
    100,
    NOW(),
    100,
    '1.0602.22.00',
    'Serviços de armazenagem de combustíveis, lubrificantes e GLP, inclusive apresentado em botijões metálicos',
    'Serviços de armazenagem'
); -- 1.0602.22.00 (normalized: 106022200)

INSERT INTO lbr_nbs (
    lbr_nbs_id,
    lbr_nbs_uu,
    ad_client_id,
    ad_org_id,
    isactive,
    created,
    createdby,
    updated,
    updatedby,
    value,
    name,
    description
) VALUES (
    10381,
    '057d8de5-c1bd-4f2c-b01f-9a7fd3403654',
    0,
    0,
    'Y',
    NOW(),
    100,
    NOW(),
    100,
    '1.0602.23.00',
    'Serviços de armazenagem de produtos químicos perigosos',
    'Serviços de armazenagem'
); -- 1.0602.23.00 (normalized: 106022300)

INSERT INTO lbr_nbs (
    lbr_nbs_id,
    lbr_nbs_uu,
    ad_client_id,
    ad_org_id,
    isactive,
    created,
    createdby,
    updated,
    updatedby,
    value,
    name,
    description
) VALUES (
    10382,
    '77b539d3-9e4d-43b7-a044-13101fa2303a',
    0,
    0,
    'Y',
    NOW(),
    100,
    NOW(),
    100,
    '1.0602.29.00',
    'Serviços de armazenagem de outros produtos perigosos',
    'Serviços de armazenagem'
); -- 1.0602.29.00 (normalized: 106022900)

INSERT INTO lbr_nbs (
    lbr_nbs_id,
    lbr_nbs_uu,
    ad_client_id,
    ad_org_id,
    isactive,
    created,
    createdby,
    updated,
    updatedby,
    value,
    name,
    description
) VALUES (
    10383,
    'e5f3e0f0-7bba-4804-87eb-2b9a6d27179e',
    0,
    0,
    'Y',
    NOW(),
    100,
    NOW(),
    100,
    '1.0602.3',
    'Serviços de armazenagem de granéis sólidos, líquidos ou liquefeitos e gasosos',
    'Serviços de armazenagem'
); -- 1.0602.3 (normalized: 106023)

INSERT INTO lbr_nbs (
    lbr_nbs_id,
    lbr_nbs_uu,
    ad_client_id,
    ad_org_id,
    isactive,
    created,
    createdby,
    updated,
    updatedby,
    value,
    name,
    description
) VALUES (
    10384,
    'bdc6e548-5123-46b8-ae2d-c3610cfb9409',
    0,
    0,
    'Y',
    NOW(),
    100,
    NOW(),
    100,
    '1.0602.31.00',
    'Serviços de armazenagem de granéis sólidos',
    'Serviços de armazenagem'
); -- 1.0602.31.00 (normalized: 106023100)

INSERT INTO lbr_nbs (
    lbr_nbs_id,
    lbr_nbs_uu,
    ad_client_id,
    ad_org_id,
    isactive,
    created,
    createdby,
    updated,
    updatedby,
    value,
    name,
    description
) VALUES (
    10385,
    '9736105c-3c9f-4437-8b5e-d214acc12d15',
    0,
    0,
    'Y',
    NOW(),
    100,
    NOW(),
    100,
    '1.0602.32.00',
    'Serviços de armazenagem de granéis líquidos ou liquefeitos',
    'Serviços de armazenagem'
); -- 1.0602.32.00 (normalized: 106023200)

INSERT INTO lbr_nbs (
    lbr_nbs_id,
    lbr_nbs_uu,
    ad_client_id,
    ad_org_id,
    isactive,
    created,
    createdby,
    updated,
    updatedby,
    value,
    name,
    description
) VALUES (
    10386,
    '9bf2d826-80d7-4314-94a3-4bb6aca78de1',
    0,
    0,
    'Y',
    NOW(),
    100,
    NOW(),
    100,
    '1.0602.33.00',
    'Serviços de armazenagem de granéis gasosos',
    'Serviços de armazenagem'
); -- 1.0602.33.00 (normalized: 106023300)

INSERT INTO lbr_nbs (
    lbr_nbs_id,
    lbr_nbs_uu,
    ad_client_id,
    ad_org_id,
    isactive,
    created,
    createdby,
    updated,
    updatedby,
    value,
    name,
    description
) VALUES (
    10387,
    'e6a434a7-9e4e-4c9f-a139-ffb46c07a501',
    0,
    0,
    'Y',
    NOW(),
    100,
    NOW(),
    100,
    '1.0602.90.00',
    'Serviços de armazenagem não classificados em subposições anteriores',
    'Serviços de armazenagem'
); -- 1.0602.90.00 (normalized: 106029000)

INSERT INTO lbr_nbs (
    lbr_nbs_id,
    lbr_nbs_uu,
    ad_client_id,
    ad_org_id,
    isactive,
    created,
    createdby,
    updated,
    updatedby,
    value,
    name,
    description
) VALUES (
    10388,
    '1fa4007b-0400-4ec5-a969-cdc58b7c2958',
    0,
    0,
    'Y',
    NOW(),
    100,
    NOW(),
    100,
    '1.0603.00.00',
    'Serviços de apoio ao transporte ferroviário',
    'Serviços de armazenagem'
); -- 1.0603.00.00 (normalized: 106030000)

INSERT INTO lbr_nbs (
    lbr_nbs_id,
    lbr_nbs_uu,
    ad_client_id,
    ad_org_id,
    isactive,
    created,
    createdby,
    updated,
    updatedby,
    value,
    name,
    description
) VALUES (
    10389,
    '3b15dbdb-4c9a-4d90-9080-45bdb3263232',
    0,
    0,
    'Y',
    NOW(),
    100,
    NOW(),
    100,
    '1.0604',
    'Serviços de apoio ao transporte rodoviário',
    ''
); -- 1.0604 (normalized: 10604)

INSERT INTO lbr_nbs (
    lbr_nbs_id,
    lbr_nbs_uu,
    ad_client_id,
    ad_org_id,
    isactive,
    created,
    createdby,
    updated,
    updatedby,
    value,
    name,
    description
) VALUES (
    10390,
    '6e7546be-3cc1-4a09-8d3b-8cc0940158b2',
    0,
    0,
    'Y',
    NOW(),
    100,
    NOW(),
    100,
    '1.0604.10.00',
    'Serviços de estações rodoviárias',
    'Serviços de apoio ao transporte rodoviário'
); -- 1.0604.10.00 (normalized: 106041000)

INSERT INTO lbr_nbs (
    lbr_nbs_id,
    lbr_nbs_uu,
    ad_client_id,
    ad_org_id,
    isactive,
    created,
    createdby,
    updated,
    updatedby,
    value,
    name,
    description
) VALUES (
    10391,
    'bfc6caed-a45e-46e4-882d-0c42c278ff2b',
    0,
    0,
    'Y',
    NOW(),
    100,
    NOW(),
    100,
    '1.0604.2',
    'Serviços de operação de rodovias, pontes e túneis',
    'Serviços de apoio ao transporte rodoviário'
); -- 1.0604.2 (normalized: 106042)

INSERT INTO lbr_nbs (
    lbr_nbs_id,
    lbr_nbs_uu,
    ad_client_id,
    ad_org_id,
    isactive,
    created,
    createdby,
    updated,
    updatedby,
    value,
    name,
    description
) VALUES (
    10392,
    '3bb4ca06-d3cf-4612-89d0-225b8082fb87',
    0,
    0,
    'Y',
    NOW(),
    100,
    NOW(),
    100,
    '1.0604.21.00',
    'Serviços de operação de rodovias',
    'Serviços de apoio ao transporte rodoviário'
); -- 1.0604.21.00 (normalized: 106042100)

INSERT INTO lbr_nbs (
    lbr_nbs_id,
    lbr_nbs_uu,
    ad_client_id,
    ad_org_id,
    isactive,
    created,
    createdby,
    updated,
    updatedby,
    value,
    name,
    description
) VALUES (
    10393,
    'dc464526-14f2-4996-b08d-e4cb2c3768e7',
    0,
    0,
    'Y',
    NOW(),
    100,
    NOW(),
    100,
    '1.0604.22.00',
    'Serviços de operação de pontes e túneis',
    'Serviços de apoio ao transporte rodoviário'
); -- 1.0604.22.00 (normalized: 106042200)

INSERT INTO lbr_nbs (
    lbr_nbs_id,
    lbr_nbs_uu,
    ad_client_id,
    ad_org_id,
    isactive,
    created,
    createdby,
    updated,
    updatedby,
    value,
    name,
    description
) VALUES (
    10394,
    '9aada69f-5013-4d70-82b9-298c04a764bc',
    0,
    0,
    'Y',
    NOW(),
    100,
    NOW(),
    100,
    '1.0604.30.00',
    'Serviços de estacionamento',
    'Serviços de apoio ao transporte rodoviário'
); -- 1.0604.30.00 (normalized: 106043000)

INSERT INTO lbr_nbs (
    lbr_nbs_id,
    lbr_nbs_uu,
    ad_client_id,
    ad_org_id,
    isactive,
    created,
    createdby,
    updated,
    updatedby,
    value,
    name,
    description
) VALUES (
    10395,
    '0a599d68-acf5-4023-9df7-beaec06e64ab',
    0,
    0,
    'Y',
    NOW(),
    100,
    NOW(),
    100,
    '1.0604.40.00',
    'Serviços de reboque para veículos particulares e comerciais',
    'Serviços de apoio ao transporte rodoviário'
); -- 1.0604.40.00 (normalized: 106044000)

INSERT INTO lbr_nbs (
    lbr_nbs_id,
    lbr_nbs_uu,
    ad_client_id,
    ad_org_id,
    isactive,
    created,
    createdby,
    updated,
    updatedby,
    value,
    name,
    description
) VALUES (
    10396,
    'c044fd5a-e5bd-4aca-a0bb-1a1e98730c9e',
    0,
    0,
    'Y',
    NOW(),
    100,
    NOW(),
    100,
    '1.0604.90.00',
    'Serviços de apoio ao transporte rodoviário não classificados em subposições anteriores',
    'Serviços de apoio ao transporte rodoviário'
); -- 1.0604.90.00 (normalized: 106049000)

INSERT INTO lbr_nbs (
    lbr_nbs_id,
    lbr_nbs_uu,
    ad_client_id,
    ad_org_id,
    isactive,
    created,
    createdby,
    updated,
    updatedby,
    value,
    name,
    description
) VALUES (
    10397,
    'd82d2ef6-a58e-4574-92ac-b2f416215d4d',
    0,
    0,
    'Y',
    NOW(),
    100,
    NOW(),
    100,
    '1.0605',
    'Serviços de apoio ao transporte aquaviário',
    ''
); -- 1.0605 (normalized: 10605)

INSERT INTO lbr_nbs (
    lbr_nbs_id,
    lbr_nbs_uu,
    ad_client_id,
    ad_org_id,
    isactive,
    created,
    createdby,
    updated,
    updatedby,
    value,
    name,
    description
) VALUES (
    10398,
    '18198728-b902-47e0-b426-bf34efed58b1',
    0,
    0,
    'Y',
    NOW(),
    100,
    NOW(),
    100,
    '1.0605.10.00',
    'Serviços de operação de portos e canais, exceto manuseio de cargas',
    'Serviços de apoio ao transporte aquaviário'
); -- 1.0605.10.00 (normalized: 106051000)

INSERT INTO lbr_nbs (
    lbr_nbs_id,
    lbr_nbs_uu,
    ad_client_id,
    ad_org_id,
    isactive,
    created,
    createdby,
    updated,
    updatedby,
    value,
    name,
    description
) VALUES (
    10399,
    '50c8ce76-d827-4d9a-a72c-463d9f46551a',
    0,
    0,
    'Y',
    NOW(),
    100,
    NOW(),
    100,
    '1.0605.20.00',
    'Serviços de praticagem e de atracação',
    'Serviços de apoio ao transporte aquaviário'
); -- 1.0605.20.00 (normalized: 106052000)

INSERT INTO lbr_nbs (
    lbr_nbs_id,
    lbr_nbs_uu,
    ad_client_id,
    ad_org_id,
    isactive,
    created,
    createdby,
    updated,
    updatedby,
    value,
    name,
    description
) VALUES (
    10400,
    'd032c009-b922-459f-b482-37df738a7e72',
    0,
    0,
    'Y',
    NOW(),
    100,
    NOW(),
    100,
    '1.0605.30.00',
    'Serviços de salvamento de embarcações',
    'Serviços de apoio ao transporte aquaviário'
); -- 1.0605.30.00 (normalized: 106053000)

INSERT INTO lbr_nbs (
    lbr_nbs_id,
    lbr_nbs_uu,
    ad_client_id,
    ad_org_id,
    isactive,
    created,
    createdby,
    updated,
    updatedby,
    value,
    name,
    description
) VALUES (
    10401,
    'ecdaa028-3a50-449d-9ad4-770bce4ea35f',
    0,
    0,
    'Y',
    NOW(),
    100,
    NOW(),
    100,
    '1.0605.40.00',
    'Serviços de navegação de apoio',
    'Serviços de apoio ao transporte aquaviário'
); -- 1.0605.40.00 (normalized: 106054000)

INSERT INTO lbr_nbs (
    lbr_nbs_id,
    lbr_nbs_uu,
    ad_client_id,
    ad_org_id,
    isactive,
    created,
    createdby,
    updated,
    updatedby,
    value,
    name,
    description
) VALUES (
    10402,
    '9dc7ab1b-ec13-4e94-90fc-0529b04b9dd7',
    0,
    0,
    'Y',
    NOW(),
    100,
    NOW(),
    100,
    '1.0605.90.00',
    'Serviços de apoio ao transporte aquaviário não classificados em subposições anteriores',
    'Serviços de apoio ao transporte aquaviário'
); -- 1.0605.90.00 (normalized: 106059000)

INSERT INTO lbr_nbs (
    lbr_nbs_id,
    lbr_nbs_uu,
    ad_client_id,
    ad_org_id,
    isactive,
    created,
    createdby,
    updated,
    updatedby,
    value,
    name,
    description
) VALUES (
    10403,
    '0eb45d5e-3f96-46c7-a25d-cd3c338679a9',
    0,
    0,
    'Y',
    NOW(),
    100,
    NOW(),
    100,
    '1.0606',
    'Serviços de apoio ao transporte aéreo e aeroespacial',
    ''
); -- 1.0606 (normalized: 10606)

INSERT INTO lbr_nbs (
    lbr_nbs_id,
    lbr_nbs_uu,
    ad_client_id,
    ad_org_id,
    isactive,
    created,
    createdby,
    updated,
    updatedby,
    value,
    name,
    description
) VALUES (
    10404,
    'a7e38ddf-91ea-42a2-a618-48697de4e8de',
    0,
    0,
    'Y',
    NOW(),
    100,
    NOW(),
    100,
    '1.0606.1',
    'Serviços de apoio ao transporte aéreo',
    'Serviços de apoio ao transporte aéreo e aeroespacial'
); -- 1.0606.1 (normalized: 106061)

INSERT INTO lbr_nbs (
    lbr_nbs_id,
    lbr_nbs_uu,
    ad_client_id,
    ad_org_id,
    isactive,
    created,
    createdby,
    updated,
    updatedby,
    value,
    name,
    description
) VALUES (
    10405,
    '17d7be39-c65f-4d66-850d-9621db0d81e2',
    0,
    0,
    'Y',
    NOW(),
    100,
    NOW(),
    100,
    '1.0606.11.00',
    'Serviços de operação aeroportuária, exceto manuseio de cargas',
    'Serviços de apoio ao transporte aéreo e aeroespacial'
); -- 1.0606.11.00 (normalized: 106061100)

INSERT INTO lbr_nbs (
    lbr_nbs_id,
    lbr_nbs_uu,
    ad_client_id,
    ad_org_id,
    isactive,
    created,
    createdby,
    updated,
    updatedby,
    value,
    name,
    description
) VALUES (
    10406,
    'f6809644-b2bd-4380-a6c5-252bf99a1e93',
    0,
    0,
    'Y',
    NOW(),
    100,
    NOW(),
    100,
    '1.0606.12.00',
    'Serviços de controle de tráfego aéreo',
    'Serviços de apoio ao transporte aéreo e aeroespacial'
); -- 1.0606.12.00 (normalized: 106061200)

INSERT INTO lbr_nbs (
    lbr_nbs_id,
    lbr_nbs_uu,
    ad_client_id,
    ad_org_id,
    isactive,
    created,
    createdby,
    updated,
    updatedby,
    value,
    name,
    description
) VALUES (
    10407,
    '06a5aa40-d2e6-462b-ab58-af735133a2a9',
    0,
    0,
    'Y',
    NOW(),
    100,
    NOW(),
    100,
    '1.0606.19.00',
    'Serviços de apoio ao transporte aéreo não classificados em suposições anteriores',
    'Serviços de apoio ao transporte aéreo e aeroespacial'
); -- 1.0606.19.00 (normalized: 106061900)

INSERT INTO lbr_nbs (
    lbr_nbs_id,
    lbr_nbs_uu,
    ad_client_id,
    ad_org_id,
    isactive,
    created,
    createdby,
    updated,
    updatedby,
    value,
    name,
    description
) VALUES (
    10408,
    '16525da5-f767-4040-aeee-a72853ba50da',
    0,
    0,
    'Y',
    NOW(),
    100,
    NOW(),
    100,
    '1.0606.20.00',
    'Serviços de apoio ao transporte aeroespacial',
    'Serviços de apoio ao transporte aéreo e aeroespacial'
); -- 1.0606.20.00 (normalized: 106062000)

INSERT INTO lbr_nbs (
    lbr_nbs_id,
    lbr_nbs_uu,
    ad_client_id,
    ad_org_id,
    isactive,
    created,
    createdby,
    updated,
    updatedby,
    value,
    name,
    description
) VALUES (
    10409,
    '612a4dcb-fb10-4704-992c-f969c7174d8d',
    0,
    0,
    'Y',
    NOW(),
    100,
    NOW(),
    100,
    '1.0607.00.00',
    'Serviços de agenciamento de transporte de cargas',
    'Serviços de apoio ao transporte aéreo e aeroespacial'
); -- 1.0607.00.00 (normalized: 106070000)

INSERT INTO lbr_nbs (
    lbr_nbs_id,
    lbr_nbs_uu,
    ad_client_id,
    ad_org_id,
    isactive,
    created,
    createdby,
    updated,
    updatedby,
    value,
    name,
    description
) VALUES (
    10410,
    '1156768b-b8e3-478a-9ef4-b737fc3858df',
    0,
    0,
    'Y',
    NOW(),
    100,
    NOW(),
    100,
    '1.0608',
    'Serviços de apoio ao transporte multimodal de cargas',
    ''
); -- 1.0608 (normalized: 10608)

INSERT INTO lbr_nbs (
    lbr_nbs_id,
    lbr_nbs_uu,
    ad_client_id,
    ad_org_id,
    isactive,
    created,
    createdby,
    updated,
    updatedby,
    value,
    name,
    description
) VALUES (
    10411,
    '8a9d4391-2f56-410b-ad09-ca7c84e2cf88',
    0,
    0,
    'Y',
    NOW(),
    100,
    NOW(),
    100,
    '1.0608.10.00',
    'Serviços de coleta e entrega de cargas no transporte multimodal',
    'Serviços de apoio ao transporte multimodal de cargas'
); -- 1.0608.10.00 (normalized: 106081000)

INSERT INTO lbr_nbs (
    lbr_nbs_id,
    lbr_nbs_uu,
    ad_client_id,
    ad_org_id,
    isactive,
    created,
    createdby,
    updated,
    updatedby,
    value,
    name,
    description
) VALUES (
    10412,
    'b8c04d1b-92bd-46a4-8732-306b1bf78510',
    0,
    0,
    'Y',
    NOW(),
    100,
    NOW(),
    100,
    '1.0608.20.00',
    'Serviços de unitização ou desunitização de cargas no transporte multimodal',
    'Serviços de apoio ao transporte multimodal de cargas'
); -- 1.0608.20.00 (normalized: 106082000)

INSERT INTO lbr_nbs (
    lbr_nbs_id,
    lbr_nbs_uu,
    ad_client_id,
    ad_org_id,
    isactive,
    created,
    createdby,
    updated,
    updatedby,
    value,
    name,
    description
) VALUES (
    10413,
    'd95f64b6-aa47-4a24-aacd-77127ccf8d28',
    0,
    0,
    'Y',
    NOW(),
    100,
    NOW(),
    100,
    '1.0608.30.00',
    'Serviços de movimentação de cargas no transporte multimodal',
    'Serviços de apoio ao transporte multimodal de cargas'
); -- 1.0608.30.00 (normalized: 106083000)

INSERT INTO lbr_nbs (
    lbr_nbs_id,
    lbr_nbs_uu,
    ad_client_id,
    ad_org_id,
    isactive,
    created,
    createdby,
    updated,
    updatedby,
    value,
    name,
    description
) VALUES (
    10414,
    '7afddb41-9663-4d5b-bb1e-c41b9b8eba90',
    0,
    0,
    'Y',
    NOW(),
    100,
    NOW(),
    100,
    '1.0608.40.00',
    'Serviços de consolidação ou desconsolidação documental de cargas no transporte multimodal',
    'Serviços de apoio ao transporte multimodal de cargas'
); -- 1.0608.40.00 (normalized: 106084000)

INSERT INTO lbr_nbs (
    lbr_nbs_id,
    lbr_nbs_uu,
    ad_client_id,
    ad_org_id,
    isactive,
    created,
    createdby,
    updated,
    updatedby,
    value,
    name,
    description
) VALUES (
    10415,
    '3e5679f5-6368-4255-8886-a7fb6dcaef47',
    0,
    0,
    'Y',
    NOW(),
    100,
    NOW(),
    100,
    '1.0608.90.00',
    'Serviços de apoio ao transporte multimodal de cargas não classificados em subposições anteriores',
    'Serviços de apoio ao transporte multimodal de cargas'
); -- 1.0608.90.00 (normalized: 106089000)

INSERT INTO lbr_nbs (
    lbr_nbs_id,
    lbr_nbs_uu,
    ad_client_id,
    ad_org_id,
    isactive,
    created,
    createdby,
    updated,
    updatedby,
    value,
    name,
    description
) VALUES (
    10416,
    'bb39815c-bcd5-456b-828f-a4d7d58298c4',
    0,
    0,
    'Y',
    NOW(),
    100,
    NOW(),
    100,
    '1.0609.00.00',
    'Serviços de apoio aos transportes não classificados em posições anteriores',
    'Serviços de apoio ao transporte multimodal de cargas'
); -- 1.0609.00.00 (normalized: 106090000)

INSERT INTO lbr_nbs (
    lbr_nbs_id,
    lbr_nbs_uu,
    ad_client_id,
    ad_org_id,
    isactive,
    created,
    createdby,
    updated,
    updatedby,
    value,
    name,
    description
) VALUES (
    10417,
    'f8f7bb24-8491-4ce4-af7d-9eb483bbee08',
    0,
    0,
    'Y',
    NOW(),
    100,
    NOW(),
    100,
    '1.0701.00.00',
    'Serviços postais e de telegrama',
    'Serviços de apoio ao transporte multimodal de cargas'
); -- 1.0701.00.00 (normalized: 107010000)

INSERT INTO lbr_nbs (
    lbr_nbs_id,
    lbr_nbs_uu,
    ad_client_id,
    ad_org_id,
    isactive,
    created,
    createdby,
    updated,
    updatedby,
    value,
    name,
    description
) VALUES (
    10418,
    '30643c2b-7df2-4387-a6e7-26754be409a6',
    0,
    0,
    'Y',
    NOW(),
    100,
    NOW(),
    100,
    '1.0702.00.00',
    'Serviços de coleta, transporte, remessa ou entrega de documentos ou encomendas, exceto remessas expressas',
    'Serviços de apoio ao transporte multimodal de cargas'
); -- 1.0702.00.00 (normalized: 107020000)

INSERT INTO lbr_nbs (
    lbr_nbs_id,
    lbr_nbs_uu,
    ad_client_id,
    ad_org_id,
    isactive,
    created,
    createdby,
    updated,
    updatedby,
    value,
    name,
    description
) VALUES (
    10419,
    '20e02df7-6aa6-43c8-ab7b-2cbfdd329b44',
    0,
    0,
    'Y',
    NOW(),
    100,
    NOW(),
    100,
    '1.0703.00.00',
    'Serviços de remessas expressas',
    'Serviços de apoio ao transporte multimodal de cargas'
); -- 1.0703.00.00 (normalized: 107030000)

INSERT INTO lbr_nbs (
    lbr_nbs_id,
    lbr_nbs_uu,
    ad_client_id,
    ad_org_id,
    isactive,
    created,
    createdby,
    updated,
    updatedby,
    value,
    name,
    description
) VALUES (
    10420,
    'e23e96f5-8dad-4894-9f0c-35051756147d',
    0,
    0,
    'Y',
    NOW(),
    100,
    NOW(),
    100,
    '1.0801',
    'Serviços de transmissão e distribuição de eletricidade',
    ''
); -- 1.0801 (normalized: 10801)

INSERT INTO lbr_nbs (
    lbr_nbs_id,
    lbr_nbs_uu,
    ad_client_id,
    ad_org_id,
    isactive,
    created,
    createdby,
    updated,
    updatedby,
    value,
    name,
    description
) VALUES (
    10421,
    '4705e817-db71-45a6-b0a9-9823ec53a8bd',
    0,
    0,
    'Y',
    NOW(),
    100,
    NOW(),
    100,
    '1.0801.10.00',
    'Serviços de transmissão de eletricidade',
    'Serviços de transmissão e distribuição de eletricidade'
); -- 1.0801.10.00 (normalized: 108011000)

INSERT INTO lbr_nbs (
    lbr_nbs_id,
    lbr_nbs_uu,
    ad_client_id,
    ad_org_id,
    isactive,
    created,
    createdby,
    updated,
    updatedby,
    value,
    name,
    description
) VALUES (
    10422,
    'a726bb22-774b-49f5-b5a7-6721f4c7a45a',
    0,
    0,
    'Y',
    NOW(),
    100,
    NOW(),
    100,
    '1.0801.20.00',
    'Serviços de distribuição de eletricidade',
    'Serviços de transmissão e distribuição de eletricidade'
); -- 1.0801.20.00 (normalized: 108012000)

INSERT INTO lbr_nbs (
    lbr_nbs_id,
    lbr_nbs_uu,
    ad_client_id,
    ad_org_id,
    isactive,
    created,
    createdby,
    updated,
    updatedby,
    value,
    name,
    description
) VALUES (
    10423,
    '5e5e5546-17e6-45c2-9c9b-9d0f05def7d5',
    0,
    0,
    'Y',
    NOW(),
    100,
    NOW(),
    100,
    '1.0802',
    'Serviços de distribuição de água',
    ''
); -- 1.0802 (normalized: 10802)

INSERT INTO lbr_nbs (
    lbr_nbs_id,
    lbr_nbs_uu,
    ad_client_id,
    ad_org_id,
    isactive,
    created,
    createdby,
    updated,
    updatedby,
    value,
    name,
    description
) VALUES (
    10424,
    '8bf5dcf5-3c56-467b-b55b-938ecacf5f5f',
    0,
    0,
    'Y',
    NOW(),
    100,
    NOW(),
    100,
    '1.0802.10.00',
    'Serviços de distribuição de água por meio de tubulações, exceto vapor de água e água quente',
    'Serviços de distribuição de água'
); -- 1.0802.10.00 (normalized: 108021000)

INSERT INTO lbr_nbs (
    lbr_nbs_id,
    lbr_nbs_uu,
    ad_client_id,
    ad_org_id,
    isactive,
    created,
    createdby,
    updated,
    updatedby,
    value,
    name,
    description
) VALUES (
    10425,
    'efa14b6a-fd86-4aa8-a1f6-7efbf3fb8c0c',
    0,
    0,
    'Y',
    NOW(),
    100,
    NOW(),
    100,
    '1.0802.20.00',
    'Serviços de distribuição de vapor de água, água quente e ar condicionado por meio de tubulações',
    'Serviços de distribuição de água'
); -- 1.0802.20.00 (normalized: 108022000)

INSERT INTO lbr_nbs (
    lbr_nbs_id,
    lbr_nbs_uu,
    ad_client_id,
    ad_org_id,
    isactive,
    created,
    createdby,
    updated,
    updatedby,
    value,
    name,
    description
) VALUES (
    10426,
    '5c35f31b-d98d-4eba-af8d-1173369a2282',
    0,
    0,
    'Y',
    NOW(),
    100,
    NOW(),
    100,
    '1.0802.30.00',
    'Serviços de distribuição de água, exceto por meio de tubulações',
    'Serviços de distribuição de água'
); -- 1.0802.30.00 (normalized: 108023000)

INSERT INTO lbr_nbs (
    lbr_nbs_id,
    lbr_nbs_uu,
    ad_client_id,
    ad_org_id,
    isactive,
    created,
    createdby,
    updated,
    updatedby,
    value,
    name,
    description
) VALUES (
    10427,
    '41ad5e8c-ffde-4ddc-a01d-81028a27f9ac',
    0,
    0,
    'Y',
    NOW(),
    100,
    NOW(),
    100,
    '1.0803.00.00',
    'Serviços de distribuição de gás canalizado',
    'Serviços de distribuição de água'
); -- 1.0803.00.00 (normalized: 108030000)

INSERT INTO lbr_nbs (
    lbr_nbs_id,
    lbr_nbs_uu,
    ad_client_id,
    ad_org_id,
    isactive,
    created,
    createdby,
    updated,
    updatedby,
    value,
    name,
    description
) VALUES (
    10428,
    '77a3bb1e-20f0-4a37-8760-19d34f9b1cb3',
    0,
    0,
    'Y',
    NOW(),
    100,
    NOW(),
    100,
    '1.0901',
    'Serviços financeiros, exceto bancos de investimento, serviços de seguros e previdência complementar',
    ''
); -- 1.0901 (normalized: 10901)

INSERT INTO lbr_nbs (
    lbr_nbs_id,
    lbr_nbs_uu,
    ad_client_id,
    ad_org_id,
    isactive,
    created,
    createdby,
    updated,
    updatedby,
    value,
    name,
    description
) VALUES (
    10429,
    'e51e2db9-68d6-4f4a-9c09-b9d3f9b9f896',
    0,
    0,
    'Y',
    NOW(),
    100,
    NOW(),
    100,
    '1.0901.10.00',
    'Serviços de banco central',
    'Serviços financeiros, exceto bancos de investimento, serviços de seguros e previdência complementar'
); -- 1.0901.10.00 (normalized: 109011000)

INSERT INTO lbr_nbs (
    lbr_nbs_id,
    lbr_nbs_uu,
    ad_client_id,
    ad_org_id,
    isactive,
    created,
    createdby,
    updated,
    updatedby,
    value,
    name,
    description
) VALUES (
    10430,
    '71b8623c-4c72-453a-bf08-a4d9fecf3f1f',
    0,
    0,
    'Y',
    NOW(),
    100,
    NOW(),
    100,
    '1.0901.2',
    'Serviços de depósito',
    'Serviços financeiros, exceto bancos de investimento, serviços de seguros e previdência complementar'
); -- 1.0901.2 (normalized: 109012)

INSERT INTO lbr_nbs (
    lbr_nbs_id,
    lbr_nbs_uu,
    ad_client_id,
    ad_org_id,
    isactive,
    created,
    createdby,
    updated,
    updatedby,
    value,
    name,
    description
) VALUES (
    10431,
    '17f61490-2633-4e40-aa5e-ef0b933e4299',
    0,
    0,
    'Y',
    NOW(),
    100,
    NOW(),
    100,
    '1.0901.21.00',
    'Serviços de depósito para pessoas jurídicas',
    'Serviços financeiros, exceto bancos de investimento, serviços de seguros e previdência complementar'
); -- 1.0901.21.00 (normalized: 109012100)

INSERT INTO lbr_nbs (
    lbr_nbs_id,
    lbr_nbs_uu,
    ad_client_id,
    ad_org_id,
    isactive,
    created,
    createdby,
    updated,
    updatedby,
    value,
    name,
    description
) VALUES (
    10432,
    '9efbdfb2-b8c6-42c4-9391-26c894c7a810',
    0,
    0,
    'Y',
    NOW(),
    100,
    NOW(),
    100,
    '1.0901.22.00',
    'Serviços de depósito para pessoas físicas',
    'Serviços financeiros, exceto bancos de investimento, serviços de seguros e previdência complementar'
); -- 1.0901.22.00 (normalized: 109012200)

INSERT INTO lbr_nbs (
    lbr_nbs_id,
    lbr_nbs_uu,
    ad_client_id,
    ad_org_id,
    isactive,
    created,
    createdby,
    updated,
    updatedby,
    value,
    name,
    description
) VALUES (
    10433,
    'ee29b41c-b05b-4b3b-80cb-e34819474800',
    0,
    0,
    'Y',
    NOW(),
    100,
    NOW(),
    100,
    '1.0901.29.00',
    'Serviços de depósito para outros depositantes',
    'Serviços financeiros, exceto bancos de investimento, serviços de seguros e previdência complementar'
); -- 1.0901.29.00 (normalized: 109012900)

INSERT INTO lbr_nbs (
    lbr_nbs_id,
    lbr_nbs_uu,
    ad_client_id,
    ad_org_id,
    isactive,
    created,
    createdby,
    updated,
    updatedby,
    value,
    name,
    description
) VALUES (
    10434,
    '0b94fdf1-30c6-4a06-bb2e-cf0523f8fee7',
    0,
    0,
    'Y',
    NOW(),
    100,
    NOW(),
    100,
    '1.0901.3',
    'Serviços de concessão de crédito',
    'Serviços financeiros, exceto bancos de investimento, serviços de seguros e previdência complementar'
); -- 1.0901.3 (normalized: 109013)

INSERT INTO lbr_nbs (
    lbr_nbs_id,
    lbr_nbs_uu,
    ad_client_id,
    ad_org_id,
    isactive,
    created,
    createdby,
    updated,
    updatedby,
    value,
    name,
    description
) VALUES (
    10435,
    '70b8501f-4e54-4e9e-b319-cb684c2156f1',
    0,
    0,
    'Y',
    NOW(),
    100,
    NOW(),
    100,
    '1.0901.31.00',
    'Serviços de financiamentos imobiliários residenciais',
    'Serviços financeiros, exceto bancos de investimento, serviços de seguros e previdência complementar'
); -- 1.0901.31.00 (normalized: 109013100)

INSERT INTO lbr_nbs (
    lbr_nbs_id,
    lbr_nbs_uu,
    ad_client_id,
    ad_org_id,
    isactive,
    created,
    createdby,
    updated,
    updatedby,
    value,
    name,
    description
) VALUES (
    10436,
    'd1f52e4a-d028-4f68-a602-14f444fb1ae9',
    0,
    0,
    'Y',
    NOW(),
    100,
    NOW(),
    100,
    '1.0901.32.00',
    'Serviços de financiamentos imobiliários não residenciais',
    'Serviços financeiros, exceto bancos de investimento, serviços de seguros e previdência complementar'
); -- 1.0901.32.00 (normalized: 109013200)

INSERT INTO lbr_nbs (
    lbr_nbs_id,
    lbr_nbs_uu,
    ad_client_id,
    ad_org_id,
    isactive,
    created,
    createdby,
    updated,
    updatedby,
    value,
    name,
    description
) VALUES (
    10437,
    '23523744-d9a8-4cb9-97fc-1963bd58a903',
    0,
    0,
    'Y',
    NOW(),
    100,
    NOW(),
    100,
    '1.0901.33.00',
    'Serviços de empréstimos e financiamentos pessoais',
    'Serviços financeiros, exceto bancos de investimento, serviços de seguros e previdência complementar'
); -- 1.0901.33.00 (normalized: 109013300)

INSERT INTO lbr_nbs (
    lbr_nbs_id,
    lbr_nbs_uu,
    ad_client_id,
    ad_org_id,
    isactive,
    created,
    createdby,
    updated,
    updatedby,
    value,
    name,
    description
) VALUES (
    10438,
    '3399b8dc-9c0a-4b24-80c5-f647b7aefcc9',
    0,
    0,
    'Y',
    NOW(),
    100,
    NOW(),
    100,
    '1.0901.34.00',
    'Serviços de empréstimos e financiamentos comerciais',
    'Serviços financeiros, exceto bancos de investimento, serviços de seguros e previdência complementar'
); -- 1.0901.34.00 (normalized: 109013400)

INSERT INTO lbr_nbs (
    lbr_nbs_id,
    lbr_nbs_uu,
    ad_client_id,
    ad_org_id,
    isactive,
    created,
    createdby,
    updated,
    updatedby,
    value,
    name,
    description
) VALUES (
    10439,
    '652bf3cf-f3cc-477d-b3eb-0e1a005bc18a',
    0,
    0,
    'Y',
    NOW(),
    100,
    NOW(),
    100,
    '1.0901.35.00',
    'Serviços de empréstimos e financiamentos industriais',
    'Serviços financeiros, exceto bancos de investimento, serviços de seguros e previdência complementar'
); -- 1.0901.35.00 (normalized: 109013500)

INSERT INTO lbr_nbs (
    lbr_nbs_id,
    lbr_nbs_uu,
    ad_client_id,
    ad_org_id,
    isactive,
    created,
    createdby,
    updated,
    updatedby,
    value,
    name,
    description
) VALUES (
    10440,
    'd29bd1bf-bf29-49af-b9ec-1d0cfaec39ef',
    0,
    0,
    'Y',
    NOW(),
    100,
    NOW(),
    100,
    '1.0901.36.00',
    'Serviços de empréstimos e financiamentos agropecuários',
    'Serviços financeiros, exceto bancos de investimento, serviços de seguros e previdência complementar'
); -- 1.0901.36.00 (normalized: 109013600)

INSERT INTO lbr_nbs (
    lbr_nbs_id,
    lbr_nbs_uu,
    ad_client_id,
    ad_org_id,
    isactive,
    created,
    createdby,
    updated,
    updatedby,
    value,
    name,
    description
) VALUES (
    10441,
    '39050231-e1a5-4437-b375-8b39c1432f9c',
    0,
    0,
    'Y',
    NOW(),
    100,
    NOW(),
    100,
    '1.0901.39.00',
    'Serviços de concessão de crédito não classificados em subposições anteriores',
    'Serviços financeiros, exceto bancos de investimento, serviços de seguros e previdência complementar'
); -- 1.0901.39.00 (normalized: 109013900)

INSERT INTO lbr_nbs (
    lbr_nbs_id,
    lbr_nbs_uu,
    ad_client_id,
    ad_org_id,
    isactive,
    created,
    createdby,
    updated,
    updatedby,
    value,
    name,
    description
) VALUES (
    10442,
    '9fabc1a1-c613-44da-9316-5ed64b080087',
    0,
    0,
    'Y',
    NOW(),
    100,
    NOW(),
    100,
    '1.0901.40.00',
    'Serviços de cartão de crédito',
    'Serviços financeiros, exceto bancos de investimento, serviços de seguros e previdência complementar'
); -- 1.0901.40.00 (normalized: 109014000)

INSERT INTO lbr_nbs (
    lbr_nbs_id,
    lbr_nbs_uu,
    ad_client_id,
    ad_org_id,
    isactive,
    created,
    createdby,
    updated,
    updatedby,
    value,
    name,
    description
) VALUES (
    10443,
    '8f506194-b8ed-4183-b9cb-d05a015c5452',
    0,
    0,
    'Y',
    NOW(),
    100,
    NOW(),
    100,
    '1.0901.5',
    'Operações de arrendamento mercantil financeiro',
    'Serviços financeiros, exceto bancos de investimento, serviços de seguros e previdência complementar'
); -- 1.0901.5 (normalized: 109015)

INSERT INTO lbr_nbs (
    lbr_nbs_id,
    lbr_nbs_uu,
    ad_client_id,
    ad_org_id,
    isactive,
    created,
    createdby,
    updated,
    updatedby,
    value,
    name,
    description
) VALUES (
    10444,
    'd2de41a2-67b1-4b3f-a97d-5d126fb2eaee',
    0,
    0,
    'Y',
    NOW(),
    100,
    NOW(),
    100,
    '1.0901.51',
    'Arrendamento mercantil financeiro de máquinas e equipamentos',
    'Serviços financeiros, exceto bancos de investimento, serviços de seguros e previdência complementar'
); -- 1.0901.51 (normalized: 1090151)

INSERT INTO lbr_nbs (
    lbr_nbs_id,
    lbr_nbs_uu,
    ad_client_id,
    ad_org_id,
    isactive,
    created,
    createdby,
    updated,
    updatedby,
    value,
    name,
    description
) VALUES (
    10445,
    '8e592ee0-291b-419f-ba90-4bf1ec440770',
    0,
    0,
    'Y',
    NOW(),
    100,
    NOW(),
    100,
    '1.0901.51.1',
    'Arrendamento mercantil financeiro de equipamentos de transporte',
    'Serviços financeiros, exceto bancos de investimento, serviços de seguros e previdência complementar'
); -- 1.0901.51.1 (normalized: 10901511)

INSERT INTO lbr_nbs (
    lbr_nbs_id,
    lbr_nbs_uu,
    ad_client_id,
    ad_org_id,
    isactive,
    created,
    createdby,
    updated,
    updatedby,
    value,
    name,
    description
) VALUES (
    10446,
    '66d02f42-a9a9-4050-9a2e-4716a0ad952d',
    0,
    0,
    'Y',
    NOW(),
    100,
    NOW(),
    100,
    '1.0901.51.11',
    'Arrendamento mercantil financeiro de veículos rodoviários automotores para o transporte de passageiros',
    'Serviços financeiros, exceto bancos de investimento, serviços de seguros e previdência complementar'
); -- 1.0901.51.11 (normalized: 109015111)

INSERT INTO lbr_nbs (
    lbr_nbs_id,
    lbr_nbs_uu,
    ad_client_id,
    ad_org_id,
    isactive,
    created,
    createdby,
    updated,
    updatedby,
    value,
    name,
    description
) VALUES (
    10447,
    '7109ba65-8c88-4517-b22b-143d8303e0ad',
    0,
    0,
    'Y',
    NOW(),
    100,
    NOW(),
    100,
    '1.0901.51.12',
    'Arrendamento mercantil financeiro de veículos rodoviários automotores para o transporte de mercadorias',
    'Serviços financeiros, exceto bancos de investimento, serviços de seguros e previdência complementar'
); -- 1.0901.51.12 (normalized: 109015112)

INSERT INTO lbr_nbs (
    lbr_nbs_id,
    lbr_nbs_uu,
    ad_client_id,
    ad_org_id,
    isactive,
    created,
    createdby,
    updated,
    updatedby,
    value,
    name,
    description
) VALUES (
    10448,
    '4ca4193f-e273-494e-9c29-933da493571c',
    0,
    0,
    'Y',
    NOW(),
    100,
    NOW(),
    100,
    '1.0901.51.13',
    'Arrendamento mercantil financeiro de veículos e equipamentos ferroviários',
    'Serviços financeiros, exceto bancos de investimento, serviços de seguros e previdência complementar'
); -- 1.0901.51.13 (normalized: 109015113)

INSERT INTO lbr_nbs (
    lbr_nbs_id,
    lbr_nbs_uu,
    ad_client_id,
    ad_org_id,
    isactive,
    created,
    createdby,
    updated,
    updatedby,
    value,
    name,
    description
) VALUES (
    10449,
    '0a710bf8-0888-48b3-8e57-f2466c766248',
    0,
    0,
    'Y',
    NOW(),
    100,
    NOW(),
    100,
    '1.0901.51.14',
    'Arrendamento mercantil financeiro de outros equipamentos de transporte terrestre, inclusive de veículos de uso misto',
    'Serviços financeiros, exceto bancos de investimento, serviços de seguros e previdência complementar'
); -- 1.0901.51.14 (normalized: 109015114)

INSERT INTO lbr_nbs (
    lbr_nbs_id,
    lbr_nbs_uu,
    ad_client_id,
    ad_org_id,
    isactive,
    created,
    createdby,
    updated,
    updatedby,
    value,
    name,
    description
) VALUES (
    10450,
    'ea1d87b6-93ad-40e1-a61a-f6b59db0f681',
    0,
    0,
    'Y',
    NOW(),
    100,
    NOW(),
    100,
    '1.0901.51.15',
    'Arrendamento mercantil financeiro de navios e outras embarcações',
    'Serviços financeiros, exceto bancos de investimento, serviços de seguros e previdência complementar'
); -- 1.0901.51.15 (normalized: 109015115)

INSERT INTO lbr_nbs (
    lbr_nbs_id,
    lbr_nbs_uu,
    ad_client_id,
    ad_org_id,
    isactive,
    created,
    createdby,
    updated,
    updatedby,
    value,
    name,
    description
) VALUES (
    10451,
    'ce3d388c-e3f8-448a-a505-44314a33783a',
    0,
    0,
    'Y',
    NOW(),
    100,
    NOW(),
    100,
    '1.0901.51.16',
    'Arrendamento mercantil financeiro de aeronaves',
    'Serviços financeiros, exceto bancos de investimento, serviços de seguros e previdência complementar'
); -- 1.0901.51.16 (normalized: 109015116)

INSERT INTO lbr_nbs (
    lbr_nbs_id,
    lbr_nbs_uu,
    ad_client_id,
    ad_org_id,
    isactive,
    created,
    createdby,
    updated,
    updatedby,
    value,
    name,
    description
) VALUES (
    10452,
    '0617c3fe-faa1-4c64-82e8-a512a8ff6adc',
    0,
    0,
    'Y',
    NOW(),
    100,
    NOW(),
    100,
    '1.0901.51.17',
    'Arrendamento mercantil financeiro de contêineres',
    'Serviços financeiros, exceto bancos de investimento, serviços de seguros e previdência complementar'
); -- 1.0901.51.17 (normalized: 109015117)

INSERT INTO lbr_nbs (
    lbr_nbs_id,
    lbr_nbs_uu,
    ad_client_id,
    ad_org_id,
    isactive,
    created,
    createdby,
    updated,
    updatedby,
    value,
    name,
    description
) VALUES (
    10453,
    '323fd611-4887-48d7-9d06-49cd6239b2d9',
    0,
    0,
    'Y',
    NOW(),
    100,
    NOW(),
    100,
    '1.0901.51.2',
    'Arrendamento mercantil financeiro de outras máquinas e equipamentos',
    'Serviços financeiros, exceto bancos de investimento, serviços de seguros e previdência complementar'
); -- 1.0901.51.2 (normalized: 10901512)

INSERT INTO lbr_nbs (
    lbr_nbs_id,
    lbr_nbs_uu,
    ad_client_id,
    ad_org_id,
    isactive,
    created,
    createdby,
    updated,
    updatedby,
    value,
    name,
    description
) VALUES (
    10454,
    '38543417-323c-46cb-8a07-24a0a4ceae5e',
    0,
    0,
    'Y',
    NOW(),
    100,
    NOW(),
    100,
    '1.0901.51.21',
    'Arrendamento mercantil financeiro de máquinas e equipamentos agrícolas',
    'Serviços financeiros, exceto bancos de investimento, serviços de seguros e previdência complementar'
); -- 1.0901.51.21 (normalized: 109015121)

INSERT INTO lbr_nbs (
    lbr_nbs_id,
    lbr_nbs_uu,
    ad_client_id,
    ad_org_id,
    isactive,
    created,
    createdby,
    updated,
    updatedby,
    value,
    name,
    description
) VALUES (
    10455,
    '33a92a9b-5d37-4eef-afcc-3e21243f4a6f',
    0,
    0,
    'Y',
    NOW(),
    100,
    NOW(),
    100,
    '1.0901.51.22',
    'Arrendamento mercantil financeiro de máquinas e equipamentos de construção',
    'Serviços financeiros, exceto bancos de investimento, serviços de seguros e previdência complementar'
); -- 1.0901.51.22 (normalized: 109015122)

INSERT INTO lbr_nbs (
    lbr_nbs_id,
    lbr_nbs_uu,
    ad_client_id,
    ad_org_id,
    isactive,
    created,
    createdby,
    updated,
    updatedby,
    value,
    name,
    description
) VALUES (
    10456,
    '6e780704-7983-459f-a0dd-5bc02f8de7b0',
    0,
    0,
    'Y',
    NOW(),
    100,
    NOW(),
    100,
    '1.0901.51.23',
    'Arrendamento mercantil financeiro de máquinas e equipamentos para escritórios, exceto computadores',
    'Serviços financeiros, exceto bancos de investimento, serviços de seguros e previdência complementar'
); -- 1.0901.51.23 (normalized: 109015123)

INSERT INTO lbr_nbs (
    lbr_nbs_id,
    lbr_nbs_uu,
    ad_client_id,
    ad_org_id,
    isactive,
    created,
    createdby,
    updated,
    updatedby,
    value,
    name,
    description
) VALUES (
    10457,
    'ead1ca90-7bb0-439e-8151-f8b1f70a28a2',
    0,
    0,
    'Y',
    NOW(),
    100,
    NOW(),
    100,
    '1.0901.51.24',
    'Arrendamento mercantil financeiro de computadores',
    'Serviços financeiros, exceto bancos de investimento, serviços de seguros e previdência complementar'
); -- 1.0901.51.24 (normalized: 109015124)

INSERT INTO lbr_nbs (
    lbr_nbs_id,
    lbr_nbs_uu,
    ad_client_id,
    ad_org_id,
    isactive,
    created,
    createdby,
    updated,
    updatedby,
    value,
    name,
    description
) VALUES (
    10458,
    '1141ad37-607b-46cb-88ca-ccb9a315ba3b',
    0,
    0,
    'Y',
    NOW(),
    100,
    NOW(),
    100,
    '1.0901.51.25',
    'Arrendamento mercantil financeiro de equipamentos de telecomunicação',
    'Serviços financeiros, exceto bancos de investimento, serviços de seguros e previdência complementar'
); -- 1.0901.51.25 (normalized: 109015125)

INSERT INTO lbr_nbs (
    lbr_nbs_id,
    lbr_nbs_uu,
    ad_client_id,
    ad_org_id,
    isactive,
    created,
    createdby,
    updated,
    updatedby,
    value,
    name,
    description
) VALUES (
    10459,
    '717f25c7-41ee-41bc-a2a0-13d72171db56',
    0,
    0,
    'Y',
    NOW(),
    100,
    NOW(),
    100,
    '1.0901.51.29',
    'Arrendamento mercantil financeiro de outras máquinas e equipamentos não classificado em subposições anteriores',
    'Serviços financeiros, exceto bancos de investimento, serviços de seguros e previdência complementar'
); -- 1.0901.51.29 (normalized: 109015129)

INSERT INTO lbr_nbs (
    lbr_nbs_id,
    lbr_nbs_uu,
    ad_client_id,
    ad_org_id,
    isactive,
    created,
    createdby,
    updated,
    updatedby,
    value,
    name,
    description
) VALUES (
    10460,
    '32547df3-83d2-4a8b-a979-2d4307753333',
    0,
    0,
    'Y',
    NOW(),
    100,
    NOW(),
    100,
    '1.0901.52',
    'Arrendamento mercantil financeiro de outras mercadorias',
    'Serviços financeiros, exceto bancos de investimento, serviços de seguros e previdência complementar'
); -- 1.0901.52 (normalized: 1090152)

INSERT INTO lbr_nbs (
    lbr_nbs_id,
    lbr_nbs_uu,
    ad_client_id,
    ad_org_id,
    isactive,
    created,
    createdby,
    updated,
    updatedby,
    value,
    name,
    description
) VALUES (
    10461,
    '90edadb4-12d0-41c4-acd8-d1964cb1e8d1',
    0,
    0,
    'Y',
    NOW(),
    100,
    NOW(),
    100,
    '1.0901.52.10',
    'Arrendamento mercantil financeiro de televisão e outros eletroeletrônicos domésticos, bem como seus acessórios',
    'Serviços financeiros, exceto bancos de investimento, serviços de seguros e previdência complementar'
); -- 1.0901.52.10 (normalized: 109015210)

INSERT INTO lbr_nbs (
    lbr_nbs_id,
    lbr_nbs_uu,
    ad_client_id,
    ad_org_id,
    isactive,
    created,
    createdby,
    updated,
    updatedby,
    value,
    name,
    description
) VALUES (
    10462,
    'ba03413c-ed8c-484a-8f13-7fe3abbf002d',
    0,
    0,
    'Y',
    NOW(),
    100,
    NOW(),
    100,
    '1.0901.52.20',
    'Arrendamento mercantil financeiro de mídias gravadas',
    'Serviços financeiros, exceto bancos de investimento, serviços de seguros e previdência complementar'
); -- 1.0901.52.20 (normalized: 109015220)

INSERT INTO lbr_nbs (
    lbr_nbs_id,
    lbr_nbs_uu,
    ad_client_id,
    ad_org_id,
    isactive,
    created,
    createdby,
    updated,
    updatedby,
    value,
    name,
    description
) VALUES (
    10463,
    '3bc60393-2d5e-4e26-ac08-88d3c9c554b1',
    0,
    0,
    'Y',
    NOW(),
    100,
    NOW(),
    100,
    '1.0901.52.30',
    'Arrendamento mercantil financeiro de móveis e eletrodomésticos',
    'Serviços financeiros, exceto bancos de investimento, serviços de seguros e previdência complementar'
); -- 1.0901.52.30 (normalized: 109015230)

INSERT INTO lbr_nbs (
    lbr_nbs_id,
    lbr_nbs_uu,
    ad_client_id,
    ad_org_id,
    isactive,
    created,
    createdby,
    updated,
    updatedby,
    value,
    name,
    description
) VALUES (
    10464,
    'ce0bc0d0-64cd-4e37-a6fe-9106ba28c8b2',
    0,
    0,
    'Y',
    NOW(),
    100,
    NOW(),
    100,
    '1.0901.52.40',
    'Arrendamento mercantil financeiro de equipamentos para diversão e lazer',
    'Serviços financeiros, exceto bancos de investimento, serviços de seguros e previdência complementar'
); -- 1.0901.52.40 (normalized: 109015240)

INSERT INTO lbr_nbs (
    lbr_nbs_id,
    lbr_nbs_uu,
    ad_client_id,
    ad_org_id,
    isactive,
    created,
    createdby,
    updated,
    updatedby,
    value,
    name,
    description
) VALUES (
    10465,
    'e0668aa8-4ccf-4d9a-ad00-0432bcc45bc8',
    0,
    0,
    'Y',
    NOW(),
    100,
    NOW(),
    100,
    '1.0901.52.50',
    'Arrendamento mercantil financeiro de artigos de cama, mesa e banho',
    'Serviços financeiros, exceto bancos de investimento, serviços de seguros e previdência complementar'
); -- 1.0901.52.50 (normalized: 109015250)

INSERT INTO lbr_nbs (
    lbr_nbs_id,
    lbr_nbs_uu,
    ad_client_id,
    ad_org_id,
    isactive,
    created,
    createdby,
    updated,
    updatedby,
    value,
    name,
    description
) VALUES (
    10466,
    'a3550eac-3fd8-4ce1-a9e1-d71290e0028a',
    0,
    0,
    'Y',
    NOW(),
    100,
    NOW(),
    100,
    '1.0901.52.90',
    'Arrendamento mercantil financeiro de outras mercadorias não classificado em subposições anteriores',
    'Serviços financeiros, exceto bancos de investimento, serviços de seguros e previdência complementar'
); -- 1.0901.52.90 (normalized: 109015290)

INSERT INTO lbr_nbs (
    lbr_nbs_id,
    lbr_nbs_uu,
    ad_client_id,
    ad_org_id,
    isactive,
    created,
    createdby,
    updated,
    updatedby,
    value,
    name,
    description
) VALUES (
    10467,
    '2fd56f43-7b0b-42be-842f-563747822925',
    0,
    0,
    'Y',
    NOW(),
    100,
    NOW(),
    100,
    '1.0901.90.00',
    'Serviços financeiros, exceto bancos de investimento, serviços de seguros e previdência complementar, não classificados em subposições anteriores',
    'Serviços financeiros, exceto bancos de investimento, serviços de seguros e previdência complementar'
); -- 1.0901.90.00 (normalized: 109019000)

INSERT INTO lbr_nbs (
    lbr_nbs_id,
    lbr_nbs_uu,
    ad_client_id,
    ad_org_id,
    isactive,
    created,
    createdby,
    updated,
    updatedby,
    value,
    name,
    description
) VALUES (
    10468,
    '264868f3-2dbf-49d5-9c2c-94100210878a',
    0,
    0,
    'Y',
    NOW(),
    100,
    NOW(),
    100,
    '1.0902',
    'Serviços de banco de investimento',
    ''
); -- 1.0902 (normalized: 10902)

INSERT INTO lbr_nbs (
    lbr_nbs_id,
    lbr_nbs_uu,
    ad_client_id,
    ad_org_id,
    isactive,
    created,
    createdby,
    updated,
    updatedby,
    value,
    name,
    description
) VALUES (
    10469,
    'd8d2811e-adc8-4818-9385-1c3d5aa5130f',
    0,
    0,
    'Y',
    NOW(),
    100,
    NOW(),
    100,
    '1.0902.10.00',
    'Serviços de valoração de ativos',
    'Serviços de banco de investimento'
); -- 1.0902.10.00 (normalized: 109021000)

INSERT INTO lbr_nbs (
    lbr_nbs_id,
    lbr_nbs_uu,
    ad_client_id,
    ad_org_id,
    isactive,
    created,
    createdby,
    updated,
    updatedby,
    value,
    name,
    description
) VALUES (
    10470,
    'ae7e5885-16e3-49f0-b3f1-191cd2180334',
    0,
    0,
    'Y',
    NOW(),
    100,
    NOW(),
    100,
    '1.0902.20.00',
    'Serviços de subscrição de valores mobiliários',
    'Serviços de banco de investimento'
); -- 1.0902.20.00 (normalized: 109022000)

INSERT INTO lbr_nbs (
    lbr_nbs_id,
    lbr_nbs_uu,
    ad_client_id,
    ad_org_id,
    isactive,
    created,
    createdby,
    updated,
    updatedby,
    value,
    name,
    description
) VALUES (
    10471,
    '7211d18e-6f39-4797-947f-61d42b3224b9',
    0,
    0,
    'Y',
    NOW(),
    100,
    NOW(),
    100,
    '1.0902.30.00',
    'Serviços de fusões e aquisições',
    'Serviços de banco de investimento'
); -- 1.0902.30.00 (normalized: 109023000)

INSERT INTO lbr_nbs (
    lbr_nbs_id,
    lbr_nbs_uu,
    ad_client_id,
    ad_org_id,
    isactive,
    created,
    createdby,
    updated,
    updatedby,
    value,
    name,
    description
) VALUES (
    10472,
    'c437e77a-7e45-44bd-8c51-73123f0dfe29',
    0,
    0,
    'Y',
    NOW(),
    100,
    NOW(),
    100,
    '1.0902.40.00',
    'Serviços de capital de risco e finanças corporativas',
    'Serviços de banco de investimento'
); -- 1.0902.40.00 (normalized: 109024000)

INSERT INTO lbr_nbs (
    lbr_nbs_id,
    lbr_nbs_uu,
    ad_client_id,
    ad_org_id,
    isactive,
    created,
    createdby,
    updated,
    updatedby,
    value,
    name,
    description
) VALUES (
    10473,
    '9e99d26f-8e24-4b37-90f2-44b880e3ba2a',
    0,
    0,
    'Y',
    NOW(),
    100,
    NOW(),
    100,
    '1.0902.90.00',
    'Serviços de banco de investimento não classificados em subposições anteriores',
    'Serviços de banco de investimento'
); -- 1.0902.90.00 (normalized: 109029000)

INSERT INTO lbr_nbs (
    lbr_nbs_id,
    lbr_nbs_uu,
    ad_client_id,
    ad_org_id,
    isactive,
    created,
    createdby,
    updated,
    updatedby,
    value,
    name,
    description
) VALUES (
    10474,
    'a452305a-eb1a-44ca-b632-d5d9cb9ae262',
    0,
    0,
    'Y',
    NOW(),
    100,
    NOW(),
    100,
    '1.0903',
    'Serviços de seguro e previdência complementar (excluídos os serviços de resseguro), exceto serviços de previdência social compulsória',
    ''
); -- 1.0903 (normalized: 10903)

INSERT INTO lbr_nbs (
    lbr_nbs_id,
    lbr_nbs_uu,
    ad_client_id,
    ad_org_id,
    isactive,
    created,
    createdby,
    updated,
    updatedby,
    value,
    name,
    description
) VALUES (
    10475,
    '4215e39f-cb3b-4e17-ae49-bace90fc248e',
    0,
    0,
    'Y',
    NOW(),
    100,
    NOW(),
    100,
    '1.0903.1',
    'Serviços de seguro de vida e de previdência complementar, excluídos os serviços de resseguro',
    'Serviços de seguro e previdência complementar (excluídos os serviços de resseguro), exceto serviços de previdência social compulsória'
); -- 1.0903.1 (normalized: 109031)

INSERT INTO lbr_nbs (
    lbr_nbs_id,
    lbr_nbs_uu,
    ad_client_id,
    ad_org_id,
    isactive,
    created,
    createdby,
    updated,
    updatedby,
    value,
    name,
    description
) VALUES (
    10476,
    '2eb5234d-9850-47d6-a284-534c60343414',
    0,
    0,
    'Y',
    NOW(),
    100,
    NOW(),
    100,
    '1.0903.11.00',
    'Serviços de seguro de vida',
    'Serviços de seguro e previdência complementar (excluídos os serviços de resseguro), exceto serviços de previdência social compulsória'
); -- 1.0903.11.00 (normalized: 109031100)

INSERT INTO lbr_nbs (
    lbr_nbs_id,
    lbr_nbs_uu,
    ad_client_id,
    ad_org_id,
    isactive,
    created,
    createdby,
    updated,
    updatedby,
    value,
    name,
    description
) VALUES (
    10477,
    'c73c2989-cedc-4909-b258-6624b2c2a740',
    0,
    0,
    'Y',
    NOW(),
    100,
    NOW(),
    100,
    '1.0903.12.00',
    'Serviços de previdência complementar aberta',
    'Serviços de seguro e previdência complementar (excluídos os serviços de resseguro), exceto serviços de previdência social compulsória'
); -- 1.0903.12.00 (normalized: 109031200)

INSERT INTO lbr_nbs (
    lbr_nbs_id,
    lbr_nbs_uu,
    ad_client_id,
    ad_org_id,
    isactive,
    created,
    createdby,
    updated,
    updatedby,
    value,
    name,
    description
) VALUES (
    10478,
    'bba0cc2a-2e83-4926-8750-f67e6a4ae086',
    0,
    0,
    'Y',
    NOW(),
    100,
    NOW(),
    100,
    '1.0903.13.00',
    'Serviços de previdência complementar fechada',
    'Serviços de seguro e previdência complementar (excluídos os serviços de resseguro), exceto serviços de previdência social compulsória'
); -- 1.0903.13.00 (normalized: 109031300)

INSERT INTO lbr_nbs (
    lbr_nbs_id,
    lbr_nbs_uu,
    ad_client_id,
    ad_org_id,
    isactive,
    created,
    createdby,
    updated,
    updatedby,
    value,
    name,
    description
) VALUES (
    10479,
    '442865ca-8bd0-4381-9da9-7e36fbbb1187',
    0,
    0,
    'Y',
    NOW(),
    100,
    NOW(),
    100,
    '1.0903.2',
    'Serviços de seguro saúde e de acidentes',
    'Serviços de seguro e previdência complementar (excluídos os serviços de resseguro), exceto serviços de previdência social compulsória'
); -- 1.0903.2 (normalized: 109032)

INSERT INTO lbr_nbs (
    lbr_nbs_id,
    lbr_nbs_uu,
    ad_client_id,
    ad_org_id,
    isactive,
    created,
    createdby,
    updated,
    updatedby,
    value,
    name,
    description
) VALUES (
    10480,
    '6fc69cbe-70e5-4fed-b688-ea2f33488387',
    0,
    0,
    'Y',
    NOW(),
    100,
    NOW(),
    100,
    '1.0903.21.00',
    'Serviços de seguro saúde',
    'Serviços de seguro e previdência complementar (excluídos os serviços de resseguro), exceto serviços de previdência social compulsória'
); -- 1.0903.21.00 (normalized: 109032100)

INSERT INTO lbr_nbs (
    lbr_nbs_id,
    lbr_nbs_uu,
    ad_client_id,
    ad_org_id,
    isactive,
    created,
    createdby,
    updated,
    updatedby,
    value,
    name,
    description
) VALUES (
    10481,
    '466e7142-18db-42c6-8549-965679bd32fb',
    0,
    0,
    'Y',
    NOW(),
    100,
    NOW(),
    100,
    '1.0903.22.00',
    'Serviços de seguro de acidentes',
    'Serviços de seguro e previdência complementar (excluídos os serviços de resseguro), exceto serviços de previdência social compulsória'
); -- 1.0903.22.00 (normalized: 109032200)

INSERT INTO lbr_nbs (
    lbr_nbs_id,
    lbr_nbs_uu,
    ad_client_id,
    ad_org_id,
    isactive,
    created,
    createdby,
    updated,
    updatedby,
    value,
    name,
    description
) VALUES (
    10482,
    'ef3f9674-53f8-4135-b985-a085df0f6be0',
    0,
    0,
    'Y',
    NOW(),
    100,
    NOW(),
    100,
    '1.0903.3',
    'Serviços de outros seguros, excluídos os serviços de resseguro',
    'Serviços de seguro e previdência complementar (excluídos os serviços de resseguro), exceto serviços de previdência social compulsória'
); -- 1.0903.3 (normalized: 109033)

INSERT INTO lbr_nbs (
    lbr_nbs_id,
    lbr_nbs_uu,
    ad_client_id,
    ad_org_id,
    isactive,
    created,
    createdby,
    updated,
    updatedby,
    value,
    name,
    description
) VALUES (
    10483,
    'b0dfc73b-1009-4e36-8d1c-3656e095f7de',
    0,
    0,
    'Y',
    NOW(),
    100,
    NOW(),
    100,
    '1.0903.31.00',
    'Serviços de seguro de veículos rodoviários',
    'Serviços de seguro e previdência complementar (excluídos os serviços de resseguro), exceto serviços de previdência social compulsória'
); -- 1.0903.31.00 (normalized: 109033100)

INSERT INTO lbr_nbs (
    lbr_nbs_id,
    lbr_nbs_uu,
    ad_client_id,
    ad_org_id,
    isactive,
    created,
    createdby,
    updated,
    updatedby,
    value,
    name,
    description
) VALUES (
    10484,
    '66b79d03-24af-4b00-ba5d-22bcefe2f48f',
    0,
    0,
    'Y',
    NOW(),
    100,
    NOW(),
    100,
    '1.0903.32.00',
    'Serviços de seguro de veículos e equipamentos para transporte ferroviário, aquaviário e aéreo',
    'Serviços de seguro e previdência complementar (excluídos os serviços de resseguro), exceto serviços de previdência social compulsória'
); -- 1.0903.32.00 (normalized: 109033200)

INSERT INTO lbr_nbs (
    lbr_nbs_id,
    lbr_nbs_uu,
    ad_client_id,
    ad_org_id,
    isactive,
    created,
    createdby,
    updated,
    updatedby,
    value,
    name,
    description
) VALUES (
    10485,
    'f4651847-6149-4e90-9899-89244645ddae',
    0,
    0,
    'Y',
    NOW(),
    100,
    NOW(),
    100,
    '1.0903.33.00',
    'Serviços de seguro de cargas',
    'Serviços de seguro e previdência complementar (excluídos os serviços de resseguro), exceto serviços de previdência social compulsória'
); -- 1.0903.33.00 (normalized: 109033300)

INSERT INTO lbr_nbs (
    lbr_nbs_id,
    lbr_nbs_uu,
    ad_client_id,
    ad_org_id,
    isactive,
    created,
    createdby,
    updated,
    updatedby,
    value,
    name,
    description
) VALUES (
    10486,
    'ba3d30a1-64d6-43e3-9c5f-b1b5269cdfe3',
    0,
    0,
    'Y',
    NOW(),
    100,
    NOW(),
    100,
    '1.0903.34.00',
    'Serviços de seguro de outras propriedades',
    'Serviços de seguro e previdência complementar (excluídos os serviços de resseguro), exceto serviços de previdência social compulsória'
); -- 1.0903.34.00 (normalized: 109033400)

INSERT INTO lbr_nbs (
    lbr_nbs_id,
    lbr_nbs_uu,
    ad_client_id,
    ad_org_id,
    isactive,
    created,
    createdby,
    updated,
    updatedby,
    value,
    name,
    description
) VALUES (
    10487,
    '97c156ce-a79a-4e6f-aec0-3677be8568d7',
    0,
    0,
    'Y',
    NOW(),
    100,
    NOW(),
    100,
    '1.0903.35.00',
    'Serviços de seguro por responsabilidade civil',
    'Serviços de seguro e previdência complementar (excluídos os serviços de resseguro), exceto serviços de previdência social compulsória'
); -- 1.0903.35.00 (normalized: 109033500)

INSERT INTO lbr_nbs (
    lbr_nbs_id,
    lbr_nbs_uu,
    ad_client_id,
    ad_org_id,
    isactive,
    created,
    createdby,
    updated,
    updatedby,
    value,
    name,
    description
) VALUES (
    10488,
    'a1173e27-2a35-4226-8a97-fc6a3b423a2a',
    0,
    0,
    'Y',
    NOW(),
    100,
    NOW(),
    100,
    '1.0903.36.00',
    'Serviços de seguro de crédito e de caução',
    'Serviços de seguro e previdência complementar (excluídos os serviços de resseguro), exceto serviços de previdência social compulsória'
); -- 1.0903.36.00 (normalized: 109033600)

INSERT INTO lbr_nbs (
    lbr_nbs_id,
    lbr_nbs_uu,
    ad_client_id,
    ad_org_id,
    isactive,
    created,
    createdby,
    updated,
    updatedby,
    value,
    name,
    description
) VALUES (
    10489,
    'c8f0ee90-ad1c-4289-9042-e1c1b1f26513',
    0,
    0,
    'Y',
    NOW(),
    100,
    NOW(),
    100,
    '1.0903.37.00',
    'Serviços de seguro de viagem',
    'Serviços de seguro e previdência complementar (excluídos os serviços de resseguro), exceto serviços de previdência social compulsória'
); -- 1.0903.37.00 (normalized: 109033700)

INSERT INTO lbr_nbs (
    lbr_nbs_id,
    lbr_nbs_uu,
    ad_client_id,
    ad_org_id,
    isactive,
    created,
    createdby,
    updated,
    updatedby,
    value,
    name,
    description
) VALUES (
    10490,
    'e6bbbe70-1931-400a-b444-f5a425cea90a',
    0,
    0,
    'Y',
    NOW(),
    100,
    NOW(),
    100,
    '1.0903.38.00',
    'Serviços de seguro rural',
    'Serviços de seguro e previdência complementar (excluídos os serviços de resseguro), exceto serviços de previdência social compulsória'
); -- 1.0903.38.00 (normalized: 109033800)

INSERT INTO lbr_nbs (
    lbr_nbs_id,
    lbr_nbs_uu,
    ad_client_id,
    ad_org_id,
    isactive,
    created,
    createdby,
    updated,
    updatedby,
    value,
    name,
    description
) VALUES (
    10491,
    '74ba7586-f427-4763-959c-1e6c70d269dd',
    0,
    0,
    'Y',
    NOW(),
    100,
    NOW(),
    100,
    '1.0903.39.00',
    'Serviços de outros seguros, excluídos os serviços de resseguro, não classificados em subposições anteriores',
    'Serviços de seguro e previdência complementar (excluídos os serviços de resseguro), exceto serviços de previdência social compulsória'
); -- 1.0903.39.00 (normalized: 109033900)

INSERT INTO lbr_nbs (
    lbr_nbs_id,
    lbr_nbs_uu,
    ad_client_id,
    ad_org_id,
    isactive,
    created,
    createdby,
    updated,
    updatedby,
    value,
    name,
    description
) VALUES (
    10492,
    '64321c6e-e3ba-48bd-bf08-b11e568a2b58',
    0,
    0,
    'Y',
    NOW(),
    100,
    NOW(),
    100,
    '1.0904',
    'Serviços de resseguro',
    ''
); -- 1.0904 (normalized: 10904)

INSERT INTO lbr_nbs (
    lbr_nbs_id,
    lbr_nbs_uu,
    ad_client_id,
    ad_org_id,
    isactive,
    created,
    createdby,
    updated,
    updatedby,
    value,
    name,
    description
) VALUES (
    10493,
    '72e29386-d302-4e45-ad04-5def2027fd35',
    0,
    0,
    'Y',
    NOW(),
    100,
    NOW(),
    100,
    '1.0904.10.00',
    'Serviços de resseguro de vida',
    'Serviços de resseguro'
); -- 1.0904.10.00 (normalized: 109041000)

INSERT INTO lbr_nbs (
    lbr_nbs_id,
    lbr_nbs_uu,
    ad_client_id,
    ad_org_id,
    isactive,
    created,
    createdby,
    updated,
    updatedby,
    value,
    name,
    description
) VALUES (
    10494,
    '2101a2dd-a8ca-4a4b-b8e5-52b230098660',
    0,
    0,
    'Y',
    NOW(),
    100,
    NOW(),
    100,
    '1.0904.2',
    'Serviços de resseguro saúde e de acidentes',
    'Serviços de resseguro'
); -- 1.0904.2 (normalized: 109042)

INSERT INTO lbr_nbs (
    lbr_nbs_id,
    lbr_nbs_uu,
    ad_client_id,
    ad_org_id,
    isactive,
    created,
    createdby,
    updated,
    updatedby,
    value,
    name,
    description
) VALUES (
    10495,
    'c9e8ba22-cf17-4e02-8ccd-314fe8ce3c07',
    0,
    0,
    'Y',
    NOW(),
    100,
    NOW(),
    100,
    '1.0904.21.00',
    'Serviços de resseguro saúde',
    'Serviços de resseguro'
); -- 1.0904.21.00 (normalized: 109042100)

INSERT INTO lbr_nbs (
    lbr_nbs_id,
    lbr_nbs_uu,
    ad_client_id,
    ad_org_id,
    isactive,
    created,
    createdby,
    updated,
    updatedby,
    value,
    name,
    description
) VALUES (
    10496,
    '30f1983f-395b-4882-9760-7d1d6bdef117',
    0,
    0,
    'Y',
    NOW(),
    100,
    NOW(),
    100,
    '1.0904.22.00',
    'Serviços de resseguro de acidentes',
    'Serviços de resseguro'
); -- 1.0904.22.00 (normalized: 109042200)

INSERT INTO lbr_nbs (
    lbr_nbs_id,
    lbr_nbs_uu,
    ad_client_id,
    ad_org_id,
    isactive,
    created,
    createdby,
    updated,
    updatedby,
    value,
    name,
    description
) VALUES (
    10497,
    'b77798bd-ead2-49a9-953e-b44c6ef4218d',
    0,
    0,
    'Y',
    NOW(),
    100,
    NOW(),
    100,
    '1.0904.3',
    'Serviços de outros resseguros',
    'Serviços de resseguro'
); -- 1.0904.3 (normalized: 109043)

INSERT INTO lbr_nbs (
    lbr_nbs_id,
    lbr_nbs_uu,
    ad_client_id,
    ad_org_id,
    isactive,
    created,
    createdby,
    updated,
    updatedby,
    value,
    name,
    description
) VALUES (
    10498,
    'ae899152-4bf2-4b15-abe6-f8970481d0f9',
    0,
    0,
    'Y',
    NOW(),
    100,
    NOW(),
    100,
    '1.0904.31.00',
    'Serviços de resseguro de veículos rodoviários',
    'Serviços de resseguro'
); -- 1.0904.31.00 (normalized: 109043100)

INSERT INTO lbr_nbs (
    lbr_nbs_id,
    lbr_nbs_uu,
    ad_client_id,
    ad_org_id,
    isactive,
    created,
    createdby,
    updated,
    updatedby,
    value,
    name,
    description
) VALUES (
    10499,
    'f926282c-7185-471a-ae6a-fbca4a64a37b',
    0,
    0,
    'Y',
    NOW(),
    100,
    NOW(),
    100,
    '1.0904.32.00',
    'Serviços de resseguro de veículos e equipamentos para transporte ferroviário, aquaviário e aéreo',
    'Serviços de resseguro'
); -- 1.0904.32.00 (normalized: 109043200)

INSERT INTO lbr_nbs (
    lbr_nbs_id,
    lbr_nbs_uu,
    ad_client_id,
    ad_org_id,
    isactive,
    created,
    createdby,
    updated,
    updatedby,
    value,
    name,
    description
) VALUES (
    10500,
    '3dfcec34-bc43-42eb-8e09-63e4d82acbcb',
    0,
    0,
    'Y',
    NOW(),
    100,
    NOW(),
    100,
    '1.0904.33.00',
    'Serviços de resseguro de cargas',
    'Serviços de resseguro'
); -- 1.0904.33.00 (normalized: 109043300)

INSERT INTO lbr_nbs (
    lbr_nbs_id,
    lbr_nbs_uu,
    ad_client_id,
    ad_org_id,
    isactive,
    created,
    createdby,
    updated,
    updatedby,
    value,
    name,
    description
) VALUES (
    10501,
    'c900f173-8960-41ec-9879-35514ee35a32',
    0,
    0,
    'Y',
    NOW(),
    100,
    NOW(),
    100,
    '1.0904.34.00',
    'Serviços de resseguro de outras propriedades',
    'Serviços de resseguro'
); -- 1.0904.34.00 (normalized: 109043400)

INSERT INTO lbr_nbs (
    lbr_nbs_id,
    lbr_nbs_uu,
    ad_client_id,
    ad_org_id,
    isactive,
    created,
    createdby,
    updated,
    updatedby,
    value,
    name,
    description
) VALUES (
    10502,
    '4560e249-7882-4057-a9d3-dfda100cbe4d',
    0,
    0,
    'Y',
    NOW(),
    100,
    NOW(),
    100,
    '1.0904.35.00',
    'Serviços de resseguro de responsabilidade civil',
    'Serviços de resseguro'
); -- 1.0904.35.00 (normalized: 109043500)

INSERT INTO lbr_nbs (
    lbr_nbs_id,
    lbr_nbs_uu,
    ad_client_id,
    ad_org_id,
    isactive,
    created,
    createdby,
    updated,
    updatedby,
    value,
    name,
    description
) VALUES (
    10503,
    '024fe615-7d49-4b7d-8896-befb51d6ab4d',
    0,
    0,
    'Y',
    NOW(),
    100,
    NOW(),
    100,
    '1.0904.36.00',
    'Serviços de resseguro de crédito e caução',
    'Serviços de resseguro'
); -- 1.0904.36.00 (normalized: 109043600)

INSERT INTO lbr_nbs (
    lbr_nbs_id,
    lbr_nbs_uu,
    ad_client_id,
    ad_org_id,
    isactive,
    created,
    createdby,
    updated,
    updatedby,
    value,
    name,
    description
) VALUES (
    10504,
    '598e4f98-78ef-45cd-a438-95e87cbfac1a',
    0,
    0,
    'Y',
    NOW(),
    100,
    NOW(),
    100,
    '1.0904.37.00',
    'Serviços de resseguro rural',
    'Serviços de resseguro'
); -- 1.0904.37.00 (normalized: 109043700)

INSERT INTO lbr_nbs (
    lbr_nbs_id,
    lbr_nbs_uu,
    ad_client_id,
    ad_org_id,
    isactive,
    created,
    createdby,
    updated,
    updatedby,
    value,
    name,
    description
) VALUES (
    10505,
    '7c25baa0-6607-4790-83a7-e377bd12181b',
    0,
    0,
    'Y',
    NOW(),
    100,
    NOW(),
    100,
    '1.0904.39.00',
    'Serviços de outros resseguros não classificados em subposições anteriores',
    'Serviços de resseguro'
); -- 1.0904.39.00 (normalized: 109043900)

INSERT INTO lbr_nbs (
    lbr_nbs_id,
    lbr_nbs_uu,
    ad_client_id,
    ad_org_id,
    isactive,
    created,
    createdby,
    updated,
    updatedby,
    value,
    name,
    description
) VALUES (
    10506,
    '88f4050c-24dd-4fd0-8ad5-0670a5d948a4',
    0,
    0,
    'Y',
    NOW(),
    100,
    NOW(),
    100,
    '1.0905',
    'Serviços auxiliares aos serviços financeiros, exceto os relacionados a seguros e previdência complementar',
    ''
); -- 1.0905 (normalized: 10905)

INSERT INTO lbr_nbs (
    lbr_nbs_id,
    lbr_nbs_uu,
    ad_client_id,
    ad_org_id,
    isactive,
    created,
    createdby,
    updated,
    updatedby,
    value,
    name,
    description
) VALUES (
    10507,
    '131ada28-747b-4c7b-9b7b-d116765ae14f',
    0,
    0,
    'Y',
    NOW(),
    100,
    NOW(),
    100,
    '1.0905.1',
    'Serviços de corretagem de títulos, derivativos e commodities',
    'Serviços auxiliares aos serviços financeiros, exceto os relacionados a seguros e previdência complementar'
); -- 1.0905.1 (normalized: 109051)

INSERT INTO lbr_nbs (
    lbr_nbs_id,
    lbr_nbs_uu,
    ad_client_id,
    ad_org_id,
    isactive,
    created,
    createdby,
    updated,
    updatedby,
    value,
    name,
    description
) VALUES (
    10508,
    'cf45abcd-4180-47a9-8dca-9f0304ae0aea',
    0,
    0,
    'Y',
    NOW(),
    100,
    NOW(),
    100,
    '1.0905.11.00',
    'Serviços de corretagem de títulos',
    'Serviços auxiliares aos serviços financeiros, exceto os relacionados a seguros e previdência complementar'
); -- 1.0905.11.00 (normalized: 109051100)

INSERT INTO lbr_nbs (
    lbr_nbs_id,
    lbr_nbs_uu,
    ad_client_id,
    ad_org_id,
    isactive,
    created,
    createdby,
    updated,
    updatedby,
    value,
    name,
    description
) VALUES (
    10509,
    '1cf97330-26bc-4150-9a21-bdc0bf537ca8',
    0,
    0,
    'Y',
    NOW(),
    100,
    NOW(),
    100,
    '1.0905.12.00',
    'Serviços de corretagem de derivativos e commodities',
    'Serviços auxiliares aos serviços financeiros, exceto os relacionados a seguros e previdência complementar'
); -- 1.0905.12.00 (normalized: 109051200)

INSERT INTO lbr_nbs (
    lbr_nbs_id,
    lbr_nbs_uu,
    ad_client_id,
    ad_org_id,
    isactive,
    created,
    createdby,
    updated,
    updatedby,
    value,
    name,
    description
) VALUES (
    10510,
    '8a005cb1-63f7-4698-854d-4739ad446053',
    0,
    0,
    'Y',
    NOW(),
    100,
    NOW(),
    100,
    '1.0905.13.00',
    'Serviços de compensação de transações financeiras, inclusive com ativos financeiros (clearinghouse)',
    'Serviços auxiliares aos serviços financeiros, exceto os relacionados a seguros e previdência complementar'
); -- 1.0905.13.00 (normalized: 109051300)

INSERT INTO lbr_nbs (
    lbr_nbs_id,
    lbr_nbs_uu,
    ad_client_id,
    ad_org_id,
    isactive,
    created,
    createdby,
    updated,
    updatedby,
    value,
    name,
    description
) VALUES (
    10511,
    '5abc01ea-9f72-40a6-ac39-b509767e1982',
    0,
    0,
    'Y',
    NOW(),
    100,
    NOW(),
    100,
    '1.0905.2',
    'Serviços de gestão e administração de carteiras de ativos, fundos e trust',
    'Serviços auxiliares aos serviços financeiros, exceto os relacionados a seguros e previdência complementar'
); -- 1.0905.2 (normalized: 109052)

INSERT INTO lbr_nbs (
    lbr_nbs_id,
    lbr_nbs_uu,
    ad_client_id,
    ad_org_id,
    isactive,
    created,
    createdby,
    updated,
    updatedby,
    value,
    name,
    description
) VALUES (
    10512,
    '58bf22b0-036e-459e-b914-f85c51325500',
    0,
    0,
    'Y',
    NOW(),
    100,
    NOW(),
    100,
    '1.0905.21.00',
    'Serviços de gestão e administração de carteiras de ativos, exceto fundos de pensão',
    'Serviços auxiliares aos serviços financeiros, exceto os relacionados a seguros e previdência complementar'
); -- 1.0905.21.00 (normalized: 109052100)

INSERT INTO lbr_nbs (
    lbr_nbs_id,
    lbr_nbs_uu,
    ad_client_id,
    ad_org_id,
    isactive,
    created,
    createdby,
    updated,
    updatedby,
    value,
    name,
    description
) VALUES (
    10513,
    '34e39a46-8393-4406-a69a-9ae88f46ec82',
    0,
    0,
    'Y',
    NOW(),
    100,
    NOW(),
    100,
    '1.0905.22.00',
    'Serviços de administração fundos de investimento e fundos de pensão',
    'Serviços auxiliares aos serviços financeiros, exceto os relacionados a seguros e previdência complementar'
); -- 1.0905.22.00 (normalized: 109052200)

INSERT INTO lbr_nbs (
    lbr_nbs_id,
    lbr_nbs_uu,
    ad_client_id,
    ad_org_id,
    isactive,
    created,
    createdby,
    updated,
    updatedby,
    value,
    name,
    description
) VALUES (
    10514,
    '4ef4904c-1b1e-4fb8-b5ac-057c630f7890',
    0,
    0,
    'Y',
    NOW(),
    100,
    NOW(),
    100,
    '1.0905.23.00',
    'Serviços de gestão e administração de trust',
    'Serviços auxiliares aos serviços financeiros, exceto os relacionados a seguros e previdência complementar'
); -- 1.0905.23.00 (normalized: 109052300)

INSERT INTO lbr_nbs (
    lbr_nbs_id,
    lbr_nbs_uu,
    ad_client_id,
    ad_org_id,
    isactive,
    created,
    createdby,
    updated,
    updatedby,
    value,
    name,
    description
) VALUES (
    10515,
    '0fec7722-127e-4532-988b-a3fb5bbcbc06',
    0,
    0,
    'Y',
    NOW(),
    100,
    NOW(),
    100,
    '1.0905.30.00',
    'Serviços de guarda e custódia',
    'Serviços auxiliares aos serviços financeiros, exceto os relacionados a seguros e previdência complementar'
); -- 1.0905.30.00 (normalized: 109053000)

INSERT INTO lbr_nbs (
    lbr_nbs_id,
    lbr_nbs_uu,
    ad_client_id,
    ad_org_id,
    isactive,
    created,
    createdby,
    updated,
    updatedby,
    value,
    name,
    description
) VALUES (
    10516,
    '2378d381-5c45-4d57-9103-bffa4d64482f',
    0,
    0,
    'Y',
    NOW(),
    100,
    NOW(),
    100,
    '1.0905.40.00',
    'Serviços relacionados à administração de mercados financeiros',
    'Serviços auxiliares aos serviços financeiros, exceto os relacionados a seguros e previdência complementar'
); -- 1.0905.40.00 (normalized: 109054000)

INSERT INTO lbr_nbs (
    lbr_nbs_id,
    lbr_nbs_uu,
    ad_client_id,
    ad_org_id,
    isactive,
    created,
    createdby,
    updated,
    updatedby,
    value,
    name,
    description
) VALUES (
    10517,
    '827facbe-f460-4743-bc02-26348979136e',
    0,
    0,
    'Y',
    NOW(),
    100,
    NOW(),
    100,
    '1.0905.50.00',
    'Serviços de consultoria financeira',
    'Serviços auxiliares aos serviços financeiros, exceto os relacionados a seguros e previdência complementar'
); -- 1.0905.50.00 (normalized: 109055000)

INSERT INTO lbr_nbs (
    lbr_nbs_id,
    lbr_nbs_uu,
    ad_client_id,
    ad_org_id,
    isactive,
    created,
    createdby,
    updated,
    updatedby,
    value,
    name,
    description
) VALUES (
    10518,
    '104ab1c2-99e5-4f8d-af32-c8c49a96c1d1',
    0,
    0,
    'Y',
    NOW(),
    100,
    NOW(),
    100,
    '1.0905.60.00',
    'Serviços de câmbio',
    'Serviços auxiliares aos serviços financeiros, exceto os relacionados a seguros e previdência complementar'
); -- 1.0905.60.00 (normalized: 109056000)

INSERT INTO lbr_nbs (
    lbr_nbs_id,
    lbr_nbs_uu,
    ad_client_id,
    ad_org_id,
    isactive,
    created,
    createdby,
    updated,
    updatedby,
    value,
    name,
    description
) VALUES (
    10519,
    '4cd9868b-4aa5-4af2-a246-5dccadc703ec',
    0,
    0,
    'Y',
    NOW(),
    100,
    NOW(),
    100,
    '1.0905.70.00',
    'Serviços de classificação de risco (rating)',
    'Serviços auxiliares aos serviços financeiros, exceto os relacionados a seguros e previdência complementar'
); -- 1.0905.70.00 (normalized: 109057000)

INSERT INTO lbr_nbs (
    lbr_nbs_id,
    lbr_nbs_uu,
    ad_client_id,
    ad_org_id,
    isactive,
    created,
    createdby,
    updated,
    updatedby,
    value,
    name,
    description
) VALUES (
    10520,
    '07466549-e5a7-41ac-a2c2-01cfdc8ce22a',
    0,
    0,
    'Y',
    NOW(),
    100,
    NOW(),
    100,
    '1.0905.80.00',
    'Serviços fiduciários',
    'Serviços auxiliares aos serviços financeiros, exceto os relacionados a seguros e previdência complementar'
); -- 1.0905.80.00 (normalized: 109058000)

INSERT INTO lbr_nbs (
    lbr_nbs_id,
    lbr_nbs_uu,
    ad_client_id,
    ad_org_id,
    isactive,
    created,
    createdby,
    updated,
    updatedby,
    value,
    name,
    description
) VALUES (
    10521,
    'd84cdbd9-e6ce-482f-ad09-4c4d8b054c38',
    0,
    0,
    'Y',
    NOW(),
    100,
    NOW(),
    100,
    '1.0905.90.00',
    'Serviços auxiliares aos serviços financeiros não classificados em subposições anteriores',
    'Serviços auxiliares aos serviços financeiros, exceto os relacionados a seguros e previdência complementar'
); -- 1.0905.90.00 (normalized: 109059000)

INSERT INTO lbr_nbs (
    lbr_nbs_id,
    lbr_nbs_uu,
    ad_client_id,
    ad_org_id,
    isactive,
    created,
    createdby,
    updated,
    updatedby,
    value,
    name,
    description
) VALUES (
    10522,
    '45b1d31d-199f-42c1-b923-af497e628b73',
    0,
    0,
    'Y',
    NOW(),
    100,
    NOW(),
    100,
    '1.0906',
    'Serviços auxiliares a seguros, resseguros e previdência complementar',
    ''
); -- 1.0906 (normalized: 10906)

INSERT INTO lbr_nbs (
    lbr_nbs_id,
    lbr_nbs_uu,
    ad_client_id,
    ad_org_id,
    isactive,
    created,
    createdby,
    updated,
    updatedby,
    value,
    name,
    description
) VALUES (
    10523,
    '535a600c-0cb2-4e6f-8ec8-a72fd5682293',
    0,
    0,
    'Y',
    NOW(),
    100,
    NOW(),
    100,
    '1.0906.1',
    'Serviços de corretagem e agenciamento de seguros, resseguros e previdência complementar',
    'Serviços auxiliares a seguros, resseguros e previdência complementar'
); -- 1.0906.1 (normalized: 109061)

INSERT INTO lbr_nbs (
    lbr_nbs_id,
    lbr_nbs_uu,
    ad_client_id,
    ad_org_id,
    isactive,
    created,
    createdby,
    updated,
    updatedby,
    value,
    name,
    description
) VALUES (
    10524,
    '7a39fc53-a29d-4e8b-82fd-dca5c3b63aca',
    0,
    0,
    'Y',
    NOW(),
    100,
    NOW(),
    100,
    '1.0906.11.00',
    'Serviços de agenciamento e corretagem de seguros, resseguros e previdência complementar, exceto de seguros saúde',
    'Serviços auxiliares a seguros, resseguros e previdência complementar'
); -- 1.0906.11.00 (normalized: 109061100)

INSERT INTO lbr_nbs (
    lbr_nbs_id,
    lbr_nbs_uu,
    ad_client_id,
    ad_org_id,
    isactive,
    created,
    createdby,
    updated,
    updatedby,
    value,
    name,
    description
) VALUES (
    10525,
    '96747c20-261e-48db-a5ec-7628afb6850a',
    0,
    0,
    'Y',
    NOW(),
    100,
    NOW(),
    100,
    '1.0906.12.00',
    'Serviços de corretagem de seguros saúde',
    'Serviços auxiliares a seguros, resseguros e previdência complementar'
); -- 1.0906.12.00 (normalized: 109061200)

INSERT INTO lbr_nbs (
    lbr_nbs_id,
    lbr_nbs_uu,
    ad_client_id,
    ad_org_id,
    isactive,
    created,
    createdby,
    updated,
    updatedby,
    value,
    name,
    description
) VALUES (
    10526,
    'f6753b2c-72f9-4958-919b-6366a4f974b2',
    0,
    0,
    'Y',
    NOW(),
    100,
    NOW(),
    100,
    '1.0906.20.00',
    'Serviços de perícia e avaliação de seguros e resseguros',
    'Serviços auxiliares a seguros, resseguros e previdência complementar'
); -- 1.0906.20.00 (normalized: 109062000)

INSERT INTO lbr_nbs (
    lbr_nbs_id,
    lbr_nbs_uu,
    ad_client_id,
    ad_org_id,
    isactive,
    created,
    createdby,
    updated,
    updatedby,
    value,
    name,
    description
) VALUES (
    10527,
    '43d5386e-be97-4b55-8f72-c82b4053e35b',
    0,
    0,
    'Y',
    NOW(),
    100,
    NOW(),
    100,
    '1.0906.30.00',
    'Serviços atuariais',
    'Serviços auxiliares a seguros, resseguros e previdência complementar'
); -- 1.0906.30.00 (normalized: 109063000)

INSERT INTO lbr_nbs (
    lbr_nbs_id,
    lbr_nbs_uu,
    ad_client_id,
    ad_org_id,
    isactive,
    created,
    createdby,
    updated,
    updatedby,
    value,
    name,
    description
) VALUES (
    10528,
    '0673a6c4-090e-4b8a-8d56-528c4c37f9f3',
    0,
    0,
    'Y',
    NOW(),
    100,
    NOW(),
    100,
    '1.0906.40.00',
    'Serviços de gestão de fundos de previdência complementar',
    'Serviços auxiliares a seguros, resseguros e previdência complementar'
); -- 1.0906.40.00 (normalized: 109064000)

INSERT INTO lbr_nbs (
    lbr_nbs_id,
    lbr_nbs_uu,
    ad_client_id,
    ad_org_id,
    isactive,
    created,
    createdby,
    updated,
    updatedby,
    value,
    name,
    description
) VALUES (
    10529,
    'a78555b6-a319-433a-9714-7c9d58f7d905',
    0,
    0,
    'Y',
    NOW(),
    100,
    NOW(),
    100,
    '1.0906.90.00',
    'Serviços auxiliares a seguros, resseguros e previdência complementar não classificados em subposições anteriores',
    'Serviços auxiliares a seguros, resseguros e previdência complementar'
); -- 1.0906.90.00 (normalized: 109069000)

INSERT INTO lbr_nbs (
    lbr_nbs_id,
    lbr_nbs_uu,
    ad_client_id,
    ad_org_id,
    isactive,
    created,
    createdby,
    updated,
    updatedby,
    value,
    name,
    description
) VALUES (
    10530,
    '46c0c8db-c667-4ab1-867d-363476513ba0',
    0,
    0,
    'Y',
    NOW(),
    100,
    NOW(),
    100,
    '1.0907.00.00',
    'Serviços de seguro de recebíveis',
    'Serviços auxiliares a seguros, resseguros e previdência complementar'
); -- 1.0907.00.00 (normalized: 109070000)

INSERT INTO lbr_nbs (
    lbr_nbs_id,
    lbr_nbs_uu,
    ad_client_id,
    ad_org_id,
    isactive,
    created,
    createdby,
    updated,
    updatedby,
    value,
    name,
    description
) VALUES (
    10531,
    'c2643bc9-0433-493f-815c-efdc281074fa',
    0,
    0,
    'Y',
    NOW(),
    100,
    NOW(),
    100,
    '1.0908.00.00',
    'Fomento comercial (factoring)',
    'Serviços auxiliares a seguros, resseguros e previdência complementar'
); -- 1.0908.00.00 (normalized: 109080000)

INSERT INTO lbr_nbs (
    lbr_nbs_id,
    lbr_nbs_uu,
    ad_client_id,
    ad_org_id,
    isactive,
    created,
    createdby,
    updated,
    updatedby,
    value,
    name,
    description
) VALUES (
    10532,
    '5fcce0a0-6640-4d66-8444-72360eaecc59',
    0,
    0,
    'Y',
    NOW(),
    100,
    NOW(),
    100,
    '1.0909',
    'Serviços de holding de ativos financeiros',
    ''
); -- 1.0909 (normalized: 10909)

INSERT INTO lbr_nbs (
    lbr_nbs_id,
    lbr_nbs_uu,
    ad_client_id,
    ad_org_id,
    isactive,
    created,
    createdby,
    updated,
    updatedby,
    value,
    name,
    description
) VALUES (
    10533,
    'c17515df-7583-4972-ada0-6b25b80a28d5',
    0,
    0,
    'Y',
    NOW(),
    100,
    NOW(),
    100,
    '1.0909.10.00',
    'Serviços de holding de patrimônio de empresas subsidiárias',
    'Serviços de holding de ativos financeiros'
); -- 1.0909.10.00 (normalized: 109091000)

INSERT INTO lbr_nbs (
    lbr_nbs_id,
    lbr_nbs_uu,
    ad_client_id,
    ad_org_id,
    isactive,
    created,
    createdby,
    updated,
    updatedby,
    value,
    name,
    description
) VALUES (
    10534,
    '7f365282-d908-41cd-bf4b-ba773a46a522',
    0,
    0,
    'Y',
    NOW(),
    100,
    NOW(),
    100,
    '1.0909.20.00',
    'Serviços de holding de valores mobiliários e outros ativos financeiros e fundos e entidades financeiras similares',
    'Serviços de holding de ativos financeiros'
); -- 1.0909.20.00 (normalized: 109092000)

INSERT INTO lbr_nbs (
    lbr_nbs_id,
    lbr_nbs_uu,
    ad_client_id,
    ad_org_id,
    isactive,
    created,
    createdby,
    updated,
    updatedby,
    value,
    name,
    description
) VALUES (
    10535,
    'd66a1dcf-ece1-4561-b3f8-1ec5e69523f8',
    0,
    0,
    'Y',
    NOW(),
    100,
    NOW(),
    100,
    '1.0910',
    'Serviços de planos privados de assistência à saúde e serviços relacionados',
    ''
); -- 1.0910 (normalized: 10910)

INSERT INTO lbr_nbs (
    lbr_nbs_id,
    lbr_nbs_uu,
    ad_client_id,
    ad_org_id,
    isactive,
    created,
    createdby,
    updated,
    updatedby,
    value,
    name,
    description
) VALUES (
    10536,
    'cc210a4c-039c-4822-b1be-d2eb715fd65d',
    0,
    0,
    'Y',
    NOW(),
    100,
    NOW(),
    100,
    '1.0910.10.00',
    'Serviços de planos privados de assistência à saúde',
    'Serviços de planos privados de assistência à saúde e serviços relacionados'
); -- 1.0910.10.00 (normalized: 109101000)

INSERT INTO lbr_nbs (
    lbr_nbs_id,
    lbr_nbs_uu,
    ad_client_id,
    ad_org_id,
    isactive,
    created,
    createdby,
    updated,
    updatedby,
    value,
    name,
    description
) VALUES (
    10537,
    '8279f546-3848-4554-a7e6-5dbff4864db6',
    0,
    0,
    'Y',
    NOW(),
    100,
    NOW(),
    100,
    '1.0910.20.00',
    'Serviços de corretagem de planos privados de assistência à saúde',
    'Serviços de planos privados de assistência à saúde e serviços relacionados'
); -- 1.0910.20.00 (normalized: 109102000)

INSERT INTO lbr_nbs (
    lbr_nbs_id,
    lbr_nbs_uu,
    ad_client_id,
    ad_org_id,
    isactive,
    created,
    createdby,
    updated,
    updatedby,
    value,
    name,
    description
) VALUES (
    10538,
    'baa99132-0e57-46a2-938b-b2fbeeb39c34',
    0,
    0,
    'Y',
    NOW(),
    100,
    NOW(),
    100,
    '1.0910.90.00',
    'Serviços de planos privados de assistência à saúde e serviços relacionados não classificados em subposições anteriores',
    'Serviços de planos privados de assistência à saúde e serviços relacionados'
); -- 1.0910.90.00 (normalized: 109109000)

INSERT INTO lbr_nbs (
    lbr_nbs_id,
    lbr_nbs_uu,
    ad_client_id,
    ad_org_id,
    isactive,
    created,
    createdby,
    updated,
    updatedby,
    value,
    name,
    description
) VALUES (
    10539,
    '376c171e-21f5-4f50-a720-80c3cd9e599f',
    0,
    0,
    'Y',
    NOW(),
    100,
    NOW(),
    100,
    '1.0911.00.00',
    'Serviços financeiros e serviços relacionados não classificados em posições anteriores',
    'Serviços de planos privados de assistência à saúde e serviços relacionados'
); -- 1.0911.00.00 (normalized: 109110000)

INSERT INTO lbr_nbs (
    lbr_nbs_id,
    lbr_nbs_uu,
    ad_client_id,
    ad_org_id,
    isactive,
    created,
    createdby,
    updated,
    updatedby,
    value,
    name,
    description
) VALUES (
    10540,
    '92d4a457-2717-4256-877d-f7f3acd431ef',
    0,
    0,
    'Y',
    NOW(),
    100,
    NOW(),
    100,
    '1.1001',
    'Serviços imobiliários sob comissão ou contrato',
    ''
); -- 1.1001 (normalized: 11001)

INSERT INTO lbr_nbs (
    lbr_nbs_id,
    lbr_nbs_uu,
    ad_client_id,
    ad_org_id,
    isactive,
    created,
    createdby,
    updated,
    updatedby,
    value,
    name,
    description
) VALUES (
    10541,
    '673e72cf-11ff-455e-b765-9a331c294c65',
    0,
    0,
    'Y',
    NOW(),
    100,
    NOW(),
    100,
    '1.1001.1',
    'Serviços de administração e locação de imóveis',
    'Serviços imobiliários sob comissão ou contrato'
); -- 1.1001.1 (normalized: 110011)

INSERT INTO lbr_nbs (
    lbr_nbs_id,
    lbr_nbs_uu,
    ad_client_id,
    ad_org_id,
    isactive,
    created,
    createdby,
    updated,
    updatedby,
    value,
    name,
    description
) VALUES (
    10542,
    '5f04fe36-1de8-4875-bc75-aaefc3ed33b9',
    0,
    0,
    'Y',
    NOW(),
    100,
    NOW(),
    100,
    '1.1001.11.00',
    'Serviços de administração e locação de imóveis residenciais',
    'Serviços imobiliários sob comissão ou contrato'
); -- 1.1001.11.00 (normalized: 110011100)

INSERT INTO lbr_nbs (
    lbr_nbs_id,
    lbr_nbs_uu,
    ad_client_id,
    ad_org_id,
    isactive,
    created,
    createdby,
    updated,
    updatedby,
    value,
    name,
    description
) VALUES (
    10543,
    'd6bdf11a-b0fb-46b7-a0ef-9f6340370aa7',
    0,
    0,
    'Y',
    NOW(),
    100,
    NOW(),
    100,
    '1.1001.12',
    'Serviços de administração e locação de imóveis não residenciais',
    'Serviços imobiliários sob comissão ou contrato'
); -- 1.1001.12 (normalized: 1100112)

INSERT INTO lbr_nbs (
    lbr_nbs_id,
    lbr_nbs_uu,
    ad_client_id,
    ad_org_id,
    isactive,
    created,
    createdby,
    updated,
    updatedby,
    value,
    name,
    description
) VALUES (
    10544,
    'df5ea8cd-12fd-4df9-ba2f-3006db93a9aa',
    0,
    0,
    'Y',
    NOW(),
    100,
    NOW(),
    100,
    '1.1001.12.10',
    'Serviços de administração e locação, sublocação, arrendamento, direito de passagem ou permissão de uso, compartilhado ou não, de ferrovia, rodovia, postes, cabos, dutos e condutos de qualquer natureza',
    'Serviços imobiliários sob comissão ou contrato'
); -- 1.1001.12.10 (normalized: 110011210)

INSERT INTO lbr_nbs (
    lbr_nbs_id,
    lbr_nbs_uu,
    ad_client_id,
    ad_org_id,
    isactive,
    created,
    createdby,
    updated,
    updatedby,
    value,
    name,
    description
) VALUES (
    10545,
    'e458700a-b6a1-4587-a1a3-68895bec1e2e',
    0,
    0,
    'Y',
    NOW(),
    100,
    NOW(),
    100,
    '1.1001.12.90',
    'Serviços de administração e locação de outros imóveis não residenciais',
    'Serviços imobiliários sob comissão ou contrato'
); -- 1.1001.12.90 (normalized: 110011290)

INSERT INTO lbr_nbs (
    lbr_nbs_id,
    lbr_nbs_uu,
    ad_client_id,
    ad_org_id,
    isactive,
    created,
    createdby,
    updated,
    updatedby,
    value,
    name,
    description
) VALUES (
    10546,
    'cabf981a-4b37-4005-8761-f185bb114d76',
    0,
    0,
    'Y',
    NOW(),
    100,
    NOW(),
    100,
    '1.1001.2',
    'Serviços de intermediação na compra e venda de imóveis',
    'Serviços imobiliários sob comissão ou contrato'
); -- 1.1001.2 (normalized: 110012)

INSERT INTO lbr_nbs (
    lbr_nbs_id,
    lbr_nbs_uu,
    ad_client_id,
    ad_org_id,
    isactive,
    created,
    createdby,
    updated,
    updatedby,
    value,
    name,
    description
) VALUES (
    10547,
    'abd15ea1-7d04-4d60-9833-c0008b29102e',
    0,
    0,
    'Y',
    NOW(),
    100,
    NOW(),
    100,
    '1.1001.21.00',
    'Serviços de intermediação na compra e venda de imóveis residenciais',
    'Serviços imobiliários sob comissão ou contrato'
); -- 1.1001.21.00 (normalized: 110012100)

INSERT INTO lbr_nbs (
    lbr_nbs_id,
    lbr_nbs_uu,
    ad_client_id,
    ad_org_id,
    isactive,
    created,
    createdby,
    updated,
    updatedby,
    value,
    name,
    description
) VALUES (
    10548,
    '34c8143e-a547-4a4d-adb9-1fad5b39b2ab',
    0,
    0,
    'Y',
    NOW(),
    100,
    NOW(),
    100,
    '1.1001.22.00',
    'Serviços de intermediação na compra e venda de imóveis não residenciais',
    'Serviços imobiliários sob comissão ou contrato'
); -- 1.1001.22.00 (normalized: 110012200)

INSERT INTO lbr_nbs (
    lbr_nbs_id,
    lbr_nbs_uu,
    ad_client_id,
    ad_org_id,
    isactive,
    created,
    createdby,
    updated,
    updatedby,
    value,
    name,
    description
) VALUES (
    10549,
    'cb17f80d-722e-4afc-a51b-807f9714accd',
    0,
    0,
    'Y',
    NOW(),
    100,
    NOW(),
    100,
    '1.1001.30.00',
    'Serviços de avaliação de imóveis',
    'Serviços imobiliários sob comissão ou contrato'
); -- 1.1001.30.00 (normalized: 110013000)

INSERT INTO lbr_nbs (
    lbr_nbs_id,
    lbr_nbs_uu,
    ad_client_id,
    ad_org_id,
    isactive,
    created,
    createdby,
    updated,
    updatedby,
    value,
    name,
    description
) VALUES (
    10550,
    'cde09d0b-d6aa-4fb0-91a4-87ff830286c3',
    0,
    0,
    'Y',
    NOW(),
    100,
    NOW(),
    100,
    '1.1001.40.00',
    'Serviços de consultoria imobiliária',
    'Serviços imobiliários sob comissão ou contrato'
); -- 1.1001.40.00 (normalized: 110014000)

INSERT INTO lbr_nbs (
    lbr_nbs_id,
    lbr_nbs_uu,
    ad_client_id,
    ad_org_id,
    isactive,
    created,
    createdby,
    updated,
    updatedby,
    value,
    name,
    description
) VALUES (
    10551,
    'ca3427f4-afb1-420e-bacf-213770b94aef',
    0,
    0,
    'Y',
    NOW(),
    100,
    NOW(),
    100,
    '1.1001.50.00',
    'Serviços de assessoria de gestão condominial (condomínios, edifícios residenciais e mistos)',
    'Serviços imobiliários sob comissão ou contrato'
); -- 1.1001.50.00 (normalized: 110015000)

INSERT INTO lbr_nbs (
    lbr_nbs_id,
    lbr_nbs_uu,
    ad_client_id,
    ad_org_id,
    isactive,
    created,
    createdby,
    updated,
    updatedby,
    value,
    name,
    description
) VALUES (
    10552,
    '5045dfdf-8c3c-4254-a68a-a0d6379220d5',
    0,
    0,
    'Y',
    NOW(),
    100,
    NOW(),
    100,
    '1.1001.90.00',
    'Serviços imobiliários não classificados em subposições anteriores',
    'Serviços imobiliários sob comissão ou contrato'
); -- 1.1001.90.00 (normalized: 110019000)

INSERT INTO lbr_nbs (
    lbr_nbs_id,
    lbr_nbs_uu,
    ad_client_id,
    ad_org_id,
    isactive,
    created,
    createdby,
    updated,
    updatedby,
    value,
    name,
    description
) VALUES (
    10553,
    '9d4ac050-2007-45c9-ae44-96392ba6294a',
    0,
    0,
    'Y',
    NOW(),
    100,
    NOW(),
    100,
    '1.1002',
    'Locação de imóveis',
    ''
); -- 1.1002 (normalized: 11002)

INSERT INTO lbr_nbs (
    lbr_nbs_id,
    lbr_nbs_uu,
    ad_client_id,
    ad_org_id,
    isactive,
    created,
    createdby,
    updated,
    updatedby,
    value,
    name,
    description
) VALUES (
    10554,
    '70833552-112c-4c3f-be72-2378e8271a7d',
    0,
    0,
    'Y',
    NOW(),
    100,
    NOW(),
    100,
    '1.1002.10.00',
    'Locação de imóveis residenciais',
    'Locação de imóveis'
); -- 1.1002.10.00 (normalized: 110021000)

INSERT INTO lbr_nbs (
    lbr_nbs_id,
    lbr_nbs_uu,
    ad_client_id,
    ad_org_id,
    isactive,
    created,
    createdby,
    updated,
    updatedby,
    value,
    name,
    description
) VALUES (
    10555,
    '2c9694e0-4a3f-4c2d-9e37-cc26c43228bb',
    0,
    0,
    'Y',
    NOW(),
    100,
    NOW(),
    100,
    '1.1002.20.00',
    'Locação de imóveis não residenciais',
    'Locação de imóveis'
); -- 1.1002.20.00 (normalized: 110022000)

INSERT INTO lbr_nbs (
    lbr_nbs_id,
    lbr_nbs_uu,
    ad_client_id,
    ad_org_id,
    isactive,
    created,
    createdby,
    updated,
    updatedby,
    value,
    name,
    description
) VALUES (
    10556,
    'ff1e98d6-e25d-4dc9-8889-8cea96c664b0',
    0,
    0,
    'Y',
    NOW(),
    100,
    NOW(),
    100,
    '1.1101',
    'Arrendamento mercantil operacional ou locação de máquinas e equipamentos, sem operador',
    ''
); -- 1.1101 (normalized: 11101)

INSERT INTO lbr_nbs (
    lbr_nbs_id,
    lbr_nbs_uu,
    ad_client_id,
    ad_org_id,
    isactive,
    created,
    createdby,
    updated,
    updatedby,
    value,
    name,
    description
) VALUES (
    10557,
    '47b70e5d-3d79-4f6b-b7df-ce1df288b787',
    0,
    0,
    'Y',
    NOW(),
    100,
    NOW(),
    100,
    '1.1101.1',
    'Arrendamento mercantil operacional ou locação de equipamentos de transporte, sem operador',
    'Arrendamento mercantil operacional ou locação de máquinas e equipamentos, sem operador'
); -- 1.1101.1 (normalized: 111011)

INSERT INTO lbr_nbs (
    lbr_nbs_id,
    lbr_nbs_uu,
    ad_client_id,
    ad_org_id,
    isactive,
    created,
    createdby,
    updated,
    updatedby,
    value,
    name,
    description
) VALUES (
    10558,
    'e9e8b7bb-608c-4a0a-8453-10c2aa6a3520',
    0,
    0,
    'Y',
    NOW(),
    100,
    NOW(),
    100,
    '1.1101.11.00',
    'Arrendamento mercantil operacional ou locação de veículos rodoviários automotores para o transporte de até oito passageiros, sem operador',
    'Arrendamento mercantil operacional ou locação de máquinas e equipamentos, sem operador'
); -- 1.1101.11.00 (normalized: 111011100)

INSERT INTO lbr_nbs (
    lbr_nbs_id,
    lbr_nbs_uu,
    ad_client_id,
    ad_org_id,
    isactive,
    created,
    createdby,
    updated,
    updatedby,
    value,
    name,
    description
) VALUES (
    10559,
    '95348c21-b9ab-4b87-87ca-504e16104651',
    0,
    0,
    'Y',
    NOW(),
    100,
    NOW(),
    100,
    '1.1101.12.00',
    'Arrendamento mercantil operacional ou locação de veículos rodoviários automotores para o transporte de cargas, sem operador',
    'Arrendamento mercantil operacional ou locação de máquinas e equipamentos, sem operador'
); -- 1.1101.12.00 (normalized: 111011200)

INSERT INTO lbr_nbs (
    lbr_nbs_id,
    lbr_nbs_uu,
    ad_client_id,
    ad_org_id,
    isactive,
    created,
    createdby,
    updated,
    updatedby,
    value,
    name,
    description
) VALUES (
    10560,
    'fcabfdeb-9c38-460a-9b99-9107602362fe',
    0,
    0,
    'Y',
    NOW(),
    100,
    NOW(),
    100,
    '1.1101.13.00',
    'Arrendamento mercantil operacional ou locação de veículos e equipamentos de transporte ferroviário, sem operador',
    'Arrendamento mercantil operacional ou locação de máquinas e equipamentos, sem operador'
); -- 1.1101.13.00 (normalized: 111011300)

INSERT INTO lbr_nbs (
    lbr_nbs_id,
    lbr_nbs_uu,
    ad_client_id,
    ad_org_id,
    isactive,
    created,
    createdby,
    updated,
    updatedby,
    value,
    name,
    description
) VALUES (
    10561,
    'ed2e1ab2-f10f-4f07-ab9f-19fb65e0d722',
    0,
    0,
    'Y',
    NOW(),
    100,
    NOW(),
    100,
    '1.1101.14.00',
    'Arrendamento mercantil operacional ou locação de outros equipamentos de transporte terrestre, inclusive de veículos de uso misto, sem operador',
    'Arrendamento mercantil operacional ou locação de máquinas e equipamentos, sem operador'
); -- 1.1101.14.00 (normalized: 111011400)

INSERT INTO lbr_nbs (
    lbr_nbs_id,
    lbr_nbs_uu,
    ad_client_id,
    ad_org_id,
    isactive,
    created,
    createdby,
    updated,
    updatedby,
    value,
    name,
    description
) VALUES (
    10562,
    '1b27ba25-40af-4f35-ac88-d7a1c1d53278',
    0,
    0,
    'Y',
    NOW(),
    100,
    NOW(),
    100,
    '1.1101.15.00',
    'Arrendamento mercantil operacional ou locação de navios e outras embarcações, sem tripulação',
    'Arrendamento mercantil operacional ou locação de máquinas e equipamentos, sem operador'
); -- 1.1101.15.00 (normalized: 111011500)

INSERT INTO lbr_nbs (
    lbr_nbs_id,
    lbr_nbs_uu,
    ad_client_id,
    ad_org_id,
    isactive,
    created,
    createdby,
    updated,
    updatedby,
    value,
    name,
    description
) VALUES (
    10563,
    'd3ea6d54-7f65-45b9-8d05-4d4ca429c7ad',
    0,
    0,
    'Y',
    NOW(),
    100,
    NOW(),
    100,
    '1.1101.16.00',
    'Arrendamento mercantil operacional ou locação de aeronaves, sem tripulação',
    'Arrendamento mercantil operacional ou locação de máquinas e equipamentos, sem operador'
); -- 1.1101.16.00 (normalized: 111011600)

INSERT INTO lbr_nbs (
    lbr_nbs_id,
    lbr_nbs_uu,
    ad_client_id,
    ad_org_id,
    isactive,
    created,
    createdby,
    updated,
    updatedby,
    value,
    name,
    description
) VALUES (
    10564,
    '8a9d93bd-a711-472e-915a-5b1d642c90eb',
    0,
    0,
    'Y',
    NOW(),
    100,
    NOW(),
    100,
    '1.1101.17.00',
    'Arrendamento mercantil operacional ou locação de contêineres',
    'Arrendamento mercantil operacional ou locação de máquinas e equipamentos, sem operador'
); -- 1.1101.17.00 (normalized: 111011700)

INSERT INTO lbr_nbs (
    lbr_nbs_id,
    lbr_nbs_uu,
    ad_client_id,
    ad_org_id,
    isactive,
    created,
    createdby,
    updated,
    updatedby,
    value,
    name,
    description
) VALUES (
    10565,
    '9cce5135-7c2d-45c9-a74a-d2b918c4fe11',
    0,
    0,
    'Y',
    NOW(),
    100,
    NOW(),
    100,
    '1.1101.20.00',
    'Arrendamento mercantil operacional ou locação de máquinas e equipamentos agrícolas, sem operador',
    'Arrendamento mercantil operacional ou locação de máquinas e equipamentos, sem operador'
); -- 1.1101.20.00 (normalized: 111012000)

INSERT INTO lbr_nbs (
    lbr_nbs_id,
    lbr_nbs_uu,
    ad_client_id,
    ad_org_id,
    isactive,
    created,
    createdby,
    updated,
    updatedby,
    value,
    name,
    description
) VALUES (
    10566,
    'c4115b20-42b7-4423-9502-4563629b7898',
    0,
    0,
    'Y',
    NOW(),
    100,
    NOW(),
    100,
    '1.1101.30.00',
    'Arrendamento mercantil operacional ou locação de máquinas e equipamentos de construção, sem operador',
    'Arrendamento mercantil operacional ou locação de máquinas e equipamentos, sem operador'
); -- 1.1101.30.00 (normalized: 111013000)

INSERT INTO lbr_nbs (
    lbr_nbs_id,
    lbr_nbs_uu,
    ad_client_id,
    ad_org_id,
    isactive,
    created,
    createdby,
    updated,
    updatedby,
    value,
    name,
    description
) VALUES (
    10567,
    '77357723-39d9-4e05-8282-22a06e852cb4',
    0,
    0,
    'Y',
    NOW(),
    100,
    NOW(),
    100,
    '1.1101.40.00',
    'Arrendamento mercantil operacional ou locação de máquinas e equipamentos para escritórios, exceto computadores, sem operador',
    'Arrendamento mercantil operacional ou locação de máquinas e equipamentos, sem operador'
); -- 1.1101.40.00 (normalized: 111014000)

INSERT INTO lbr_nbs (
    lbr_nbs_id,
    lbr_nbs_uu,
    ad_client_id,
    ad_org_id,
    isactive,
    created,
    createdby,
    updated,
    updatedby,
    value,
    name,
    description
) VALUES (
    10568,
    '71dea358-d94e-4d8d-be5c-c5d710c48ce9',
    0,
    0,
    'Y',
    NOW(),
    100,
    NOW(),
    100,
    '1.1101.50.00',
    'Arrendamento mercantil operacional ou locação de computadores, sem operador',
    'Arrendamento mercantil operacional ou locação de máquinas e equipamentos, sem operador'
); -- 1.1101.50.00 (normalized: 111015000)

INSERT INTO lbr_nbs (
    lbr_nbs_id,
    lbr_nbs_uu,
    ad_client_id,
    ad_org_id,
    isactive,
    created,
    createdby,
    updated,
    updatedby,
    value,
    name,
    description
) VALUES (
    10569,
    'c0557f2a-3780-4cc2-94cd-0c24e7c47653',
    0,
    0,
    'Y',
    NOW(),
    100,
    NOW(),
    100,
    '1.1101.60.00',
    'Arrendamento mercantil operacional ou locação de equipamentos de telecomunicação, sem operador',
    'Arrendamento mercantil operacional ou locação de máquinas e equipamentos, sem operador'
); -- 1.1101.60.00 (normalized: 111016000)

INSERT INTO lbr_nbs (
    lbr_nbs_id,
    lbr_nbs_uu,
    ad_client_id,
    ad_org_id,
    isactive,
    created,
    createdby,
    updated,
    updatedby,
    value,
    name,
    description
) VALUES (
    10570,
    '729aa04b-04b4-4632-9803-fd3c0f771ba7',
    0,
    0,
    'Y',
    NOW(),
    100,
    NOW(),
    100,
    '1.1101.90.00',
    'Arrendamento mercantil operacional ou locação de máquinas e equipamentos, sem operador, não classificado em subposições anteriores',
    'Arrendamento mercantil operacional ou locação de máquinas e equipamentos, sem operador'
); -- 1.1101.90.00 (normalized: 111019000)

INSERT INTO lbr_nbs (
    lbr_nbs_id,
    lbr_nbs_uu,
    ad_client_id,
    ad_org_id,
    isactive,
    created,
    createdby,
    updated,
    updatedby,
    value,
    name,
    description
) VALUES (
    10571,
    '9d70d39e-f4d0-40c1-b355-fec753e8b6fd',
    0,
    0,
    'Y',
    NOW(),
    100,
    NOW(),
    100,
    '1.1102',
    'Arrendamento mercantil operacional ou locação de outras mercadorias',
    ''
); -- 1.1102 (normalized: 11102)

INSERT INTO lbr_nbs (
    lbr_nbs_id,
    lbr_nbs_uu,
    ad_client_id,
    ad_org_id,
    isactive,
    created,
    createdby,
    updated,
    updatedby,
    value,
    name,
    description
) VALUES (
    10572,
    'aaf2ca0a-5f31-445f-a791-ea3462d9a863',
    0,
    0,
    'Y',
    NOW(),
    100,
    NOW(),
    100,
    '1.1102.10.00',
    'Arrendamento mercantil operacional ou locação de televisão e outros eletroeletrônicos, bem como seus acessórios',
    'Arrendamento mercantil operacional ou locação de outras mercadorias'
); -- 1.1102.10.00 (normalized: 111021000)

INSERT INTO lbr_nbs (
    lbr_nbs_id,
    lbr_nbs_uu,
    ad_client_id,
    ad_org_id,
    isactive,
    created,
    createdby,
    updated,
    updatedby,
    value,
    name,
    description
) VALUES (
    10573,
    'b07aee02-4d4a-4643-8eed-14994cf1154f',
    0,
    0,
    'Y',
    NOW(),
    100,
    NOW(),
    100,
    '1.1102.20.00',
    'Arrendamento mercantil operacional ou locação de mídias gravadas',
    'Arrendamento mercantil operacional ou locação de outras mercadorias'
); -- 1.1102.20.00 (normalized: 111022000)

INSERT INTO lbr_nbs (
    lbr_nbs_id,
    lbr_nbs_uu,
    ad_client_id,
    ad_org_id,
    isactive,
    created,
    createdby,
    updated,
    updatedby,
    value,
    name,
    description
) VALUES (
    10574,
    '6b1b2e53-94de-4d7b-b22e-9316ddc77346',
    0,
    0,
    'Y',
    NOW(),
    100,
    NOW(),
    100,
    '1.1102.30.00',
    'Arrendamento mercantil operacional ou locação de móveis e eletrodomésticos',
    'Arrendamento mercantil operacional ou locação de outras mercadorias'
); -- 1.1102.30.00 (normalized: 111023000)

INSERT INTO lbr_nbs (
    lbr_nbs_id,
    lbr_nbs_uu,
    ad_client_id,
    ad_org_id,
    isactive,
    created,
    createdby,
    updated,
    updatedby,
    value,
    name,
    description
) VALUES (
    10575,
    'd11c6fc1-90d7-426e-befd-4567267add33',
    0,
    0,
    'Y',
    NOW(),
    100,
    NOW(),
    100,
    '1.1102.40.00',
    'Arrendamento mercantil operacional ou locação de equipamentos para diversão e lazer',
    'Arrendamento mercantil operacional ou locação de outras mercadorias'
); -- 1.1102.40.00 (normalized: 111024000)

INSERT INTO lbr_nbs (
    lbr_nbs_id,
    lbr_nbs_uu,
    ad_client_id,
    ad_org_id,
    isactive,
    created,
    createdby,
    updated,
    updatedby,
    value,
    name,
    description
) VALUES (
    10576,
    '4e6bc42a-8ee6-4d06-b28c-e6ed1ae42956',
    0,
    0,
    'Y',
    NOW(),
    100,
    NOW(),
    100,
    '1.1102.50.00',
    'Arrendamento mercantil operacional ou locação de artigos de cama, mesa e banho',
    'Arrendamento mercantil operacional ou locação de outras mercadorias'
); -- 1.1102.50.00 (normalized: 111025000)

INSERT INTO lbr_nbs (
    lbr_nbs_id,
    lbr_nbs_uu,
    ad_client_id,
    ad_org_id,
    isactive,
    created,
    createdby,
    updated,
    updatedby,
    value,
    name,
    description
) VALUES (
    10577,
    '4d2d31a2-4bec-4068-9bfe-6c27594681f5',
    0,
    0,
    'Y',
    NOW(),
    100,
    NOW(),
    100,
    '1.1102.60.00',
    'Arrendamento mercantil operacional ou locação de roupas e calçados',
    'Arrendamento mercantil operacional ou locação de outras mercadorias'
); -- 1.1102.60.00 (normalized: 111026000)

INSERT INTO lbr_nbs (
    lbr_nbs_id,
    lbr_nbs_uu,
    ad_client_id,
    ad_org_id,
    isactive,
    created,
    createdby,
    updated,
    updatedby,
    value,
    name,
    description
) VALUES (
    10578,
    '8a8ff226-104b-499e-8d36-577243cda7f3',
    0,
    0,
    'Y',
    NOW(),
    100,
    NOW(),
    100,
    '1.1102.90.00',
    'Arrendamento mercantil operacional ou locação de outras mercadorias não classificado em subposições anteriores',
    'Arrendamento mercantil operacional ou locação de outras mercadorias'
); -- 1.1102.90.00 (normalized: 111029000)

INSERT INTO lbr_nbs (
    lbr_nbs_id,
    lbr_nbs_uu,
    ad_client_id,
    ad_org_id,
    isactive,
    created,
    createdby,
    updated,
    updatedby,
    value,
    name,
    description
) VALUES (
    10579,
    '90ab4021-ea29-43db-b058-ee7fbcd3c219',
    0,
    0,
    'Y',
    NOW(),
    100,
    NOW(),
    100,
    '1.1103',
    'Licenciamento de direitos de autor e de direitos conexos',
    ''
); -- 1.1103 (normalized: 11103)

INSERT INTO lbr_nbs (
    lbr_nbs_id,
    lbr_nbs_uu,
    ad_client_id,
    ad_org_id,
    isactive,
    created,
    createdby,
    updated,
    updatedby,
    value,
    name,
    description
) VALUES (
    10580,
    'd47854b5-8957-4a34-9c90-e5285ea588d2',
    0,
    0,
    'Y',
    NOW(),
    100,
    NOW(),
    100,
    '1.1103.10.00',
    'Licenciamento de direitos de obras literárias',
    'Licenciamento de direitos de autor e de direitos conexos'
); -- 1.1103.10.00 (normalized: 111031000)

INSERT INTO lbr_nbs (
    lbr_nbs_id,
    lbr_nbs_uu,
    ad_client_id,
    ad_org_id,
    isactive,
    created,
    createdby,
    updated,
    updatedby,
    value,
    name,
    description
) VALUES (
    10581,
    '33d90858-2dd1-46d7-97a1-b7867aa1f52c',
    0,
    0,
    'Y',
    NOW(),
    100,
    NOW(),
    100,
    '1.1103.2',
    'Licenciamento de direitos sobre programas de computador (software) e bancos de dados',
    'Licenciamento de direitos de autor e de direitos conexos'
); -- 1.1103.2 (normalized: 111032)

INSERT INTO lbr_nbs (
    lbr_nbs_id,
    lbr_nbs_uu,
    ad_client_id,
    ad_org_id,
    isactive,
    created,
    createdby,
    updated,
    updatedby,
    value,
    name,
    description
) VALUES (
    10582,
    '02b69d91-34ec-435d-9541-3d508b6802fb',
    0,
    0,
    'Y',
    NOW(),
    100,
    NOW(),
    100,
    '1.1103.21.00',
    'Licenciamento de direitos de produção, distribuição ou comercialização de programas de computador (software)',
    'Licenciamento de direitos de autor e de direitos conexos'
); -- 1.1103.21.00 (normalized: 111032100)

INSERT INTO lbr_nbs (
    lbr_nbs_id,
    lbr_nbs_uu,
    ad_client_id,
    ad_org_id,
    isactive,
    created,
    createdby,
    updated,
    updatedby,
    value,
    name,
    description
) VALUES (
    10583,
    '35111f73-31fb-4920-90c4-4d9407960b82',
    0,
    0,
    'Y',
    NOW(),
    100,
    NOW(),
    100,
    '1.1103.22.00',
    'Licenciamento de direitos de uso de programas de computador (software)',
    'Licenciamento de direitos de autor e de direitos conexos'
); -- 1.1103.22.00 (normalized: 111032200)

INSERT INTO lbr_nbs (
    lbr_nbs_id,
    lbr_nbs_uu,
    ad_client_id,
    ad_org_id,
    isactive,
    created,
    createdby,
    updated,
    updatedby,
    value,
    name,
    description
) VALUES (
    10584,
    '98cf155e-eabb-4272-8a30-d00f736af784',
    0,
    0,
    'Y',
    NOW(),
    100,
    NOW(),
    100,
    '1.1103.23.00',
    'Licenciamento de direitos sobre bancos de dados',
    'Licenciamento de direitos de autor e de direitos conexos'
); -- 1.1103.23.00 (normalized: 111032300)

INSERT INTO lbr_nbs (
    lbr_nbs_id,
    lbr_nbs_uu,
    ad_client_id,
    ad_org_id,
    isactive,
    created,
    createdby,
    updated,
    updatedby,
    value,
    name,
    description
) VALUES (
    10585,
    '1d755c4c-ceac-4ce6-a87b-beb1635df179',
    0,
    0,
    'Y',
    NOW(),
    100,
    NOW(),
    100,
    '1.1103.29.00',
    'Licenciamento de direitos sobre programas de computador (software) e bancos de dados não classificado em subposições anteriores',
    'Licenciamento de direitos de autor e de direitos conexos'
); -- 1.1103.29.00 (normalized: 111032900)

INSERT INTO lbr_nbs (
    lbr_nbs_id,
    lbr_nbs_uu,
    ad_client_id,
    ad_org_id,
    isactive,
    created,
    createdby,
    updated,
    updatedby,
    value,
    name,
    description
) VALUES (
    10586,
    '5de27921-5139-4bf8-bec4-f50f9b8b0265',
    0,
    0,
    'Y',
    NOW(),
    100,
    NOW(),
    100,
    '1.1103.3',
    'Licenciamento de direitos de obras audiovisuais',
    'Licenciamento de direitos de autor e de direitos conexos'
); -- 1.1103.3 (normalized: 111033)

INSERT INTO lbr_nbs (
    lbr_nbs_id,
    lbr_nbs_uu,
    ad_client_id,
    ad_org_id,
    isactive,
    created,
    createdby,
    updated,
    updatedby,
    value,
    name,
    description
) VALUES (
    10587,
    '5e1beb13-fa81-48d1-890e-1f7d0d260800',
    0,
    0,
    'Y',
    NOW(),
    100,
    NOW(),
    100,
    '1.1103.31.00',
    'Licenciamento de direitos de autor de obras cinematográficas',
    'Licenciamento de direitos de autor e de direitos conexos'
); -- 1.1103.31.00 (normalized: 111033100)

INSERT INTO lbr_nbs (
    lbr_nbs_id,
    lbr_nbs_uu,
    ad_client_id,
    ad_org_id,
    isactive,
    created,
    createdby,
    updated,
    updatedby,
    value,
    name,
    description
) VALUES (
    10588,
    'a77bb363-1df5-4823-9a93-6cd6f253e8a3',
    0,
    0,
    'Y',
    NOW(),
    100,
    NOW(),
    100,
    '1.1103.32.00',
    'Licenciamento de direitos de autor de obras jornalísticas',
    'Licenciamento de direitos de autor e de direitos conexos'
); -- 1.1103.32.00 (normalized: 111033200)

INSERT INTO lbr_nbs (
    lbr_nbs_id,
    lbr_nbs_uu,
    ad_client_id,
    ad_org_id,
    isactive,
    created,
    createdby,
    updated,
    updatedby,
    value,
    name,
    description
) VALUES (
    10589,
    '8ae2da02-0652-464e-9552-72fe1cab2306',
    0,
    0,
    'Y',
    NOW(),
    100,
    NOW(),
    100,
    '1.1103.33.00',
    'Licenciamento de direitos de autor de obras publicitárias',
    'Licenciamento de direitos de autor e de direitos conexos'
); -- 1.1103.33.00 (normalized: 111033300)

INSERT INTO lbr_nbs (
    lbr_nbs_id,
    lbr_nbs_uu,
    ad_client_id,
    ad_org_id,
    isactive,
    created,
    createdby,
    updated,
    updatedby,
    value,
    name,
    description
) VALUES (
    10590,
    '0ca8fbba-f23a-4881-ab35-7546d0bd5cb3',
    0,
    0,
    'Y',
    NOW(),
    100,
    NOW(),
    100,
    '1.1103.34.00',
    'Licenciamento de direitos conexos de artistas intérpretes ou executantes em obras audiovisuais',
    'Licenciamento de direitos de autor e de direitos conexos'
); -- 1.1103.34.00 (normalized: 111033400)

INSERT INTO lbr_nbs (
    lbr_nbs_id,
    lbr_nbs_uu,
    ad_client_id,
    ad_org_id,
    isactive,
    created,
    createdby,
    updated,
    updatedby,
    value,
    name,
    description
) VALUES (
    10591,
    '6bc7a862-e281-4038-bf60-b01ad499bdee',
    0,
    0,
    'Y',
    NOW(),
    100,
    NOW(),
    100,
    '1.1103.35.00',
    'Licenciamento de direitos conexos de produtores de obras audiovisuais',
    'Licenciamento de direitos de autor e de direitos conexos'
); -- 1.1103.35.00 (normalized: 111033500)

INSERT INTO lbr_nbs (
    lbr_nbs_id,
    lbr_nbs_uu,
    ad_client_id,
    ad_org_id,
    isactive,
    created,
    createdby,
    updated,
    updatedby,
    value,
    name,
    description
) VALUES (
    10592,
    '90078f4d-fadc-4712-b156-a42ba1d8ae07',
    0,
    0,
    'Y',
    NOW(),
    100,
    NOW(),
    100,
    '1.1103.36',
    'Licenciamento de direitos de obras audiovisuais destinadas à televisão',
    'Licenciamento de direitos de autor e de direitos conexos'
); -- 1.1103.36 (normalized: 1110336)

INSERT INTO lbr_nbs (
    lbr_nbs_id,
    lbr_nbs_uu,
    ad_client_id,
    ad_org_id,
    isactive,
    created,
    createdby,
    updated,
    updatedby,
    value,
    name,
    description
) VALUES (
    10593,
    '98440324-d95c-4223-ab09-c3542ef3f4ec',
    0,
    0,
    'Y',
    NOW(),
    100,
    NOW(),
    100,
    '1.1103.36.10',
    'Licenciamento de direitos de obras audiovisuais sobre transmissões de eventos esportivos',
    'Licenciamento de direitos de autor e de direitos conexos'
); -- 1.1103.36.10 (normalized: 111033610)

INSERT INTO lbr_nbs (
    lbr_nbs_id,
    lbr_nbs_uu,
    ad_client_id,
    ad_org_id,
    isactive,
    created,
    createdby,
    updated,
    updatedby,
    value,
    name,
    description
) VALUES (
    10594,
    '16ee7340-a014-40af-9d83-b53874f320de',
    0,
    0,
    'Y',
    NOW(),
    100,
    NOW(),
    100,
    '1.1103.36.20',
    'Licenciamento de direitos de obras audiovisuais sobre transmissões de programas televisivos',
    'Licenciamento de direitos de autor e de direitos conexos'
); -- 1.1103.36.20 (normalized: 111033620)

INSERT INTO lbr_nbs (
    lbr_nbs_id,
    lbr_nbs_uu,
    ad_client_id,
    ad_org_id,
    isactive,
    created,
    createdby,
    updated,
    updatedby,
    value,
    name,
    description
) VALUES (
    10595,
    '17b20fa1-a78f-495d-874c-606c00a931a7',
    0,
    0,
    'Y',
    NOW(),
    100,
    NOW(),
    100,
    '1.1103.36.90',
    'Licenciamento de direitos de obras audiovisuais sobre outras transmissões televisivas',
    'Licenciamento de direitos de autor e de direitos conexos'
); -- 1.1103.36.90 (normalized: 111033690)

INSERT INTO lbr_nbs (
    lbr_nbs_id,
    lbr_nbs_uu,
    ad_client_id,
    ad_org_id,
    isactive,
    created,
    createdby,
    updated,
    updatedby,
    value,
    name,
    description
) VALUES (
    10596,
    'a617fe93-2d39-4835-aef1-72209a5f442d',
    0,
    0,
    'Y',
    NOW(),
    100,
    NOW(),
    100,
    '1.1103.39.00',
    'Licenciamento de direitos de obras audiovisuais não classificado em subposições anteriores',
    'Licenciamento de direitos de autor e de direitos conexos'
); -- 1.1103.39.00 (normalized: 111033900)

INSERT INTO lbr_nbs (
    lbr_nbs_id,
    lbr_nbs_uu,
    ad_client_id,
    ad_org_id,
    isactive,
    created,
    createdby,
    updated,
    updatedby,
    value,
    name,
    description
) VALUES (
    10597,
    '91777062-e68f-497c-8302-990cb88ef4cf',
    0,
    0,
    'Y',
    NOW(),
    100,
    NOW(),
    100,
    '1.1103.4',
    'Licenciamento de direitos de obras musicais e de fonogramas',
    'Licenciamento de direitos de autor e de direitos conexos'
); -- 1.1103.4 (normalized: 111034)

INSERT INTO lbr_nbs (
    lbr_nbs_id,
    lbr_nbs_uu,
    ad_client_id,
    ad_org_id,
    isactive,
    created,
    createdby,
    updated,
    updatedby,
    value,
    name,
    description
) VALUES (
    10598,
    '6a40b871-93e5-4be4-b508-8afe1c49cbdf',
    0,
    0,
    'Y',
    NOW(),
    100,
    NOW(),
    100,
    '1.1103.41.00',
    'Licenciamento de direitos de autor de obras musicais ou literomusicais',
    'Licenciamento de direitos de autor e de direitos conexos'
); -- 1.1103.41.00 (normalized: 111034100)

INSERT INTO lbr_nbs (
    lbr_nbs_id,
    lbr_nbs_uu,
    ad_client_id,
    ad_org_id,
    isactive,
    created,
    createdby,
    updated,
    updatedby,
    value,
    name,
    description
) VALUES (
    10599,
    '4abd1dd3-35bb-4ab6-8c71-48b325d05423',
    0,
    0,
    'Y',
    NOW(),
    100,
    NOW(),
    100,
    '1.1103.42.00',
    'Licenciamento de direitos conexos de artistas intérpretes ou executantes',
    'Licenciamento de direitos de autor e de direitos conexos'
); -- 1.1103.42.00 (normalized: 111034200)

INSERT INTO lbr_nbs (
    lbr_nbs_id,
    lbr_nbs_uu,
    ad_client_id,
    ad_org_id,
    isactive,
    created,
    createdby,
    updated,
    updatedby,
    value,
    name,
    description
) VALUES (
    10600,
    '4efbd72f-0ea5-4f17-96ef-50f9cbcc1b41',
    0,
    0,
    'Y',
    NOW(),
    100,
    NOW(),
    100,
    '1.1103.43.00',
    'Licenciamento de direitos conexos de produtores de fonogramas',
    'Licenciamento de direitos de autor e de direitos conexos'
); -- 1.1103.43.00 (normalized: 111034300)

INSERT INTO lbr_nbs (
    lbr_nbs_id,
    lbr_nbs_uu,
    ad_client_id,
    ad_org_id,
    isactive,
    created,
    createdby,
    updated,
    updatedby,
    value,
    name,
    description
) VALUES (
    10601,
    '8e622776-a0ad-4667-b526-448ad008bbbb',
    0,
    0,
    'Y',
    NOW(),
    100,
    NOW(),
    100,
    '1.1103.50.00',
    'Licenciamento de direitos relacionados à radiodifusão',
    'Licenciamento de direitos de autor e de direitos conexos'
); -- 1.1103.50.00 (normalized: 111035000)

INSERT INTO lbr_nbs (
    lbr_nbs_id,
    lbr_nbs_uu,
    ad_client_id,
    ad_org_id,
    isactive,
    created,
    createdby,
    updated,
    updatedby,
    value,
    name,
    description
) VALUES (
    10602,
    'af12d43b-96f4-4007-b072-a3790de278e6',
    0,
    0,
    'Y',
    NOW(),
    100,
    NOW(),
    100,
    '1.1103.90.00',
    'Licenciamento de direitos de autor e de direitos conexos não classificado em subposições anteriores',
    'Licenciamento de direitos de autor e de direitos conexos'
); -- 1.1103.90.00 (normalized: 111039000)

INSERT INTO lbr_nbs (
    lbr_nbs_id,
    lbr_nbs_uu,
    ad_client_id,
    ad_org_id,
    isactive,
    created,
    createdby,
    updated,
    updatedby,
    value,
    name,
    description
) VALUES (
    10603,
    '652fc387-47b9-4013-84ab-6b3114e9aab6',
    0,
    0,
    'Y',
    NOW(),
    100,
    NOW(),
    100,
    '1.1104',
    'Licenciamento de direitos sobre a propriedade industrial',
    ''
); -- 1.1104 (normalized: 11104)

INSERT INTO lbr_nbs (
    lbr_nbs_id,
    lbr_nbs_uu,
    ad_client_id,
    ad_org_id,
    isactive,
    created,
    createdby,
    updated,
    updatedby,
    value,
    name,
    description
) VALUES (
    10604,
    'a497a3c7-8876-4842-83e1-f188203be3b2',
    0,
    0,
    'Y',
    NOW(),
    100,
    NOW(),
    100,
    '1.1104.10.00',
    'Licenciamento de direitos sobre patentes',
    'Licenciamento de direitos sobre a propriedade industrial'
); -- 1.1104.10.00 (normalized: 111041000)

INSERT INTO lbr_nbs (
    lbr_nbs_id,
    lbr_nbs_uu,
    ad_client_id,
    ad_org_id,
    isactive,
    created,
    createdby,
    updated,
    updatedby,
    value,
    name,
    description
) VALUES (
    10605,
    'ab6959aa-677a-4666-9c08-63ed0efbd5b3',
    0,
    0,
    'Y',
    NOW(),
    100,
    NOW(),
    100,
    '1.1104.20.00',
    'Licenciamento de direitos sobre marcas',
    'Licenciamento de direitos sobre a propriedade industrial'
); -- 1.1104.20.00 (normalized: 111042000)

INSERT INTO lbr_nbs (
    lbr_nbs_id,
    lbr_nbs_uu,
    ad_client_id,
    ad_org_id,
    isactive,
    created,
    createdby,
    updated,
    updatedby,
    value,
    name,
    description
) VALUES (
    10606,
    'c508efe7-ac1a-4c70-9eed-8b12ef165b8a',
    0,
    0,
    'Y',
    NOW(),
    100,
    NOW(),
    100,
    '1.1104.30.00',
    'Licenciamento de direitos sobre desenho industrial',
    'Licenciamento de direitos sobre a propriedade industrial'
); -- 1.1104.30.00 (normalized: 111043000)

INSERT INTO lbr_nbs (
    lbr_nbs_id,
    lbr_nbs_uu,
    ad_client_id,
    ad_org_id,
    isactive,
    created,
    createdby,
    updated,
    updatedby,
    value,
    name,
    description
) VALUES (
    10607,
    'a34a8975-d850-4022-a6c7-22e7ee5d93e5',
    0,
    0,
    'Y',
    NOW(),
    100,
    NOW(),
    100,
    '1.1104.90.00',
    'Licenciamento de direitos sobre a propriedade industrial não classificado em subposições anteriores',
    'Licenciamento de direitos sobre a propriedade industrial'
); -- 1.1104.90.00 (normalized: 111049000)

INSERT INTO lbr_nbs (
    lbr_nbs_id,
    lbr_nbs_uu,
    ad_client_id,
    ad_org_id,
    isactive,
    created,
    createdby,
    updated,
    updatedby,
    value,
    name,
    description
) VALUES (
    10608,
    '00daca19-5a49-4531-89b0-6e23db26f31b',
    0,
    0,
    'Y',
    NOW(),
    100,
    NOW(),
    100,
    '1.1105',
    'Licenciamento de outros direitos',
    ''
); -- 1.1105 (normalized: 11105)

INSERT INTO lbr_nbs (
    lbr_nbs_id,
    lbr_nbs_uu,
    ad_client_id,
    ad_org_id,
    isactive,
    created,
    createdby,
    updated,
    updatedby,
    value,
    name,
    description
) VALUES (
    10609,
    'b3e8552b-bfb0-41a4-92da-cde022ca77ae',
    0,
    0,
    'Y',
    NOW(),
    100,
    NOW(),
    100,
    '1.1105.10.00',
    'Licenciamento de direitos sobre cultivares',
    'Licenciamento de outros direitos'
); -- 1.1105.10.00 (normalized: 111051000)

INSERT INTO lbr_nbs (
    lbr_nbs_id,
    lbr_nbs_uu,
    ad_client_id,
    ad_org_id,
    isactive,
    created,
    createdby,
    updated,
    updatedby,
    value,
    name,
    description
) VALUES (
    10610,
    '28c37a33-b1a7-4c03-99d0-5cbe992a6b39',
    0,
    0,
    'Y',
    NOW(),
    100,
    NOW(),
    100,
    '1.1105.20.00',
    'Licenciamento de direitos sobre topografias de circuitos integrados',
    'Licenciamento de outros direitos'
); -- 1.1105.20.00 (normalized: 111052000)

INSERT INTO lbr_nbs (
    lbr_nbs_id,
    lbr_nbs_uu,
    ad_client_id,
    ad_org_id,
    isactive,
    created,
    createdby,
    updated,
    updatedby,
    value,
    name,
    description
) VALUES (
    10611,
    '9b585810-fe04-40a1-9fa9-9b397442787d',
    0,
    0,
    'Y',
    NOW(),
    100,
    NOW(),
    100,
    '1.1105.30.00',
    'Licenciamento de direitos relativos à informação não divulgada',
    'Licenciamento de outros direitos'
); -- 1.1105.30.00 (normalized: 111053000)

INSERT INTO lbr_nbs (
    lbr_nbs_id,
    lbr_nbs_uu,
    ad_client_id,
    ad_org_id,
    isactive,
    created,
    createdby,
    updated,
    updatedby,
    value,
    name,
    description
) VALUES (
    10612,
    '1ed8fcaa-9fec-4def-a840-e7dbeac67c0b',
    0,
    0,
    'Y',
    NOW(),
    100,
    NOW(),
    100,
    '1.1105.4',
    'Exploração de recursos naturais',
    'Licenciamento de outros direitos'
); -- 1.1105.4 (normalized: 111054)

INSERT INTO lbr_nbs (
    lbr_nbs_id,
    lbr_nbs_uu,
    ad_client_id,
    ad_org_id,
    isactive,
    created,
    createdby,
    updated,
    updatedby,
    value,
    name,
    description
) VALUES (
    10613,
    '23d6df95-3828-45cc-8dea-7432a391d736',
    0,
    0,
    'Y',
    NOW(),
    100,
    NOW(),
    100,
    '1.1105.41.00',
    'Exploração de recursos vegetais, inclusive florestais',
    'Licenciamento de outros direitos'
); -- 1.1105.41.00 (normalized: 111054100)

INSERT INTO lbr_nbs (
    lbr_nbs_id,
    lbr_nbs_uu,
    ad_client_id,
    ad_org_id,
    isactive,
    created,
    createdby,
    updated,
    updatedby,
    value,
    name,
    description
) VALUES (
    10614,
    'e611801b-dd1b-463f-a55f-1c9a891229eb',
    0,
    0,
    'Y',
    NOW(),
    100,
    NOW(),
    100,
    '1.1105.42.00',
    'Exploração de recursos minerais',
    'Licenciamento de outros direitos'
); -- 1.1105.42.00 (normalized: 111054200)

INSERT INTO lbr_nbs (
    lbr_nbs_id,
    lbr_nbs_uu,
    ad_client_id,
    ad_org_id,
    isactive,
    created,
    createdby,
    updated,
    updatedby,
    value,
    name,
    description
) VALUES (
    10615,
    '37db6df6-bff7-4e71-ad1b-f3c76327565d',
    0,
    0,
    'Y',
    NOW(),
    100,
    NOW(),
    100,
    '1.1105.5',
    'Licenciamento de direitos sobre conhecimento tradicional',
    'Licenciamento de outros direitos'
); -- 1.1105.5 (normalized: 111055)

INSERT INTO lbr_nbs (
    lbr_nbs_id,
    lbr_nbs_uu,
    ad_client_id,
    ad_org_id,
    isactive,
    created,
    createdby,
    updated,
    updatedby,
    value,
    name,
    description
) VALUES (
    10616,
    '2a2c6f9d-90e8-4a3b-81bc-abc180dec035',
    0,
    0,
    'Y',
    NOW(),
    100,
    NOW(),
    100,
    '1.1105.51.00',
    'Licenciamento de direitos sobre conhecimento tradicional associado a recursos genéticos',
    'Licenciamento de outros direitos'
); -- 1.1105.51.00 (normalized: 111055100)

INSERT INTO lbr_nbs (
    lbr_nbs_id,
    lbr_nbs_uu,
    ad_client_id,
    ad_org_id,
    isactive,
    created,
    createdby,
    updated,
    updatedby,
    value,
    name,
    description
) VALUES (
    10617,
    '4961b5c9-b1da-411e-86fe-bef80a7b2cc4',
    0,
    0,
    'Y',
    NOW(),
    100,
    NOW(),
    100,
    '1.1105.59.00',
    'Licenciamento de direitos sobre conhecimento tradicional não classificado em subposições anteriores',
    'Licenciamento de outros direitos'
); -- 1.1105.59.00 (normalized: 111055900)

INSERT INTO lbr_nbs (
    lbr_nbs_id,
    lbr_nbs_uu,
    ad_client_id,
    ad_org_id,
    isactive,
    created,
    createdby,
    updated,
    updatedby,
    value,
    name,
    description
) VALUES (
    10618,
    'fd16e7d0-0834-43bb-8304-72b468f3d9e2',
    0,
    0,
    'Y',
    NOW(),
    100,
    NOW(),
    100,
    '1.1105.60.00',
    'Licenciamento de direitos relativos ao acesso a recursos genéticos, exceto os decorrentes do conhecimento tradicional',
    'Licenciamento de outros direitos'
); -- 1.1105.60.00 (normalized: 111056000)

INSERT INTO lbr_nbs (
    lbr_nbs_id,
    lbr_nbs_uu,
    ad_client_id,
    ad_org_id,
    isactive,
    created,
    createdby,
    updated,
    updatedby,
    value,
    name,
    description
) VALUES (
    10619,
    'a1c9e7ee-b65c-4bcc-9165-d2b518adeb0f',
    0,
    0,
    'Y',
    NOW(),
    100,
    NOW(),
    100,
    '1.1105.70.00',
    'Licenciamento de direitos sobre informações relativas à experiência adquirida no setor industrial, comercial ou científico (know-how)',
    'Licenciamento de outros direitos'
); -- 1.1105.70.00 (normalized: 111057000)

INSERT INTO lbr_nbs (
    lbr_nbs_id,
    lbr_nbs_uu,
    ad_client_id,
    ad_org_id,
    isactive,
    created,
    createdby,
    updated,
    updatedby,
    value,
    name,
    description
) VALUES (
    10620,
    'b686be10-2fcd-4092-b3b6-16a4656cb7e0',
    0,
    0,
    'Y',
    NOW(),
    100,
    NOW(),
    100,
    '1.1105.90.00',
    'Licenciamento de outros direitos não classificado em subposições anteriores',
    'Licenciamento de outros direitos'
); -- 1.1105.90.00 (normalized: 111059000)

INSERT INTO lbr_nbs (
    lbr_nbs_id,
    lbr_nbs_uu,
    ad_client_id,
    ad_org_id,
    isactive,
    created,
    createdby,
    updated,
    updatedby,
    value,
    name,
    description
) VALUES (
    10621,
    '5f087149-c024-462b-8a73-30175a0f3ac2',
    0,
    0,
    'Y',
    NOW(),
    100,
    NOW(),
    100,
    '1.1106',
    'Cessão temporária de direitos de autor e de direitos conexos',
    ''
); -- 1.1106 (normalized: 11106)

INSERT INTO lbr_nbs (
    lbr_nbs_id,
    lbr_nbs_uu,
    ad_client_id,
    ad_org_id,
    isactive,
    created,
    createdby,
    updated,
    updatedby,
    value,
    name,
    description
) VALUES (
    10622,
    '8d9d95b7-097e-4f99-8df2-5251ea94ecbf',
    0,
    0,
    'Y',
    NOW(),
    100,
    NOW(),
    100,
    '1.1106.10.00',
    'Cessão temporária de direitos de obras literárias',
    'Cessão temporária de direitos de autor e de direitos conexos'
); -- 1.1106.10.00 (normalized: 111061000)

INSERT INTO lbr_nbs (
    lbr_nbs_id,
    lbr_nbs_uu,
    ad_client_id,
    ad_org_id,
    isactive,
    created,
    createdby,
    updated,
    updatedby,
    value,
    name,
    description
) VALUES (
    10623,
    'e2bdd543-144c-4c5a-b439-b2ac84d02216',
    0,
    0,
    'Y',
    NOW(),
    100,
    NOW(),
    100,
    '1.1106.20.00',
    'Cessão temporária de direitos sobre programas de computador (software)',
    'Cessão temporária de direitos de autor e de direitos conexos'
); -- 1.1106.20.00 (normalized: 111062000)

INSERT INTO lbr_nbs (
    lbr_nbs_id,
    lbr_nbs_uu,
    ad_client_id,
    ad_org_id,
    isactive,
    created,
    createdby,
    updated,
    updatedby,
    value,
    name,
    description
) VALUES (
    10624,
    'cce74797-c1c4-410a-8637-dd5b77bef74b',
    0,
    0,
    'Y',
    NOW(),
    100,
    NOW(),
    100,
    '1.1106.3',
    'Cessão temporária de direitos sobre obras audiovisuais',
    'Cessão temporária de direitos de autor e de direitos conexos'
); -- 1.1106.3 (normalized: 111063)

INSERT INTO lbr_nbs (
    lbr_nbs_id,
    lbr_nbs_uu,
    ad_client_id,
    ad_org_id,
    isactive,
    created,
    createdby,
    updated,
    updatedby,
    value,
    name,
    description
) VALUES (
    10625,
    '397fb6be-c427-4ff3-9595-a563d895c9e8',
    0,
    0,
    'Y',
    NOW(),
    100,
    NOW(),
    100,
    '1.1106.31.00',
    'Cessão temporária de direitos de autor de obras cinematográficas',
    'Cessão temporária de direitos de autor e de direitos conexos'
); -- 1.1106.31.00 (normalized: 111063100)

INSERT INTO lbr_nbs (
    lbr_nbs_id,
    lbr_nbs_uu,
    ad_client_id,
    ad_org_id,
    isactive,
    created,
    createdby,
    updated,
    updatedby,
    value,
    name,
    description
) VALUES (
    10626,
    '05a06c34-9552-47c8-8b15-d010ef60e73e',
    0,
    0,
    'Y',
    NOW(),
    100,
    NOW(),
    100,
    '1.1106.32.00',
    'Cessão temporária de direitos de autor de obras jornalísticas',
    'Cessão temporária de direitos de autor e de direitos conexos'
); -- 1.1106.32.00 (normalized: 111063200)

INSERT INTO lbr_nbs (
    lbr_nbs_id,
    lbr_nbs_uu,
    ad_client_id,
    ad_org_id,
    isactive,
    created,
    createdby,
    updated,
    updatedby,
    value,
    name,
    description
) VALUES (
    10627,
    '5b35efc1-5adb-414d-a9d5-bd23fb92d412',
    0,
    0,
    'Y',
    NOW(),
    100,
    NOW(),
    100,
    '1.1106.33.00',
    'Cessão temporária de direitos de autor de obras publicitárias',
    'Cessão temporária de direitos de autor e de direitos conexos'
); -- 1.1106.33.00 (normalized: 111063300)

INSERT INTO lbr_nbs (
    lbr_nbs_id,
    lbr_nbs_uu,
    ad_client_id,
    ad_org_id,
    isactive,
    created,
    createdby,
    updated,
    updatedby,
    value,
    name,
    description
) VALUES (
    10628,
    '659a9f14-fa67-4806-921d-e267d98c526b',
    0,
    0,
    'Y',
    NOW(),
    100,
    NOW(),
    100,
    '1.1106.34.00',
    'Cessão temporária de direitos conexos de artistas intérpretes ou executantes em obras audiovisuais',
    'Cessão temporária de direitos de autor e de direitos conexos'
); -- 1.1106.34.00 (normalized: 111063400)

INSERT INTO lbr_nbs (
    lbr_nbs_id,
    lbr_nbs_uu,
    ad_client_id,
    ad_org_id,
    isactive,
    created,
    createdby,
    updated,
    updatedby,
    value,
    name,
    description
) VALUES (
    10629,
    '58de7550-d86d-4a9d-8e64-b234c99fc291',
    0,
    0,
    'Y',
    NOW(),
    100,
    NOW(),
    100,
    '1.1106.35.00',
    'Cessão temporária de direitos conexos de produtores de obras audiovisuais',
    'Cessão temporária de direitos de autor e de direitos conexos'
); -- 1.1106.35.00 (normalized: 111063500)

INSERT INTO lbr_nbs (
    lbr_nbs_id,
    lbr_nbs_uu,
    ad_client_id,
    ad_org_id,
    isactive,
    created,
    createdby,
    updated,
    updatedby,
    value,
    name,
    description
) VALUES (
    10630,
    '74c884c2-d0df-486a-bb41-37dcafbaff48',
    0,
    0,
    'Y',
    NOW(),
    100,
    NOW(),
    100,
    '1.1106.36',
    'Cessão temporária de direitos de obras audiovisuais destinadas à televisão',
    'Cessão temporária de direitos de autor e de direitos conexos'
); -- 1.1106.36 (normalized: 1110636)

INSERT INTO lbr_nbs (
    lbr_nbs_id,
    lbr_nbs_uu,
    ad_client_id,
    ad_org_id,
    isactive,
    created,
    createdby,
    updated,
    updatedby,
    value,
    name,
    description
) VALUES (
    10631,
    '52b73e3f-5e13-4c5d-b359-2f966d56f2c3',
    0,
    0,
    'Y',
    NOW(),
    100,
    NOW(),
    100,
    '1.1106.36.10',
    'Cessão temporária de direitos de obras audiovisuais sobre transmissões de eventos esportivos',
    'Cessão temporária de direitos de autor e de direitos conexos'
); -- 1.1106.36.10 (normalized: 111063610)

INSERT INTO lbr_nbs (
    lbr_nbs_id,
    lbr_nbs_uu,
    ad_client_id,
    ad_org_id,
    isactive,
    created,
    createdby,
    updated,
    updatedby,
    value,
    name,
    description
) VALUES (
    10632,
    'f22684bd-c547-41fb-b860-fb3767bfa5d4',
    0,
    0,
    'Y',
    NOW(),
    100,
    NOW(),
    100,
    '1.1106.36.20',
    'Cessão temporária de direitos de obras audiovisuais sobre transmissões de programas televisivos',
    'Cessão temporária de direitos de autor e de direitos conexos'
); -- 1.1106.36.20 (normalized: 111063620)

INSERT INTO lbr_nbs (
    lbr_nbs_id,
    lbr_nbs_uu,
    ad_client_id,
    ad_org_id,
    isactive,
    created,
    createdby,
    updated,
    updatedby,
    value,
    name,
    description
) VALUES (
    10633,
    'b0eb65ab-aede-4ead-abee-ca1a2edd2a0a',
    0,
    0,
    'Y',
    NOW(),
    100,
    NOW(),
    100,
    '1.1106.36.90',
    'Cessão temporária de direitos de obras audiovisuais sobre outras transmissões televisivas',
    'Cessão temporária de direitos de autor e de direitos conexos'
); -- 1.1106.36.90 (normalized: 111063690)

INSERT INTO lbr_nbs (
    lbr_nbs_id,
    lbr_nbs_uu,
    ad_client_id,
    ad_org_id,
    isactive,
    created,
    createdby,
    updated,
    updatedby,
    value,
    name,
    description
) VALUES (
    10634,
    'eacc4a14-3a74-4282-918c-7084fe616bd8',
    0,
    0,
    'Y',
    NOW(),
    100,
    NOW(),
    100,
    '1.1106.39.00',
    'Cessão temporária de direitos de obras audiovisuais não classificada em subposições anteriores',
    'Cessão temporária de direitos de autor e de direitos conexos'
); -- 1.1106.39.00 (normalized: 111063900)

INSERT INTO lbr_nbs (
    lbr_nbs_id,
    lbr_nbs_uu,
    ad_client_id,
    ad_org_id,
    isactive,
    created,
    createdby,
    updated,
    updatedby,
    value,
    name,
    description
) VALUES (
    10635,
    'f04e906b-f7b9-4bc4-a0b8-09ca101c05a7',
    0,
    0,
    'Y',
    NOW(),
    100,
    NOW(),
    100,
    '1.1106.4',
    'Cessão temporária de direitos de obras musicais e de fonogramas',
    'Cessão temporária de direitos de autor e de direitos conexos'
); -- 1.1106.4 (normalized: 111064)

INSERT INTO lbr_nbs (
    lbr_nbs_id,
    lbr_nbs_uu,
    ad_client_id,
    ad_org_id,
    isactive,
    created,
    createdby,
    updated,
    updatedby,
    value,
    name,
    description
) VALUES (
    10636,
    'b362e2f0-f937-4a31-9a97-b1b6a9bab08c',
    0,
    0,
    'Y',
    NOW(),
    100,
    NOW(),
    100,
    '1.1106.41.00',
    'Cessão temporária de direitos de autor de obras musicais e literomusicais',
    'Cessão temporária de direitos de autor e de direitos conexos'
); -- 1.1106.41.00 (normalized: 111064100)

INSERT INTO lbr_nbs (
    lbr_nbs_id,
    lbr_nbs_uu,
    ad_client_id,
    ad_org_id,
    isactive,
    created,
    createdby,
    updated,
    updatedby,
    value,
    name,
    description
) VALUES (
    10637,
    '479fccd4-894e-46a5-83ef-d29d54826be2',
    0,
    0,
    'Y',
    NOW(),
    100,
    NOW(),
    100,
    '1.1106.42.00',
    'Cessão temporária de direitos conexos de artistas intérpretes ou executantes',
    'Cessão temporária de direitos de autor e de direitos conexos'
); -- 1.1106.42.00 (normalized: 111064200)

INSERT INTO lbr_nbs (
    lbr_nbs_id,
    lbr_nbs_uu,
    ad_client_id,
    ad_org_id,
    isactive,
    created,
    createdby,
    updated,
    updatedby,
    value,
    name,
    description
) VALUES (
    10638,
    '39896dec-ab5e-4e72-8290-e0ed98a73e5b',
    0,
    0,
    'Y',
    NOW(),
    100,
    NOW(),
    100,
    '1.1106.43.00',
    'Cessão temporária de direitos conexos de produtores de fonogramas',
    'Cessão temporária de direitos de autor e de direitos conexos'
); -- 1.1106.43.00 (normalized: 111064300)

INSERT INTO lbr_nbs (
    lbr_nbs_id,
    lbr_nbs_uu,
    ad_client_id,
    ad_org_id,
    isactive,
    created,
    createdby,
    updated,
    updatedby,
    value,
    name,
    description
) VALUES (
    10639,
    'c8558e78-b5e8-44bf-8724-a7edd62e60cf',
    0,
    0,
    'Y',
    NOW(),
    100,
    NOW(),
    100,
    '1.1106.50.00',
    'Cessão temporária de direitos relacionados à radiodifusão',
    'Cessão temporária de direitos de autor e de direitos conexos'
); -- 1.1106.50.00 (normalized: 111065000)

INSERT INTO lbr_nbs (
    lbr_nbs_id,
    lbr_nbs_uu,
    ad_client_id,
    ad_org_id,
    isactive,
    created,
    createdby,
    updated,
    updatedby,
    value,
    name,
    description
) VALUES (
    10640,
    '2637ac8d-b0a6-4fc4-b31c-59147437634e',
    0,
    0,
    'Y',
    NOW(),
    100,
    NOW(),
    100,
    '1.1106.90.00',
    'Cessão temporária de direitos de autor e de direitos conexos não classificada em subposições anteriores',
    'Cessão temporária de direitos de autor e de direitos conexos'
); -- 1.1106.90.00 (normalized: 111069000)

INSERT INTO lbr_nbs (
    lbr_nbs_id,
    lbr_nbs_uu,
    ad_client_id,
    ad_org_id,
    isactive,
    created,
    createdby,
    updated,
    updatedby,
    value,
    name,
    description
) VALUES (
    10641,
    '2676effa-67a1-4777-a79b-af1ff7507a64',
    0,
    0,
    'Y',
    NOW(),
    100,
    NOW(),
    100,
    '1.1107',
    'Cessão definitiva de direitos de autor e de direitos conexos',
    ''
); -- 1.1107 (normalized: 11107)

INSERT INTO lbr_nbs (
    lbr_nbs_id,
    lbr_nbs_uu,
    ad_client_id,
    ad_org_id,
    isactive,
    created,
    createdby,
    updated,
    updatedby,
    value,
    name,
    description
) VALUES (
    10642,
    '9f894e18-ca60-456a-8450-7445980c82f4',
    0,
    0,
    'Y',
    NOW(),
    100,
    NOW(),
    100,
    '1.1107.10.00',
    'Cessão definitiva de direitos de obras literárias',
    'Cessão definitiva de direitos de autor e de direitos conexos'
); -- 1.1107.10.00 (normalized: 111071000)

INSERT INTO lbr_nbs (
    lbr_nbs_id,
    lbr_nbs_uu,
    ad_client_id,
    ad_org_id,
    isactive,
    created,
    createdby,
    updated,
    updatedby,
    value,
    name,
    description
) VALUES (
    10643,
    '92e8e94f-bd85-463c-9839-ee41e84efd51',
    0,
    0,
    'Y',
    NOW(),
    100,
    NOW(),
    100,
    '1.1107.20.00',
    'Cessão definitiva de direitos sobre programas de computador (software)',
    'Cessão definitiva de direitos de autor e de direitos conexos'
); -- 1.1107.20.00 (normalized: 111072000)

INSERT INTO lbr_nbs (
    lbr_nbs_id,
    lbr_nbs_uu,
    ad_client_id,
    ad_org_id,
    isactive,
    created,
    createdby,
    updated,
    updatedby,
    value,
    name,
    description
) VALUES (
    10644,
    '2ffd7515-bad8-48e3-823c-a554c83ab54b',
    0,
    0,
    'Y',
    NOW(),
    100,
    NOW(),
    100,
    '1.1107.3',
    'Cessão definitiva de direitos de obras audiovisuais',
    'Cessão definitiva de direitos de autor e de direitos conexos'
); -- 1.1107.3 (normalized: 111073)

INSERT INTO lbr_nbs (
    lbr_nbs_id,
    lbr_nbs_uu,
    ad_client_id,
    ad_org_id,
    isactive,
    created,
    createdby,
    updated,
    updatedby,
    value,
    name,
    description
) VALUES (
    10645,
    'a8d0e5c0-083b-4529-a839-1c88ab4d05fd',
    0,
    0,
    'Y',
    NOW(),
    100,
    NOW(),
    100,
    '1.1107.31.00',
    'Cessão definitiva de direitos de obras cinematográficas',
    'Cessão definitiva de direitos de autor e de direitos conexos'
); -- 1.1107.31.00 (normalized: 111073100)

INSERT INTO lbr_nbs (
    lbr_nbs_id,
    lbr_nbs_uu,
    ad_client_id,
    ad_org_id,
    isactive,
    created,
    createdby,
    updated,
    updatedby,
    value,
    name,
    description
) VALUES (
    10646,
    'd4ab16a5-5495-4934-b37e-cdffe46b7d18',
    0,
    0,
    'Y',
    NOW(),
    100,
    NOW(),
    100,
    '1.1107.32.00',
    'Cessão definitiva de direitos de obras jornalísticas',
    'Cessão definitiva de direitos de autor e de direitos conexos'
); -- 1.1107.32.00 (normalized: 111073200)

INSERT INTO lbr_nbs (
    lbr_nbs_id,
    lbr_nbs_uu,
    ad_client_id,
    ad_org_id,
    isactive,
    created,
    createdby,
    updated,
    updatedby,
    value,
    name,
    description
) VALUES (
    10647,
    'caab5b13-c957-4837-8bf0-717a9b748ef6',
    0,
    0,
    'Y',
    NOW(),
    100,
    NOW(),
    100,
    '1.1107.33.00',
    'Cessão definitiva de direitos de obras publicitárias',
    'Cessão definitiva de direitos de autor e de direitos conexos'
); -- 1.1107.33.00 (normalized: 111073300)

INSERT INTO lbr_nbs (
    lbr_nbs_id,
    lbr_nbs_uu,
    ad_client_id,
    ad_org_id,
    isactive,
    created,
    createdby,
    updated,
    updatedby,
    value,
    name,
    description
) VALUES (
    10648,
    '5ea061ae-6bfc-49d0-9a71-4bdcc445391b',
    0,
    0,
    'Y',
    NOW(),
    100,
    NOW(),
    100,
    '1.1107.39.00',
    'Cessão definitiva de direitos de obras audiovisuais não classificada em subposições anteriores',
    'Cessão definitiva de direitos de autor e de direitos conexos'
); -- 1.1107.39.00 (normalized: 111073900)

INSERT INTO lbr_nbs (
    lbr_nbs_id,
    lbr_nbs_uu,
    ad_client_id,
    ad_org_id,
    isactive,
    created,
    createdby,
    updated,
    updatedby,
    value,
    name,
    description
) VALUES (
    10649,
    'ea58849e-8695-4fbb-bbf9-0535a4fc523f',
    0,
    0,
    'Y',
    NOW(),
    100,
    NOW(),
    100,
    '1.1107.40.00',
    'Cessão definitiva de direitos de obras musicais e de fonogramas',
    'Cessão definitiva de direitos de autor e de direitos conexos'
); -- 1.1107.40.00 (normalized: 111074000)

INSERT INTO lbr_nbs (
    lbr_nbs_id,
    lbr_nbs_uu,
    ad_client_id,
    ad_org_id,
    isactive,
    created,
    createdby,
    updated,
    updatedby,
    value,
    name,
    description
) VALUES (
    10650,
    '214c6aea-3c01-4355-8829-f8da924d6585',
    0,
    0,
    'Y',
    NOW(),
    100,
    NOW(),
    100,
    '1.1107.50.00',
    'Cessão definitiva de direitos relacionados à radiodifusão',
    'Cessão definitiva de direitos de autor e de direitos conexos'
); -- 1.1107.50.00 (normalized: 111075000)

INSERT INTO lbr_nbs (
    lbr_nbs_id,
    lbr_nbs_uu,
    ad_client_id,
    ad_org_id,
    isactive,
    created,
    createdby,
    updated,
    updatedby,
    value,
    name,
    description
) VALUES (
    10651,
    '46622a79-7112-4c58-9bdc-0630182cc814',
    0,
    0,
    'Y',
    NOW(),
    100,
    NOW(),
    100,
    '1.1107.90.00',
    'Cessão definitiva de direitos de autor e de direitos conexos não classificada em subposições anteriores',
    'Cessão definitiva de direitos de autor e de direitos conexos'
); -- 1.1107.90.00 (normalized: 111079000)

INSERT INTO lbr_nbs (
    lbr_nbs_id,
    lbr_nbs_uu,
    ad_client_id,
    ad_org_id,
    isactive,
    created,
    createdby,
    updated,
    updatedby,
    value,
    name,
    description
) VALUES (
    10652,
    '02fe3d93-feb3-4129-914f-e5dec6ea3730',
    0,
    0,
    'Y',
    NOW(),
    100,
    NOW(),
    100,
    '1.1108',
    'Cessão definitiva de direitos sobre a propriedade industrial',
    ''
); -- 1.1108 (normalized: 11108)

INSERT INTO lbr_nbs (
    lbr_nbs_id,
    lbr_nbs_uu,
    ad_client_id,
    ad_org_id,
    isactive,
    created,
    createdby,
    updated,
    updatedby,
    value,
    name,
    description
) VALUES (
    10653,
    'd6f84351-d7a1-49eb-8314-905b71110d8e',
    0,
    0,
    'Y',
    NOW(),
    100,
    NOW(),
    100,
    '1.1108.10.00',
    'Cessão definitiva de direitos sobre patentes',
    'Cessão definitiva de direitos sobre a propriedade industrial'
); -- 1.1108.10.00 (normalized: 111081000)

INSERT INTO lbr_nbs (
    lbr_nbs_id,
    lbr_nbs_uu,
    ad_client_id,
    ad_org_id,
    isactive,
    created,
    createdby,
    updated,
    updatedby,
    value,
    name,
    description
) VALUES (
    10654,
    'c52b799b-8cd9-41ba-9d98-2f4805d0caba',
    0,
    0,
    'Y',
    NOW(),
    100,
    NOW(),
    100,
    '1.1108.20.00',
    'Cessão definitiva de direitos sobre marcas',
    'Cessão definitiva de direitos sobre a propriedade industrial'
); -- 1.1108.20.00 (normalized: 111082000)

INSERT INTO lbr_nbs (
    lbr_nbs_id,
    lbr_nbs_uu,
    ad_client_id,
    ad_org_id,
    isactive,
    created,
    createdby,
    updated,
    updatedby,
    value,
    name,
    description
) VALUES (
    10655,
    '97338f66-f7dc-464e-9aad-b720e2e67c4f',
    0,
    0,
    'Y',
    NOW(),
    100,
    NOW(),
    100,
    '1.1108.30.00',
    'Cessão definitiva de direitos sobre desenho industrial',
    'Cessão definitiva de direitos sobre a propriedade industrial'
); -- 1.1108.30.00 (normalized: 111083000)

INSERT INTO lbr_nbs (
    lbr_nbs_id,
    lbr_nbs_uu,
    ad_client_id,
    ad_org_id,
    isactive,
    created,
    createdby,
    updated,
    updatedby,
    value,
    name,
    description
) VALUES (
    10656,
    'c0afcb5d-887b-407a-83b3-dbd265932a1d',
    0,
    0,
    'Y',
    NOW(),
    100,
    NOW(),
    100,
    '1.1108.90.00',
    'Cessão definitiva de direitos sobre a propriedade industrial não classificada em subposições anteriores',
    'Cessão definitiva de direitos sobre a propriedade industrial'
); -- 1.1108.90.00 (normalized: 111089000)

INSERT INTO lbr_nbs (
    lbr_nbs_id,
    lbr_nbs_uu,
    ad_client_id,
    ad_org_id,
    isactive,
    created,
    createdby,
    updated,
    updatedby,
    value,
    name,
    description
) VALUES (
    10657,
    '796696b7-729f-4772-9752-2385cc424344',
    0,
    0,
    'Y',
    NOW(),
    100,
    NOW(),
    100,
    '1.1109',
    'Cessão definitiva de outros direitos',
    ''
); -- 1.1109 (normalized: 11109)

INSERT INTO lbr_nbs (
    lbr_nbs_id,
    lbr_nbs_uu,
    ad_client_id,
    ad_org_id,
    isactive,
    created,
    createdby,
    updated,
    updatedby,
    value,
    name,
    description
) VALUES (
    10658,
    '6de61cd8-96b5-47f3-964a-ee8af0d63b54',
    0,
    0,
    'Y',
    NOW(),
    100,
    NOW(),
    100,
    '1.1109.10.00',
    'Cessão definitiva de direitos sobre cultivares',
    'Cessão definitiva de outros direitos'
); -- 1.1109.10.00 (normalized: 111091000)

INSERT INTO lbr_nbs (
    lbr_nbs_id,
    lbr_nbs_uu,
    ad_client_id,
    ad_org_id,
    isactive,
    created,
    createdby,
    updated,
    updatedby,
    value,
    name,
    description
) VALUES (
    10659,
    '51375659-eb1d-4833-a339-38e7717107b2',
    0,
    0,
    'Y',
    NOW(),
    100,
    NOW(),
    100,
    '1.1109.20.00',
    'Cessão definitiva de direitos sobre topografias de circuitos integrados',
    'Cessão definitiva de outros direitos'
); -- 1.1109.20.00 (normalized: 111092000)

INSERT INTO lbr_nbs (
    lbr_nbs_id,
    lbr_nbs_uu,
    ad_client_id,
    ad_org_id,
    isactive,
    created,
    createdby,
    updated,
    updatedby,
    value,
    name,
    description
) VALUES (
    10660,
    '340cd18b-214f-4796-a53e-5cad1f360d37',
    0,
    0,
    'Y',
    NOW(),
    100,
    NOW(),
    100,
    '1.1109.30.00',
    'Cessão definitiva de direitos relativos à informação não divulgada',
    'Cessão definitiva de outros direitos'
); -- 1.1109.30.00 (normalized: 111093000)

INSERT INTO lbr_nbs (
    lbr_nbs_id,
    lbr_nbs_uu,
    ad_client_id,
    ad_org_id,
    isactive,
    created,
    createdby,
    updated,
    updatedby,
    value,
    name,
    description
) VALUES (
    10661,
    '1eb16681-ac0f-4430-8d19-e31e7de4be2a',
    0,
    0,
    'Y',
    NOW(),
    100,
    NOW(),
    100,
    '1.1109.90.00',
    'Cessão definitiva de outros direitos não classificada em subposições anteriores',
    'Cessão definitiva de outros direitos'
); -- 1.1109.90.00 (normalized: 111099000)

INSERT INTO lbr_nbs (
    lbr_nbs_id,
    lbr_nbs_uu,
    ad_client_id,
    ad_org_id,
    isactive,
    created,
    createdby,
    updated,
    updatedby,
    value,
    name,
    description
) VALUES (
    10662,
    '5f740258-fcdf-4d06-81a1-c0d3c449a477',
    0,
    0,
    'Y',
    NOW(),
    100,
    NOW(),
    100,
    '1.1110.00.00',
    'Franquia',
    'Cessão definitiva de outros direitos'
); -- 1.1110.00.00 (normalized: 111100000)

INSERT INTO lbr_nbs (
    lbr_nbs_id,
    lbr_nbs_uu,
    ad_client_id,
    ad_org_id,
    isactive,
    created,
    createdby,
    updated,
    updatedby,
    value,
    name,
    description
) VALUES (
    10663,
    'a132a966-824b-43be-8c23-f13780ee0d74',
    0,
    0,
    'Y',
    NOW(),
    100,
    NOW(),
    100,
    '1.1201',
    'Serviços de pesquisa e desenvolvimento em ciências naturais, engenharia e tecnologia',
    ''
); -- 1.1201 (normalized: 11201)

INSERT INTO lbr_nbs (
    lbr_nbs_id,
    lbr_nbs_uu,
    ad_client_id,
    ad_org_id,
    isactive,
    created,
    createdby,
    updated,
    updatedby,
    value,
    name,
    description
) VALUES (
    10664,
    '1248eff4-4edb-4f7b-8d11-8669aa56678a',
    0,
    0,
    'Y',
    NOW(),
    100,
    NOW(),
    100,
    '1.1201.1',
    'Serviços de pesquisa e desenvolvimento em ciências naturais',
    'Serviços de pesquisa e desenvolvimento em ciências naturais, engenharia e tecnologia'
); -- 1.1201.1 (normalized: 112011)

INSERT INTO lbr_nbs (
    lbr_nbs_id,
    lbr_nbs_uu,
    ad_client_id,
    ad_org_id,
    isactive,
    created,
    createdby,
    updated,
    updatedby,
    value,
    name,
    description
) VALUES (
    10665,
    'e38a65a7-7512-42b0-9c5f-703874d1e0b9',
    0,
    0,
    'Y',
    NOW(),
    100,
    NOW(),
    100,
    '1.1201.11.00',
    'Serviços de pesquisa e desenvolvimento em ciências físicas',
    'Serviços de pesquisa e desenvolvimento em ciências naturais, engenharia e tecnologia'
); -- 1.1201.11.00 (normalized: 112011100)

INSERT INTO lbr_nbs (
    lbr_nbs_id,
    lbr_nbs_uu,
    ad_client_id,
    ad_org_id,
    isactive,
    created,
    createdby,
    updated,
    updatedby,
    value,
    name,
    description
) VALUES (
    10666,
    '867b2179-6fd8-4528-aabe-144a6811d390',
    0,
    0,
    'Y',
    NOW(),
    100,
    NOW(),
    100,
    '1.1201.12.00',
    'Serviços de pesquisa e desenvolvimento em química e biologia',
    'Serviços de pesquisa e desenvolvimento em ciências naturais, engenharia e tecnologia'
); -- 1.1201.12.00 (normalized: 112011200)

INSERT INTO lbr_nbs (
    lbr_nbs_id,
    lbr_nbs_uu,
    ad_client_id,
    ad_org_id,
    isactive,
    created,
    createdby,
    updated,
    updatedby,
    value,
    name,
    description
) VALUES (
    10667,
    'd5564281-3a07-4866-b51a-de18ebe69034',
    0,
    0,
    'Y',
    NOW(),
    100,
    NOW(),
    100,
    '1.1201.19.00',
    'Serviços de pesquisa e desenvolvimento em ciências naturais não classificadas em subposições anteriores',
    'Serviços de pesquisa e desenvolvimento em ciências naturais, engenharia e tecnologia'
); -- 1.1201.19.00 (normalized: 112011900)

INSERT INTO lbr_nbs (
    lbr_nbs_id,
    lbr_nbs_uu,
    ad_client_id,
    ad_org_id,
    isactive,
    created,
    createdby,
    updated,
    updatedby,
    value,
    name,
    description
) VALUES (
    10668,
    '6a74ec68-852e-48cd-9278-b07b559c8af7',
    0,
    0,
    'Y',
    NOW(),
    100,
    NOW(),
    100,
    '1.1201.20.00',
    'Serviços de pesquisa e desenvolvimento em biotecnologia',
    'Serviços de pesquisa e desenvolvimento em ciências naturais, engenharia e tecnologia'
); -- 1.1201.20.00 (normalized: 112012000)

INSERT INTO lbr_nbs (
    lbr_nbs_id,
    lbr_nbs_uu,
    ad_client_id,
    ad_org_id,
    isactive,
    created,
    createdby,
    updated,
    updatedby,
    value,
    name,
    description
) VALUES (
    10669,
    '2069bf39-13da-488f-82ba-23fc893e8273',
    0,
    0,
    'Y',
    NOW(),
    100,
    NOW(),
    100,
    '1.1201.3',
    'Serviços de pesquisa e desenvolvimento em engenharia e tecnologia',
    'Serviços de pesquisa e desenvolvimento em ciências naturais, engenharia e tecnologia'
); -- 1.1201.3 (normalized: 112013)

INSERT INTO lbr_nbs (
    lbr_nbs_id,
    lbr_nbs_uu,
    ad_client_id,
    ad_org_id,
    isactive,
    created,
    createdby,
    updated,
    updatedby,
    value,
    name,
    description
) VALUES (
    10670,
    '960d1ff8-add8-4061-91af-a381d07ec44b',
    0,
    0,
    'Y',
    NOW(),
    100,
    NOW(),
    100,
    '1.1201.31.00',
    'Serviços de pesquisa e desenvolvimento em Tecnologia da Informação e Comunicação (TIC)',
    'Serviços de pesquisa e desenvolvimento em ciências naturais, engenharia e tecnologia'
); -- 1.1201.31.00 (normalized: 112013100)

INSERT INTO lbr_nbs (
    lbr_nbs_id,
    lbr_nbs_uu,
    ad_client_id,
    ad_org_id,
    isactive,
    created,
    createdby,
    updated,
    updatedby,
    value,
    name,
    description
) VALUES (
    10671,
    'ef4017da-54ae-4c96-a9fa-f5e290f5730b',
    0,
    0,
    'Y',
    NOW(),
    100,
    NOW(),
    100,
    '1.1201.32.00',
    'Serviços de pesquisa e desenvolvimento em nanotecnologia',
    'Serviços de pesquisa e desenvolvimento em ciências naturais, engenharia e tecnologia'
); -- 1.1201.32.00 (normalized: 112013200)

INSERT INTO lbr_nbs (
    lbr_nbs_id,
    lbr_nbs_uu,
    ad_client_id,
    ad_org_id,
    isactive,
    created,
    createdby,
    updated,
    updatedby,
    value,
    name,
    description
) VALUES (
    10672,
    '0005a78c-f2fd-467e-9684-1dcf5bc997ed',
    0,
    0,
    'Y',
    NOW(),
    100,
    NOW(),
    100,
    '1.1201.33.00',
    'Serviços de pesquisa e desenvolvimento em engenharia e tecnologia nucleares',
    'Serviços de pesquisa e desenvolvimento em ciências naturais, engenharia e tecnologia'
); -- 1.1201.33.00 (normalized: 112013300)

INSERT INTO lbr_nbs (
    lbr_nbs_id,
    lbr_nbs_uu,
    ad_client_id,
    ad_org_id,
    isactive,
    created,
    createdby,
    updated,
    updatedby,
    value,
    name,
    description
) VALUES (
    10673,
    '77e825f7-cfe3-4e07-b415-e7b413deedee',
    0,
    0,
    'Y',
    NOW(),
    100,
    NOW(),
    100,
    '1.1201.34.00',
    'Serviços de pesquisa e desenvolvimento em engenharia e tecnologia em micro-ondas de potência',
    'Serviços de pesquisa e desenvolvimento em ciências naturais, engenharia e tecnologia'
); -- 1.1201.34.00 (normalized: 112013400)

INSERT INTO lbr_nbs (
    lbr_nbs_id,
    lbr_nbs_uu,
    ad_client_id,
    ad_org_id,
    isactive,
    created,
    createdby,
    updated,
    updatedby,
    value,
    name,
    description
) VALUES (
    10674,
    'f9b399a4-f43c-4738-b853-2464991b020a',
    0,
    0,
    'Y',
    NOW(),
    100,
    NOW(),
    100,
    '1.1201.39.00',
    'Serviços de pesquisa e desenvolvimento em engenharia e tecnologia não classificados em subposições anteriores',
    'Serviços de pesquisa e desenvolvimento em ciências naturais, engenharia e tecnologia'
); -- 1.1201.39.00 (normalized: 112013900)

INSERT INTO lbr_nbs (
    lbr_nbs_id,
    lbr_nbs_uu,
    ad_client_id,
    ad_org_id,
    isactive,
    created,
    createdby,
    updated,
    updatedby,
    value,
    name,
    description
) VALUES (
    10675,
    'ee41c19a-52d6-4d74-8142-99f3a27f4b8b',
    0,
    0,
    'Y',
    NOW(),
    100,
    NOW(),
    100,
    '1.1201.40.00',
    'Serviços de pesquisa e desenvolvimento em ciências médicas, odontológicas e farmacêuticas',
    'Serviços de pesquisa e desenvolvimento em ciências naturais, engenharia e tecnologia'
); -- 1.1201.40.00 (normalized: 112014000)

INSERT INTO lbr_nbs (
    lbr_nbs_id,
    lbr_nbs_uu,
    ad_client_id,
    ad_org_id,
    isactive,
    created,
    createdby,
    updated,
    updatedby,
    value,
    name,
    description
) VALUES (
    10676,
    '55d47bbf-7bba-46cd-80d4-aa8ca4d52bde',
    0,
    0,
    'Y',
    NOW(),
    100,
    NOW(),
    100,
    '1.1201.50.00',
    'Serviços de pesquisa e desenvolvimento em ciências agrárias',
    'Serviços de pesquisa e desenvolvimento em ciências naturais, engenharia e tecnologia'
); -- 1.1201.50.00 (normalized: 112015000)

INSERT INTO lbr_nbs (
    lbr_nbs_id,
    lbr_nbs_uu,
    ad_client_id,
    ad_org_id,
    isactive,
    created,
    createdby,
    updated,
    updatedby,
    value,
    name,
    description
) VALUES (
    10677,
    '7844d1df-529a-4f77-a752-172fdd8178b1',
    0,
    0,
    'Y',
    NOW(),
    100,
    NOW(),
    100,
    '1.1201.90.00',
    'Serviços de pesquisa e desenvolvimento em ciências, engenharia e tecnologia não classificados em subposições anteriores',
    'Serviços de pesquisa e desenvolvimento em ciências naturais, engenharia e tecnologia'
); -- 1.1201.90.00 (normalized: 112019000)

INSERT INTO lbr_nbs (
    lbr_nbs_id,
    lbr_nbs_uu,
    ad_client_id,
    ad_org_id,
    isactive,
    created,
    createdby,
    updated,
    updatedby,
    value,
    name,
    description
) VALUES (
    10678,
    '2f56f93b-f70e-4bd7-ae9e-d85bd5f3bb60',
    0,
    0,
    'Y',
    NOW(),
    100,
    NOW(),
    100,
    '1.1202',
    'Serviços de pesquisa e desenvolvimento em ciências sociais e humanidades',
    ''
); -- 1.1202 (normalized: 11202)

INSERT INTO lbr_nbs (
    lbr_nbs_id,
    lbr_nbs_uu,
    ad_client_id,
    ad_org_id,
    isactive,
    created,
    createdby,
    updated,
    updatedby,
    value,
    name,
    description
) VALUES (
    10679,
    '6dd76340-4215-44b2-afab-b5726bf321ab',
    0,
    0,
    'Y',
    NOW(),
    100,
    NOW(),
    100,
    '1.1202.10.00',
    'Serviços de pesquisa e desenvolvimento em psicologia',
    'Serviços de pesquisa e desenvolvimento em ciências sociais e humanidades'
); -- 1.1202.10.00 (normalized: 112021000)

INSERT INTO lbr_nbs (
    lbr_nbs_id,
    lbr_nbs_uu,
    ad_client_id,
    ad_org_id,
    isactive,
    created,
    createdby,
    updated,
    updatedby,
    value,
    name,
    description
) VALUES (
    10680,
    '92d0bcd2-6e99-4e3f-a0f7-ec27b71a393e',
    0,
    0,
    'Y',
    NOW(),
    100,
    NOW(),
    100,
    '1.1202.20.00',
    'Serviços de pesquisa e desenvolvimento em ciências econômicas',
    'Serviços de pesquisa e desenvolvimento em ciências sociais e humanidades'
); -- 1.1202.20.00 (normalized: 112022000)

INSERT INTO lbr_nbs (
    lbr_nbs_id,
    lbr_nbs_uu,
    ad_client_id,
    ad_org_id,
    isactive,
    created,
    createdby,
    updated,
    updatedby,
    value,
    name,
    description
) VALUES (
    10681,
    '67459c54-5424-46fb-83aa-139497af9343',
    0,
    0,
    'Y',
    NOW(),
    100,
    NOW(),
    100,
    '1.1202.30.00',
    'Serviços de pesquisa e desenvolvimento em direito',
    'Serviços de pesquisa e desenvolvimento em ciências sociais e humanidades'
); -- 1.1202.30.00 (normalized: 112023000)

INSERT INTO lbr_nbs (
    lbr_nbs_id,
    lbr_nbs_uu,
    ad_client_id,
    ad_org_id,
    isactive,
    created,
    createdby,
    updated,
    updatedby,
    value,
    name,
    description
) VALUES (
    10682,
    'a91688bf-fd22-46f0-8a05-3c143e3d819d',
    0,
    0,
    'Y',
    NOW(),
    100,
    NOW(),
    100,
    '1.1202.40.00',
    'Serviços de pesquisa e desenvolvimento em línguas e literatura',
    'Serviços de pesquisa e desenvolvimento em ciências sociais e humanidades'
); -- 1.1202.40.00 (normalized: 112024000)

INSERT INTO lbr_nbs (
    lbr_nbs_id,
    lbr_nbs_uu,
    ad_client_id,
    ad_org_id,
    isactive,
    created,
    createdby,
    updated,
    updatedby,
    value,
    name,
    description
) VALUES (
    10683,
    'da0212d4-2a43-44ba-aa38-da36e58a02e9',
    0,
    0,
    'Y',
    NOW(),
    100,
    NOW(),
    100,
    '1.1202.90.00',
    'Serviços de pesquisa e desenvolvimento em ciências sociais e humanidades não classificadas em subposições anteriores',
    'Serviços de pesquisa e desenvolvimento em ciências sociais e humanidades'
); -- 1.1202.90.00 (normalized: 112029000)

INSERT INTO lbr_nbs (
    lbr_nbs_id,
    lbr_nbs_uu,
    ad_client_id,
    ad_org_id,
    isactive,
    created,
    createdby,
    updated,
    updatedby,
    value,
    name,
    description
) VALUES (
    10684,
    'c61d024f-5fe7-4b9a-93dc-9e869d2a578b',
    0,
    0,
    'Y',
    NOW(),
    100,
    NOW(),
    100,
    '1.1203.00.00',
    'Serviços de pesquisa e desenvolvimento interdisciplinar',
    'Serviços de pesquisa e desenvolvimento em ciências sociais e humanidades'
); -- 1.1203.00.00 (normalized: 112030000)

INSERT INTO lbr_nbs (
    lbr_nbs_id,
    lbr_nbs_uu,
    ad_client_id,
    ad_org_id,
    isactive,
    created,
    createdby,
    updated,
    updatedby,
    value,
    name,
    description
) VALUES (
    10685,
    'be48e95f-9f47-4559-90be-6fa9a238221d',
    0,
    0,
    'Y',
    NOW(),
    100,
    NOW(),
    100,
    '1.1301',
    'Serviços jurídicos',
    ''
); -- 1.1301 (normalized: 11301)

INSERT INTO lbr_nbs (
    lbr_nbs_id,
    lbr_nbs_uu,
    ad_client_id,
    ad_org_id,
    isactive,
    created,
    createdby,
    updated,
    updatedby,
    value,
    name,
    description
) VALUES (
    10686,
    '8292069a-e2e7-40ec-b852-d8d9653c8451',
    0,
    0,
    'Y',
    NOW(),
    100,
    NOW(),
    100,
    '1.1301.10.00',
    'Serviços de representação e consultoria jurídica criminal',
    'Serviços jurídicos'
); -- 1.1301.10.00 (normalized: 113011000)

INSERT INTO lbr_nbs (
    lbr_nbs_id,
    lbr_nbs_uu,
    ad_client_id,
    ad_org_id,
    isactive,
    created,
    createdby,
    updated,
    updatedby,
    value,
    name,
    description
) VALUES (
    10687,
    'd62cf472-75bd-4e9b-b9bf-49088d17f295',
    0,
    0,
    'Y',
    NOW(),
    100,
    NOW(),
    100,
    '1.1301.20.00',
    'Serviços de representação e consultoria jurídica em outras áreas do direito, exceto consultoria tributária',
    'Serviços jurídicos'
); -- 1.1301.20.00 (normalized: 113012000)

INSERT INTO lbr_nbs (
    lbr_nbs_id,
    lbr_nbs_uu,
    ad_client_id,
    ad_org_id,
    isactive,
    created,
    createdby,
    updated,
    updatedby,
    value,
    name,
    description
) VALUES (
    10688,
    '0551931b-3e2c-4be5-b5c0-fb93569d8969',
    0,
    0,
    'Y',
    NOW(),
    100,
    NOW(),
    100,
    '1.1301.30.00',
    'Serviços de documentação e certificação, exceto os serviços notariais e de registro',
    'Serviços jurídicos'
); -- 1.1301.30.00 (normalized: 113013000)

INSERT INTO lbr_nbs (
    lbr_nbs_id,
    lbr_nbs_uu,
    ad_client_id,
    ad_org_id,
    isactive,
    created,
    createdby,
    updated,
    updatedby,
    value,
    name,
    description
) VALUES (
    10689,
    'fbcf5f0c-549f-45d3-9147-f623aa3f4f5e',
    0,
    0,
    'Y',
    NOW(),
    100,
    NOW(),
    100,
    '1.1301.40.00',
    'Serviços de arbitragem, conciliação e mediação',
    'Serviços jurídicos'
); -- 1.1301.40.00 (normalized: 113014000)

INSERT INTO lbr_nbs (
    lbr_nbs_id,
    lbr_nbs_uu,
    ad_client_id,
    ad_org_id,
    isactive,
    created,
    createdby,
    updated,
    updatedby,
    value,
    name,
    description
) VALUES (
    10690,
    '5595af66-d659-4874-853f-2195d77d4d72',
    0,
    0,
    'Y',
    NOW(),
    100,
    NOW(),
    100,
    '1.1301.90.00',
    'Serviços jurídicos não classificados em subposições anteriores',
    'Serviços jurídicos'
); -- 1.1301.90.00 (normalized: 113019000)

INSERT INTO lbr_nbs (
    lbr_nbs_id,
    lbr_nbs_uu,
    ad_client_id,
    ad_org_id,
    isactive,
    created,
    createdby,
    updated,
    updatedby,
    value,
    name,
    description
) VALUES (
    10691,
    'c4786141-af2b-4665-94c9-4c967c5988eb',
    0,
    0,
    'Y',
    NOW(),
    100,
    NOW(),
    100,
    '1.1302',
    'Serviços de auditoria, contabilidade e escrituração mercantil',
    ''
); -- 1.1302 (normalized: 11302)

INSERT INTO lbr_nbs (
    lbr_nbs_id,
    lbr_nbs_uu,
    ad_client_id,
    ad_org_id,
    isactive,
    created,
    createdby,
    updated,
    updatedby,
    value,
    name,
    description
) VALUES (
    10692,
    'b292df05-7136-4176-98e0-7081d843ae28',
    0,
    0,
    'Y',
    NOW(),
    100,
    NOW(),
    100,
    '1.1302.1',
    'Serviços de auditoria',
    'Serviços de auditoria, contabilidade e escrituração mercantil'
); -- 1.1302.1 (normalized: 113021)

INSERT INTO lbr_nbs (
    lbr_nbs_id,
    lbr_nbs_uu,
    ad_client_id,
    ad_org_id,
    isactive,
    created,
    createdby,
    updated,
    updatedby,
    value,
    name,
    description
) VALUES (
    10693,
    'f26b1f50-373d-4047-b30f-bfae318e228d',
    0,
    0,
    'Y',
    NOW(),
    100,
    NOW(),
    100,
    '1.1302.11.00',
    'Serviços de auditoria contábil',
    'Serviços de auditoria, contabilidade e escrituração mercantil'
); -- 1.1302.11.00 (normalized: 113021100)

INSERT INTO lbr_nbs (
    lbr_nbs_id,
    lbr_nbs_uu,
    ad_client_id,
    ad_org_id,
    isactive,
    created,
    createdby,
    updated,
    updatedby,
    value,
    name,
    description
) VALUES (
    10694,
    'b5966e1a-b12f-40a0-a57c-98b3fe2dcfcf',
    0,
    0,
    'Y',
    NOW(),
    100,
    NOW(),
    100,
    '1.1302.19.00',
    'Serviços de auditoria não classificados em subposições anteriores',
    'Serviços de auditoria, contabilidade e escrituração mercantil'
); -- 1.1302.19.00 (normalized: 113021900)

INSERT INTO lbr_nbs (
    lbr_nbs_id,
    lbr_nbs_uu,
    ad_client_id,
    ad_org_id,
    isactive,
    created,
    createdby,
    updated,
    updatedby,
    value,
    name,
    description
) VALUES (
    10695,
    'da405760-b2bc-4778-8172-f23386fdd2bb',
    0,
    0,
    'Y',
    NOW(),
    100,
    NOW(),
    100,
    '1.1302.2',
    'Serviços de contabilidade e escrituração mercantil',
    'Serviços de auditoria, contabilidade e escrituração mercantil'
); -- 1.1302.2 (normalized: 113022)

INSERT INTO lbr_nbs (
    lbr_nbs_id,
    lbr_nbs_uu,
    ad_client_id,
    ad_org_id,
    isactive,
    created,
    createdby,
    updated,
    updatedby,
    value,
    name,
    description
) VALUES (
    10696,
    '827b0992-6e7a-4bfe-8dca-c92cc26b836b',
    0,
    0,
    'Y',
    NOW(),
    100,
    NOW(),
    100,
    '1.1302.21.00',
    'Serviços de contabilidade',
    'Serviços de auditoria, contabilidade e escrituração mercantil'
); -- 1.1302.21.00 (normalized: 113022100)

INSERT INTO lbr_nbs (
    lbr_nbs_id,
    lbr_nbs_uu,
    ad_client_id,
    ad_org_id,
    isactive,
    created,
    createdby,
    updated,
    updatedby,
    value,
    name,
    description
) VALUES (
    10697,
    '97d48425-20ee-4bdc-aa4b-03cd4274cbaa',
    0,
    0,
    'Y',
    NOW(),
    100,
    NOW(),
    100,
    '1.1302.22.00',
    'Serviços de escrituração mercantil',
    'Serviços de auditoria, contabilidade e escrituração mercantil'
); -- 1.1302.22.00 (normalized: 113022200)

INSERT INTO lbr_nbs (
    lbr_nbs_id,
    lbr_nbs_uu,
    ad_client_id,
    ad_org_id,
    isactive,
    created,
    createdby,
    updated,
    updatedby,
    value,
    name,
    description
) VALUES (
    10698,
    'a83741e7-9e14-430c-ab57-e73a1ab52bd2',
    0,
    0,
    'Y',
    NOW(),
    100,
    NOW(),
    100,
    '1.1302.23.00',
    'Serviços de folha de pagamento',
    'Serviços de auditoria, contabilidade e escrituração mercantil'
); -- 1.1302.23.00 (normalized: 113022300)

INSERT INTO lbr_nbs (
    lbr_nbs_id,
    lbr_nbs_uu,
    ad_client_id,
    ad_org_id,
    isactive,
    created,
    createdby,
    updated,
    updatedby,
    value,
    name,
    description
) VALUES (
    10699,
    '67f6dbd4-b2ca-489c-816e-5efb4a2cd5ac',
    0,
    0,
    'Y',
    NOW(),
    100,
    NOW(),
    100,
    '1.1303',
    'Serviços de consultoria tributária',
    ''
); -- 1.1303 (normalized: 11303)

INSERT INTO lbr_nbs (
    lbr_nbs_id,
    lbr_nbs_uu,
    ad_client_id,
    ad_org_id,
    isactive,
    created,
    createdby,
    updated,
    updatedby,
    value,
    name,
    description
) VALUES (
    10700,
    '31362af0-60c8-4b2f-b3b9-022f6b4d3b71',
    0,
    0,
    'Y',
    NOW(),
    100,
    NOW(),
    100,
    '1.1303.10.00',
    'Serviços de consultoria tributária para pessoas jurídicas',
    'Serviços de consultoria tributária'
); -- 1.1303.10.00 (normalized: 113031000)

INSERT INTO lbr_nbs (
    lbr_nbs_id,
    lbr_nbs_uu,
    ad_client_id,
    ad_org_id,
    isactive,
    created,
    createdby,
    updated,
    updatedby,
    value,
    name,
    description
) VALUES (
    10701,
    'd0e4b973-4357-40fa-8dfa-190207f7f288',
    0,
    0,
    'Y',
    NOW(),
    100,
    NOW(),
    100,
    '1.1303.20.00',
    'Serviços de consultoria tributária para pessoas físicas',
    'Serviços de consultoria tributária'
); -- 1.1303.20.00 (normalized: 113032000)

INSERT INTO lbr_nbs (
    lbr_nbs_id,
    lbr_nbs_uu,
    ad_client_id,
    ad_org_id,
    isactive,
    created,
    createdby,
    updated,
    updatedby,
    value,
    name,
    description
) VALUES (
    10702,
    '185bae00-470e-4934-9b3c-41b9d9e1f9e1',
    0,
    0,
    'Y',
    NOW(),
    100,
    NOW(),
    100,
    '1.1304.00.00',
    'Serviços notariais e de registro',
    'Serviços de consultoria tributária'
); -- 1.1304.00.00 (normalized: 113040000)

INSERT INTO lbr_nbs (
    lbr_nbs_id,
    lbr_nbs_uu,
    ad_client_id,
    ad_org_id,
    isactive,
    created,
    createdby,
    updated,
    updatedby,
    value,
    name,
    description
) VALUES (
    10703,
    '80238ab4-8d9f-45c1-adb0-66b29b7b3657',
    0,
    0,
    'Y',
    NOW(),
    100,
    NOW(),
    100,
    '1.1401',
    'Serviços de gestão empresarial, consultoria em gestão empresarial e assessoria empresarial',
    ''
); -- 1.1401 (normalized: 11401)

INSERT INTO lbr_nbs (
    lbr_nbs_id,
    lbr_nbs_uu,
    ad_client_id,
    ad_org_id,
    isactive,
    created,
    createdby,
    updated,
    updatedby,
    value,
    name,
    description
) VALUES (
    10704,
    'c7d43edd-3197-49e9-9733-b910471e4227',
    0,
    0,
    'Y',
    NOW(),
    100,
    NOW(),
    100,
    '1.1401.1',
    'Serviços de consultoria em gestão empresarial',
    'Serviços de gestão empresarial, consultoria em gestão empresarial e assessoria empresarial'
); -- 1.1401.1 (normalized: 114011)

INSERT INTO lbr_nbs (
    lbr_nbs_id,
    lbr_nbs_uu,
    ad_client_id,
    ad_org_id,
    isactive,
    created,
    createdby,
    updated,
    updatedby,
    value,
    name,
    description
) VALUES (
    10705,
    '5e78e2f5-6500-4667-83f1-50f1faf6eb97',
    0,
    0,
    'Y',
    NOW(),
    100,
    NOW(),
    100,
    '1.1401.11.00',
    'Serviços de consultoria em gestão estratégica',
    'Serviços de gestão empresarial, consultoria em gestão empresarial e assessoria empresarial'
); -- 1.1401.11.00 (normalized: 114011100)

INSERT INTO lbr_nbs (
    lbr_nbs_id,
    lbr_nbs_uu,
    ad_client_id,
    ad_org_id,
    isactive,
    created,
    createdby,
    updated,
    updatedby,
    value,
    name,
    description
) VALUES (
    10706,
    'fe2c0a8e-7a1a-4adb-b9cd-d04418fc9e4b',
    0,
    0,
    'Y',
    NOW(),
    100,
    NOW(),
    100,
    '1.1401.12.00',
    'Serviços de consultoria em gestão financeira',
    'Serviços de gestão empresarial, consultoria em gestão empresarial e assessoria empresarial'
); -- 1.1401.12.00 (normalized: 114011200)

INSERT INTO lbr_nbs (
    lbr_nbs_id,
    lbr_nbs_uu,
    ad_client_id,
    ad_org_id,
    isactive,
    created,
    createdby,
    updated,
    updatedby,
    value,
    name,
    description
) VALUES (
    10707,
    'cdd6fc99-c66a-4c11-8580-589db4783ab8',
    0,
    0,
    'Y',
    NOW(),
    100,
    NOW(),
    100,
    '1.1401.13.00',
    'Serviços de consultoria em gestão de recursos humanos',
    'Serviços de gestão empresarial, consultoria em gestão empresarial e assessoria empresarial'
); -- 1.1401.13.00 (normalized: 114011300)

INSERT INTO lbr_nbs (
    lbr_nbs_id,
    lbr_nbs_uu,
    ad_client_id,
    ad_org_id,
    isactive,
    created,
    createdby,
    updated,
    updatedby,
    value,
    name,
    description
) VALUES (
    10708,
    'b719e865-ec8b-47fa-b4b9-fa28062f6533',
    0,
    0,
    'Y',
    NOW(),
    100,
    NOW(),
    100,
    '1.1401.14.00',
    'Serviços de consultoria em gestão de marketing',
    'Serviços de gestão empresarial, consultoria em gestão empresarial e assessoria empresarial'
); -- 1.1401.14.00 (normalized: 114011400)

INSERT INTO lbr_nbs (
    lbr_nbs_id,
    lbr_nbs_uu,
    ad_client_id,
    ad_org_id,
    isactive,
    created,
    createdby,
    updated,
    updatedby,
    value,
    name,
    description
) VALUES (
    10709,
    '159d51de-3ea7-4c53-973a-530a1d6bbd0d',
    0,
    0,
    'Y',
    NOW(),
    100,
    NOW(),
    100,
    '1.1401.15.00',
    'Serviços de consultoria em gestão operacional',
    'Serviços de gestão empresarial, consultoria em gestão empresarial e assessoria empresarial'
); -- 1.1401.15.00 (normalized: 114011500)

INSERT INTO lbr_nbs (
    lbr_nbs_id,
    lbr_nbs_uu,
    ad_client_id,
    ad_org_id,
    isactive,
    created,
    createdby,
    updated,
    updatedby,
    value,
    name,
    description
) VALUES (
    10710,
    '8578933d-2c5f-4929-9e9b-1d057ce41dd1',
    0,
    0,
    'Y',
    NOW(),
    100,
    NOW(),
    100,
    '1.1401.16.00',
    'Serviços de consultoria em gestão energética',
    'Serviços de gestão empresarial, consultoria em gestão empresarial e assessoria empresarial'
); -- 1.1401.16.00 (normalized: 114011600)

INSERT INTO lbr_nbs (
    lbr_nbs_id,
    lbr_nbs_uu,
    ad_client_id,
    ad_org_id,
    isactive,
    created,
    createdby,
    updated,
    updatedby,
    value,
    name,
    description
) VALUES (
    10711,
    'dfcab8c3-997a-40a8-9e12-ea2416648703',
    0,
    0,
    'Y',
    NOW(),
    100,
    NOW(),
    100,
    '1.1401.17.00',
    'Serviços de consultoria em gestão de cadeia logística',
    'Serviços de gestão empresarial, consultoria em gestão empresarial e assessoria empresarial'
); -- 1.1401.17.00 (normalized: 114011700)

INSERT INTO lbr_nbs (
    lbr_nbs_id,
    lbr_nbs_uu,
    ad_client_id,
    ad_org_id,
    isactive,
    created,
    createdby,
    updated,
    updatedby,
    value,
    name,
    description
) VALUES (
    10712,
    '20b00af2-9f10-483e-a7d1-30923cb1e904',
    0,
    0,
    'Y',
    NOW(),
    100,
    NOW(),
    100,
    '1.1401.18.00',
    'Serviços de consultoria em gestão hospitalar',
    'Serviços de gestão empresarial, consultoria em gestão empresarial e assessoria empresarial'
); -- 1.1401.18.00 (normalized: 114011800)

INSERT INTO lbr_nbs (
    lbr_nbs_id,
    lbr_nbs_uu,
    ad_client_id,
    ad_org_id,
    isactive,
    created,
    createdby,
    updated,
    updatedby,
    value,
    name,
    description
) VALUES (
    10713,
    '0322ef28-6f7c-4565-829b-b5c85e6c86f9',
    0,
    0,
    'Y',
    NOW(),
    100,
    NOW(),
    100,
    '1.1401.19.00',
    'Serviços de consultoria em gestão empresarial não classificados em subposições anteriores',
    'Serviços de gestão empresarial, consultoria em gestão empresarial e assessoria empresarial'
); -- 1.1401.19.00 (normalized: 114011900)

INSERT INTO lbr_nbs (
    lbr_nbs_id,
    lbr_nbs_uu,
    ad_client_id,
    ad_org_id,
    isactive,
    created,
    createdby,
    updated,
    updatedby,
    value,
    name,
    description
) VALUES (
    10714,
    '9eff3a4f-7961-4742-a81b-2a295a02b295',
    0,
    0,
    'Y',
    NOW(),
    100,
    NOW(),
    100,
    '1.1401.2',
    'Serviços de gestão de negócios',
    'Serviços de gestão empresarial, consultoria em gestão empresarial e assessoria empresarial'
); -- 1.1401.2 (normalized: 114012)

INSERT INTO lbr_nbs (
    lbr_nbs_id,
    lbr_nbs_uu,
    ad_client_id,
    ad_org_id,
    isactive,
    created,
    createdby,
    updated,
    updatedby,
    value,
    name,
    description
) VALUES (
    10715,
    '90e7759b-1341-4dd3-9e2e-01ffc1775a2c',
    0,
    0,
    'Y',
    NOW(),
    100,
    NOW(),
    100,
    '1.1401.21.00',
    'Serviços de gestão em processos de negócios',
    'Serviços de gestão empresarial, consultoria em gestão empresarial e assessoria empresarial'
); -- 1.1401.21.00 (normalized: 114012100)

INSERT INTO lbr_nbs (
    lbr_nbs_id,
    lbr_nbs_uu,
    ad_client_id,
    ad_org_id,
    isactive,
    created,
    createdby,
    updated,
    updatedby,
    value,
    name,
    description
) VALUES (
    10716,
    'a3fc2bdc-5af4-4cf2-9df4-9de8b85e4673',
    0,
    0,
    'Y',
    NOW(),
    100,
    NOW(),
    100,
    '1.1401.22.00',
    'Serviços de gestão hospitalar',
    'Serviços de gestão empresarial, consultoria em gestão empresarial e assessoria empresarial'
); -- 1.1401.22.00 (normalized: 114012200)

INSERT INTO lbr_nbs (
    lbr_nbs_id,
    lbr_nbs_uu,
    ad_client_id,
    ad_org_id,
    isactive,
    created,
    createdby,
    updated,
    updatedby,
    value,
    name,
    description
) VALUES (
    10717,
    '75acd054-60da-4e76-98d8-a0458b37ac57',
    0,
    0,
    'Y',
    NOW(),
    100,
    NOW(),
    100,
    '1.1401.29.00',
    'Serviços de gestão não classificados em subposições anteriores',
    'Serviços de gestão empresarial, consultoria em gestão empresarial e assessoria empresarial'
); -- 1.1401.29.00 (normalized: 114012900)

INSERT INTO lbr_nbs (
    lbr_nbs_id,
    lbr_nbs_uu,
    ad_client_id,
    ad_org_id,
    isactive,
    created,
    createdby,
    updated,
    updatedby,
    value,
    name,
    description
) VALUES (
    10718,
    'e78765bc-0829-42e6-a03b-e6a0ffb175a2',
    0,
    0,
    'Y',
    NOW(),
    100,
    NOW(),
    100,
    '1.1401.3',
    'Serviços de assessoria empresarial',
    'Serviços de gestão empresarial, consultoria em gestão empresarial e assessoria empresarial'
); -- 1.1401.3 (normalized: 114013)

INSERT INTO lbr_nbs (
    lbr_nbs_id,
    lbr_nbs_uu,
    ad_client_id,
    ad_org_id,
    isactive,
    created,
    createdby,
    updated,
    updatedby,
    value,
    name,
    description
) VALUES (
    10719,
    'ece5e893-51c9-43d8-88c6-ebdab832d931',
    0,
    0,
    'Y',
    NOW(),
    100,
    NOW(),
    100,
    '1.1401.31.00',
    'Serviços de assessoria de imprensa',
    'Serviços de gestão empresarial, consultoria em gestão empresarial e assessoria empresarial'
); -- 1.1401.31.00 (normalized: 114013100)

INSERT INTO lbr_nbs (
    lbr_nbs_id,
    lbr_nbs_uu,
    ad_client_id,
    ad_org_id,
    isactive,
    created,
    createdby,
    updated,
    updatedby,
    value,
    name,
    description
) VALUES (
    10720,
    '0662f4c5-0054-418f-89b5-1b1dcd6f192f',
    0,
    0,
    'Y',
    NOW(),
    100,
    NOW(),
    100,
    '1.1401.32.00',
    'Serviços de relações públicas',
    'Serviços de gestão empresarial, consultoria em gestão empresarial e assessoria empresarial'
); -- 1.1401.32.00 (normalized: 114013200)

INSERT INTO lbr_nbs (
    lbr_nbs_id,
    lbr_nbs_uu,
    ad_client_id,
    ad_org_id,
    isactive,
    created,
    createdby,
    updated,
    updatedby,
    value,
    name,
    description
) VALUES (
    10721,
    'f3d9e6ce-812b-487b-a6c5-839ba27e6c99',
    0,
    0,
    'Y',
    NOW(),
    100,
    NOW(),
    100,
    '1.1401.39.00',
    'Serviços de assessoria empresarial não classificados em subposições anteriores',
    'Serviços de gestão empresarial, consultoria em gestão empresarial e assessoria empresarial'
); -- 1.1401.39.00 (normalized: 114013900)

INSERT INTO lbr_nbs (
    lbr_nbs_id,
    lbr_nbs_uu,
    ad_client_id,
    ad_org_id,
    isactive,
    created,
    createdby,
    updated,
    updatedby,
    value,
    name,
    description
) VALUES (
    10722,
    '68b3759b-b2e7-460d-849d-9bbccff77994',
    0,
    0,
    'Y',
    NOW(),
    100,
    NOW(),
    100,
    '1.1402',
    'Serviços de arquitetura, de planejamento urbano e de áreas rurais e de paisagismo',
    ''
); -- 1.1402 (normalized: 11402)

INSERT INTO lbr_nbs (
    lbr_nbs_id,
    lbr_nbs_uu,
    ad_client_id,
    ad_org_id,
    isactive,
    created,
    createdby,
    updated,
    updatedby,
    value,
    name,
    description
) VALUES (
    10723,
    'c9173366-d6f7-4d94-9d1b-b5c779d89a43',
    0,
    0,
    'Y',
    NOW(),
    100,
    NOW(),
    100,
    '1.1402.1',
    'Serviços de arquitetura',
    'Serviços de arquitetura, de planejamento urbano e de áreas rurais e de paisagismo'
); -- 1.1402.1 (normalized: 114021)

INSERT INTO lbr_nbs (
    lbr_nbs_id,
    lbr_nbs_uu,
    ad_client_id,
    ad_org_id,
    isactive,
    created,
    createdby,
    updated,
    updatedby,
    value,
    name,
    description
) VALUES (
    10724,
    '7fb9d637-b79b-4231-9332-92f759507046',
    0,
    0,
    'Y',
    NOW(),
    100,
    NOW(),
    100,
    '1.1402.11.00',
    'Serviços de consultoria em arquitetura',
    'Serviços de arquitetura, de planejamento urbano e de áreas rurais e de paisagismo'
); -- 1.1402.11.00 (normalized: 114021100)

INSERT INTO lbr_nbs (
    lbr_nbs_id,
    lbr_nbs_uu,
    ad_client_id,
    ad_org_id,
    isactive,
    created,
    createdby,
    updated,
    updatedby,
    value,
    name,
    description
) VALUES (
    10725,
    'd3faea3d-7249-40a8-aa07-203a30c448d8',
    0,
    0,
    'Y',
    NOW(),
    100,
    NOW(),
    100,
    '1.1402.12.00',
    'Serviços de arquitetura para projetos de construções residenciais',
    'Serviços de arquitetura, de planejamento urbano e de áreas rurais e de paisagismo'
); -- 1.1402.12.00 (normalized: 114021200)

INSERT INTO lbr_nbs (
    lbr_nbs_id,
    lbr_nbs_uu,
    ad_client_id,
    ad_org_id,
    isactive,
    created,
    createdby,
    updated,
    updatedby,
    value,
    name,
    description
) VALUES (
    10726,
    '131410a2-4ee0-4fd0-abea-8b2dccd3e9ab',
    0,
    0,
    'Y',
    NOW(),
    100,
    NOW(),
    100,
    '1.1402.13.00',
    'Serviços de arquitetura para projetos de construções não residenciais',
    'Serviços de arquitetura, de planejamento urbano e de áreas rurais e de paisagismo'
); -- 1.1402.13.00 (normalized: 114021300)

INSERT INTO lbr_nbs (
    lbr_nbs_id,
    lbr_nbs_uu,
    ad_client_id,
    ad_org_id,
    isactive,
    created,
    createdby,
    updated,
    updatedby,
    value,
    name,
    description
) VALUES (
    10727,
    '7adad91e-154b-4a78-b21c-f6085ce30348',
    0,
    0,
    'Y',
    NOW(),
    100,
    NOW(),
    100,
    '1.1402.14.00',
    'Serviços de arquitetura para restauração de prédios históricos',
    'Serviços de arquitetura, de planejamento urbano e de áreas rurais e de paisagismo'
); -- 1.1402.14.00 (normalized: 114021400)

INSERT INTO lbr_nbs (
    lbr_nbs_id,
    lbr_nbs_uu,
    ad_client_id,
    ad_org_id,
    isactive,
    created,
    createdby,
    updated,
    updatedby,
    value,
    name,
    description
) VALUES (
    10728,
    'b3c80f98-01ae-48d3-9ad3-a00a35f4d25a',
    0,
    0,
    'Y',
    NOW(),
    100,
    NOW(),
    100,
    '1.1402.15.00',
    'Serviços de arquitetura relativos ao acompanhamento e fiscalização da execução de projetos arquitetônicos e urbanísticos',
    'Serviços de arquitetura, de planejamento urbano e de áreas rurais e de paisagismo'
); -- 1.1402.15.00 (normalized: 114021500)

INSERT INTO lbr_nbs (
    lbr_nbs_id,
    lbr_nbs_uu,
    ad_client_id,
    ad_org_id,
    isactive,
    created,
    createdby,
    updated,
    updatedby,
    value,
    name,
    description
) VALUES (
    10729,
    '5ec0b215-037d-4bd0-a151-89e6cec2400b',
    0,
    0,
    'Y',
    NOW(),
    100,
    NOW(),
    100,
    '1.1402.2',
    'Serviços de planejamento urbano e de áreas rurais',
    'Serviços de arquitetura, de planejamento urbano e de áreas rurais e de paisagismo'
); -- 1.1402.2 (normalized: 114022)

INSERT INTO lbr_nbs (
    lbr_nbs_id,
    lbr_nbs_uu,
    ad_client_id,
    ad_org_id,
    isactive,
    created,
    createdby,
    updated,
    updatedby,
    value,
    name,
    description
) VALUES (
    10730,
    'ef8361ed-ac06-495a-a417-4e2d3111976e',
    0,
    0,
    'Y',
    NOW(),
    100,
    NOW(),
    100,
    '1.1402.21.00',
    'Serviços de planejamento urbano',
    'Serviços de arquitetura, de planejamento urbano e de áreas rurais e de paisagismo'
); -- 1.1402.21.00 (normalized: 114022100)

INSERT INTO lbr_nbs (
    lbr_nbs_id,
    lbr_nbs_uu,
    ad_client_id,
    ad_org_id,
    isactive,
    created,
    createdby,
    updated,
    updatedby,
    value,
    name,
    description
) VALUES (
    10731,
    'df8b5cef-2d4b-4fd3-b0ee-b980d144e9d6',
    0,
    0,
    'Y',
    NOW(),
    100,
    NOW(),
    100,
    '1.1402.22.00',
    'Serviços de planejamento de áreas rurais',
    'Serviços de arquitetura, de planejamento urbano e de áreas rurais e de paisagismo'
); -- 1.1402.22.00 (normalized: 114022200)

INSERT INTO lbr_nbs (
    lbr_nbs_id,
    lbr_nbs_uu,
    ad_client_id,
    ad_org_id,
    isactive,
    created,
    createdby,
    updated,
    updatedby,
    value,
    name,
    description
) VALUES (
    10732,
    'e91cb133-1d52-4ba5-b9fd-3652ddf57806',
    0,
    0,
    'Y',
    NOW(),
    100,
    NOW(),
    100,
    '1.1402.3',
    'Serviços de paisagismo',
    'Serviços de arquitetura, de planejamento urbano e de áreas rurais e de paisagismo'
); -- 1.1402.3 (normalized: 114023)

INSERT INTO lbr_nbs (
    lbr_nbs_id,
    lbr_nbs_uu,
    ad_client_id,
    ad_org_id,
    isactive,
    created,
    createdby,
    updated,
    updatedby,
    value,
    name,
    description
) VALUES (
    10733,
    'a1017504-1e4a-40ae-adb1-baf3229403b6',
    0,
    0,
    'Y',
    NOW(),
    100,
    NOW(),
    100,
    '1.1402.31.00',
    'Serviços de consultoria em paisagismo',
    'Serviços de arquitetura, de planejamento urbano e de áreas rurais e de paisagismo'
); -- 1.1402.31.00 (normalized: 114023100)

INSERT INTO lbr_nbs (
    lbr_nbs_id,
    lbr_nbs_uu,
    ad_client_id,
    ad_org_id,
    isactive,
    created,
    createdby,
    updated,
    updatedby,
    value,
    name,
    description
) VALUES (
    10734,
    'ff52538f-4d0d-4d0e-b286-e04c95d701ae',
    0,
    0,
    'Y',
    NOW(),
    100,
    NOW(),
    100,
    '1.1402.32.00',
    'Serviços de paisagismo, exceto consultoria',
    'Serviços de arquitetura, de planejamento urbano e de áreas rurais e de paisagismo'
); -- 1.1402.32.00 (normalized: 114023200)

INSERT INTO lbr_nbs (
    lbr_nbs_id,
    lbr_nbs_uu,
    ad_client_id,
    ad_org_id,
    isactive,
    created,
    createdby,
    updated,
    updatedby,
    value,
    name,
    description
) VALUES (
    10735,
    '8b154eaf-e03a-455c-940e-a3a2d34979c2',
    0,
    0,
    'Y',
    NOW(),
    100,
    NOW(),
    100,
    '1.1402.90.00',
    'Serviços de arquitetura, de planejamento urbano e de áreas rurais e de paisagismo não classificados em subposições anteriores',
    'Serviços de arquitetura, de planejamento urbano e de áreas rurais e de paisagismo'
); -- 1.1402.90.00 (normalized: 114029000)

INSERT INTO lbr_nbs (
    lbr_nbs_id,
    lbr_nbs_uu,
    ad_client_id,
    ad_org_id,
    isactive,
    created,
    createdby,
    updated,
    updatedby,
    value,
    name,
    description
) VALUES (
    10736,
    'a4ecc8b2-c2a6-49f9-ba71-cb48561f61a8',
    0,
    0,
    'Y',
    NOW(),
    100,
    NOW(),
    100,
    '1.1403',
    'Serviços de engenharia',
    ''
); -- 1.1403 (normalized: 11403)

INSERT INTO lbr_nbs (
    lbr_nbs_id,
    lbr_nbs_uu,
    ad_client_id,
    ad_org_id,
    isactive,
    created,
    createdby,
    updated,
    updatedby,
    value,
    name,
    description
) VALUES (
    10737,
    'dfb266a5-f33a-4c4d-8c55-2e0d30fffcff',
    0,
    0,
    'Y',
    NOW(),
    100,
    NOW(),
    100,
    '1.1403.10.00',
    'Serviços de consultoria em engenharia',
    'Serviços de engenharia'
); -- 1.1403.10.00 (normalized: 114031000)

INSERT INTO lbr_nbs (
    lbr_nbs_id,
    lbr_nbs_uu,
    ad_client_id,
    ad_org_id,
    isactive,
    created,
    createdby,
    updated,
    updatedby,
    value,
    name,
    description
) VALUES (
    10738,
    'eb80cf29-6837-4b57-a666-f36dc389cfae',
    0,
    0,
    'Y',
    NOW(),
    100,
    NOW(),
    100,
    '1.1403.2',
    'Serviços de engenharia para projetos específicos',
    'Serviços de engenharia'
); -- 1.1403.2 (normalized: 114032)

INSERT INTO lbr_nbs (
    lbr_nbs_id,
    lbr_nbs_uu,
    ad_client_id,
    ad_org_id,
    isactive,
    created,
    createdby,
    updated,
    updatedby,
    value,
    name,
    description
) VALUES (
    10739,
    '4bd9d469-b26b-4776-9f08-550517943c2a',
    0,
    0,
    'Y',
    NOW(),
    100,
    NOW(),
    100,
    '1.1403.21',
    'Serviços de engenharia para projetos de construção',
    'Serviços de engenharia'
); -- 1.1403.21 (normalized: 1140321)

INSERT INTO lbr_nbs (
    lbr_nbs_id,
    lbr_nbs_uu,
    ad_client_id,
    ad_org_id,
    isactive,
    created,
    createdby,
    updated,
    updatedby,
    value,
    name,
    description
) VALUES (
    10740,
    'a65c4bf2-7bff-4a1f-826d-91132cbd9f0a',
    0,
    0,
    'Y',
    NOW(),
    100,
    NOW(),
    100,
    '1.1403.21.10',
    'Serviços de engenharia para projetos de construção residencial',
    'Serviços de engenharia'
); -- 1.1403.21.10 (normalized: 114032110)

INSERT INTO lbr_nbs (
    lbr_nbs_id,
    lbr_nbs_uu,
    ad_client_id,
    ad_org_id,
    isactive,
    created,
    createdby,
    updated,
    updatedby,
    value,
    name,
    description
) VALUES (
    10741,
    'f532cb81-059c-4e02-96b0-6ed18b934b8e',
    0,
    0,
    'Y',
    NOW(),
    100,
    NOW(),
    100,
    '1.1403.21.20',
    'Serviços de engenharia para projetos de construção não-residencial',
    'Serviços de engenharia'
); -- 1.1403.21.20 (normalized: 114032120)

INSERT INTO lbr_nbs (
    lbr_nbs_id,
    lbr_nbs_uu,
    ad_client_id,
    ad_org_id,
    isactive,
    created,
    createdby,
    updated,
    updatedby,
    value,
    name,
    description
) VALUES (
    10742,
    '873b00ad-8f93-4504-8eac-c551b6546190',
    0,
    0,
    'Y',
    NOW(),
    100,
    NOW(),
    100,
    '1.1403.22',
    'Serviços de engenharia para projetos industriais e de fabricação, exceto para projetos de energia',
    'Serviços de engenharia'
); -- 1.1403.22 (normalized: 1140322)

INSERT INTO lbr_nbs (
    lbr_nbs_id,
    lbr_nbs_uu,
    ad_client_id,
    ad_org_id,
    isactive,
    created,
    createdby,
    updated,
    updatedby,
    value,
    name,
    description
) VALUES (
    10743,
    '4916950f-2451-4c32-ab1a-67c5d2dfddb8',
    0,
    0,
    'Y',
    NOW(),
    100,
    NOW(),
    100,
    '1.1403.22.1',
    'Serviços de engenharia para exploração de minerais, petróleo, gás e biocombustíveis',
    'Serviços de engenharia'
); -- 1.1403.22.1 (normalized: 11403221)

INSERT INTO lbr_nbs (
    lbr_nbs_id,
    lbr_nbs_uu,
    ad_client_id,
    ad_org_id,
    isactive,
    created,
    createdby,
    updated,
    updatedby,
    value,
    name,
    description
) VALUES (
    10744,
    '7675ca45-423f-49f6-8891-bb30240d8a17',
    0,
    0,
    'Y',
    NOW(),
    100,
    NOW(),
    100,
    '1.1403.22.11',
    'Serviços de engenharia para projetos de exploração de minerais',
    'Serviços de engenharia'
); -- 1.1403.22.11 (normalized: 114032211)

INSERT INTO lbr_nbs (
    lbr_nbs_id,
    lbr_nbs_uu,
    ad_client_id,
    ad_org_id,
    isactive,
    created,
    createdby,
    updated,
    updatedby,
    value,
    name,
    description
) VALUES (
    10745,
    '18b22ac4-5e89-44f4-8a45-5ddabffd7ca0',
    0,
    0,
    'Y',
    NOW(),
    100,
    NOW(),
    100,
    '1.1403.22.12',
    'Serviços de engenharia para projetos de exploração de petróleo e gás',
    'Serviços de engenharia'
); -- 1.1403.22.12 (normalized: 114032212)

INSERT INTO lbr_nbs (
    lbr_nbs_id,
    lbr_nbs_uu,
    ad_client_id,
    ad_org_id,
    isactive,
    created,
    createdby,
    updated,
    updatedby,
    value,
    name,
    description
) VALUES (
    10746,
    '2cb6af4d-bcdd-421e-b4f6-89c7e65ea5c6',
    0,
    0,
    'Y',
    NOW(),
    100,
    NOW(),
    100,
    '1.1403.22.13',
    'Serviços de engenharia para projetos de refino de petróleo e petroquímica',
    'Serviços de engenharia'
); -- 1.1403.22.13 (normalized: 114032213)

INSERT INTO lbr_nbs (
    lbr_nbs_id,
    lbr_nbs_uu,
    ad_client_id,
    ad_org_id,
    isactive,
    created,
    createdby,
    updated,
    updatedby,
    value,
    name,
    description
) VALUES (
    10747,
    '75ef19f1-e086-45af-a1a8-2ecb8c8699ab',
    0,
    0,
    'Y',
    NOW(),
    100,
    NOW(),
    100,
    '1.1403.22.14',
    'Serviços de engenharia para projetos de unidades de produção de biocombustíveis',
    'Serviços de engenharia'
); -- 1.1403.22.14 (normalized: 114032214)

INSERT INTO lbr_nbs (
    lbr_nbs_id,
    lbr_nbs_uu,
    ad_client_id,
    ad_org_id,
    isactive,
    created,
    createdby,
    updated,
    updatedby,
    value,
    name,
    description
) VALUES (
    10748,
    '4566437f-e4c4-4e8b-b6c1-aed52555b03e',
    0,
    0,
    'Y',
    NOW(),
    100,
    NOW(),
    100,
    '1.1403.22.2',
    'Serviços de engenharia para projetos de veículos',
    'Serviços de engenharia'
); -- 1.1403.22.2 (normalized: 11403222)

INSERT INTO lbr_nbs (
    lbr_nbs_id,
    lbr_nbs_uu,
    ad_client_id,
    ad_org_id,
    isactive,
    created,
    createdby,
    updated,
    updatedby,
    value,
    name,
    description
) VALUES (
    10749,
    '9702e53f-0a9d-413e-ad97-f6145a8d7d50',
    0,
    0,
    'Y',
    NOW(),
    100,
    NOW(),
    100,
    '1.1403.22.21',
    'Serviços de engenharia para projetos de veículos terrestres',
    'Serviços de engenharia'
); -- 1.1403.22.21 (normalized: 114032221)

INSERT INTO lbr_nbs (
    lbr_nbs_id,
    lbr_nbs_uu,
    ad_client_id,
    ad_org_id,
    isactive,
    created,
    createdby,
    updated,
    updatedby,
    value,
    name,
    description
) VALUES (
    10750,
    '6cde0bc0-d39d-45e3-8bde-22fec21515d6',
    0,
    0,
    'Y',
    NOW(),
    100,
    NOW(),
    100,
    '1.1403.22.22',
    'Serviços de engenharia para projetos de embarcações',
    'Serviços de engenharia'
); -- 1.1403.22.22 (normalized: 114032222)

INSERT INTO lbr_nbs (
    lbr_nbs_id,
    lbr_nbs_uu,
    ad_client_id,
    ad_org_id,
    isactive,
    created,
    createdby,
    updated,
    updatedby,
    value,
    name,
    description
) VALUES (
    10751,
    '6e7cd4b3-67e7-4589-a35b-8980b0a6c7fb',
    0,
    0,
    'Y',
    NOW(),
    100,
    NOW(),
    100,
    '1.1403.22.23',
    'Serviços de engenharia para projetos de veículos aéreos e aeroespaciais',
    'Serviços de engenharia'
); -- 1.1403.22.23 (normalized: 114032223)

INSERT INTO lbr_nbs (
    lbr_nbs_id,
    lbr_nbs_uu,
    ad_client_id,
    ad_org_id,
    isactive,
    created,
    createdby,
    updated,
    updatedby,
    value,
    name,
    description
) VALUES (
    10752,
    '9fe967f2-3bc3-4031-8833-e9be8e77a7b9',
    0,
    0,
    'Y',
    NOW(),
    100,
    NOW(),
    100,
    '1.1403.22.90',
    'Serviços de engenharia para outros projetos industriais e de fabricação, exceto para projetos de energia',
    'Serviços de engenharia'
); -- 1.1403.22.90 (normalized: 114032290)

INSERT INTO lbr_nbs (
    lbr_nbs_id,
    lbr_nbs_uu,
    ad_client_id,
    ad_org_id,
    isactive,
    created,
    createdby,
    updated,
    updatedby,
    value,
    name,
    description
) VALUES (
    10753,
    '4aeb869d-1a01-4c21-8eb3-e82915b5c55f',
    0,
    0,
    'Y',
    NOW(),
    100,
    NOW(),
    100,
    '1.1403.23.00',
    'Serviços de engenharia para projetos de infraestrutura de transportes',
    'Serviços de engenharia'
); -- 1.1403.23.00 (normalized: 114032300)

INSERT INTO lbr_nbs (
    lbr_nbs_id,
    lbr_nbs_uu,
    ad_client_id,
    ad_org_id,
    isactive,
    created,
    createdby,
    updated,
    updatedby,
    value,
    name,
    description
) VALUES (
    10754,
    '62c1873f-7ddd-439c-bed3-069a9fa8d77b',
    0,
    0,
    'Y',
    NOW(),
    100,
    NOW(),
    100,
    '1.1403.24.00',
    'Serviços de engenharia para projetos de energia',
    'Serviços de engenharia'
); -- 1.1403.24.00 (normalized: 114032400)

INSERT INTO lbr_nbs (
    lbr_nbs_id,
    lbr_nbs_uu,
    ad_client_id,
    ad_org_id,
    isactive,
    created,
    createdby,
    updated,
    updatedby,
    value,
    name,
    description
) VALUES (
    10755,
    '27fb45e6-0585-43a1-be82-e7bd235b95f5',
    0,
    0,
    'Y',
    NOW(),
    100,
    NOW(),
    100,
    '1.1403.25.00',
    'Serviços de engenharia para projetos de telecomunicações, radiodifusão e televisão',
    'Serviços de engenharia'
); -- 1.1403.25.00 (normalized: 114032500)

INSERT INTO lbr_nbs (
    lbr_nbs_id,
    lbr_nbs_uu,
    ad_client_id,
    ad_org_id,
    isactive,
    created,
    createdby,
    updated,
    updatedby,
    value,
    name,
    description
) VALUES (
    10756,
    '4a8d1093-83d3-4e2a-ba64-634672151cf8',
    0,
    0,
    'Y',
    NOW(),
    100,
    NOW(),
    100,
    '1.1403.26.00',
    'Serviços de engenharia para projetos de gerenciamento de resíduos (perigosos e não perigosos)',
    'Serviços de engenharia'
); -- 1.1403.26.00 (normalized: 114032600)

INSERT INTO lbr_nbs (
    lbr_nbs_id,
    lbr_nbs_uu,
    ad_client_id,
    ad_org_id,
    isactive,
    created,
    createdby,
    updated,
    updatedby,
    value,
    name,
    description
) VALUES (
    10757,
    '4798213f-a1de-451c-ba12-f9d6f63c4e66',
    0,
    0,
    'Y',
    NOW(),
    100,
    NOW(),
    100,
    '1.1403.27.00',
    'Serviços de engenharia para projetos de distribuição de água e rede de esgoto',
    'Serviços de engenharia'
); -- 1.1403.27.00 (normalized: 114032700)

INSERT INTO lbr_nbs (
    lbr_nbs_id,
    lbr_nbs_uu,
    ad_client_id,
    ad_org_id,
    isactive,
    created,
    createdby,
    updated,
    updatedby,
    value,
    name,
    description
) VALUES (
    10758,
    '732f37ce-2be3-48f2-b3e4-eed3061d09f8',
    0,
    0,
    'Y',
    NOW(),
    100,
    NOW(),
    100,
    '1.1403.29.00',
    'Serviços de engenharia para outros projetos',
    'Serviços de engenharia'
); -- 1.1403.29.00 (normalized: 114032900)

INSERT INTO lbr_nbs (
    lbr_nbs_id,
    lbr_nbs_uu,
    ad_client_id,
    ad_org_id,
    isactive,
    created,
    createdby,
    updated,
    updatedby,
    value,
    name,
    description
) VALUES (
    10759,
    '7595f558-9aba-42f0-aba1-076615a1240d',
    0,
    0,
    'Y',
    NOW(),
    100,
    NOW(),
    100,
    '1.1403.30.00',
    'Serviços de gerenciamento de projetos de construção',
    'Serviços de engenharia'
); -- 1.1403.30.00 (normalized: 114033000)

INSERT INTO lbr_nbs (
    lbr_nbs_id,
    lbr_nbs_uu,
    ad_client_id,
    ad_org_id,
    isactive,
    created,
    createdby,
    updated,
    updatedby,
    value,
    name,
    description
) VALUES (
    10760,
    'a517c197-6b3a-413d-aa52-d14c5f536e9e',
    0,
    0,
    'Y',
    NOW(),
    100,
    NOW(),
    100,
    '1.1403.90.00',
    'Serviços de engenharia não classificados em subposições anteriores',
    'Serviços de engenharia'
); -- 1.1403.90.00 (normalized: 114039000)

INSERT INTO lbr_nbs (
    lbr_nbs_id,
    lbr_nbs_uu,
    ad_client_id,
    ad_org_id,
    isactive,
    created,
    createdby,
    updated,
    updatedby,
    value,
    name,
    description
) VALUES (
    10761,
    '4d89565f-8580-4a2c-9746-e5d697c74c7e',
    0,
    0,
    'Y',
    NOW(),
    100,
    NOW(),
    100,
    '1.1404',
    'Serviços científicos e outros serviços técnicos',
    ''
); -- 1.1404 (normalized: 11404)

INSERT INTO lbr_nbs (
    lbr_nbs_id,
    lbr_nbs_uu,
    ad_client_id,
    ad_org_id,
    isactive,
    created,
    createdby,
    updated,
    updatedby,
    value,
    name,
    description
) VALUES (
    10762,
    '56439c9b-434a-4005-87a2-21244dc9c33e',
    0,
    0,
    'Y',
    NOW(),
    100,
    NOW(),
    100,
    '1.1404.1',
    'Serviços geológicos, geofísicos e outros de prospecção',
    'Serviços científicos e outros serviços técnicos'
); -- 1.1404.1 (normalized: 114041)

INSERT INTO lbr_nbs (
    lbr_nbs_id,
    lbr_nbs_uu,
    ad_client_id,
    ad_org_id,
    isactive,
    created,
    createdby,
    updated,
    updatedby,
    value,
    name,
    description
) VALUES (
    10763,
    '76a4ec23-62d2-4f3f-8123-4833052a9238',
    0,
    0,
    'Y',
    NOW(),
    100,
    NOW(),
    100,
    '1.1404.11.00',
    'Serviços de consultoria geológica e geofísica',
    'Serviços científicos e outros serviços técnicos'
); -- 1.1404.11.00 (normalized: 114041100)

INSERT INTO lbr_nbs (
    lbr_nbs_id,
    lbr_nbs_uu,
    ad_client_id,
    ad_org_id,
    isactive,
    created,
    createdby,
    updated,
    updatedby,
    value,
    name,
    description
) VALUES (
    10764,
    '60d8285f-dc9e-43fc-a79b-5fce62bd6414',
    0,
    0,
    'Y',
    NOW(),
    100,
    NOW(),
    100,
    '1.1404.12.00',
    'Serviços geofísicos',
    'Serviços científicos e outros serviços técnicos'
); -- 1.1404.12.00 (normalized: 114041200)

INSERT INTO lbr_nbs (
    lbr_nbs_id,
    lbr_nbs_uu,
    ad_client_id,
    ad_org_id,
    isactive,
    created,
    createdby,
    updated,
    updatedby,
    value,
    name,
    description
) VALUES (
    10765,
    'ecf7cc58-bee2-471c-82fb-bda53169be89',
    0,
    0,
    'Y',
    NOW(),
    100,
    NOW(),
    100,
    '1.1404.13.00',
    'Serviços geoquímicos',
    'Serviços científicos e outros serviços técnicos'
); -- 1.1404.13.00 (normalized: 114041300)

INSERT INTO lbr_nbs (
    lbr_nbs_id,
    lbr_nbs_uu,
    ad_client_id,
    ad_org_id,
    isactive,
    created,
    createdby,
    updated,
    updatedby,
    value,
    name,
    description
) VALUES (
    10766,
    '0580dfe7-720a-4c6d-ab9e-2b961b62afb7',
    0,
    0,
    'Y',
    NOW(),
    100,
    NOW(),
    100,
    '1.1404.14.00',
    'Serviços de informações para avaliação e exploração de recursos naturais',
    'Serviços científicos e outros serviços técnicos'
); -- 1.1404.14.00 (normalized: 114041400)

INSERT INTO lbr_nbs (
    lbr_nbs_id,
    lbr_nbs_uu,
    ad_client_id,
    ad_org_id,
    isactive,
    created,
    createdby,
    updated,
    updatedby,
    value,
    name,
    description
) VALUES (
    10767,
    'c8ea2ccb-eed1-4a9f-90f2-84cbd9d7d525',
    0,
    0,
    'Y',
    NOW(),
    100,
    NOW(),
    100,
    '1.1404.19.00',
    'Serviços geológicos, geofísicos e outros de prospecção não classificados em subposições anteriores',
    'Serviços científicos e outros serviços técnicos'
); -- 1.1404.19.00 (normalized: 114041900)

INSERT INTO lbr_nbs (
    lbr_nbs_id,
    lbr_nbs_uu,
    ad_client_id,
    ad_org_id,
    isactive,
    created,
    createdby,
    updated,
    updatedby,
    value,
    name,
    description
) VALUES (
    10768,
    'b78d7012-c411-4a1a-a882-7115a2e5ea6a',
    0,
    0,
    'Y',
    NOW(),
    100,
    NOW(),
    100,
    '1.1404.2',
    'Serviços topográficos e cartográficos',
    'Serviços científicos e outros serviços técnicos'
); -- 1.1404.2 (normalized: 114042)

INSERT INTO lbr_nbs (
    lbr_nbs_id,
    lbr_nbs_uu,
    ad_client_id,
    ad_org_id,
    isactive,
    created,
    createdby,
    updated,
    updatedby,
    value,
    name,
    description
) VALUES (
    10769,
    '969946f6-0830-4d38-a2e9-92aadda8c494',
    0,
    0,
    'Y',
    NOW(),
    100,
    NOW(),
    100,
    '1.1404.21.00',
    'Serviços topográficos',
    'Serviços científicos e outros serviços técnicos'
); -- 1.1404.21.00 (normalized: 114042100)

INSERT INTO lbr_nbs (
    lbr_nbs_id,
    lbr_nbs_uu,
    ad_client_id,
    ad_org_id,
    isactive,
    created,
    createdby,
    updated,
    updatedby,
    value,
    name,
    description
) VALUES (
    10770,
    '85f9ec27-5690-49cb-9391-d09c1aef54ab',
    0,
    0,
    'Y',
    NOW(),
    100,
    NOW(),
    100,
    '1.1404.22.00',
    'Serviços cartográficos',
    'Serviços científicos e outros serviços técnicos'
); -- 1.1404.22.00 (normalized: 114042200)

INSERT INTO lbr_nbs (
    lbr_nbs_id,
    lbr_nbs_uu,
    ad_client_id,
    ad_org_id,
    isactive,
    created,
    createdby,
    updated,
    updatedby,
    value,
    name,
    description
) VALUES (
    10771,
    '4e8a2a7b-76f1-4819-b500-a2ab441dfd4f',
    0,
    0,
    'Y',
    NOW(),
    100,
    NOW(),
    100,
    '1.1404.30.00',
    'Serviços meteorológicos e de previsão do tempo',
    'Serviços científicos e outros serviços técnicos'
); -- 1.1404.30.00 (normalized: 114043000)

INSERT INTO lbr_nbs (
    lbr_nbs_id,
    lbr_nbs_uu,
    ad_client_id,
    ad_org_id,
    isactive,
    created,
    createdby,
    updated,
    updatedby,
    value,
    name,
    description
) VALUES (
    10772,
    'e250e859-87b6-4c04-ac9e-f1d2cec5c72d',
    0,
    0,
    'Y',
    NOW(),
    100,
    NOW(),
    100,
    '1.1404.4',
    'Serviços de análise e exames técnicos',
    'Serviços científicos e outros serviços técnicos'
); -- 1.1404.4 (normalized: 114044)

INSERT INTO lbr_nbs (
    lbr_nbs_id,
    lbr_nbs_uu,
    ad_client_id,
    ad_org_id,
    isactive,
    created,
    createdby,
    updated,
    updatedby,
    value,
    name,
    description
) VALUES (
    10773,
    '0478243a-2e8e-4b68-99b3-90a60a10d8bd',
    0,
    0,
    'Y',
    NOW(),
    100,
    NOW(),
    100,
    '1.1404.41.00',
    'Serviços de análise e de exames técnicos sobre pureza e composição',
    'Serviços científicos e outros serviços técnicos'
); -- 1.1404.41.00 (normalized: 114044100)

INSERT INTO lbr_nbs (
    lbr_nbs_id,
    lbr_nbs_uu,
    ad_client_id,
    ad_org_id,
    isactive,
    created,
    createdby,
    updated,
    updatedby,
    value,
    name,
    description
) VALUES (
    10774,
    '25e8d81e-1d19-4e5a-8b91-1d81792b8840',
    0,
    0,
    'Y',
    NOW(),
    100,
    NOW(),
    100,
    '1.1404.42.00',
    'Serviços de análise e de exames técnicos de propriedades físicas',
    'Serviços científicos e outros serviços técnicos'
); -- 1.1404.42.00 (normalized: 114044200)

INSERT INTO lbr_nbs (
    lbr_nbs_id,
    lbr_nbs_uu,
    ad_client_id,
    ad_org_id,
    isactive,
    created,
    createdby,
    updated,
    updatedby,
    value,
    name,
    description
) VALUES (
    10775,
    '5d9ba60b-3d79-4894-8c5f-0989c543dd6d',
    0,
    0,
    'Y',
    NOW(),
    100,
    NOW(),
    100,
    '1.1404.43.00',
    'Serviços de análise e de exames técnicos de sistemas elétricos e mecânicos',
    'Serviços científicos e outros serviços técnicos'
); -- 1.1404.43.00 (normalized: 114044300)

INSERT INTO lbr_nbs (
    lbr_nbs_id,
    lbr_nbs_uu,
    ad_client_id,
    ad_org_id,
    isactive,
    created,
    createdby,
    updated,
    updatedby,
    value,
    name,
    description
) VALUES (
    10776,
    'f0ba80da-97b0-4422-a6a9-c26a12bd5082',
    0,
    0,
    'Y',
    NOW(),
    100,
    NOW(),
    100,
    '1.1404.44.00',
    'Serviços de inspeção técnica de veículos de transporte rodoviário',
    'Serviços científicos e outros serviços técnicos'
); -- 1.1404.44.00 (normalized: 114044400)

INSERT INTO lbr_nbs (
    lbr_nbs_id,
    lbr_nbs_uu,
    ad_client_id,
    ad_org_id,
    isactive,
    created,
    createdby,
    updated,
    updatedby,
    value,
    name,
    description
) VALUES (
    10777,
    '36417ef0-3584-4e10-9018-a48fb512acb4',
    0,
    0,
    'Y',
    NOW(),
    100,
    NOW(),
    100,
    '1.1404.49.00',
    'Serviços de análise e exames técnicos não classificados em subposições anteriores',
    'Serviços científicos e outros serviços técnicos'
); -- 1.1404.49.00 (normalized: 114044900)

INSERT INTO lbr_nbs (
    lbr_nbs_id,
    lbr_nbs_uu,
    ad_client_id,
    ad_org_id,
    isactive,
    created,
    createdby,
    updated,
    updatedby,
    value,
    name,
    description
) VALUES (
    10778,
    '36a0d320-934f-4a20-8a89-74f41f608488',
    0,
    0,
    'Y',
    NOW(),
    100,
    NOW(),
    100,
    '1.1405',
    'Serviços veterinários',
    ''
); -- 1.1405 (normalized: 11405)

INSERT INTO lbr_nbs (
    lbr_nbs_id,
    lbr_nbs_uu,
    ad_client_id,
    ad_org_id,
    isactive,
    created,
    createdby,
    updated,
    updatedby,
    value,
    name,
    description
) VALUES (
    10779,
    '0b6520e3-3e20-4d20-a1ea-92cf48c34564',
    0,
    0,
    'Y',
    NOW(),
    100,
    NOW(),
    100,
    '1.1405.1',
    'Serviços veterinários para animais domésticos',
    'Serviços veterinários'
); -- 1.1405.1 (normalized: 114051)

INSERT INTO lbr_nbs (
    lbr_nbs_id,
    lbr_nbs_uu,
    ad_client_id,
    ad_org_id,
    isactive,
    created,
    createdby,
    updated,
    updatedby,
    value,
    name,
    description
) VALUES (
    10780,
    '5bbab229-9401-4229-b069-ae4434aaa08d',
    0,
    0,
    'Y',
    NOW(),
    100,
    NOW(),
    100,
    '1.1405.11.00',
    'Serviços hospitalares, com ou sem internação, para animais domésticos',
    'Serviços veterinários'
); -- 1.1405.11.00 (normalized: 114051100)

INSERT INTO lbr_nbs (
    lbr_nbs_id,
    lbr_nbs_uu,
    ad_client_id,
    ad_org_id,
    isactive,
    created,
    createdby,
    updated,
    updatedby,
    value,
    name,
    description
) VALUES (
    10781,
    '08eacc6d-6828-4a93-ad81-2a949c58f0fe',
    0,
    0,
    'Y',
    NOW(),
    100,
    NOW(),
    100,
    '1.1405.12.00',
    'Serviços de atendimento, assistência ou tratamento para animais domésticos',
    'Serviços veterinários'
); -- 1.1405.12.00 (normalized: 114051200)

INSERT INTO lbr_nbs (
    lbr_nbs_id,
    lbr_nbs_uu,
    ad_client_id,
    ad_org_id,
    isactive,
    created,
    createdby,
    updated,
    updatedby,
    value,
    name,
    description
) VALUES (
    10782,
    '2aabfa7b-99fe-43e3-8a01-46e089dc35dd',
    0,
    0,
    'Y',
    NOW(),
    100,
    NOW(),
    100,
    '1.1405.2',
    'Serviços veterinários para animais de corte',
    'Serviços veterinários'
); -- 1.1405.2 (normalized: 114052)

INSERT INTO lbr_nbs (
    lbr_nbs_id,
    lbr_nbs_uu,
    ad_client_id,
    ad_org_id,
    isactive,
    created,
    createdby,
    updated,
    updatedby,
    value,
    name,
    description
) VALUES (
    10783,
    '3c3ddc35-3f91-4ef1-a477-0b2a9021ac41',
    0,
    0,
    'Y',
    NOW(),
    100,
    NOW(),
    100,
    '1.1405.21.00',
    'Serviços hospitalares, com ou sem internação, para animais de corte',
    'Serviços veterinários'
); -- 1.1405.21.00 (normalized: 114052100)

INSERT INTO lbr_nbs (
    lbr_nbs_id,
    lbr_nbs_uu,
    ad_client_id,
    ad_org_id,
    isactive,
    created,
    createdby,
    updated,
    updatedby,
    value,
    name,
    description
) VALUES (
    10784,
    '59e77e1e-0378-48e0-a414-3d3f40952cdf',
    0,
    0,
    'Y',
    NOW(),
    100,
    NOW(),
    100,
    '1.1405.22.00',
    'Serviços de atendimento, assistência ou tratamento para animais de corte',
    'Serviços veterinários'
); -- 1.1405.22.00 (normalized: 114052200)

INSERT INTO lbr_nbs (
    lbr_nbs_id,
    lbr_nbs_uu,
    ad_client_id,
    ad_org_id,
    isactive,
    created,
    createdby,
    updated,
    updatedby,
    value,
    name,
    description
) VALUES (
    10785,
    '909a6b6a-da31-4951-808e-1fcc430b33fc',
    0,
    0,
    'Y',
    NOW(),
    100,
    NOW(),
    100,
    '1.1405.30.00',
    'Serviços funerários, de cremação e de embalsamamento de animais',
    'Serviços veterinários'
); -- 1.1405.30.00 (normalized: 114053000)

INSERT INTO lbr_nbs (
    lbr_nbs_id,
    lbr_nbs_uu,
    ad_client_id,
    ad_org_id,
    isactive,
    created,
    createdby,
    updated,
    updatedby,
    value,
    name,
    description
) VALUES (
    10786,
    'f9a465e7-3249-44f7-8e58-73d10c0f757a',
    0,
    0,
    'Y',
    NOW(),
    100,
    NOW(),
    100,
    '1.1405.40.00',
    'Serviços de bancos de órgãos, sangue, sêmen, tecidos, óvulos e outros materiais biológicos',
    'Serviços veterinários'
); -- 1.1405.40.00 (normalized: 114054000)

INSERT INTO lbr_nbs (
    lbr_nbs_id,
    lbr_nbs_uu,
    ad_client_id,
    ad_org_id,
    isactive,
    created,
    createdby,
    updated,
    updatedby,
    value,
    name,
    description
) VALUES (
    10787,
    '29816f50-85a6-45ef-8b0d-9045e0b1e7fd',
    0,
    0,
    'Y',
    NOW(),
    100,
    NOW(),
    100,
    '1.1405.50.00',
    'Planos de atendimento e assistência médico-veterinária',
    'Serviços veterinários'
); -- 1.1405.50.00 (normalized: 114055000)

INSERT INTO lbr_nbs (
    lbr_nbs_id,
    lbr_nbs_uu,
    ad_client_id,
    ad_org_id,
    isactive,
    created,
    createdby,
    updated,
    updatedby,
    value,
    name,
    description
) VALUES (
    10788,
    '09770ad7-0219-46b0-b20a-0449d9c2f43d',
    0,
    0,
    'Y',
    NOW(),
    100,
    NOW(),
    100,
    '1.1405.60.00',
    'Serviços de guarda, adestramento, embelezamento e alojamento',
    'Serviços veterinários'
); -- 1.1405.60.00 (normalized: 114056000)

INSERT INTO lbr_nbs (
    lbr_nbs_id,
    lbr_nbs_uu,
    ad_client_id,
    ad_org_id,
    isactive,
    created,
    createdby,
    updated,
    updatedby,
    value,
    name,
    description
) VALUES (
    10789,
    'f7e710d2-91ea-4f0a-82c0-655bfdabf58b',
    0,
    0,
    'Y',
    NOW(),
    100,
    NOW(),
    100,
    '1.1405.90.00',
    'Serviços veterinários não classificados em subposições anteriores',
    'Serviços veterinários'
); -- 1.1405.90.00 (normalized: 114059000)

INSERT INTO lbr_nbs (
    lbr_nbs_id,
    lbr_nbs_uu,
    ad_client_id,
    ad_org_id,
    isactive,
    created,
    createdby,
    updated,
    updatedby,
    value,
    name,
    description
) VALUES (
    10790,
    '4d22b450-aa76-4df3-83c3-43416aeb383a',
    0,
    0,
    'Y',
    NOW(),
    100,
    NOW(),
    100,
    '1.1406',
    'Serviços de propaganda e de alocação de espaço ou tempo para propaganda',
    ''
); -- 1.1406 (normalized: 11406)

INSERT INTO lbr_nbs (
    lbr_nbs_id,
    lbr_nbs_uu,
    ad_client_id,
    ad_org_id,
    isactive,
    created,
    createdby,
    updated,
    updatedby,
    value,
    name,
    description
) VALUES (
    10791,
    'fdf224de-05bd-44c9-83c7-3c94d622d15c',
    0,
    0,
    'Y',
    NOW(),
    100,
    NOW(),
    100,
    '1.1406.1',
    'Serviços de propaganda',
    'Serviços de propaganda e de alocação de espaço ou tempo para propaganda'
); -- 1.1406.1 (normalized: 114061)

INSERT INTO lbr_nbs (
    lbr_nbs_id,
    lbr_nbs_uu,
    ad_client_id,
    ad_org_id,
    isactive,
    created,
    createdby,
    updated,
    updatedby,
    value,
    name,
    description
) VALUES (
    10792,
    '7955d494-1e4f-478c-aaac-84e0e8058741',
    0,
    0,
    'Y',
    NOW(),
    100,
    NOW(),
    100,
    '1.1406.11.00',
    'Serviços de campanhas publicitárias',
    'Serviços de propaganda e de alocação de espaço ou tempo para propaganda'
); -- 1.1406.11.00 (normalized: 114061100)

INSERT INTO lbr_nbs (
    lbr_nbs_id,
    lbr_nbs_uu,
    ad_client_id,
    ad_org_id,
    isactive,
    created,
    createdby,
    updated,
    updatedby,
    value,
    name,
    description
) VALUES (
    10793,
    '7252f072-7f27-46df-b185-183572f22163',
    0,
    0,
    'Y',
    NOW(),
    100,
    NOW(),
    100,
    '1.1406.12.00',
    'Serviços de marketing direto e mala direta',
    'Serviços de propaganda e de alocação de espaço ou tempo para propaganda'
); -- 1.1406.12.00 (normalized: 114061200)

INSERT INTO lbr_nbs (
    lbr_nbs_id,
    lbr_nbs_uu,
    ad_client_id,
    ad_org_id,
    isactive,
    created,
    createdby,
    updated,
    updatedby,
    value,
    name,
    description
) VALUES (
    10794,
    '675bb368-0c6d-4191-975c-2658fe1c154b',
    0,
    0,
    'Y',
    NOW(),
    100,
    NOW(),
    100,
    '1.1406.19.00',
    'Serviços de propaganda não classificados em subposições anteriores',
    'Serviços de propaganda e de alocação de espaço ou tempo para propaganda'
); -- 1.1406.19.00 (normalized: 114061900)

INSERT INTO lbr_nbs (
    lbr_nbs_id,
    lbr_nbs_uu,
    ad_client_id,
    ad_org_id,
    isactive,
    created,
    createdby,
    updated,
    updatedby,
    value,
    name,
    description
) VALUES (
    10795,
    'edd7a170-1e77-4c0f-95f2-b4b2b2e59300',
    0,
    0,
    'Y',
    NOW(),
    100,
    NOW(),
    100,
    '1.1406.20.00',
    'Aquisição ou venda de espaço ou tempo para propaganda, sob comissão',
    'Serviços de propaganda e de alocação de espaço ou tempo para propaganda'
); -- 1.1406.20.00 (normalized: 114062000)

INSERT INTO lbr_nbs (
    lbr_nbs_id,
    lbr_nbs_uu,
    ad_client_id,
    ad_org_id,
    isactive,
    created,
    createdby,
    updated,
    updatedby,
    value,
    name,
    description
) VALUES (
    10796,
    'dc0ff4ef-7d32-4895-b7d9-f84dc7d67a93',
    0,
    0,
    'Y',
    NOW(),
    100,
    NOW(),
    100,
    '1.1406.3',
    'Venda de espaço ou tempo para propaganda, exceto sob comissão',
    'Serviços de propaganda e de alocação de espaço ou tempo para propaganda'
); -- 1.1406.3 (normalized: 114063)

INSERT INTO lbr_nbs (
    lbr_nbs_id,
    lbr_nbs_uu,
    ad_client_id,
    ad_org_id,
    isactive,
    created,
    createdby,
    updated,
    updatedby,
    value,
    name,
    description
) VALUES (
    10797,
    '6571fa68-6956-4139-925e-77a83473ce0d',
    0,
    0,
    'Y',
    NOW(),
    100,
    NOW(),
    100,
    '1.1406.31.00',
    'Venda de espaço para propaganda em mídia impressa, exceto sob comissão',
    'Serviços de propaganda e de alocação de espaço ou tempo para propaganda'
); -- 1.1406.31.00 (normalized: 114063100)

INSERT INTO lbr_nbs (
    lbr_nbs_id,
    lbr_nbs_uu,
    ad_client_id,
    ad_org_id,
    isactive,
    created,
    createdby,
    updated,
    updatedby,
    value,
    name,
    description
) VALUES (
    10798,
    'e800fff3-64fc-4eaf-8375-421c34ec2d3f',
    0,
    0,
    'Y',
    NOW(),
    100,
    NOW(),
    100,
    '1.1406.32.00',
    'Venda de tempo para propaganda em rádio e televisão, exceto sob comissão',
    'Serviços de propaganda e de alocação de espaço ou tempo para propaganda'
); -- 1.1406.32.00 (normalized: 114063200)

INSERT INTO lbr_nbs (
    lbr_nbs_id,
    lbr_nbs_uu,
    ad_client_id,
    ad_org_id,
    isactive,
    created,
    createdby,
    updated,
    updatedby,
    value,
    name,
    description
) VALUES (
    10799,
    'b1db73a8-bf31-4ada-a722-e4237c0fcd28',
    0,
    0,
    'Y',
    NOW(),
    100,
    NOW(),
    100,
    '1.1406.33.00',
    'Venda de espaço para propaganda na rede mundial de computadores, exceto sob comissão',
    'Serviços de propaganda e de alocação de espaço ou tempo para propaganda'
); -- 1.1406.33.00 (normalized: 114063300)

INSERT INTO lbr_nbs (
    lbr_nbs_id,
    lbr_nbs_uu,
    ad_client_id,
    ad_org_id,
    isactive,
    created,
    createdby,
    updated,
    updatedby,
    value,
    name,
    description
) VALUES (
    10800,
    '5f6f31c7-8ef9-487b-8a62-bce904a9cbbe',
    0,
    0,
    'Y',
    NOW(),
    100,
    NOW(),
    100,
    '1.1406.34.00',
    'Venda de espaço para propaganda em mídia exterior, exceto sob comissão',
    'Serviços de propaganda e de alocação de espaço ou tempo para propaganda'
); -- 1.1406.34.00 (normalized: 114063400)

INSERT INTO lbr_nbs (
    lbr_nbs_id,
    lbr_nbs_uu,
    ad_client_id,
    ad_org_id,
    isactive,
    created,
    createdby,
    updated,
    updatedby,
    value,
    name,
    description
) VALUES (
    10801,
    'd68026f9-f9a6-4279-bbb4-9b20ca457f1c',
    0,
    0,
    'Y',
    NOW(),
    100,
    NOW(),
    100,
    '1.1406.39.00',
    'Venda de espaço ou tempo para propaganda, exceto sob comissão, não classificados em subposições anteriores',
    'Serviços de propaganda e de alocação de espaço ou tempo para propaganda'
); -- 1.1406.39.00 (normalized: 114063900)

INSERT INTO lbr_nbs (
    lbr_nbs_id,
    lbr_nbs_uu,
    ad_client_id,
    ad_org_id,
    isactive,
    created,
    createdby,
    updated,
    updatedby,
    value,
    name,
    description
) VALUES (
    10802,
    '570e7f34-054b-4878-8d3c-4bfd47024258',
    0,
    0,
    'Y',
    NOW(),
    100,
    NOW(),
    100,
    '1.1407.00.00',
    'Pesquisas de mercado e serviços de pesquisa de opinião pública',
    'Serviços de propaganda e de alocação de espaço ou tempo para propaganda'
); -- 1.1407.00.00 (normalized: 114070000)

INSERT INTO lbr_nbs (
    lbr_nbs_id,
    lbr_nbs_uu,
    ad_client_id,
    ad_org_id,
    isactive,
    created,
    createdby,
    updated,
    updatedby,
    value,
    name,
    description
) VALUES (
    10803,
    '92b29634-1067-4a9f-b6e0-ccb18610f0f6',
    0,
    0,
    'Y',
    NOW(),
    100,
    NOW(),
    100,
    '1.1408',
    'Serviços fotográficos, videográficos e de processamento de fotografias',
    ''
); -- 1.1408 (normalized: 11408)

INSERT INTO lbr_nbs (
    lbr_nbs_id,
    lbr_nbs_uu,
    ad_client_id,
    ad_org_id,
    isactive,
    created,
    createdby,
    updated,
    updatedby,
    value,
    name,
    description
) VALUES (
    10804,
    '997a078d-e8b1-4ec4-8726-d1c7c5ddf140',
    0,
    0,
    'Y',
    NOW(),
    100,
    NOW(),
    100,
    '1.1408.1',
    'Serviços fotográficos e videográficos de eventos',
    'Serviços fotográficos, videográficos e de processamento de fotografias'
); -- 1.1408.1 (normalized: 114081)

INSERT INTO lbr_nbs (
    lbr_nbs_id,
    lbr_nbs_uu,
    ad_client_id,
    ad_org_id,
    isactive,
    created,
    createdby,
    updated,
    updatedby,
    value,
    name,
    description
) VALUES (
    10805,
    'e4e981b5-84de-4097-bcf1-1ec92407f80b',
    0,
    0,
    'Y',
    NOW(),
    100,
    NOW(),
    100,
    '1.1408.11.00',
    'Serviços fotográficos de retratos',
    'Serviços fotográficos, videográficos e de processamento de fotografias'
); -- 1.1408.11.00 (normalized: 114081100)

INSERT INTO lbr_nbs (
    lbr_nbs_id,
    lbr_nbs_uu,
    ad_client_id,
    ad_org_id,
    isactive,
    created,
    createdby,
    updated,
    updatedby,
    value,
    name,
    description
) VALUES (
    10806,
    '049eb543-dbd8-40d1-bb88-f7a68add681d',
    0,
    0,
    'Y',
    NOW(),
    100,
    NOW(),
    100,
    '1.1408.12.00',
    'Serviços fotográficos e videográficos para propaganda',
    'Serviços fotográficos, videográficos e de processamento de fotografias'
); -- 1.1408.12.00 (normalized: 114081200)

INSERT INTO lbr_nbs (
    lbr_nbs_id,
    lbr_nbs_uu,
    ad_client_id,
    ad_org_id,
    isactive,
    created,
    createdby,
    updated,
    updatedby,
    value,
    name,
    description
) VALUES (
    10807,
    '9245e040-facd-4faf-afac-33e21371a5db',
    0,
    0,
    'Y',
    NOW(),
    100,
    NOW(),
    100,
    '1.1408.13.00',
    'Serviços fotográficos e videográficos de eventos',
    'Serviços fotográficos, videográficos e de processamento de fotografias'
); -- 1.1408.13.00 (normalized: 114081300)

INSERT INTO lbr_nbs (
    lbr_nbs_id,
    lbr_nbs_uu,
    ad_client_id,
    ad_org_id,
    isactive,
    created,
    createdby,
    updated,
    updatedby,
    value,
    name,
    description
) VALUES (
    10808,
    'af81f4a8-1909-4663-b78f-a8d89b2343fb',
    0,
    0,
    'Y',
    NOW(),
    100,
    NOW(),
    100,
    '1.1408.14.00',
    'Serviços fotográficos especiais',
    'Serviços fotográficos, videográficos e de processamento de fotografias'
); -- 1.1408.14.00 (normalized: 114081400)

INSERT INTO lbr_nbs (
    lbr_nbs_id,
    lbr_nbs_uu,
    ad_client_id,
    ad_org_id,
    isactive,
    created,
    createdby,
    updated,
    updatedby,
    value,
    name,
    description
) VALUES (
    10809,
    'f9ee2bea-861b-44d2-b388-c63a4eb04572',
    0,
    0,
    'Y',
    NOW(),
    100,
    NOW(),
    100,
    '1.1408.15.00',
    'Serviços de restauração e retoque de fotografias',
    'Serviços fotográficos, videográficos e de processamento de fotografias'
); -- 1.1408.15.00 (normalized: 114081500)

INSERT INTO lbr_nbs (
    lbr_nbs_id,
    lbr_nbs_uu,
    ad_client_id,
    ad_org_id,
    isactive,
    created,
    createdby,
    updated,
    updatedby,
    value,
    name,
    description
) VALUES (
    10810,
    '066764ab-af3b-4c2e-9a2e-571dcb73c7e6',
    0,
    0,
    'Y',
    NOW(),
    100,
    NOW(),
    100,
    '1.1408.19.00',
    'Serviços fotográficos e videográficos não classificados em subposições anteriores',
    'Serviços fotográficos, videográficos e de processamento de fotografias'
); -- 1.1408.19.00 (normalized: 114081900)

INSERT INTO lbr_nbs (
    lbr_nbs_id,
    lbr_nbs_uu,
    ad_client_id,
    ad_org_id,
    isactive,
    created,
    createdby,
    updated,
    updatedby,
    value,
    name,
    description
) VALUES (
    10811,
    'f35aa13f-ee50-4e40-9cfd-143a20411596',
    0,
    0,
    'Y',
    NOW(),
    100,
    NOW(),
    100,
    '1.1408.20.00',
    'Serviços de processamento de fotografias',
    'Serviços fotográficos, videográficos e de processamento de fotografias'
); -- 1.1408.20.00 (normalized: 114082000)

INSERT INTO lbr_nbs (
    lbr_nbs_id,
    lbr_nbs_uu,
    ad_client_id,
    ad_org_id,
    isactive,
    created,
    createdby,
    updated,
    updatedby,
    value,
    name,
    description
) VALUES (
    10812,
    '38df0f5a-7b87-407d-a35f-6cf236fd8768',
    0,
    0,
    'Y',
    NOW(),
    100,
    NOW(),
    100,
    '1.1409',
    'Serviços especializados de design',
    ''
); -- 1.1409 (normalized: 11409)

INSERT INTO lbr_nbs (
    lbr_nbs_id,
    lbr_nbs_uu,
    ad_client_id,
    ad_org_id,
    isactive,
    created,
    createdby,
    updated,
    updatedby,
    value,
    name,
    description
) VALUES (
    10813,
    'fb8e60c2-e386-4d5c-9ced-cd7642076535',
    0,
    0,
    'Y',
    NOW(),
    100,
    NOW(),
    100,
    '1.1409.1',
    'Serviços de design de interiores',
    'Serviços especializados de design'
); -- 1.1409.1 (normalized: 114091)

INSERT INTO lbr_nbs (
    lbr_nbs_id,
    lbr_nbs_uu,
    ad_client_id,
    ad_org_id,
    isactive,
    created,
    createdby,
    updated,
    updatedby,
    value,
    name,
    description
) VALUES (
    10814,
    '13f59e75-256a-403e-a16e-086e66df9fb1',
    0,
    0,
    'Y',
    NOW(),
    100,
    NOW(),
    100,
    '1.1409.11.00',
    'Serviços de design de interiores para espaços comerciais e públicos',
    'Serviços especializados de design'
); -- 1.1409.11.00 (normalized: 114091100)

INSERT INTO lbr_nbs (
    lbr_nbs_id,
    lbr_nbs_uu,
    ad_client_id,
    ad_org_id,
    isactive,
    created,
    createdby,
    updated,
    updatedby,
    value,
    name,
    description
) VALUES (
    10815,
    '0bceac45-67ba-4c35-afe7-aae029798d79',
    0,
    0,
    'Y',
    NOW(),
    100,
    NOW(),
    100,
    '1.1409.12.00',
    'Serviços de design de interiores para espaços residenciais',
    'Serviços especializados de design'
); -- 1.1409.12.00 (normalized: 114091200)

INSERT INTO lbr_nbs (
    lbr_nbs_id,
    lbr_nbs_uu,
    ad_client_id,
    ad_org_id,
    isactive,
    created,
    createdby,
    updated,
    updatedby,
    value,
    name,
    description
) VALUES (
    10816,
    'b7a31924-3b22-42bb-a35d-b344fc7a18b2',
    0,
    0,
    'Y',
    NOW(),
    100,
    NOW(),
    100,
    '1.1409.2',
    'Serviços de desenho industrial',
    'Serviços especializados de design'
); -- 1.1409.2 (normalized: 114092)

INSERT INTO lbr_nbs (
    lbr_nbs_id,
    lbr_nbs_uu,
    ad_client_id,
    ad_org_id,
    isactive,
    created,
    createdby,
    updated,
    updatedby,
    value,
    name,
    description
) VALUES (
    10817,
    'c2dc47d9-b5c1-4139-8356-1581fd14a3ef',
    0,
    0,
    'Y',
    NOW(),
    100,
    NOW(),
    100,
    '1.1409.21.00',
    'Serviços de desenho industrial de embalagens, expositores de loja e objetos promocionais para comunicação e vendas',
    'Serviços especializados de design'
); -- 1.1409.21.00 (normalized: 114092100)

INSERT INTO lbr_nbs (
    lbr_nbs_id,
    lbr_nbs_uu,
    ad_client_id,
    ad_org_id,
    isactive,
    created,
    createdby,
    updated,
    updatedby,
    value,
    name,
    description
) VALUES (
    10818,
    '2cc1d88c-5d7b-48d7-9f68-18c1a48872e6',
    0,
    0,
    'Y',
    NOW(),
    100,
    NOW(),
    100,
    '1.1409.22.00',
    'Serviços de desenho industrial de produtos, utensílios, equipamentos, vestuário, calçados, ornamentos, joias e objetos pessoais',
    'Serviços especializados de design'
); -- 1.1409.22.00 (normalized: 114092200)

INSERT INTO lbr_nbs (
    lbr_nbs_id,
    lbr_nbs_uu,
    ad_client_id,
    ad_org_id,
    isactive,
    created,
    createdby,
    updated,
    updatedby,
    value,
    name,
    description
) VALUES (
    10819,
    'd8cbeb5b-03db-41e7-8333-9e9d321eb178',
    0,
    0,
    'Y',
    NOW(),
    100,
    NOW(),
    100,
    '1.1409.23.00',
    'Serviços de desenho industrial de máquinas, equipamentos, acessórios e objetos de uso industrial de qualquer natureza',
    'Serviços especializados de design'
); -- 1.1409.23.00 (normalized: 114092300)

INSERT INTO lbr_nbs (
    lbr_nbs_id,
    lbr_nbs_uu,
    ad_client_id,
    ad_org_id,
    isactive,
    created,
    createdby,
    updated,
    updatedby,
    value,
    name,
    description
) VALUES (
    10820,
    'a1b8bca8-5a40-4951-bb12-a4c3c7470b26',
    0,
    0,
    'Y',
    NOW(),
    100,
    NOW(),
    100,
    '1.1409.24.00',
    'Serviços de desenho industrial de mobiliários e itens de decoração',
    'Serviços especializados de design'
); -- 1.1409.24.00 (normalized: 114092400)

INSERT INTO lbr_nbs (
    lbr_nbs_id,
    lbr_nbs_uu,
    ad_client_id,
    ad_org_id,
    isactive,
    created,
    createdby,
    updated,
    updatedby,
    value,
    name,
    description
) VALUES (
    10821,
    'f69dfe11-eae4-48c0-a8ca-df26a3f11f24',
    0,
    0,
    'Y',
    NOW(),
    100,
    NOW(),
    100,
    '1.1409.25.00',
    'Serviços de desenho industrial de utensílios e equipamentos eletrodomésticos e eletroeletrônicos',
    'Serviços especializados de design'
); -- 1.1409.25.00 (normalized: 114092500)

INSERT INTO lbr_nbs (
    lbr_nbs_id,
    lbr_nbs_uu,
    ad_client_id,
    ad_org_id,
    isactive,
    created,
    createdby,
    updated,
    updatedby,
    value,
    name,
    description
) VALUES (
    10822,
    'ffc730e4-1735-4900-9134-e7f2d6bc82c6',
    0,
    0,
    'Y',
    NOW(),
    100,
    NOW(),
    100,
    '1.1409.29.00',
    'Serviços de desenho industrial não classificados em subposições anteriores',
    'Serviços especializados de design'
); -- 1.1409.29.00 (normalized: 114092900)

INSERT INTO lbr_nbs (
    lbr_nbs_id,
    lbr_nbs_uu,
    ad_client_id,
    ad_org_id,
    isactive,
    created,
    createdby,
    updated,
    updatedby,
    value,
    name,
    description
) VALUES (
    10823,
    '5e7447ee-cc32-45d8-a89a-157a885e493d',
    0,
    0,
    'Y',
    NOW(),
    100,
    NOW(),
    100,
    '1.1409.30.00',
    'Serviços de design de marcas, imagens, objetos gráficos e digitais',
    'Serviços especializados de design'
); -- 1.1409.30.00 (normalized: 114093000)

INSERT INTO lbr_nbs (
    lbr_nbs_id,
    lbr_nbs_uu,
    ad_client_id,
    ad_org_id,
    isactive,
    created,
    createdby,
    updated,
    updatedby,
    value,
    name,
    description
) VALUES (
    10824,
    '30cee68a-1861-4a93-9b24-e3dedea0848f',
    0,
    0,
    'Y',
    NOW(),
    100,
    NOW(),
    100,
    '1.1409.90.00',
    'Serviços especializados de design não classificados em subposições anteriores',
    'Serviços especializados de design'
); -- 1.1409.90.00 (normalized: 114099000)

INSERT INTO lbr_nbs (
    lbr_nbs_id,
    lbr_nbs_uu,
    ad_client_id,
    ad_org_id,
    isactive,
    created,
    createdby,
    updated,
    updatedby,
    value,
    name,
    description
) VALUES (
    10825,
    '6a28c60a-0251-4754-8ae0-da9d3d1e2bf0',
    0,
    0,
    'Y',
    NOW(),
    100,
    NOW(),
    100,
    '1.1410',
    'Serviços de consultoria técnica e científica não classificados em posições anteriores',
    ''
); -- 1.1410 (normalized: 11410)

INSERT INTO lbr_nbs (
    lbr_nbs_id,
    lbr_nbs_uu,
    ad_client_id,
    ad_org_id,
    isactive,
    created,
    createdby,
    updated,
    updatedby,
    value,
    name,
    description
) VALUES (
    10826,
    '5080fa63-ee4a-44b9-8b5c-0851ac34e72b',
    0,
    0,
    'Y',
    NOW(),
    100,
    NOW(),
    100,
    '1.1410.10.00',
    'Serviços de consultoria ambiental',
    'Serviços de consultoria técnica e científica não classificados em posições anteriores'
); -- 1.1410.10.00 (normalized: 114101000)

INSERT INTO lbr_nbs (
    lbr_nbs_id,
    lbr_nbs_uu,
    ad_client_id,
    ad_org_id,
    isactive,
    created,
    createdby,
    updated,
    updatedby,
    value,
    name,
    description
) VALUES (
    10827,
    'a73b194b-91e7-40fe-b481-2aab1877d43e',
    0,
    0,
    'Y',
    NOW(),
    100,
    NOW(),
    100,
    '1.1410.90.00',
    'Serviços de consultoria técnica e científica não classificados em subposições anteriores',
    'Serviços de consultoria técnica e científica não classificados em posições anteriores'
); -- 1.1410.90.00 (normalized: 114109000)

INSERT INTO lbr_nbs (
    lbr_nbs_id,
    lbr_nbs_uu,
    ad_client_id,
    ad_org_id,
    isactive,
    created,
    createdby,
    updated,
    updatedby,
    value,
    name,
    description
) VALUES (
    10828,
    'aa0a19c2-1947-4de0-b9e6-be0bf3252e7e',
    0,
    0,
    'Y',
    NOW(),
    100,
    NOW(),
    100,
    '1.1411.00.00',
    'Serviços de tradução e de intérpretes',
    'Serviços de consultoria técnica e científica não classificados em posições anteriores'
); -- 1.1411.00.00 (normalized: 114110000)

INSERT INTO lbr_nbs (
    lbr_nbs_id,
    lbr_nbs_uu,
    ad_client_id,
    ad_org_id,
    isactive,
    created,
    createdby,
    updated,
    updatedby,
    value,
    name,
    description
) VALUES (
    10829,
    'd4e12ef5-d24d-4374-bb99-8f5aaf334344',
    0,
    0,
    'Y',
    NOW(),
    100,
    NOW(),
    100,
    '1.1412.00.00',
    'Serviços para registros de marcas comerciais e de franquias empresariais, exceto as licenças de uso de direito',
    'Serviços de consultoria técnica e científica não classificados em posições anteriores'
); -- 1.1412.00.00 (normalized: 114120000)

INSERT INTO lbr_nbs (
    lbr_nbs_id,
    lbr_nbs_uu,
    ad_client_id,
    ad_org_id,
    isactive,
    created,
    createdby,
    updated,
    updatedby,
    value,
    name,
    description
) VALUES (
    10830,
    '55f329ab-fee1-480a-b636-e15148233d85',
    0,
    0,
    'Y',
    NOW(),
    100,
    NOW(),
    100,
    '1.1413.00.00',
    'Serviços de prospecção de clientes',
    'Serviços de consultoria técnica e científica não classificados em posições anteriores'
); -- 1.1413.00.00 (normalized: 114130000)

INSERT INTO lbr_nbs (
    lbr_nbs_id,
    lbr_nbs_uu,
    ad_client_id,
    ad_org_id,
    isactive,
    created,
    createdby,
    updated,
    updatedby,
    value,
    name,
    description
) VALUES (
    10831,
    '75eb8f6e-2d30-47ea-973a-fd36af3adba9',
    0,
    0,
    'Y',
    NOW(),
    100,
    NOW(),
    100,
    '1.1414.00.00',
    'Serviços de prospecção de fornecedores',
    'Serviços de consultoria técnica e científica não classificados em posições anteriores'
); -- 1.1414.00.00 (normalized: 114140000)

INSERT INTO lbr_nbs (
    lbr_nbs_id,
    lbr_nbs_uu,
    ad_client_id,
    ad_org_id,
    isactive,
    created,
    createdby,
    updated,
    updatedby,
    value,
    name,
    description
) VALUES (
    10832,
    'd4ec88d0-964a-4d50-9d52-298f8116b726',
    0,
    0,
    'Y',
    NOW(),
    100,
    NOW(),
    100,
    '1.1415.00.00',
    'Serviços profissionais, técnicos e gerenciais não classificados em posições anteriores',
    'Serviços de consultoria técnica e científica não classificados em posições anteriores'
); -- 1.1415.00.00 (normalized: 114150000)

INSERT INTO lbr_nbs (
    lbr_nbs_id,
    lbr_nbs_uu,
    ad_client_id,
    ad_org_id,
    isactive,
    created,
    createdby,
    updated,
    updatedby,
    value,
    name,
    description
) VALUES (
    10833,
    '93555fce-6434-494f-9a5d-b9730fcd273f',
    0,
    0,
    'Y',
    NOW(),
    100,
    NOW(),
    100,
    '1.1501',
    'Serviços de consultoria, de segurança e de suporte em tecnologia da informação (TI)',
    ''
); -- 1.1501 (normalized: 11501)

INSERT INTO lbr_nbs (
    lbr_nbs_id,
    lbr_nbs_uu,
    ad_client_id,
    ad_org_id,
    isactive,
    created,
    createdby,
    updated,
    updatedby,
    value,
    name,
    description
) VALUES (
    10834,
    'e2735ab4-8509-45ec-8083-2811825361a3',
    0,
    0,
    'Y',
    NOW(),
    100,
    NOW(),
    100,
    '1.1501.10.00',
    'Serviços de consultoria em tecnologia da informação (TI)',
    'Serviços de consultoria, de segurança e de suporte em tecnologia da informação (TI)'
); -- 1.1501.10.00 (normalized: 115011000)

INSERT INTO lbr_nbs (
    lbr_nbs_id,
    lbr_nbs_uu,
    ad_client_id,
    ad_org_id,
    isactive,
    created,
    createdby,
    updated,
    updatedby,
    value,
    name,
    description
) VALUES (
    10835,
    'ab98ee82-e492-4331-935d-cbecd3bd7475',
    0,
    0,
    'Y',
    NOW(),
    100,
    NOW(),
    100,
    '1.1501.20.00',
    'Serviços de segurança em tecnologia da informação (TI)',
    'Serviços de consultoria, de segurança e de suporte em tecnologia da informação (TI)'
); -- 1.1501.20.00 (normalized: 115012000)

INSERT INTO lbr_nbs (
    lbr_nbs_id,
    lbr_nbs_uu,
    ad_client_id,
    ad_org_id,
    isactive,
    created,
    createdby,
    updated,
    updatedby,
    value,
    name,
    description
) VALUES (
    10836,
    '5e4bbff3-d53a-4de9-b62b-4b82faf1217d',
    0,
    0,
    'Y',
    NOW(),
    100,
    NOW(),
    100,
    '1.1501.30.00',
    'Serviços de suporte em tecnologia da informação (TI)',
    'Serviços de consultoria, de segurança e de suporte em tecnologia da informação (TI)'
); -- 1.1501.30.00 (normalized: 115013000)

INSERT INTO lbr_nbs (
    lbr_nbs_id,
    lbr_nbs_uu,
    ad_client_id,
    ad_org_id,
    isactive,
    created,
    createdby,
    updated,
    updatedby,
    value,
    name,
    description
) VALUES (
    10837,
    '8ec92b41-f329-47fb-aa70-3dd9eb8af194',
    0,
    0,
    'Y',
    NOW(),
    100,
    NOW(),
    100,
    '1.1502',
    'Serviços de projeto e desenvolvimento de aplicativos e programas em tecnologia da informação (TI)',
    ''
); -- 1.1502 (normalized: 11502)

INSERT INTO lbr_nbs (
    lbr_nbs_id,
    lbr_nbs_uu,
    ad_client_id,
    ad_org_id,
    isactive,
    created,
    createdby,
    updated,
    updatedby,
    value,
    name,
    description
) VALUES (
    10838,
    '56f7bf63-f566-4ff1-ad5c-60ee8e244775',
    0,
    0,
    'Y',
    NOW(),
    100,
    NOW(),
    100,
    '1.1502.10.00',
    'Serviços de projeto, desenvolvimento e instalação de aplicativos e programas não personalizados (não customizados)',
    'Serviços de projeto e desenvolvimento de aplicativos e programas em tecnologia da informação (TI)'
); -- 1.1502.10.00 (normalized: 115021000)

INSERT INTO lbr_nbs (
    lbr_nbs_id,
    lbr_nbs_uu,
    ad_client_id,
    ad_org_id,
    isactive,
    created,
    createdby,
    updated,
    updatedby,
    value,
    name,
    description
) VALUES (
    10839,
    '60b8bc52-4ad5-483b-a987-54c4a237db27',
    0,
    0,
    'Y',
    NOW(),
    100,
    NOW(),
    100,
    '1.1502.20.00',
    'Serviços de projeto e desenvolvimento, adaptação e instalação de aplicativos personalizados (customizados)',
    'Serviços de projeto e desenvolvimento de aplicativos e programas em tecnologia da informação (TI)'
); -- 1.1502.20.00 (normalized: 115022000)

INSERT INTO lbr_nbs (
    lbr_nbs_id,
    lbr_nbs_uu,
    ad_client_id,
    ad_org_id,
    isactive,
    created,
    createdby,
    updated,
    updatedby,
    value,
    name,
    description
) VALUES (
    10840,
    'fddbf398-0c22-4b99-bbc7-55eb552fe9c9',
    0,
    0,
    'Y',
    NOW(),
    100,
    NOW(),
    100,
    '1.1502.30.00',
    'Serviços de projeto e desenvolvimento de estruturas e conteúdo de páginas eletrônicas',
    'Serviços de projeto e desenvolvimento de aplicativos e programas em tecnologia da informação (TI)'
); -- 1.1502.30.00 (normalized: 115023000)

INSERT INTO lbr_nbs (
    lbr_nbs_id,
    lbr_nbs_uu,
    ad_client_id,
    ad_org_id,
    isactive,
    created,
    createdby,
    updated,
    updatedby,
    value,
    name,
    description
) VALUES (
    10841,
    '821a2368-b341-4615-82fe-5d7f6fa7d8dd',
    0,
    0,
    'Y',
    NOW(),
    100,
    NOW(),
    100,
    '1.1502.40.00',
    'Serviços de projeto e desenvolvimento de estruturas e conteúdo de bancos de dados',
    'Serviços de projeto e desenvolvimento de aplicativos e programas em tecnologia da informação (TI)'
); -- 1.1502.40.00 (normalized: 115024000)

INSERT INTO lbr_nbs (
    lbr_nbs_id,
    lbr_nbs_uu,
    ad_client_id,
    ad_org_id,
    isactive,
    created,
    createdby,
    updated,
    updatedby,
    value,
    name,
    description
) VALUES (
    10842,
    'de6c7b13-b817-4964-9b94-872692b78533',
    0,
    0,
    'Y',
    NOW(),
    100,
    NOW(),
    100,
    '1.1502.50.00',
    'Serviços de integração de sistemas em tecnologia da informação (TI)',
    'Serviços de projeto e desenvolvimento de aplicativos e programas em tecnologia da informação (TI)'
); -- 1.1502.50.00 (normalized: 115025000)

INSERT INTO lbr_nbs (
    lbr_nbs_id,
    lbr_nbs_uu,
    ad_client_id,
    ad_org_id,
    isactive,
    created,
    createdby,
    updated,
    updatedby,
    value,
    name,
    description
) VALUES (
    10843,
    '03fe40a8-89d9-4954-9694-062441028b7d',
    0,
    0,
    'Y',
    NOW(),
    100,
    NOW(),
    100,
    '1.1502.90.00',
    'Serviços de projeto e desenvolvimento de aplicativos e programas em tecnologia da informação (TI) não classificados em subposições anteriores',
    'Serviços de projeto e desenvolvimento de aplicativos e programas em tecnologia da informação (TI)'
); -- 1.1502.90.00 (normalized: 115029000)

INSERT INTO lbr_nbs (
    lbr_nbs_id,
    lbr_nbs_uu,
    ad_client_id,
    ad_org_id,
    isactive,
    created,
    createdby,
    updated,
    updatedby,
    value,
    name,
    description
) VALUES (
    10844,
    'ed0940d0-3f44-4ecf-a1c5-2a16e8cfe359',
    0,
    0,
    'Y',
    NOW(),
    100,
    NOW(),
    100,
    '1.1503.00.00',
    'Serviços de projeto e desenvolvimento de redes em tecnologia da informação (TI)',
    'Serviços de projeto e desenvolvimento de aplicativos e programas em tecnologia da informação (TI)'
); -- 1.1503.00.00 (normalized: 115030000)

INSERT INTO lbr_nbs (
    lbr_nbs_id,
    lbr_nbs_uu,
    ad_client_id,
    ad_org_id,
    isactive,
    created,
    createdby,
    updated,
    updatedby,
    value,
    name,
    description
) VALUES (
    10845,
    'a5dffd6f-f2f4-4d17-9f54-0a8774c45e05',
    0,
    0,
    'Y',
    NOW(),
    100,
    NOW(),
    100,
    '1.1504.00.00',
    'Serviços de projeto e desenvolvimento de topografias de circuitos integrados',
    'Serviços de projeto e desenvolvimento de aplicativos e programas em tecnologia da informação (TI)'
); -- 1.1504.00.00 (normalized: 115040000)

INSERT INTO lbr_nbs (
    lbr_nbs_id,
    lbr_nbs_uu,
    ad_client_id,
    ad_org_id,
    isactive,
    created,
    createdby,
    updated,
    updatedby,
    value,
    name,
    description
) VALUES (
    10846,
    '8e4c34e9-650f-45c2-8665-9b10671648bc',
    0,
    0,
    'Y',
    NOW(),
    100,
    NOW(),
    100,
    '1.1505.00.00',
    'Serviços de projeto de circuitos integrados',
    'Serviços de projeto e desenvolvimento de aplicativos e programas em tecnologia da informação (TI)'
); -- 1.1505.00.00 (normalized: 115050000)

INSERT INTO lbr_nbs (
    lbr_nbs_id,
    lbr_nbs_uu,
    ad_client_id,
    ad_org_id,
    isactive,
    created,
    createdby,
    updated,
    updatedby,
    value,
    name,
    description
) VALUES (
    10847,
    'c688c3cf-d85c-4557-8c30-1deab0533f3f',
    0,
    0,
    'Y',
    NOW(),
    100,
    NOW(),
    100,
    '1.1506',
    'Serviços de hospedagem e de disponibilização de infraestrutura em tecnologia da informação (TI)',
    ''
); -- 1.1506 (normalized: 11506)

INSERT INTO lbr_nbs (
    lbr_nbs_id,
    lbr_nbs_uu,
    ad_client_id,
    ad_org_id,
    isactive,
    created,
    createdby,
    updated,
    updatedby,
    value,
    name,
    description
) VALUES (
    10848,
    'ffb6e99b-b8ba-4013-ad3b-467995ed9148',
    0,
    0,
    'Y',
    NOW(),
    100,
    NOW(),
    100,
    '1.1506.10.00',
    'Serviços de hospedagem de sítios na rede mundial de computadores',
    'Serviços de hospedagem e de disponibilização de infraestrutura em tecnologia da informação (TI)'
); -- 1.1506.10.00 (normalized: 115061000)

INSERT INTO lbr_nbs (
    lbr_nbs_id,
    lbr_nbs_uu,
    ad_client_id,
    ad_org_id,
    isactive,
    created,
    createdby,
    updated,
    updatedby,
    value,
    name,
    description
) VALUES (
    10849,
    '3a29ccc5-3e9d-415d-aa10-f316f631496f',
    0,
    0,
    'Y',
    NOW(),
    100,
    NOW(),
    100,
    '1.1506.2',
    'Serviços de hospedagem de aplicativos e programas',
    'Serviços de hospedagem e de disponibilização de infraestrutura em tecnologia da informação (TI)'
); -- 1.1506.2 (normalized: 115062)

INSERT INTO lbr_nbs (
    lbr_nbs_id,
    lbr_nbs_uu,
    ad_client_id,
    ad_org_id,
    isactive,
    created,
    createdby,
    updated,
    updatedby,
    value,
    name,
    description
) VALUES (
    10850,
    'cf23b1c5-cbcf-41ad-9f05-23c92407cc0f',
    0,
    0,
    'Y',
    NOW(),
    100,
    NOW(),
    100,
    '1.1506.21.00',
    'Serviços de hospedagem de aplicativos e programas software como serviço (SaaS)',
    'Serviços de hospedagem e de disponibilização de infraestrutura em tecnologia da informação (TI)'
); -- 1.1506.21.00 (normalized: 115062100)

INSERT INTO lbr_nbs (
    lbr_nbs_id,
    lbr_nbs_uu,
    ad_client_id,
    ad_org_id,
    isactive,
    created,
    createdby,
    updated,
    updatedby,
    value,
    name,
    description
) VALUES (
    10851,
    '7be73a6e-7b8a-4aae-85d0-e360940f13da',
    0,
    0,
    'Y',
    NOW(),
    100,
    NOW(),
    100,
    '1.1506.22.00',
    'Serviços de fornecimento de infraestrutura como serviço (IaaS)',
    'Serviços de hospedagem e de disponibilização de infraestrutura em tecnologia da informação (TI)'
); -- 1.1506.22.00 (normalized: 115062200)

INSERT INTO lbr_nbs (
    lbr_nbs_id,
    lbr_nbs_uu,
    ad_client_id,
    ad_org_id,
    isactive,
    created,
    createdby,
    updated,
    updatedby,
    value,
    name,
    description
) VALUES (
    10852,
    '130188f6-d3dc-46b0-8cd1-76ccc6cd49a1',
    0,
    0,
    'Y',
    NOW(),
    100,
    NOW(),
    100,
    '1.1506.23.00',
    'Serviços de fornecimento de plataformas como serviço (PaaS)',
    'Serviços de hospedagem e de disponibilização de infraestrutura em tecnologia da informação (TI)'
); -- 1.1506.23.00 (normalized: 115062300)

INSERT INTO lbr_nbs (
    lbr_nbs_id,
    lbr_nbs_uu,
    ad_client_id,
    ad_org_id,
    isactive,
    created,
    createdby,
    updated,
    updatedby,
    value,
    name,
    description
) VALUES (
    10853,
    '9402b9b1-1659-451f-8b0b-6b7b3d322351',
    0,
    0,
    'Y',
    NOW(),
    100,
    NOW(),
    100,
    '1.1506.29.00',
    'Serviços de hospedagem de aplicativos e programas não classificados em subposições anteriores',
    'Serviços de hospedagem e de disponibilização de infraestrutura em tecnologia da informação (TI)'
); -- 1.1506.29.00 (normalized: 115062900)

INSERT INTO lbr_nbs (
    lbr_nbs_id,
    lbr_nbs_uu,
    ad_client_id,
    ad_org_id,
    isactive,
    created,
    createdby,
    updated,
    updatedby,
    value,
    name,
    description
) VALUES (
    10854,
    '5a61b47e-be32-4564-b21b-28f9927d0b00',
    0,
    0,
    'Y',
    NOW(),
    100,
    NOW(),
    100,
    '1.1506.90.00',
    'Serviços de hospedagem e de disponibilização de infraestrutura em tecnologia da informação (TI) não classificados em subposições anteriores',
    'Serviços de hospedagem e de disponibilização de infraestrutura em tecnologia da informação (TI)'
); -- 1.1506.90.00 (normalized: 115069000)

INSERT INTO lbr_nbs (
    lbr_nbs_id,
    lbr_nbs_uu,
    ad_client_id,
    ad_org_id,
    isactive,
    created,
    createdby,
    updated,
    updatedby,
    value,
    name,
    description
) VALUES (
    10855,
    'c13800d5-5adf-4f72-84a7-8f7d87d78d7d',
    0,
    0,
    'Y',
    NOW(),
    100,
    NOW(),
    100,
    '1.1507',
    'Serviços de gerenciamento de redes e de infraestrutura em tecnologia da informação (TI)',
    ''
); -- 1.1507 (normalized: 11507)

INSERT INTO lbr_nbs (
    lbr_nbs_id,
    lbr_nbs_uu,
    ad_client_id,
    ad_org_id,
    isactive,
    created,
    createdby,
    updated,
    updatedby,
    value,
    name,
    description
) VALUES (
    10856,
    '017be673-7dbb-4275-87e4-64403850f49e',
    0,
    0,
    'Y',
    NOW(),
    100,
    NOW(),
    100,
    '1.1507.10.00',
    'Serviços de gerenciamento de redes',
    'Serviços de gerenciamento de redes e de infraestrutura em tecnologia da informação (TI)'
); -- 1.1507.10.00 (normalized: 115071000)

INSERT INTO lbr_nbs (
    lbr_nbs_id,
    lbr_nbs_uu,
    ad_client_id,
    ad_org_id,
    isactive,
    created,
    createdby,
    updated,
    updatedby,
    value,
    name,
    description
) VALUES (
    10857,
    '19acdf6d-4df8-4bd6-8c7e-661a8c3f2aac',
    0,
    0,
    'Y',
    NOW(),
    100,
    NOW(),
    100,
    '1.1507.20.00',
    'Serviços de gerenciamento de sistemas computacionais',
    'Serviços de gerenciamento de redes e de infraestrutura em tecnologia da informação (TI)'
); -- 1.1507.20.00 (normalized: 115072000)

INSERT INTO lbr_nbs (
    lbr_nbs_id,
    lbr_nbs_uu,
    ad_client_id,
    ad_org_id,
    isactive,
    created,
    createdby,
    updated,
    updatedby,
    value,
    name,
    description
) VALUES (
    10858,
    'ef4312c4-f0dd-461a-b91d-bcd487094ee2',
    0,
    0,
    'Y',
    NOW(),
    100,
    NOW(),
    100,
    '1.1507.90.00',
    'Serviços de gerenciamento de infraestrutura em tecnologia da informação (TI) não classificados em subposições anteriores',
    'Serviços de gerenciamento de redes e de infraestrutura em tecnologia da informação (TI)'
); -- 1.1507.90.00 (normalized: 115079000)

INSERT INTO lbr_nbs (
    lbr_nbs_id,
    lbr_nbs_uu,
    ad_client_id,
    ad_org_id,
    isactive,
    created,
    createdby,
    updated,
    updatedby,
    value,
    name,
    description
) VALUES (
    10859,
    'ec4be14d-6090-4e38-b142-55333bd7a07e',
    0,
    0,
    'Y',
    NOW(),
    100,
    NOW(),
    100,
    '1.1508.00.00',
    'Serviços de manutenção de aplicativos e programas',
    'Serviços de gerenciamento de redes e de infraestrutura em tecnologia da informação (TI)'
); -- 1.1508.00.00 (normalized: 115080000)

INSERT INTO lbr_nbs (
    lbr_nbs_id,
    lbr_nbs_uu,
    ad_client_id,
    ad_org_id,
    isactive,
    created,
    createdby,
    updated,
    updatedby,
    value,
    name,
    description
) VALUES (
    10860,
    '392f78cb-b73c-4ecd-8b47-75ea48b39c52',
    0,
    0,
    'Y',
    NOW(),
    100,
    NOW(),
    100,
    '1.1509.00.00',
    'Serviços de processamento de dados',
    'Serviços de gerenciamento de redes e de infraestrutura em tecnologia da informação (TI)'
); -- 1.1509.00.00 (normalized: 115090000)

INSERT INTO lbr_nbs (
    lbr_nbs_id,
    lbr_nbs_uu,
    ad_client_id,
    ad_org_id,
    isactive,
    created,
    createdby,
    updated,
    updatedby,
    value,
    name,
    description
) VALUES (
    10861,
    'ee7f8a63-a135-4505-bad1-0bf0cd20093b',
    0,
    0,
    'Y',
    NOW(),
    100,
    NOW(),
    100,
    '1.1510.00.00',
    'Serviços em tecnologia da informação (TI) não classificados em subposições anteriores',
    'Serviços de gerenciamento de redes e de infraestrutura em tecnologia da informação (TI)'
); -- 1.1510.00.00 (normalized: 115100000)

INSERT INTO lbr_nbs (
    lbr_nbs_id,
    lbr_nbs_uu,
    ad_client_id,
    ad_org_id,
    isactive,
    created,
    createdby,
    updated,
    updatedby,
    value,
    name,
    description
) VALUES (
    10862,
    '05e8965d-f2be-469b-9a74-9a8a9794fdec',
    0,
    0,
    'Y',
    NOW(),
    100,
    NOW(),
    100,
    '1.1701',
    'Telefonia e outros serviços de telecomunicações, exceto pela rede mundial de computadores',
    ''
); -- 1.1701 (normalized: 11701)

INSERT INTO lbr_nbs (
    lbr_nbs_id,
    lbr_nbs_uu,
    ad_client_id,
    ad_org_id,
    isactive,
    created,
    createdby,
    updated,
    updatedby,
    value,
    name,
    description
) VALUES (
    10863,
    '5798719f-a578-45b8-9991-b7f902d6a8ad',
    0,
    0,
    'Y',
    NOW(),
    100,
    NOW(),
    100,
    '1.1701.1',
    'Serviços de operadoras',
    'Telefonia e outros serviços de telecomunicações, exceto pela rede mundial de computadores'
); -- 1.1701.1 (normalized: 117011)

INSERT INTO lbr_nbs (
    lbr_nbs_id,
    lbr_nbs_uu,
    ad_client_id,
    ad_org_id,
    isactive,
    created,
    createdby,
    updated,
    updatedby,
    value,
    name,
    description
) VALUES (
    10864,
    '82bc6bf0-b536-43df-8c9b-a66649ccf5c2',
    0,
    0,
    'Y',
    NOW(),
    100,
    NOW(),
    100,
    '1.1701.11.00',
    'Serviços de interconexão pelo uso da rede fixa',
    'Telefonia e outros serviços de telecomunicações, exceto pela rede mundial de computadores'
); -- 1.1701.11.00 (normalized: 117011100)

INSERT INTO lbr_nbs (
    lbr_nbs_id,
    lbr_nbs_uu,
    ad_client_id,
    ad_org_id,
    isactive,
    created,
    createdby,
    updated,
    updatedby,
    value,
    name,
    description
) VALUES (
    10865,
    '7c873c4a-cd90-4ce5-8aeb-a36355309d18',
    0,
    0,
    'Y',
    NOW(),
    100,
    NOW(),
    100,
    '1.1701.12.00',
    'Serviços de interconexão pelo uso de rede móvel',
    'Telefonia e outros serviços de telecomunicações, exceto pela rede mundial de computadores'
); -- 1.1701.12.00 (normalized: 117011200)

INSERT INTO lbr_nbs (
    lbr_nbs_id,
    lbr_nbs_uu,
    ad_client_id,
    ad_org_id,
    isactive,
    created,
    createdby,
    updated,
    updatedby,
    value,
    name,
    description
) VALUES (
    10866,
    '62b98278-9854-49b9-9d2d-e22ccbc76230',
    0,
    0,
    'Y',
    NOW(),
    100,
    NOW(),
    100,
    '1.1701.19.00',
    'Serviços de operadoras não classificados em subposições anteriores',
    'Telefonia e outros serviços de telecomunicações, exceto pela rede mundial de computadores'
); -- 1.1701.19.00 (normalized: 117011900)

INSERT INTO lbr_nbs (
    lbr_nbs_id,
    lbr_nbs_uu,
    ad_client_id,
    ad_org_id,
    isactive,
    created,
    createdby,
    updated,
    updatedby,
    value,
    name,
    description
) VALUES (
    10867,
    'ffc39e6d-4d41-4438-a6a2-e465eccb632b',
    0,
    0,
    'Y',
    NOW(),
    100,
    NOW(),
    100,
    '1.1701.2',
    'Serviços de telecomunicações fixos',
    'Telefonia e outros serviços de telecomunicações, exceto pela rede mundial de computadores'
); -- 1.1701.2 (normalized: 117012)

INSERT INTO lbr_nbs (
    lbr_nbs_id,
    lbr_nbs_uu,
    ad_client_id,
    ad_org_id,
    isactive,
    created,
    createdby,
    updated,
    updatedby,
    value,
    name,
    description
) VALUES (
    10868,
    'b9367b25-6ff6-4afe-af45-7c467304873b',
    0,
    0,
    'Y',
    NOW(),
    100,
    NOW(),
    100,
    '1.1701.21.00',
    'Serviços de chamadas de telecomunicações fixos comutados',
    'Telefonia e outros serviços de telecomunicações, exceto pela rede mundial de computadores'
); -- 1.1701.21.00 (normalized: 117012100)

INSERT INTO lbr_nbs (
    lbr_nbs_id,
    lbr_nbs_uu,
    ad_client_id,
    ad_org_id,
    isactive,
    created,
    createdby,
    updated,
    updatedby,
    value,
    name,
    description
) VALUES (
    10869,
    'a0611c38-20d5-4aa2-8b8e-fcd3dc01782e',
    0,
    0,
    'Y',
    NOW(),
    100,
    NOW(),
    100,
    '1.1701.29.00',
    'Serviços de telecomunicações fixos não classificados em subposições anteriores',
    'Telefonia e outros serviços de telecomunicações, exceto pela rede mundial de computadores'
); -- 1.1701.29.00 (normalized: 117012900)

INSERT INTO lbr_nbs (
    lbr_nbs_id,
    lbr_nbs_uu,
    ad_client_id,
    ad_org_id,
    isactive,
    created,
    createdby,
    updated,
    updatedby,
    value,
    name,
    description
) VALUES (
    10870,
    '45551f79-d13e-4f88-a108-9d56dbd132ea',
    0,
    0,
    'Y',
    NOW(),
    100,
    NOW(),
    100,
    '1.1701.3',
    'Serviços de telecomunicações móveis',
    'Telefonia e outros serviços de telecomunicações, exceto pela rede mundial de computadores'
); -- 1.1701.3 (normalized: 117013)

INSERT INTO lbr_nbs (
    lbr_nbs_id,
    lbr_nbs_uu,
    ad_client_id,
    ad_org_id,
    isactive,
    created,
    createdby,
    updated,
    updatedby,
    value,
    name,
    description
) VALUES (
    10871,
    '5933944a-bee2-4ae7-9dc4-bfbfe944e62c',
    0,
    0,
    'Y',
    NOW(),
    100,
    NOW(),
    100,
    '1.1701.31.00',
    'Serviços de voz nas telecomunicações móveis',
    'Telefonia e outros serviços de telecomunicações, exceto pela rede mundial de computadores'
); -- 1.1701.31.00 (normalized: 117013100)

INSERT INTO lbr_nbs (
    lbr_nbs_id,
    lbr_nbs_uu,
    ad_client_id,
    ad_org_id,
    isactive,
    created,
    createdby,
    updated,
    updatedby,
    value,
    name,
    description
) VALUES (
    10872,
    '0090d9f5-76e3-4e0c-bba6-12c53569d64f',
    0,
    0,
    'Y',
    NOW(),
    100,
    NOW(),
    100,
    '1.1701.32.00',
    'Serviços de texto nas telecomunicações móveis',
    'Telefonia e outros serviços de telecomunicações, exceto pela rede mundial de computadores'
); -- 1.1701.32.00 (normalized: 117013200)

INSERT INTO lbr_nbs (
    lbr_nbs_id,
    lbr_nbs_uu,
    ad_client_id,
    ad_org_id,
    isactive,
    created,
    createdby,
    updated,
    updatedby,
    value,
    name,
    description
) VALUES (
    10873,
    'b6efcfe3-3ac6-4d1d-a681-86ba147f4050',
    0,
    0,
    'Y',
    NOW(),
    100,
    NOW(),
    100,
    '1.1701.33.00',
    'Serviços de transmissão de dados nas telecomunicações móveis, exceto serviços de texto',
    'Telefonia e outros serviços de telecomunicações, exceto pela rede mundial de computadores'
); -- 1.1701.33.00 (normalized: 117013300)

INSERT INTO lbr_nbs (
    lbr_nbs_id,
    lbr_nbs_uu,
    ad_client_id,
    ad_org_id,
    isactive,
    created,
    createdby,
    updated,
    updatedby,
    value,
    name,
    description
) VALUES (
    10874,
    'b7f0aa20-8179-43fa-94b6-adda4e2c5101',
    0,
    0,
    'Y',
    NOW(),
    100,
    NOW(),
    100,
    '1.1701.34.00',
    'Serviços de telecomunicações móveis para usuários visitantes (roaming)',
    'Telefonia e outros serviços de telecomunicações, exceto pela rede mundial de computadores'
); -- 1.1701.34.00 (normalized: 117013400)

INSERT INTO lbr_nbs (
    lbr_nbs_id,
    lbr_nbs_uu,
    ad_client_id,
    ad_org_id,
    isactive,
    created,
    createdby,
    updated,
    updatedby,
    value,
    name,
    description
) VALUES (
    10875,
    'ee422ea4-5452-4c01-9e34-3b4b53025096',
    0,
    0,
    'Y',
    NOW(),
    100,
    NOW(),
    100,
    '1.1701.40.00',
    'Serviços de redes privadas',
    'Telefonia e outros serviços de telecomunicações, exceto pela rede mundial de computadores'
); -- 1.1701.40.00 (normalized: 117014000)

INSERT INTO lbr_nbs (
    lbr_nbs_id,
    lbr_nbs_uu,
    ad_client_id,
    ad_org_id,
    isactive,
    created,
    createdby,
    updated,
    updatedby,
    value,
    name,
    description
) VALUES (
    10876,
    '5a254240-a69c-4ca3-af5d-8b08bcbcced2',
    0,
    0,
    'Y',
    NOW(),
    100,
    NOW(),
    100,
    '1.1701.5',
    'Serviços de transmissão de dados e serviços de exploração de linha dedicada',
    'Telefonia e outros serviços de telecomunicações, exceto pela rede mundial de computadores'
); -- 1.1701.5 (normalized: 117015)

INSERT INTO lbr_nbs (
    lbr_nbs_id,
    lbr_nbs_uu,
    ad_client_id,
    ad_org_id,
    isactive,
    created,
    createdby,
    updated,
    updatedby,
    value,
    name,
    description
) VALUES (
    10877,
    'a618e81f-17d8-4ffc-9ee5-bbd9b6e88aee',
    0,
    0,
    'Y',
    NOW(),
    100,
    NOW(),
    100,
    '1.1701.51.00',
    'Serviços de transmissão de dados local, nacional ou internacional',
    'Telefonia e outros serviços de telecomunicações, exceto pela rede mundial de computadores'
); -- 1.1701.51.00 (normalized: 117015100)

INSERT INTO lbr_nbs (
    lbr_nbs_id,
    lbr_nbs_uu,
    ad_client_id,
    ad_org_id,
    isactive,
    created,
    createdby,
    updated,
    updatedby,
    value,
    name,
    description
) VALUES (
    10878,
    '22152c71-8458-4ad0-bed6-b222e8b8240f',
    0,
    0,
    'Y',
    NOW(),
    100,
    NOW(),
    100,
    '1.1701.52.00',
    'Serviços de exploração de linha dedicada local, nacional ou internacional',
    'Telefonia e outros serviços de telecomunicações, exceto pela rede mundial de computadores'
); -- 1.1701.52.00 (normalized: 117015200)

INSERT INTO lbr_nbs (
    lbr_nbs_id,
    lbr_nbs_uu,
    ad_client_id,
    ad_org_id,
    isactive,
    created,
    createdby,
    updated,
    updatedby,
    value,
    name,
    description
) VALUES (
    10879,
    '0aea2d92-5c05-4201-a48b-0145d6fa79d6',
    0,
    0,
    'Y',
    NOW(),
    100,
    NOW(),
    100,
    '1.1701.90.00',
    'Outros serviços de telecomunicações, exceto pela rede mundial de computadores, não classificados em subposições anteriores',
    'Telefonia e outros serviços de telecomunicações, exceto pela rede mundial de computadores'
); -- 1.1701.90.00 (normalized: 117019000)

INSERT INTO lbr_nbs (
    lbr_nbs_id,
    lbr_nbs_uu,
    ad_client_id,
    ad_org_id,
    isactive,
    created,
    createdby,
    updated,
    updatedby,
    value,
    name,
    description
) VALUES (
    10880,
    'b9cc223e-fdc0-4f00-b976-21f783c0457a',
    0,
    0,
    'Y',
    NOW(),
    100,
    NOW(),
    100,
    '1.1702',
    'Serviços de telecomunicações pela rede mundial de computadores',
    ''
); -- 1.1702 (normalized: 11702)

INSERT INTO lbr_nbs (
    lbr_nbs_id,
    lbr_nbs_uu,
    ad_client_id,
    ad_org_id,
    isactive,
    created,
    createdby,
    updated,
    updatedby,
    value,
    name,
    description
) VALUES (
    10881,
    'e3626200-eede-4479-a988-ff2dceff79e6',
    0,
    0,
    'Y',
    NOW(),
    100,
    NOW(),
    100,
    '1.1702.10.00',
    'Serviços de fornecimento de infraestrutura de acesso (backbone) à rede mundial de computadores',
    'Serviços de telecomunicações pela rede mundial de computadores'
); -- 1.1702.10.00 (normalized: 117021000)

INSERT INTO lbr_nbs (
    lbr_nbs_id,
    lbr_nbs_uu,
    ad_client_id,
    ad_org_id,
    isactive,
    created,
    createdby,
    updated,
    updatedby,
    value,
    name,
    description
) VALUES (
    10882,
    '7582933e-9e44-4b90-a6fb-660adde8d4d8',
    0,
    0,
    'Y',
    NOW(),
    100,
    NOW(),
    100,
    '1.1702.2',
    'Serviços de acesso à rede mundial de computadores',
    'Serviços de telecomunicações pela rede mundial de computadores'
); -- 1.1702.2 (normalized: 117022)

INSERT INTO lbr_nbs (
    lbr_nbs_id,
    lbr_nbs_uu,
    ad_client_id,
    ad_org_id,
    isactive,
    created,
    createdby,
    updated,
    updatedby,
    value,
    name,
    description
) VALUES (
    10883,
    'df3c72fb-c97c-4b16-adcd-026100b34952',
    0,
    0,
    'Y',
    NOW(),
    100,
    NOW(),
    100,
    '1.1702.21.00',
    'Serviços de acesso à rede mundial de computadores por banda estreita',
    'Serviços de telecomunicações pela rede mundial de computadores'
); -- 1.1702.21.00 (normalized: 117022100)

INSERT INTO lbr_nbs (
    lbr_nbs_id,
    lbr_nbs_uu,
    ad_client_id,
    ad_org_id,
    isactive,
    created,
    createdby,
    updated,
    updatedby,
    value,
    name,
    description
) VALUES (
    10884,
    'bc3ce274-0a90-46f7-a17e-4b28cdcb8358',
    0,
    0,
    'Y',
    NOW(),
    100,
    NOW(),
    100,
    '1.1702.22.00',
    'Serviços de acesso à rede mundial de computadores por banda larga',
    'Serviços de telecomunicações pela rede mundial de computadores'
); -- 1.1702.22.00 (normalized: 117022200)

INSERT INTO lbr_nbs (
    lbr_nbs_id,
    lbr_nbs_uu,
    ad_client_id,
    ad_org_id,
    isactive,
    created,
    createdby,
    updated,
    updatedby,
    value,
    name,
    description
) VALUES (
    10885,
    '7ffed161-da9b-42c9-8ae6-ba5a0e68f263',
    0,
    0,
    'Y',
    NOW(),
    100,
    NOW(),
    100,
    '1.1702.90.00',
    'Serviços de telecomunicações pela rede mundial de computadores não classificados em subposições anteriores',
    'Serviços de telecomunicações pela rede mundial de computadores'
); -- 1.1702.90.00 (normalized: 117029000)

INSERT INTO lbr_nbs (
    lbr_nbs_id,
    lbr_nbs_uu,
    ad_client_id,
    ad_org_id,
    isactive,
    created,
    createdby,
    updated,
    updatedby,
    value,
    name,
    description
) VALUES (
    10886,
    'f2739788-e0a8-4507-81eb-dcfc43e14774',
    0,
    0,
    'Y',
    NOW(),
    100,
    NOW(),
    100,
    '1.1703',
    'Serviços de oferta de conteúdo de acesso imediato (on-line)',
    ''
); -- 1.1703 (normalized: 11703)

INSERT INTO lbr_nbs (
    lbr_nbs_id,
    lbr_nbs_uu,
    ad_client_id,
    ad_org_id,
    isactive,
    created,
    createdby,
    updated,
    updatedby,
    value,
    name,
    description
) VALUES (
    10887,
    'cb7b62b5-26d6-4764-a539-c13a09187c7f',
    0,
    0,
    'Y',
    NOW(),
    100,
    NOW(),
    100,
    '1.1703.10.00',
    'Serviços de oferta de livros, jornais, periódicos, diretórios e malas diretas de acesso imediato (on-line)',
    'Serviços de oferta de conteúdo de acesso imediato (on-line)'
); -- 1.1703.10.00 (normalized: 117031000)

INSERT INTO lbr_nbs (
    lbr_nbs_id,
    lbr_nbs_uu,
    ad_client_id,
    ad_org_id,
    isactive,
    created,
    createdby,
    updated,
    updatedby,
    value,
    name,
    description
) VALUES (
    10888,
    'b233ab3a-cb82-4233-988f-8a97b3ef4e07',
    0,
    0,
    'Y',
    NOW(),
    100,
    NOW(),
    100,
    '1.1703.2',
    'Serviços de oferta de áudio de acesso imediato (on-line)',
    'Serviços de oferta de conteúdo de acesso imediato (on-line)'
); -- 1.1703.2 (normalized: 117032)

INSERT INTO lbr_nbs (
    lbr_nbs_id,
    lbr_nbs_uu,
    ad_client_id,
    ad_org_id,
    isactive,
    created,
    createdby,
    updated,
    updatedby,
    value,
    name,
    description
) VALUES (
    10889,
    '0cb90d5a-0cf6-4fef-a549-30c99e358278',
    0,
    0,
    'Y',
    NOW(),
    100,
    NOW(),
    100,
    '1.1703.21.00',
    'Serviços de oferta de áudio para download',
    'Serviços de oferta de conteúdo de acesso imediato (on-line)'
); -- 1.1703.21.00 (normalized: 117032100)

INSERT INTO lbr_nbs (
    lbr_nbs_id,
    lbr_nbs_uu,
    ad_client_id,
    ad_org_id,
    isactive,
    created,
    createdby,
    updated,
    updatedby,
    value,
    name,
    description
) VALUES (
    10890,
    '102c3b06-8a3b-4c44-b06f-3838e3a94891',
    0,
    0,
    'Y',
    NOW(),
    100,
    NOW(),
    100,
    '1.1703.22.00',
    'Serviços de oferta de áudio de conteúdo contínuo (streaming)',
    'Serviços de oferta de conteúdo de acesso imediato (on-line)'
); -- 1.1703.22.00 (normalized: 117032200)

INSERT INTO lbr_nbs (
    lbr_nbs_id,
    lbr_nbs_uu,
    ad_client_id,
    ad_org_id,
    isactive,
    created,
    createdby,
    updated,
    updatedby,
    value,
    name,
    description
) VALUES (
    10891,
    '300e7709-cfaf-4620-8a37-6db18f04b8bb',
    0,
    0,
    'Y',
    NOW(),
    100,
    NOW(),
    100,
    '1.1703.3',
    'Serviços de oferta de arquivos contendo filmes e vídeos de acesso imediato (on-line)',
    'Serviços de oferta de conteúdo de acesso imediato (on-line)'
); -- 1.1703.3 (normalized: 117033)

INSERT INTO lbr_nbs (
    lbr_nbs_id,
    lbr_nbs_uu,
    ad_client_id,
    ad_org_id,
    isactive,
    created,
    createdby,
    updated,
    updatedby,
    value,
    name,
    description
) VALUES (
    10892,
    '4ac7b082-a45a-4749-a213-b43e2e979aec',
    0,
    0,
    'Y',
    NOW(),
    100,
    NOW(),
    100,
    '1.1703.31.00',
    'Serviços de oferta de arquivos contendo filmes e vídeos para download',
    'Serviços de oferta de conteúdo de acesso imediato (on-line)'
); -- 1.1703.31.00 (normalized: 117033100)

INSERT INTO lbr_nbs (
    lbr_nbs_id,
    lbr_nbs_uu,
    ad_client_id,
    ad_org_id,
    isactive,
    created,
    createdby,
    updated,
    updatedby,
    value,
    name,
    description
) VALUES (
    10893,
    '8ef17208-0653-4b45-b9e3-275bb10cc1e0',
    0,
    0,
    'Y',
    NOW(),
    100,
    NOW(),
    100,
    '1.1703.32.00',
    'Serviços de oferta de filmes e vídeos de conteúdo contínuo (streaming)',
    'Serviços de oferta de conteúdo de acesso imediato (on-line)'
); -- 1.1703.32.00 (normalized: 117033200)

INSERT INTO lbr_nbs (
    lbr_nbs_id,
    lbr_nbs_uu,
    ad_client_id,
    ad_org_id,
    isactive,
    created,
    createdby,
    updated,
    updatedby,
    value,
    name,
    description
) VALUES (
    10894,
    '260f8126-b7a0-45ee-a613-e88ddeab88af',
    0,
    0,
    'Y',
    NOW(),
    100,
    NOW(),
    100,
    '1.1703.9',
    'Serviços de oferta de outros conteúdos de acesso imediato (on-line) pela rede mundial de computadores',
    'Serviços de oferta de conteúdo de acesso imediato (on-line)'
); -- 1.1703.9 (normalized: 117039)

INSERT INTO lbr_nbs (
    lbr_nbs_id,
    lbr_nbs_uu,
    ad_client_id,
    ad_org_id,
    isactive,
    created,
    createdby,
    updated,
    updatedby,
    value,
    name,
    description
) VALUES (
    10895,
    '375ca36f-baca-45cb-8d54-f49f7a047315',
    0,
    0,
    'Y',
    NOW(),
    100,
    NOW(),
    100,
    '1.1703.91.00',
    'Serviços de oferta de jogos e games de acesso imediato (on-line)',
    'Serviços de oferta de conteúdo de acesso imediato (on-line)'
); -- 1.1703.91.00 (normalized: 117039100)

INSERT INTO lbr_nbs (
    lbr_nbs_id,
    lbr_nbs_uu,
    ad_client_id,
    ad_org_id,
    isactive,
    created,
    createdby,
    updated,
    updatedby,
    value,
    name,
    description
) VALUES (
    10896,
    '003fd7e9-f322-492b-9994-d8ad3d02f065',
    0,
    0,
    'Y',
    NOW(),
    100,
    NOW(),
    100,
    '1.1703.92.00',
    'Serviços de oferta de conteúdo de portais de busca na rede mundial de computadores',
    'Serviços de oferta de conteúdo de acesso imediato (on-line)'
); -- 1.1703.92.00 (normalized: 117039200)

INSERT INTO lbr_nbs (
    lbr_nbs_id,
    lbr_nbs_uu,
    ad_client_id,
    ad_org_id,
    isactive,
    created,
    createdby,
    updated,
    updatedby,
    value,
    name,
    description
) VALUES (
    10897,
    'd68487bb-a494-4cb2-aeb9-c753a7870ffd',
    0,
    0,
    'Y',
    NOW(),
    100,
    NOW(),
    100,
    '1.1703.99.00',
    'Serviços de oferta de outros conteúdos de acesso imediato (on-line) não classificados em subposições anteriores',
    'Serviços de oferta de conteúdo de acesso imediato (on-line)'
); -- 1.1703.99.00 (normalized: 117039900)

INSERT INTO lbr_nbs (
    lbr_nbs_id,
    lbr_nbs_uu,
    ad_client_id,
    ad_org_id,
    isactive,
    created,
    createdby,
    updated,
    updatedby,
    value,
    name,
    description
) VALUES (
    10898,
    '2391b667-a4ee-4488-b633-713fdbef11d7',
    0,
    0,
    'Y',
    NOW(),
    100,
    NOW(),
    100,
    '1.1704',
    'Serviços de agências de notícias',
    ''
); -- 1.1704 (normalized: 11704)

INSERT INTO lbr_nbs (
    lbr_nbs_id,
    lbr_nbs_uu,
    ad_client_id,
    ad_org_id,
    isactive,
    created,
    createdby,
    updated,
    updatedby,
    value,
    name,
    description
) VALUES (
    10899,
    'e262ae75-fbeb-431c-9dfb-ae21e61bc422',
    0,
    0,
    'Y',
    NOW(),
    100,
    NOW(),
    100,
    '1.1704.10.00',
    'Serviços de agências de notícias para jornais e periódicos',
    'Serviços de agências de notícias'
); -- 1.1704.10.00 (normalized: 117041000)

INSERT INTO lbr_nbs (
    lbr_nbs_id,
    lbr_nbs_uu,
    ad_client_id,
    ad_org_id,
    isactive,
    created,
    createdby,
    updated,
    updatedby,
    value,
    name,
    description
) VALUES (
    10900,
    '5dec8969-50cf-40b9-bd11-e7bdf8522468',
    0,
    0,
    'Y',
    NOW(),
    100,
    NOW(),
    100,
    '1.1704.20.00',
    'Serviços de agências de notícias para mídia audiovisual',
    'Serviços de agências de notícias'
); -- 1.1704.20.00 (normalized: 117042000)

INSERT INTO lbr_nbs (
    lbr_nbs_id,
    lbr_nbs_uu,
    ad_client_id,
    ad_org_id,
    isactive,
    created,
    createdby,
    updated,
    updatedby,
    value,
    name,
    description
) VALUES (
    10901,
    'aff1d68a-a90d-4c82-86b9-b645c2faca1a',
    0,
    0,
    'Y',
    NOW(),
    100,
    NOW(),
    100,
    '1.1705',
    'Serviços de biblioteca e arquivo',
    ''
); -- 1.1705 (normalized: 11705)

INSERT INTO lbr_nbs (
    lbr_nbs_id,
    lbr_nbs_uu,
    ad_client_id,
    ad_org_id,
    isactive,
    created,
    createdby,
    updated,
    updatedby,
    value,
    name,
    description
) VALUES (
    10902,
    '6e059cbd-b596-4f66-a918-0b605a62aa2b',
    0,
    0,
    'Y',
    NOW(),
    100,
    NOW(),
    100,
    '1.1705.10.00',
    'Serviços de biblioteca',
    'Serviços de biblioteca e arquivo'
); -- 1.1705.10.00 (normalized: 117051000)

INSERT INTO lbr_nbs (
    lbr_nbs_id,
    lbr_nbs_uu,
    ad_client_id,
    ad_org_id,
    isactive,
    created,
    createdby,
    updated,
    updatedby,
    value,
    name,
    description
) VALUES (
    10903,
    '5eb3cb6b-a420-4a4c-a154-1fcdbe3940df',
    0,
    0,
    'Y',
    NOW(),
    100,
    NOW(),
    100,
    '1.1705.20.00',
    'Serviços de arquivo',
    'Serviços de biblioteca e arquivo'
); -- 1.1705.20.00 (normalized: 117052000)

INSERT INTO lbr_nbs (
    lbr_nbs_id,
    lbr_nbs_uu,
    ad_client_id,
    ad_org_id,
    isactive,
    created,
    createdby,
    updated,
    updatedby,
    value,
    name,
    description
) VALUES (
    10904,
    'c23f7a9c-3557-4755-a5af-d4ec7a291d3c',
    0,
    0,
    'Y',
    NOW(),
    100,
    NOW(),
    100,
    '1.1706',
    'Serviços de difusão, programação e distribuição de programas de rádio e televisão',
    ''
); -- 1.1706 (normalized: 11706)

INSERT INTO lbr_nbs (
    lbr_nbs_id,
    lbr_nbs_uu,
    ad_client_id,
    ad_org_id,
    isactive,
    created,
    createdby,
    updated,
    updatedby,
    value,
    name,
    description
) VALUES (
    10905,
    '368092de-99a0-41b1-8cfd-ff66118a0c9c',
    0,
    0,
    'Y',
    NOW(),
    100,
    NOW(),
    100,
    '1.1706.1',
    'Serviços de programação dos canais de rádio e televisão',
    'Serviços de difusão, programação e distribuição de programas de rádio e televisão'
); -- 1.1706.1 (normalized: 117061)

INSERT INTO lbr_nbs (
    lbr_nbs_id,
    lbr_nbs_uu,
    ad_client_id,
    ad_org_id,
    isactive,
    created,
    createdby,
    updated,
    updatedby,
    value,
    name,
    description
) VALUES (
    10906,
    'c2000fd1-d609-4e6b-ba22-90eef4b51cc7',
    0,
    0,
    'Y',
    NOW(),
    100,
    NOW(),
    100,
    '1.1706.11.00',
    'Serviços de programação dos canais de rádio',
    'Serviços de difusão, programação e distribuição de programas de rádio e televisão'
); -- 1.1706.11.00 (normalized: 117061100)

INSERT INTO lbr_nbs (
    lbr_nbs_id,
    lbr_nbs_uu,
    ad_client_id,
    ad_org_id,
    isactive,
    created,
    createdby,
    updated,
    updatedby,
    value,
    name,
    description
) VALUES (
    10907,
    'd26bf058-d6bf-4dd0-82f0-fe879df417fd',
    0,
    0,
    'Y',
    NOW(),
    100,
    NOW(),
    100,
    '1.1706.12.00',
    'Serviços de programação dos canais de televisão',
    'Serviços de difusão, programação e distribuição de programas de rádio e televisão'
); -- 1.1706.12.00 (normalized: 117061200)

INSERT INTO lbr_nbs (
    lbr_nbs_id,
    lbr_nbs_uu,
    ad_client_id,
    ad_org_id,
    isactive,
    created,
    createdby,
    updated,
    updatedby,
    value,
    name,
    description
) VALUES (
    10908,
    '0a6d3a98-69eb-4fd4-9300-0d659473815b',
    0,
    0,
    'Y',
    NOW(),
    100,
    NOW(),
    100,
    '1.1706.2',
    'Serviços de transmissão de sinais, sons e imagens de rádio e televisão, aberta ou por assinatura; e serviços de distribuição de pacotes de televisão por assinatura',
    'Serviços de difusão, programação e distribuição de programas de rádio e televisão'
); -- 1.1706.2 (normalized: 117062)

INSERT INTO lbr_nbs (
    lbr_nbs_id,
    lbr_nbs_uu,
    ad_client_id,
    ad_org_id,
    isactive,
    created,
    createdby,
    updated,
    updatedby,
    value,
    name,
    description
) VALUES (
    10909,
    '9e4b00d0-50c0-428d-bb7b-181d01848bf9',
    0,
    0,
    'Y',
    NOW(),
    100,
    NOW(),
    100,
    '1.1706.21.00',
    'Serviços de transmissão de sinais, sons e imagens de rádio e televisão, aberta ou por assinatura',
    'Serviços de difusão, programação e distribuição de programas de rádio e televisão'
); -- 1.1706.21.00 (normalized: 117062100)

INSERT INTO lbr_nbs (
    lbr_nbs_id,
    lbr_nbs_uu,
    ad_client_id,
    ad_org_id,
    isactive,
    created,
    createdby,
    updated,
    updatedby,
    value,
    name,
    description
) VALUES (
    10910,
    'd0833540-acf1-40db-989d-2f196ce88b95',
    0,
    0,
    'Y',
    NOW(),
    100,
    NOW(),
    100,
    '1.1706.22.00',
    'Serviços de distribuição de pacotes básicos de programação de televisão por assinatura',
    'Serviços de difusão, programação e distribuição de programas de rádio e televisão'
); -- 1.1706.22.00 (normalized: 117062200)

INSERT INTO lbr_nbs (
    lbr_nbs_id,
    lbr_nbs_uu,
    ad_client_id,
    ad_org_id,
    isactive,
    created,
    createdby,
    updated,
    updatedby,
    value,
    name,
    description
) VALUES (
    10911,
    '6d93148d-4148-4660-91e2-35e9727341a1',
    0,
    0,
    'Y',
    NOW(),
    100,
    NOW(),
    100,
    '1.1706.23.00',
    'Serviços de distribuição de pacotes de programação adicional de televisão por assinatura',
    'Serviços de difusão, programação e distribuição de programas de rádio e televisão'
); -- 1.1706.23.00 (normalized: 117062300)

INSERT INTO lbr_nbs (
    lbr_nbs_id,
    lbr_nbs_uu,
    ad_client_id,
    ad_org_id,
    isactive,
    created,
    createdby,
    updated,
    updatedby,
    value,
    name,
    description
) VALUES (
    10912,
    '3436eaf0-971a-439c-90cf-2cdce2d9eb12',
    0,
    0,
    'Y',
    NOW(),
    100,
    NOW(),
    100,
    '1.1706.24.00',
    'Serviços de distribuição de programas de televisão por assinatura, na modalidade "pague por exibição" (pay-per-view)',
    'Serviços de difusão, programação e distribuição de programas de rádio e televisão'
); -- 1.1706.24.00 (normalized: 117062400)

INSERT INTO lbr_nbs (
    lbr_nbs_id,
    lbr_nbs_uu,
    ad_client_id,
    ad_org_id,
    isactive,
    created,
    createdby,
    updated,
    updatedby,
    value,
    name,
    description
) VALUES (
    10913,
    '5857d354-ff45-4a59-a0c7-bb2e41906ab1',
    0,
    0,
    'Y',
    NOW(),
    100,
    NOW(),
    100,
    '1.1706.90.00',
    'Serviços de difusão, programação e distribuição de programas de rádio e televisão não classificados em subposições anteriores',
    'Serviços de difusão, programação e distribuição de programas de rádio e televisão'
); -- 1.1706.90.00 (normalized: 117069000)

INSERT INTO lbr_nbs (
    lbr_nbs_id,
    lbr_nbs_uu,
    ad_client_id,
    ad_org_id,
    isactive,
    created,
    createdby,
    updated,
    updatedby,
    value,
    name,
    description
) VALUES (
    10914,
    '1efb2e59-d2d6-4098-9495-9c06f66e1118',
    0,
    0,
    'Y',
    NOW(),
    100,
    NOW(),
    100,
    '1.1801',
    'Serviços de seleção de pessoal e fornecimento de mão de obra',
    ''
); -- 1.1801 (normalized: 11801)

INSERT INTO lbr_nbs (
    lbr_nbs_id,
    lbr_nbs_uu,
    ad_client_id,
    ad_org_id,
    isactive,
    created,
    createdby,
    updated,
    updatedby,
    value,
    name,
    description
) VALUES (
    10915,
    'd78506e3-82d0-4dd7-91df-1887426a98a7',
    0,
    0,
    'Y',
    NOW(),
    100,
    NOW(),
    100,
    '1.1801.1',
    'Serviços de recrutamento e seleção de pessoal',
    'Serviços de seleção de pessoal e fornecimento de mão de obra'
); -- 1.1801.1 (normalized: 118011)

INSERT INTO lbr_nbs (
    lbr_nbs_id,
    lbr_nbs_uu,
    ad_client_id,
    ad_org_id,
    isactive,
    created,
    createdby,
    updated,
    updatedby,
    value,
    name,
    description
) VALUES (
    10916,
    '1f22c47a-67d2-49a3-94d3-f3e2a045713f',
    0,
    0,
    'Y',
    NOW(),
    100,
    NOW(),
    100,
    '1.1801.11.00',
    'Serviço de recrutamento e seleção de profissionais executivos',
    'Serviços de seleção de pessoal e fornecimento de mão de obra'
); -- 1.1801.11.00 (normalized: 118011100)

INSERT INTO lbr_nbs (
    lbr_nbs_id,
    lbr_nbs_uu,
    ad_client_id,
    ad_org_id,
    isactive,
    created,
    createdby,
    updated,
    updatedby,
    value,
    name,
    description
) VALUES (
    10917,
    '2526f835-e886-48b7-ac0d-056d4e9b06fa',
    0,
    0,
    'Y',
    NOW(),
    100,
    NOW(),
    100,
    '1.1801.12.00',
    'Serviço de recrutamento e seleção de profissionais, exceto executivos',
    'Serviços de seleção de pessoal e fornecimento de mão de obra'
); -- 1.1801.12.00 (normalized: 118011200)

INSERT INTO lbr_nbs (
    lbr_nbs_id,
    lbr_nbs_uu,
    ad_client_id,
    ad_org_id,
    isactive,
    created,
    createdby,
    updated,
    updatedby,
    value,
    name,
    description
) VALUES (
    10918,
    '838dad93-2233-47f0-9e02-fbe3d9e085ca',
    0,
    0,
    'Y',
    NOW(),
    100,
    NOW(),
    100,
    '1.1801.2',
    'Serviços de fornecimento de mão de obra',
    'Serviços de seleção de pessoal e fornecimento de mão de obra'
); -- 1.1801.2 (normalized: 118012)

INSERT INTO lbr_nbs (
    lbr_nbs_id,
    lbr_nbs_uu,
    ad_client_id,
    ad_org_id,
    isactive,
    created,
    createdby,
    updated,
    updatedby,
    value,
    name,
    description
) VALUES (
    10919,
    'ea7eb5b9-ad5e-4c62-96de-4afd7281ea3a',
    0,
    0,
    'Y',
    NOW(),
    100,
    NOW(),
    100,
    '1.1801.21.00',
    'Serviços de fornecimento de mão de obra terceirizada, exceto temporária',
    'Serviços de seleção de pessoal e fornecimento de mão de obra'
); -- 1.1801.21.00 (normalized: 118012100)

INSERT INTO lbr_nbs (
    lbr_nbs_id,
    lbr_nbs_uu,
    ad_client_id,
    ad_org_id,
    isactive,
    created,
    createdby,
    updated,
    updatedby,
    value,
    name,
    description
) VALUES (
    10920,
    '3c56001f-b71c-4651-9373-88166d5027c7',
    0,
    0,
    'Y',
    NOW(),
    100,
    NOW(),
    100,
    '1.1801.22.00',
    'Serviços de fornecimento de mão de obra temporária',
    'Serviços de seleção de pessoal e fornecimento de mão de obra'
); -- 1.1801.22.00 (normalized: 118012200)

INSERT INTO lbr_nbs (
    lbr_nbs_id,
    lbr_nbs_uu,
    ad_client_id,
    ad_org_id,
    isactive,
    created,
    createdby,
    updated,
    updatedby,
    value,
    name,
    description
) VALUES (
    10921,
    'ada37666-1d68-4be7-9436-96315a20c6cb',
    0,
    0,
    'Y',
    NOW(),
    100,
    NOW(),
    100,
    '1.1801.29.00',
    'Serviços de fornecimento de mão de obra não classificados em subposições anteriores',
    'Serviços de seleção de pessoal e fornecimento de mão de obra'
); -- 1.1801.29.00 (normalized: 118012900)

INSERT INTO lbr_nbs (
    lbr_nbs_id,
    lbr_nbs_uu,
    ad_client_id,
    ad_org_id,
    isactive,
    created,
    createdby,
    updated,
    updatedby,
    value,
    name,
    description
) VALUES (
    10922,
    'c84b911b-d1db-4a9b-bf31-94cd808f9f18',
    0,
    0,
    'Y',
    NOW(),
    100,
    NOW(),
    100,
    '1.1802',
    'Serviços de investigação e segurança',
    ''
); -- 1.1802 (normalized: 11802)

INSERT INTO lbr_nbs (
    lbr_nbs_id,
    lbr_nbs_uu,
    ad_client_id,
    ad_org_id,
    isactive,
    created,
    createdby,
    updated,
    updatedby,
    value,
    name,
    description
) VALUES (
    10923,
    'f01a34f3-c154-4fe8-8b5a-9fed8ae4e5a4',
    0,
    0,
    'Y',
    NOW(),
    100,
    NOW(),
    100,
    '1.1802.10.00',
    'Serviços de investigação',
    'Serviços de investigação e segurança'
); -- 1.1802.10.00 (normalized: 118021000)

INSERT INTO lbr_nbs (
    lbr_nbs_id,
    lbr_nbs_uu,
    ad_client_id,
    ad_org_id,
    isactive,
    created,
    createdby,
    updated,
    updatedby,
    value,
    name,
    description
) VALUES (
    10924,
    '86a2ec5a-3070-47ca-b487-769715aac106',
    0,
    0,
    'Y',
    NOW(),
    100,
    NOW(),
    100,
    '1.1802.20.00',
    'Serviços de consultoria em segurança',
    'Serviços de investigação e segurança'
); -- 1.1802.20.00 (normalized: 118022000)

INSERT INTO lbr_nbs (
    lbr_nbs_id,
    lbr_nbs_uu,
    ad_client_id,
    ad_org_id,
    isactive,
    created,
    createdby,
    updated,
    updatedby,
    value,
    name,
    description
) VALUES (
    10925,
    '631001f1-ff59-4a06-99c2-b134923cfe35',
    0,
    0,
    'Y',
    NOW(),
    100,
    NOW(),
    100,
    '1.1802.30.00',
    'Serviços de sistemas de segurança',
    'Serviços de investigação e segurança'
); -- 1.1802.30.00 (normalized: 118023000)

INSERT INTO lbr_nbs (
    lbr_nbs_id,
    lbr_nbs_uu,
    ad_client_id,
    ad_org_id,
    isactive,
    created,
    createdby,
    updated,
    updatedby,
    value,
    name,
    description
) VALUES (
    10926,
    'f8a04547-cf27-4df3-8b0a-9249a899a36a',
    0,
    0,
    'Y',
    NOW(),
    100,
    NOW(),
    100,
    '1.1802.40.00',
    'Serviços de carro-forte',
    'Serviços de investigação e segurança'
); -- 1.1802.40.00 (normalized: 118024000)

INSERT INTO lbr_nbs (
    lbr_nbs_id,
    lbr_nbs_uu,
    ad_client_id,
    ad_org_id,
    isactive,
    created,
    createdby,
    updated,
    updatedby,
    value,
    name,
    description
) VALUES (
    10927,
    '6261429f-c958-4508-bc4e-b0cdceae1530',
    0,
    0,
    'Y',
    NOW(),
    100,
    NOW(),
    100,
    '1.1802.50.00',
    'Serviços de guarda e escolta armada',
    'Serviços de investigação e segurança'
); -- 1.1802.50.00 (normalized: 118025000)

INSERT INTO lbr_nbs (
    lbr_nbs_id,
    lbr_nbs_uu,
    ad_client_id,
    ad_org_id,
    isactive,
    created,
    createdby,
    updated,
    updatedby,
    value,
    name,
    description
) VALUES (
    10928,
    '9df3d9e3-9f86-4406-87f2-6ea04fea3950',
    0,
    0,
    'Y',
    NOW(),
    100,
    NOW(),
    100,
    '1.1802.90.00',
    'Serviços de segurança não classificados em subposições anteriores',
    'Serviços de investigação e segurança'
); -- 1.1802.90.00 (normalized: 118029000)

INSERT INTO lbr_nbs (
    lbr_nbs_id,
    lbr_nbs_uu,
    ad_client_id,
    ad_org_id,
    isactive,
    created,
    createdby,
    updated,
    updatedby,
    value,
    name,
    description
) VALUES (
    10929,
    '6766241e-9963-41d2-a85e-c9fb3802a181',
    0,
    0,
    'Y',
    NOW(),
    100,
    NOW(),
    100,
    '1.1803',
    'Serviços de limpeza',
    ''
); -- 1.1803 (normalized: 11803)

INSERT INTO lbr_nbs (
    lbr_nbs_id,
    lbr_nbs_uu,
    ad_client_id,
    ad_org_id,
    isactive,
    created,
    createdby,
    updated,
    updatedby,
    value,
    name,
    description
) VALUES (
    10930,
    '9fd0186c-a93b-464d-8fca-9a0f85684e19',
    0,
    0,
    'Y',
    NOW(),
    100,
    NOW(),
    100,
    '1.1803.10.00',
    'Serviços gerais de limpeza',
    'Serviços de limpeza'
); -- 1.1803.10.00 (normalized: 118031000)

INSERT INTO lbr_nbs (
    lbr_nbs_id,
    lbr_nbs_uu,
    ad_client_id,
    ad_org_id,
    isactive,
    created,
    createdby,
    updated,
    updatedby,
    value,
    name,
    description
) VALUES (
    10931,
    'b50cd6dd-3a55-48ce-9ba0-df9be72f8b85',
    0,
    0,
    'Y',
    NOW(),
    100,
    NOW(),
    100,
    '1.1803.2',
    'Serviços especializados de limpeza',
    'Serviços de limpeza'
); -- 1.1803.2 (normalized: 118032)

INSERT INTO lbr_nbs (
    lbr_nbs_id,
    lbr_nbs_uu,
    ad_client_id,
    ad_org_id,
    isactive,
    created,
    createdby,
    updated,
    updatedby,
    value,
    name,
    description
) VALUES (
    10932,
    '4a435904-a80c-4306-ad83-3c3fcdda7c83',
    0,
    0,
    'Y',
    NOW(),
    100,
    NOW(),
    100,
    '1.1803.21.00',
    'Serviços de desinfecção e extermínio de pragas',
    'Serviços de limpeza'
); -- 1.1803.21.00 (normalized: 118032100)

INSERT INTO lbr_nbs (
    lbr_nbs_id,
    lbr_nbs_uu,
    ad_client_id,
    ad_org_id,
    isactive,
    created,
    createdby,
    updated,
    updatedby,
    value,
    name,
    description
) VALUES (
    10933,
    'ecaa6cfa-4d22-4c9e-96e5-4e406422fce3',
    0,
    0,
    'Y',
    NOW(),
    100,
    NOW(),
    100,
    '1.1803.22.00',
    'Serviços de limpeza de janelas',
    'Serviços de limpeza'
); -- 1.1803.22.00 (normalized: 118032200)

INSERT INTO lbr_nbs (
    lbr_nbs_id,
    lbr_nbs_uu,
    ad_client_id,
    ad_org_id,
    isactive,
    created,
    createdby,
    updated,
    updatedby,
    value,
    name,
    description
) VALUES (
    10934,
    'c6259f28-9757-4f66-aed6-29017b99eceb',
    0,
    0,
    'Y',
    NOW(),
    100,
    NOW(),
    100,
    '1.1803.29.00',
    'Serviços especializados de limpeza não classificados em subposições anteriores',
    'Serviços de limpeza'
); -- 1.1803.29.00 (normalized: 118032900)

INSERT INTO lbr_nbs (
    lbr_nbs_id,
    lbr_nbs_uu,
    ad_client_id,
    ad_org_id,
    isactive,
    created,
    createdby,
    updated,
    updatedby,
    value,
    name,
    description
) VALUES (
    10935,
    '26c05a07-bdc7-4d74-9839-2d80348b8304',
    0,
    0,
    'Y',
    NOW(),
    100,
    NOW(),
    100,
    '1.1804.00.00',
    'Serviços de acondicionamento e empacotamento',
    'Serviços de limpeza'
); -- 1.1804.00.00 (normalized: 118040000)

INSERT INTO lbr_nbs (
    lbr_nbs_id,
    lbr_nbs_uu,
    ad_client_id,
    ad_org_id,
    isactive,
    created,
    createdby,
    updated,
    updatedby,
    value,
    name,
    description
) VALUES (
    10936,
    '0f4f3a0c-68de-4dc0-8aeb-a3508a4c9d34',
    0,
    0,
    'Y',
    NOW(),
    100,
    NOW(),
    100,
    '1.1805',
    'Serviços de planejamento de viagens e serviços relacionados',
    ''
); -- 1.1805 (normalized: 11805)

INSERT INTO lbr_nbs (
    lbr_nbs_id,
    lbr_nbs_uu,
    ad_client_id,
    ad_org_id,
    isactive,
    created,
    createdby,
    updated,
    updatedby,
    value,
    name,
    description
) VALUES (
    10937,
    'ea8a82ce-1b35-4407-b73a-644af0aa1568',
    0,
    0,
    'Y',
    NOW(),
    100,
    NOW(),
    100,
    '1.1805.1',
    'Serviços de reservas para transporte de passageiros',
    'Serviços de planejamento de viagens e serviços relacionados'
); -- 1.1805.1 (normalized: 118051)

INSERT INTO lbr_nbs (
    lbr_nbs_id,
    lbr_nbs_uu,
    ad_client_id,
    ad_org_id,
    isactive,
    created,
    createdby,
    updated,
    updatedby,
    value,
    name,
    description
) VALUES (
    10938,
    'ca3cf6d8-9a52-4b6f-a56b-7ee1a7419d72',
    0,
    0,
    'Y',
    NOW(),
    100,
    NOW(),
    100,
    '1.1805.11.00',
    'Serviços de reservas para transporte aéreo de passageiros',
    'Serviços de planejamento de viagens e serviços relacionados'
); -- 1.1805.11.00 (normalized: 118051100)

INSERT INTO lbr_nbs (
    lbr_nbs_id,
    lbr_nbs_uu,
    ad_client_id,
    ad_org_id,
    isactive,
    created,
    createdby,
    updated,
    updatedby,
    value,
    name,
    description
) VALUES (
    10939,
    '1c338f33-1b57-4455-abb9-e90fab5e2f12',
    0,
    0,
    'Y',
    NOW(),
    100,
    NOW(),
    100,
    '1.1805.12.00',
    'Serviços de reservas para transporte ferroviário de passageiros',
    'Serviços de planejamento de viagens e serviços relacionados'
); -- 1.1805.12.00 (normalized: 118051200)

INSERT INTO lbr_nbs (
    lbr_nbs_id,
    lbr_nbs_uu,
    ad_client_id,
    ad_org_id,
    isactive,
    created,
    createdby,
    updated,
    updatedby,
    value,
    name,
    description
) VALUES (
    10940,
    '960d27b4-9411-43a8-ab6d-7c0edc8b0b95',
    0,
    0,
    'Y',
    NOW(),
    100,
    NOW(),
    100,
    '1.1805.13.00',
    'Serviços de reservas para transporte rodoviário de passageiros',
    'Serviços de planejamento de viagens e serviços relacionados'
); -- 1.1805.13.00 (normalized: 118051300)

INSERT INTO lbr_nbs (
    lbr_nbs_id,
    lbr_nbs_uu,
    ad_client_id,
    ad_org_id,
    isactive,
    created,
    createdby,
    updated,
    updatedby,
    value,
    name,
    description
) VALUES (
    10941,
    '8ff2ebc4-d167-4e87-9370-84ee0d857103',
    0,
    0,
    'Y',
    NOW(),
    100,
    NOW(),
    100,
    '1.1805.14.00',
    'Serviços de reservas de carros de aluguel',
    'Serviços de planejamento de viagens e serviços relacionados'
); -- 1.1805.14.00 (normalized: 118051400)

INSERT INTO lbr_nbs (
    lbr_nbs_id,
    lbr_nbs_uu,
    ad_client_id,
    ad_org_id,
    isactive,
    created,
    createdby,
    updated,
    updatedby,
    value,
    name,
    description
) VALUES (
    10942,
    '66e35b33-a57e-4e66-a6f7-45e9046f47f2',
    0,
    0,
    'Y',
    NOW(),
    100,
    NOW(),
    100,
    '1.1805.19.00',
    'Serviços de reservas para transporte de passageiros não classificados em subposições anteriores',
    'Serviços de planejamento de viagens e serviços relacionados'
); -- 1.1805.19.00 (normalized: 118051900)

INSERT INTO lbr_nbs (
    lbr_nbs_id,
    lbr_nbs_uu,
    ad_client_id,
    ad_org_id,
    isactive,
    created,
    createdby,
    updated,
    updatedby,
    value,
    name,
    description
) VALUES (
    10943,
    '47c37ce8-c32b-4aac-b599-758945b449db',
    0,
    0,
    'Y',
    NOW(),
    100,
    NOW(),
    100,
    '1.1805.2',
    'Serviços de reservas de hospedagem, reservas em cruzeiros e reservas de pacotes turísticos',
    'Serviços de planejamento de viagens e serviços relacionados'
); -- 1.1805.2 (normalized: 118052)

INSERT INTO lbr_nbs (
    lbr_nbs_id,
    lbr_nbs_uu,
    ad_client_id,
    ad_org_id,
    isactive,
    created,
    createdby,
    updated,
    updatedby,
    value,
    name,
    description
) VALUES (
    10944,
    'd6e27446-2cb1-4555-a9c0-98b5df7ece45',
    0,
    0,
    'Y',
    NOW(),
    100,
    NOW(),
    100,
    '1.1805.21.00',
    'Serviços de reservas de hospedagem, exceto em unidades compartilhadas',
    'Serviços de planejamento de viagens e serviços relacionados'
); -- 1.1805.21.00 (normalized: 118052100)

INSERT INTO lbr_nbs (
    lbr_nbs_id,
    lbr_nbs_uu,
    ad_client_id,
    ad_org_id,
    isactive,
    created,
    createdby,
    updated,
    updatedby,
    value,
    name,
    description
) VALUES (
    10945,
    '2f1533f1-b66d-4c57-852e-6453835cabf0',
    0,
    0,
    'Y',
    NOW(),
    100,
    NOW(),
    100,
    '1.1805.22.00',
    'Serviços de reservas e intercâmbio de unidades compartilhadas (time-share)',
    'Serviços de planejamento de viagens e serviços relacionados'
); -- 1.1805.22.00 (normalized: 118052200)

INSERT INTO lbr_nbs (
    lbr_nbs_id,
    lbr_nbs_uu,
    ad_client_id,
    ad_org_id,
    isactive,
    created,
    createdby,
    updated,
    updatedby,
    value,
    name,
    description
) VALUES (
    10946,
    'a9445a30-ce9f-4a49-92e5-123d5e82d28d',
    0,
    0,
    'Y',
    NOW(),
    100,
    NOW(),
    100,
    '1.1805.23.00',
    'Serviços de reservas em cruzeiros',
    'Serviços de planejamento de viagens e serviços relacionados'
); -- 1.1805.23.00 (normalized: 118052300)

INSERT INTO lbr_nbs (
    lbr_nbs_id,
    lbr_nbs_uu,
    ad_client_id,
    ad_org_id,
    isactive,
    created,
    createdby,
    updated,
    updatedby,
    value,
    name,
    description
) VALUES (
    10947,
    '30195eb0-a96c-40c5-80a2-23af8c360c96',
    0,
    0,
    'Y',
    NOW(),
    100,
    NOW(),
    100,
    '1.1805.24.00',
    'Serviços de reservas de pacotes turísticos',
    'Serviços de planejamento de viagens e serviços relacionados'
); -- 1.1805.24.00 (normalized: 118052400)

INSERT INTO lbr_nbs (
    lbr_nbs_id,
    lbr_nbs_uu,
    ad_client_id,
    ad_org_id,
    isactive,
    created,
    createdby,
    updated,
    updatedby,
    value,
    name,
    description
) VALUES (
    10948,
    '19d1b7fd-4a19-4416-9ac4-eac04b271584',
    0,
    0,
    'Y',
    NOW(),
    100,
    NOW(),
    100,
    '1.1805.3',
    'Outros serviços de reservas',
    'Serviços de planejamento de viagens e serviços relacionados'
); -- 1.1805.3 (normalized: 118053)

INSERT INTO lbr_nbs (
    lbr_nbs_id,
    lbr_nbs_uu,
    ad_client_id,
    ad_org_id,
    isactive,
    created,
    createdby,
    updated,
    updatedby,
    value,
    name,
    description
) VALUES (
    10949,
    'aa5a55d3-3a8b-4085-8096-6eb32ebac870',
    0,
    0,
    'Y',
    NOW(),
    100,
    NOW(),
    100,
    '1.1805.31.00',
    'Serviços de reservas para centros de convenções, centros de congressos e salas de exposições',
    'Serviços de planejamento de viagens e serviços relacionados'
); -- 1.1805.31.00 (normalized: 118053100)

INSERT INTO lbr_nbs (
    lbr_nbs_id,
    lbr_nbs_uu,
    ad_client_id,
    ad_org_id,
    isactive,
    created,
    createdby,
    updated,
    updatedby,
    value,
    name,
    description
) VALUES (
    10950,
    '314154a7-8132-4441-a504-f2eeb24b4b7b',
    0,
    0,
    'Y',
    NOW(),
    100,
    NOW(),
    100,
    '1.1805.32.00',
    'Serviços de reservas de ingressos para eventos de entretenimento e recreativos',
    'Serviços de planejamento de viagens e serviços relacionados'
); -- 1.1805.32.00 (normalized: 118053200)

INSERT INTO lbr_nbs (
    lbr_nbs_id,
    lbr_nbs_uu,
    ad_client_id,
    ad_org_id,
    isactive,
    created,
    createdby,
    updated,
    updatedby,
    value,
    name,
    description
) VALUES (
    10951,
    'b2af3f10-05e4-4ebc-95ef-ce27ada37e84',
    0,
    0,
    'Y',
    NOW(),
    100,
    NOW(),
    100,
    '1.1805.39.00',
    'Serviços de reservas não classificados em subposições anteriores',
    'Serviços de planejamento de viagens e serviços relacionados'
); -- 1.1805.39.00 (normalized: 118053900)

INSERT INTO lbr_nbs (
    lbr_nbs_id,
    lbr_nbs_uu,
    ad_client_id,
    ad_org_id,
    isactive,
    created,
    createdby,
    updated,
    updatedby,
    value,
    name,
    description
) VALUES (
    10952,
    '2ac4e2ac-19d0-4c39-9a5b-de2b9f30e488',
    0,
    0,
    'Y',
    NOW(),
    100,
    NOW(),
    100,
    '1.1805.40.00',
    'Serviços de operadoras de turismo',
    'Serviços de planejamento de viagens e serviços relacionados'
); -- 1.1805.40.00 (normalized: 118054000)

INSERT INTO lbr_nbs (
    lbr_nbs_id,
    lbr_nbs_uu,
    ad_client_id,
    ad_org_id,
    isactive,
    created,
    createdby,
    updated,
    updatedby,
    value,
    name,
    description
) VALUES (
    10953,
    '109bc729-28d2-4fe9-bf57-75cad45508f0',
    0,
    0,
    'Y',
    NOW(),
    100,
    NOW(),
    100,
    '1.1805.50.00',
    'Serviços de guias turísticos',
    'Serviços de planejamento de viagens e serviços relacionados'
); -- 1.1805.50.00 (normalized: 118055000)

INSERT INTO lbr_nbs (
    lbr_nbs_id,
    lbr_nbs_uu,
    ad_client_id,
    ad_org_id,
    isactive,
    created,
    createdby,
    updated,
    updatedby,
    value,
    name,
    description
) VALUES (
    10954,
    '1e1af379-b8e4-4bf4-9978-592573bdb0d4',
    0,
    0,
    'Y',
    NOW(),
    100,
    NOW(),
    100,
    '1.1805.6',
    'Serviços de promoção turística e informação a visitantes',
    'Serviços de planejamento de viagens e serviços relacionados'
); -- 1.1805.6 (normalized: 118056)

INSERT INTO lbr_nbs (
    lbr_nbs_id,
    lbr_nbs_uu,
    ad_client_id,
    ad_org_id,
    isactive,
    created,
    createdby,
    updated,
    updatedby,
    value,
    name,
    description
) VALUES (
    10955,
    '3b70de03-050c-46d1-8020-55094a87f287',
    0,
    0,
    'Y',
    NOW(),
    100,
    NOW(),
    100,
    '1.1805.61.00',
    'Serviços de promoção turística',
    'Serviços de planejamento de viagens e serviços relacionados'
); -- 1.1805.61.00 (normalized: 118056100)

INSERT INTO lbr_nbs (
    lbr_nbs_id,
    lbr_nbs_uu,
    ad_client_id,
    ad_org_id,
    isactive,
    created,
    createdby,
    updated,
    updatedby,
    value,
    name,
    description
) VALUES (
    10956,
    '99d486d6-1fb2-45ae-8e90-5ee92c7e15a0',
    0,
    0,
    'Y',
    NOW(),
    100,
    NOW(),
    100,
    '1.1805.62.00',
    'Serviços de informação a visitantes',
    'Serviços de planejamento de viagens e serviços relacionados'
); -- 1.1805.62.00 (normalized: 118056200)

INSERT INTO lbr_nbs (
    lbr_nbs_id,
    lbr_nbs_uu,
    ad_client_id,
    ad_org_id,
    isactive,
    created,
    createdby,
    updated,
    updatedby,
    value,
    name,
    description
) VALUES (
    10957,
    '19e89ce0-face-41c9-99fa-414b96ab240d',
    0,
    0,
    'Y',
    NOW(),
    100,
    NOW(),
    100,
    '1.1806',
    'Outros serviços de apoio às atividades empresariais',
    ''
); -- 1.1806 (normalized: 11806)

INSERT INTO lbr_nbs (
    lbr_nbs_id,
    lbr_nbs_uu,
    ad_client_id,
    ad_org_id,
    isactive,
    created,
    createdby,
    updated,
    updatedby,
    value,
    name,
    description
) VALUES (
    10958,
    'b30460be-bcb1-4469-ae71-df876b953e69',
    0,
    0,
    'Y',
    NOW(),
    100,
    NOW(),
    100,
    '1.1806.10.00',
    'Serviços de informação cadastral e análise de crédito',
    'Outros serviços de apoio às atividades empresariais'
); -- 1.1806.10.00 (normalized: 118061000)

INSERT INTO lbr_nbs (
    lbr_nbs_id,
    lbr_nbs_uu,
    ad_client_id,
    ad_org_id,
    isactive,
    created,
    createdby,
    updated,
    updatedby,
    value,
    name,
    description
) VALUES (
    10959,
    'cac0075b-fbec-4d67-9372-506c4968d4fa',
    0,
    0,
    'Y',
    NOW(),
    100,
    NOW(),
    100,
    '1.1806.20.00',
    'Serviços de cobrança',
    'Outros serviços de apoio às atividades empresariais'
); -- 1.1806.20.00 (normalized: 118062000)

INSERT INTO lbr_nbs (
    lbr_nbs_id,
    lbr_nbs_uu,
    ad_client_id,
    ad_org_id,
    isactive,
    created,
    createdby,
    updated,
    updatedby,
    value,
    name,
    description
) VALUES (
    10960,
    '958d4f3c-ed77-4290-afa6-5c2a17102441',
    0,
    0,
    'Y',
    NOW(),
    100,
    NOW(),
    100,
    '1.1806.3',
    'Serviços de apoio às atividades empresariais por meio de telefone',
    'Outros serviços de apoio às atividades empresariais'
); -- 1.1806.3 (normalized: 118063)

INSERT INTO lbr_nbs (
    lbr_nbs_id,
    lbr_nbs_uu,
    ad_client_id,
    ad_org_id,
    isactive,
    created,
    createdby,
    updated,
    updatedby,
    value,
    name,
    description
) VALUES (
    10961,
    '0918791f-041c-45a2-9bf5-7620f9bed270',
    0,
    0,
    'Y',
    NOW(),
    100,
    NOW(),
    100,
    '1.1806.31.00',
    'Serviços de call center',
    'Outros serviços de apoio às atividades empresariais'
); -- 1.1806.31.00 (normalized: 118063100)

INSERT INTO lbr_nbs (
    lbr_nbs_id,
    lbr_nbs_uu,
    ad_client_id,
    ad_org_id,
    isactive,
    created,
    createdby,
    updated,
    updatedby,
    value,
    name,
    description
) VALUES (
    10962,
    'd3ed57c1-80e4-464d-aa94-7c0929aa328e',
    0,
    0,
    'Y',
    NOW(),
    100,
    NOW(),
    100,
    '1.1806.39.00',
    'Serviços de apoio às atividades empresariais por meio de telefone não classificados em subposições anteriores',
    'Outros serviços de apoio às atividades empresariais'
); -- 1.1806.39.00 (normalized: 118063900)

INSERT INTO lbr_nbs (
    lbr_nbs_id,
    lbr_nbs_uu,
    ad_client_id,
    ad_org_id,
    isactive,
    created,
    createdby,
    updated,
    updatedby,
    value,
    name,
    description
) VALUES (
    10963,
    '879a2b0c-5014-41c7-ae95-de2bcc8b075e',
    0,
    0,
    'Y',
    NOW(),
    100,
    NOW(),
    100,
    '1.1806.40.00',
    'Serviços combinados de escritório e apoio administrativo',
    'Outros serviços de apoio às atividades empresariais'
); -- 1.1806.40.00 (normalized: 118064000)

INSERT INTO lbr_nbs (
    lbr_nbs_id,
    lbr_nbs_uu,
    ad_client_id,
    ad_org_id,
    isactive,
    created,
    createdby,
    updated,
    updatedby,
    value,
    name,
    description
) VALUES (
    10964,
    '7cc827f9-ba2a-465b-816d-dec3e06dadb0',
    0,
    0,
    'Y',
    NOW(),
    100,
    NOW(),
    100,
    '1.1806.5',
    'Serviços especializados de apoio a escritório',
    'Outros serviços de apoio às atividades empresariais'
); -- 1.1806.5 (normalized: 118065)

INSERT INTO lbr_nbs (
    lbr_nbs_id,
    lbr_nbs_uu,
    ad_client_id,
    ad_org_id,
    isactive,
    created,
    createdby,
    updated,
    updatedby,
    value,
    name,
    description
) VALUES (
    10965,
    '80ac9c08-ca9f-48e3-acba-c9058ceab03e',
    0,
    0,
    'Y',
    NOW(),
    100,
    NOW(),
    100,
    '1.1806.51.00',
    'Serviços de fotocópias e outros serviços de reprodução de documentos',
    'Outros serviços de apoio às atividades empresariais'
); -- 1.1806.51.00 (normalized: 118065100)

INSERT INTO lbr_nbs (
    lbr_nbs_id,
    lbr_nbs_uu,
    ad_client_id,
    ad_org_id,
    isactive,
    created,
    createdby,
    updated,
    updatedby,
    value,
    name,
    description
) VALUES (
    10966,
    'efe34938-cbcb-4a1c-8b5a-a76aa16cd8b7',
    0,
    0,
    'Y',
    NOW(),
    100,
    NOW(),
    100,
    '1.1806.52.00',
    'Serviços de execução e envio de mala direta e de elaboração de listas de endereços',
    'Outros serviços de apoio às atividades empresariais'
); -- 1.1806.52.00 (normalized: 118065200)

INSERT INTO lbr_nbs (
    lbr_nbs_id,
    lbr_nbs_uu,
    ad_client_id,
    ad_org_id,
    isactive,
    created,
    createdby,
    updated,
    updatedby,
    value,
    name,
    description
) VALUES (
    10967,
    '04697c0e-7399-460a-9f7f-4d00b6dab0ef',
    0,
    0,
    'Y',
    NOW(),
    100,
    NOW(),
    100,
    '1.1806.53.00',
    'Serviços de preparação de documentos',
    'Outros serviços de apoio às atividades empresariais'
); -- 1.1806.53.00 (normalized: 118065300)

INSERT INTO lbr_nbs (
    lbr_nbs_id,
    lbr_nbs_uu,
    ad_client_id,
    ad_org_id,
    isactive,
    created,
    createdby,
    updated,
    updatedby,
    value,
    name,
    description
) VALUES (
    10968,
    '8020007b-7b67-4969-aeca-3a0cb01f5974',
    0,
    0,
    'Y',
    NOW(),
    100,
    NOW(),
    100,
    '1.1806.59.00',
    'Serviços especializados de apoio a escritório não classificados em subposições anteriores',
    'Outros serviços de apoio às atividades empresariais'
); -- 1.1806.59.00 (normalized: 118065900)

INSERT INTO lbr_nbs (
    lbr_nbs_id,
    lbr_nbs_uu,
    ad_client_id,
    ad_org_id,
    isactive,
    created,
    createdby,
    updated,
    updatedby,
    value,
    name,
    description
) VALUES (
    10969,
    '84639fc7-5966-4c8a-bd83-209538d71dc8',
    0,
    0,
    'Y',
    NOW(),
    100,
    NOW(),
    100,
    '1.1806.6',
    'Serviços de assistência e organização de convenções, feiras de negócios, exposições e outros eventos',
    'Outros serviços de apoio às atividades empresariais'
); -- 1.1806.6 (normalized: 118066)

INSERT INTO lbr_nbs (
    lbr_nbs_id,
    lbr_nbs_uu,
    ad_client_id,
    ad_org_id,
    isactive,
    created,
    createdby,
    updated,
    updatedby,
    value,
    name,
    description
) VALUES (
    10970,
    '10286350-64c8-44b3-99ae-4dd904007b2f',
    0,
    0,
    'Y',
    NOW(),
    100,
    NOW(),
    100,
    '1.1806.61.00',
    'Serviços de assistência e organização de convenções',
    'Outros serviços de apoio às atividades empresariais'
); -- 1.1806.61.00 (normalized: 118066100)

INSERT INTO lbr_nbs (
    lbr_nbs_id,
    lbr_nbs_uu,
    ad_client_id,
    ad_org_id,
    isactive,
    created,
    createdby,
    updated,
    updatedby,
    value,
    name,
    description
) VALUES (
    10971,
    'c21c2719-131f-4d4e-8d80-4d81f7497d71',
    0,
    0,
    'Y',
    NOW(),
    100,
    NOW(),
    100,
    '1.1806.62.00',
    'Serviços de assistência e organização de feiras de negócios',
    'Outros serviços de apoio às atividades empresariais'
); -- 1.1806.62.00 (normalized: 118066200)

INSERT INTO lbr_nbs (
    lbr_nbs_id,
    lbr_nbs_uu,
    ad_client_id,
    ad_org_id,
    isactive,
    created,
    createdby,
    updated,
    updatedby,
    value,
    name,
    description
) VALUES (
    10972,
    '488bd9f0-3913-47b7-9a59-5d03dbbd32d7',
    0,
    0,
    'Y',
    NOW(),
    100,
    NOW(),
    100,
    '1.1806.63.00',
    'Serviços de assistência e organização de exposições e outros eventos',
    'Outros serviços de apoio às atividades empresariais'
); -- 1.1806.63.00 (normalized: 118066300)

INSERT INTO lbr_nbs (
    lbr_nbs_id,
    lbr_nbs_uu,
    ad_client_id,
    ad_org_id,
    isactive,
    created,
    createdby,
    updated,
    updatedby,
    value,
    name,
    description
) VALUES (
    10973,
    '75ff394b-dd8e-4a90-b0cc-3b9ba8daf706',
    0,
    0,
    'Y',
    NOW(),
    100,
    NOW(),
    100,
    '1.1806.70.00',
    'Serviços de jardinagem',
    'Outros serviços de apoio às atividades empresariais'
); -- 1.1806.70.00 (normalized: 118067000)

INSERT INTO lbr_nbs (
    lbr_nbs_id,
    lbr_nbs_uu,
    ad_client_id,
    ad_org_id,
    isactive,
    created,
    createdby,
    updated,
    updatedby,
    value,
    name,
    description
) VALUES (
    10974,
    '52ae0e59-5844-4c37-ab82-d321f3c7625d',
    0,
    0,
    'Y',
    NOW(),
    100,
    NOW(),
    100,
    '1.1806.8',
    'Serviços de agenciamento de modelos, artistas e atletas',
    'Outros serviços de apoio às atividades empresariais'
); -- 1.1806.8 (normalized: 118068)

INSERT INTO lbr_nbs (
    lbr_nbs_id,
    lbr_nbs_uu,
    ad_client_id,
    ad_org_id,
    isactive,
    created,
    createdby,
    updated,
    updatedby,
    value,
    name,
    description
) VALUES (
    10975,
    'b7e564a8-b48a-453e-8058-fc046d9131fd',
    0,
    0,
    'Y',
    NOW(),
    100,
    NOW(),
    100,
    '1.1806.81.00',
    'Serviços de agenciamento de modelos',
    'Outros serviços de apoio às atividades empresariais'
); -- 1.1806.81.00 (normalized: 118068100)

INSERT INTO lbr_nbs (
    lbr_nbs_id,
    lbr_nbs_uu,
    ad_client_id,
    ad_org_id,
    isactive,
    created,
    createdby,
    updated,
    updatedby,
    value,
    name,
    description
) VALUES (
    10976,
    'bc96a30d-d6df-4b65-8a38-0ce340332e62',
    0,
    0,
    'Y',
    NOW(),
    100,
    NOW(),
    100,
    '1.1806.82.00',
    'Serviços de agenciamento de artistas',
    'Outros serviços de apoio às atividades empresariais'
); -- 1.1806.82.00 (normalized: 118068200)

INSERT INTO lbr_nbs (
    lbr_nbs_id,
    lbr_nbs_uu,
    ad_client_id,
    ad_org_id,
    isactive,
    created,
    createdby,
    updated,
    updatedby,
    value,
    name,
    description
) VALUES (
    10977,
    '8e80ecee-0d32-41d4-80b0-9bca9db4d55f',
    0,
    0,
    'Y',
    NOW(),
    100,
    NOW(),
    100,
    '1.1806.83.00',
    'Serviços de agenciamento de atletas',
    'Outros serviços de apoio às atividades empresariais'
); -- 1.1806.83.00 (normalized: 118068300)

INSERT INTO lbr_nbs (
    lbr_nbs_id,
    lbr_nbs_uu,
    ad_client_id,
    ad_org_id,
    isactive,
    created,
    createdby,
    updated,
    updatedby,
    value,
    name,
    description
) VALUES (
    10978,
    '8cb42815-18ba-4929-8338-8970a1a54cd1',
    0,
    0,
    'Y',
    NOW(),
    100,
    NOW(),
    100,
    '1.1806.90.00',
    'Serviços de apoio não classificados em subposições anteriores',
    'Outros serviços de apoio às atividades empresariais'
); -- 1.1806.90.00 (normalized: 118069000)

INSERT INTO lbr_nbs (
    lbr_nbs_id,
    lbr_nbs_uu,
    ad_client_id,
    ad_org_id,
    isactive,
    created,
    createdby,
    updated,
    updatedby,
    value,
    name,
    description
) VALUES (
    10979,
    '2b3ab687-7f23-4c07-aa36-fc898b076b63',
    0,
    0,
    'Y',
    NOW(),
    100,
    NOW(),
    100,
    '1.1901',
    'Serviços de apoio à agricultura, pecuária, produção florestal (silvicultura), pesca e aquicultura',
    ''
); -- 1.1901 (normalized: 11901)

INSERT INTO lbr_nbs (
    lbr_nbs_id,
    lbr_nbs_uu,
    ad_client_id,
    ad_org_id,
    isactive,
    created,
    createdby,
    updated,
    updatedby,
    value,
    name,
    description
) VALUES (
    10980,
    '62c734d3-70b3-4855-b500-89cdc282a5de',
    0,
    0,
    'Y',
    NOW(),
    100,
    NOW(),
    100,
    '1.1901.10.00',
    'Serviços de apoio à agricultura',
    'Serviços de apoio à agricultura, pecuária, produção florestal (silvicultura), pesca e aquicultura'
); -- 1.1901.10.00 (normalized: 119011000)

INSERT INTO lbr_nbs (
    lbr_nbs_id,
    lbr_nbs_uu,
    ad_client_id,
    ad_org_id,
    isactive,
    created,
    createdby,
    updated,
    updatedby,
    value,
    name,
    description
) VALUES (
    10981,
    '970da58f-6693-4a96-9b76-9d037de0b438',
    0,
    0,
    'Y',
    NOW(),
    100,
    NOW(),
    100,
    '1.1901.20.00',
    'Serviços de apoio à pecuária',
    'Serviços de apoio à agricultura, pecuária, produção florestal (silvicultura), pesca e aquicultura'
); -- 1.1901.20.00 (normalized: 119012000)

INSERT INTO lbr_nbs (
    lbr_nbs_id,
    lbr_nbs_uu,
    ad_client_id,
    ad_org_id,
    isactive,
    created,
    createdby,
    updated,
    updatedby,
    value,
    name,
    description
) VALUES (
    10982,
    'd9b832be-cd03-4b44-b471-4207a505bb25',
    0,
    0,
    'Y',
    NOW(),
    100,
    NOW(),
    100,
    '1.1901.30.00',
    'Serviços de apoio à produção florestal (silvicultura)',
    'Serviços de apoio à agricultura, pecuária, produção florestal (silvicultura), pesca e aquicultura'
); -- 1.1901.30.00 (normalized: 119013000)

INSERT INTO lbr_nbs (
    lbr_nbs_id,
    lbr_nbs_uu,
    ad_client_id,
    ad_org_id,
    isactive,
    created,
    createdby,
    updated,
    updatedby,
    value,
    name,
    description
) VALUES (
    10983,
    '07574a14-b994-45c6-b357-9586767bebf8',
    0,
    0,
    'Y',
    NOW(),
    100,
    NOW(),
    100,
    '1.1901.40.00',
    'Serviços de apoio à pesca',
    'Serviços de apoio à agricultura, pecuária, produção florestal (silvicultura), pesca e aquicultura'
); -- 1.1901.40.00 (normalized: 119014000)

INSERT INTO lbr_nbs (
    lbr_nbs_id,
    lbr_nbs_uu,
    ad_client_id,
    ad_org_id,
    isactive,
    created,
    createdby,
    updated,
    updatedby,
    value,
    name,
    description
) VALUES (
    10984,
    '60b96e50-ffda-4ed6-ba18-f88ca26a83bc',
    0,
    0,
    'Y',
    NOW(),
    100,
    NOW(),
    100,
    '1.1901.50.00',
    'Serviços de apoio à aquicultura',
    'Serviços de apoio à agricultura, pecuária, produção florestal (silvicultura), pesca e aquicultura'
); -- 1.1901.50.00 (normalized: 119015000)

INSERT INTO lbr_nbs (
    lbr_nbs_id,
    lbr_nbs_uu,
    ad_client_id,
    ad_org_id,
    isactive,
    created,
    createdby,
    updated,
    updatedby,
    value,
    name,
    description
) VALUES (
    10985,
    '0c4714d3-7fbb-40e8-af88-549beef0976a',
    0,
    0,
    'Y',
    NOW(),
    100,
    NOW(),
    100,
    '1.1902',
    'Serviços de apoio à mineração',
    ''
); -- 1.1902 (normalized: 11902)

INSERT INTO lbr_nbs (
    lbr_nbs_id,
    lbr_nbs_uu,
    ad_client_id,
    ad_org_id,
    isactive,
    created,
    createdby,
    updated,
    updatedby,
    value,
    name,
    description
) VALUES (
    10986,
    '96336755-7422-4284-b812-deb56b2b9f55',
    0,
    0,
    'Y',
    NOW(),
    100,
    NOW(),
    100,
    '1.1902.10.00',
    'Serviços de apoio à extração de petróleo e gás',
    'Serviços de apoio à mineração'
); -- 1.1902.10.00 (normalized: 119021000)

INSERT INTO lbr_nbs (
    lbr_nbs_id,
    lbr_nbs_uu,
    ad_client_id,
    ad_org_id,
    isactive,
    created,
    createdby,
    updated,
    updatedby,
    value,
    name,
    description
) VALUES (
    10987,
    '01533d06-5927-49f3-848f-8c2adc1305f8',
    0,
    0,
    'Y',
    NOW(),
    100,
    NOW(),
    100,
    '1.1902.90.00',
    'Serviços de apoio à mineração não classificados em subposições anteriores',
    'Serviços de apoio à mineração'
); -- 1.1902.90.00 (normalized: 119029000)

INSERT INTO lbr_nbs (
    lbr_nbs_id,
    lbr_nbs_uu,
    ad_client_id,
    ad_org_id,
    isactive,
    created,
    createdby,
    updated,
    updatedby,
    value,
    name,
    description
) VALUES (
    10988,
    'e0edb4ed-23f3-4a21-8782-10ab1f6f2bba',
    0,
    0,
    'Y',
    NOW(),
    100,
    NOW(),
    100,
    '1.1903',
    'Serviços de apoio à transmissão e distribuição de eletricidade e à distribuição de gás e água',
    ''
); -- 1.1903 (normalized: 11903)

INSERT INTO lbr_nbs (
    lbr_nbs_id,
    lbr_nbs_uu,
    ad_client_id,
    ad_org_id,
    isactive,
    created,
    createdby,
    updated,
    updatedby,
    value,
    name,
    description
) VALUES (
    10989,
    '332736b5-bfc8-4b81-b5c6-6c447c522106',
    0,
    0,
    'Y',
    NOW(),
    100,
    NOW(),
    100,
    '1.1903.1',
    'Serviços de apoio à transmissão e distribuição de eletricidade',
    'Serviços de apoio à transmissão e distribuição de eletricidade e à distribuição de gás e água'
); -- 1.1903.1 (normalized: 119031)

INSERT INTO lbr_nbs (
    lbr_nbs_id,
    lbr_nbs_uu,
    ad_client_id,
    ad_org_id,
    isactive,
    created,
    createdby,
    updated,
    updatedby,
    value,
    name,
    description
) VALUES (
    10990,
    '714af108-f127-4a98-a6b5-98d38a616b4b',
    0,
    0,
    'Y',
    NOW(),
    100,
    NOW(),
    100,
    '1.1903.11.00',
    'Serviços de apoio à transmissão de eletricidade',
    'Serviços de apoio à transmissão e distribuição de eletricidade e à distribuição de gás e água'
); -- 1.1903.11.00 (normalized: 119031100)

INSERT INTO lbr_nbs (
    lbr_nbs_id,
    lbr_nbs_uu,
    ad_client_id,
    ad_org_id,
    isactive,
    created,
    createdby,
    updated,
    updatedby,
    value,
    name,
    description
) VALUES (
    10991,
    'a93be4ef-0f46-48b8-ba7f-84a02bc98135',
    0,
    0,
    'Y',
    NOW(),
    100,
    NOW(),
    100,
    '1.1903.12.00',
    'Serviços de apoio à distribuição de eletricidade',
    'Serviços de apoio à transmissão e distribuição de eletricidade e à distribuição de gás e água'
); -- 1.1903.12.00 (normalized: 119031200)

INSERT INTO lbr_nbs (
    lbr_nbs_id,
    lbr_nbs_uu,
    ad_client_id,
    ad_org_id,
    isactive,
    created,
    createdby,
    updated,
    updatedby,
    value,
    name,
    description
) VALUES (
    10992,
    'a6297b8d-409b-4240-bba8-c1f37703a470',
    0,
    0,
    'Y',
    NOW(),
    100,
    NOW(),
    100,
    '1.1903.20.00',
    'Serviços de apoio à distribuição de gás por meio de tubulações',
    'Serviços de apoio à transmissão e distribuição de eletricidade e à distribuição de gás e água'
); -- 1.1903.20.00 (normalized: 119032000)

INSERT INTO lbr_nbs (
    lbr_nbs_id,
    lbr_nbs_uu,
    ad_client_id,
    ad_org_id,
    isactive,
    created,
    createdby,
    updated,
    updatedby,
    value,
    name,
    description
) VALUES (
    10993,
    'a254a62b-a369-4c3e-9fef-deb5712d834d',
    0,
    0,
    'Y',
    NOW(),
    100,
    NOW(),
    100,
    '1.1903.30.00',
    'Serviços de apoio à distribuição de água por meio de tubulações, exceto vapor de água e água quente',
    'Serviços de apoio à transmissão e distribuição de eletricidade e à distribuição de gás e água'
); -- 1.1903.30.00 (normalized: 119033000)

INSERT INTO lbr_nbs (
    lbr_nbs_id,
    lbr_nbs_uu,
    ad_client_id,
    ad_org_id,
    isactive,
    created,
    createdby,
    updated,
    updatedby,
    value,
    name,
    description
) VALUES (
    10994,
    '00475ae4-3ac1-4bd1-8251-da80628c07fb',
    0,
    0,
    'Y',
    NOW(),
    100,
    NOW(),
    100,
    '1.1903.40.00',
    'Serviços de apoio a distribuição de vapor de água, água quente e ar condicionado por meio de tubulações',
    'Serviços de apoio à transmissão e distribuição de eletricidade e à distribuição de gás e água'
); -- 1.1903.40.00 (normalized: 119034000)

INSERT INTO lbr_nbs (
    lbr_nbs_id,
    lbr_nbs_uu,
    ad_client_id,
    ad_org_id,
    isactive,
    created,
    createdby,
    updated,
    updatedby,
    value,
    name,
    description
) VALUES (
    10995,
    'e58bb865-15a2-404c-849c-9f0fe11dc358',
    0,
    0,
    'Y',
    NOW(),
    100,
    NOW(),
    100,
    '1.1903.50.00',
    'Serviços de apoio à distribuição de água, exceto por meio de tubulações',
    'Serviços de apoio à transmissão e distribuição de eletricidade e à distribuição de gás e água'
); -- 1.1903.50.00 (normalized: 119035000)

INSERT INTO lbr_nbs (
    lbr_nbs_id,
    lbr_nbs_uu,
    ad_client_id,
    ad_org_id,
    isactive,
    created,
    createdby,
    updated,
    updatedby,
    value,
    name,
    description
) VALUES (
    10996,
    '05eea3cc-1349-4e78-8d54-f451a3d563ed',
    0,
    0,
    'Y',
    NOW(),
    100,
    NOW(),
    100,
    '1.2001',
    'Serviços de manutenção e reparação de produtos metálicos, maquinários e equipamentos',
    ''
); -- 1.2001 (normalized: 12001)

INSERT INTO lbr_nbs (
    lbr_nbs_id,
    lbr_nbs_uu,
    ad_client_id,
    ad_org_id,
    isactive,
    created,
    createdby,
    updated,
    updatedby,
    value,
    name,
    description
) VALUES (
    10997,
    '8c011453-7d87-4ce8-bb25-978bae25a9a4',
    0,
    0,
    'Y',
    NOW(),
    100,
    NOW(),
    100,
    '1.2001.10.00',
    'Serviços de manutenção e reparação de produtos metálicos, exceto maquinários e equipamentos',
    'Serviços de manutenção e reparação de produtos metálicos, maquinários e equipamentos'
); -- 1.2001.10.00 (normalized: 120011000)

INSERT INTO lbr_nbs (
    lbr_nbs_id,
    lbr_nbs_uu,
    ad_client_id,
    ad_org_id,
    isactive,
    created,
    createdby,
    updated,
    updatedby,
    value,
    name,
    description
) VALUES (
    10998,
    '38ce0c2b-ae49-4d0d-b78d-9bfb4f40efa1',
    0,
    0,
    'Y',
    NOW(),
    100,
    NOW(),
    100,
    '1.2001.20.00',
    'Serviços de manutenção e reparação de computadores e seus periféricos e de maquinário para escritório',
    'Serviços de manutenção e reparação de produtos metálicos, maquinários e equipamentos'
); -- 1.2001.20.00 (normalized: 120012000)

INSERT INTO lbr_nbs (
    lbr_nbs_id,
    lbr_nbs_uu,
    ad_client_id,
    ad_org_id,
    isactive,
    created,
    createdby,
    updated,
    updatedby,
    value,
    name,
    description
) VALUES (
    10999,
    'b1f40267-781d-4b11-9e33-f255cc69eb2e',
    0,
    0,
    'Y',
    NOW(),
    100,
    NOW(),
    100,
    '1.2001.3',
    'Serviços de manutenção e reparação de maquinários e equipamentos de transporte',
    'Serviços de manutenção e reparação de produtos metálicos, maquinários e equipamentos'
); -- 1.2001.3 (normalized: 120013)

INSERT INTO lbr_nbs (
    lbr_nbs_id,
    lbr_nbs_uu,
    ad_client_id,
    ad_org_id,
    isactive,
    created,
    createdby,
    updated,
    updatedby,
    value,
    name,
    description
) VALUES (
    11000,
    'c8afedcd-67ca-4c3d-bd40-0274d86a2cef',
    0,
    0,
    'Y',
    NOW(),
    100,
    NOW(),
    100,
    '1.2001.31',
    'Serviços de manutenção e reparação de veículos rodoviários',
    'Serviços de manutenção e reparação de produtos metálicos, maquinários e equipamentos'
); -- 1.2001.31 (normalized: 1200131)

INSERT INTO lbr_nbs (
    lbr_nbs_id,
    lbr_nbs_uu,
    ad_client_id,
    ad_org_id,
    isactive,
    created,
    createdby,
    updated,
    updatedby,
    value,
    name,
    description
) VALUES (
    11001,
    '8aede5b2-b038-4320-96e9-72cbac722d29',
    0,
    0,
    'Y',
    NOW(),
    100,
    NOW(),
    100,
    '1.2001.31.10',
    'Serviços de manutenção e reparação de veículos rodoviários motorizados',
    'Serviços de manutenção e reparação de produtos metálicos, maquinários e equipamentos'
); -- 1.2001.31.10 (normalized: 120013110)

INSERT INTO lbr_nbs (
    lbr_nbs_id,
    lbr_nbs_uu,
    ad_client_id,
    ad_org_id,
    isactive,
    created,
    createdby,
    updated,
    updatedby,
    value,
    name,
    description
) VALUES (
    11002,
    '538cf37f-2b31-48da-be82-ca7a02565de9',
    0,
    0,
    'Y',
    NOW(),
    100,
    NOW(),
    100,
    '1.2001.31.20',
    'Serviços de manutenção e reparação de veículos rodoviários não motorizados',
    'Serviços de manutenção e reparação de produtos metálicos, maquinários e equipamentos'
); -- 1.2001.31.20 (normalized: 120013120)

INSERT INTO lbr_nbs (
    lbr_nbs_id,
    lbr_nbs_uu,
    ad_client_id,
    ad_org_id,
    isactive,
    created,
    createdby,
    updated,
    updatedby,
    value,
    name,
    description
) VALUES (
    11003,
    '7aa8a833-39ef-48da-8e11-dfc672d6b0ab',
    0,
    0,
    'Y',
    NOW(),
    100,
    NOW(),
    100,
    '1.2001.32.00',
    'Serviços de manutenção e reparação de veículos sobre trilhos',
    'Serviços de manutenção e reparação de produtos metálicos, maquinários e equipamentos'
); -- 1.2001.32.00 (normalized: 120013200)

INSERT INTO lbr_nbs (
    lbr_nbs_id,
    lbr_nbs_uu,
    ad_client_id,
    ad_org_id,
    isactive,
    created,
    createdby,
    updated,
    updatedby,
    value,
    name,
    description
) VALUES (
    11004,
    '40b4925b-8943-4cad-ae6f-0c419850b17e',
    0,
    0,
    'Y',
    NOW(),
    100,
    NOW(),
    100,
    '1.2001.33.00',
    'Serviços de manutenção e reparação de veículos aquaviários',
    'Serviços de manutenção e reparação de produtos metálicos, maquinários e equipamentos'
); -- 1.2001.33.00 (normalized: 120013300)

INSERT INTO lbr_nbs (
    lbr_nbs_id,
    lbr_nbs_uu,
    ad_client_id,
    ad_org_id,
    isactive,
    created,
    createdby,
    updated,
    updatedby,
    value,
    name,
    description
) VALUES (
    11005,
    '30eed151-e6bb-4a91-a160-b2537dca0503',
    0,
    0,
    'Y',
    NOW(),
    100,
    NOW(),
    100,
    '1.2001.34',
    'Serviços de manutenção e reparação de veículos de transporte aéreo e aeroespacial',
    'Serviços de manutenção e reparação de produtos metálicos, maquinários e equipamentos'
); -- 1.2001.34 (normalized: 1200134)

INSERT INTO lbr_nbs (
    lbr_nbs_id,
    lbr_nbs_uu,
    ad_client_id,
    ad_org_id,
    isactive,
    created,
    createdby,
    updated,
    updatedby,
    value,
    name,
    description
) VALUES (
    11006,
    '05e1c7cf-dd8a-414f-80e1-825d5c50ede3',
    0,
    0,
    'Y',
    NOW(),
    100,
    NOW(),
    100,
    '1.2001.34.10',
    'Serviços de manutenção e reparação de aeronaves, exceto de motores, turborreatores e turbopropulsores aeronáuticos',
    'Serviços de manutenção e reparação de produtos metálicos, maquinários e equipamentos'
); -- 1.2001.34.10 (normalized: 120013410)

INSERT INTO lbr_nbs (
    lbr_nbs_id,
    lbr_nbs_uu,
    ad_client_id,
    ad_org_id,
    isactive,
    created,
    createdby,
    updated,
    updatedby,
    value,
    name,
    description
) VALUES (
    11007,
    '44885979-2862-4a9b-82e6-c39a59f99869',
    0,
    0,
    'Y',
    NOW(),
    100,
    NOW(),
    100,
    '1.2001.34.20',
    'Serviços de manutenção e reparação de motores, turborreatores e turbopropulsores aeronáuticos',
    'Serviços de manutenção e reparação de produtos metálicos, maquinários e equipamentos'
); -- 1.2001.34.20 (normalized: 120013420)

INSERT INTO lbr_nbs (
    lbr_nbs_id,
    lbr_nbs_uu,
    ad_client_id,
    ad_org_id,
    isactive,
    created,
    createdby,
    updated,
    updatedby,
    value,
    name,
    description
) VALUES (
    11008,
    '17935eb4-20fc-4eb6-84f0-91fcb094a160',
    0,
    0,
    'Y',
    NOW(),
    100,
    NOW(),
    100,
    '1.2001.34.30',
    'Serviços de manutenção e reparação de foguetes e equipamentos aeroespaciais',
    'Serviços de manutenção e reparação de produtos metálicos, maquinários e equipamentos'
); -- 1.2001.34.30 (normalized: 120013430)

INSERT INTO lbr_nbs (
    lbr_nbs_id,
    lbr_nbs_uu,
    ad_client_id,
    ad_org_id,
    isactive,
    created,
    createdby,
    updated,
    updatedby,
    value,
    name,
    description
) VALUES (
    11009,
    'f66b4b80-3de2-4618-8d5e-c6e7f8abf3fe',
    0,
    0,
    'Y',
    NOW(),
    100,
    NOW(),
    100,
    '1.2001.35.00',
    'Serviços de manutenção e reparação de veículos militares',
    'Serviços de manutenção e reparação de produtos metálicos, maquinários e equipamentos'
); -- 1.2001.35.00 (normalized: 120013500)

INSERT INTO lbr_nbs (
    lbr_nbs_id,
    lbr_nbs_uu,
    ad_client_id,
    ad_org_id,
    isactive,
    created,
    createdby,
    updated,
    updatedby,
    value,
    name,
    description
) VALUES (
    11010,
    'dd4e96da-6fcd-463b-9cec-115a38aca5dc',
    0,
    0,
    'Y',
    NOW(),
    100,
    NOW(),
    100,
    '1.2001.39.00',
    'Serviços de manutenção e reparação de maquinários e equipamentos de transporte não classificados em subposições anteriores',
    'Serviços de manutenção e reparação de produtos metálicos, maquinários e equipamentos'
); -- 1.2001.39.00 (normalized: 120013900)

INSERT INTO lbr_nbs (
    lbr_nbs_id,
    lbr_nbs_uu,
    ad_client_id,
    ad_org_id,
    isactive,
    created,
    createdby,
    updated,
    updatedby,
    value,
    name,
    description
) VALUES (
    11011,
    '90c07b77-271c-46fc-919d-59208009a385',
    0,
    0,
    'Y',
    NOW(),
    100,
    NOW(),
    100,
    '1.2001.40.00',
    'Serviços de manutenção e reparação de plataformas, inclusive navios-plataforma, para extração de petróleo e gás',
    'Serviços de manutenção e reparação de produtos metálicos, maquinários e equipamentos'
); -- 1.2001.40.00 (normalized: 120014000)

INSERT INTO lbr_nbs (
    lbr_nbs_id,
    lbr_nbs_uu,
    ad_client_id,
    ad_org_id,
    isactive,
    created,
    createdby,
    updated,
    updatedby,
    value,
    name,
    description
) VALUES (
    11012,
    'eddc0d2d-33ca-45eb-9c77-a08d1bf6e136',
    0,
    0,
    'Y',
    NOW(),
    100,
    NOW(),
    100,
    '1.2001.50.00',
    'Serviços de manutenção e reparação de maquinários e equipamentos de uso industrial',
    'Serviços de manutenção e reparação de produtos metálicos, maquinários e equipamentos'
); -- 1.2001.50.00 (normalized: 120015000)

INSERT INTO lbr_nbs (
    lbr_nbs_id,
    lbr_nbs_uu,
    ad_client_id,
    ad_org_id,
    isactive,
    created,
    createdby,
    updated,
    updatedby,
    value,
    name,
    description
) VALUES (
    11013,
    'd32f581b-182d-4291-9a5a-a11e704601c5',
    0,
    0,
    'Y',
    NOW(),
    100,
    NOW(),
    100,
    '1.2001.60.00',
    'Serviços de manutenção e reparação de maquinários e equipamentos de uso comercial',
    'Serviços de manutenção e reparação de produtos metálicos, maquinários e equipamentos'
); -- 1.2001.60.00 (normalized: 120016000)

INSERT INTO lbr_nbs (
    lbr_nbs_id,
    lbr_nbs_uu,
    ad_client_id,
    ad_org_id,
    isactive,
    created,
    createdby,
    updated,
    updatedby,
    value,
    name,
    description
) VALUES (
    11014,
    'cbf83524-b5ca-4746-b91a-7c5631986c2c',
    0,
    0,
    'Y',
    NOW(),
    100,
    NOW(),
    100,
    '1.2001.70.00',
    'Serviços de manutenção e reparação de equipamentos e aparelhos de telecomunicações',
    'Serviços de manutenção e reparação de produtos metálicos, maquinários e equipamentos'
); -- 1.2001.70.00 (normalized: 120017000)

INSERT INTO lbr_nbs (
    lbr_nbs_id,
    lbr_nbs_uu,
    ad_client_id,
    ad_org_id,
    isactive,
    created,
    createdby,
    updated,
    updatedby,
    value,
    name,
    description
) VALUES (
    11015,
    'd0c7f350-d3a7-44b5-b8e4-353467283015',
    0,
    0,
    'Y',
    NOW(),
    100,
    NOW(),
    100,
    '1.2001.8',
    'Serviços de manutenção e reparação de outros maquinários e equipamentos',
    'Serviços de manutenção e reparação de produtos metálicos, maquinários e equipamentos'
); -- 1.2001.8 (normalized: 120018)

INSERT INTO lbr_nbs (
    lbr_nbs_id,
    lbr_nbs_uu,
    ad_client_id,
    ad_org_id,
    isactive,
    created,
    createdby,
    updated,
    updatedby,
    value,
    name,
    description
) VALUES (
    11016,
    '72f3f916-016a-407c-b2d6-20256ee8e138',
    0,
    0,
    'Y',
    NOW(),
    100,
    NOW(),
    100,
    '1.2001.81.00',
    'Serviços de manutenção e reparação de aparelhos eletroeletrônicos domésticos',
    'Serviços de manutenção e reparação de produtos metálicos, maquinários e equipamentos'
); -- 1.2001.81.00 (normalized: 120018100)

INSERT INTO lbr_nbs (
    lbr_nbs_id,
    lbr_nbs_uu,
    ad_client_id,
    ad_org_id,
    isactive,
    created,
    createdby,
    updated,
    updatedby,
    value,
    name,
    description
) VALUES (
    11017,
    '86f0c7fb-d8de-44c0-933d-7b84a65266e1',
    0,
    0,
    'Y',
    NOW(),
    100,
    NOW(),
    100,
    '1.2001.82.00',
    'Serviços de manutenção e reparação de instrumentos e equipamentos médico-hospitalares, odontológicos, óticos e de precisão',
    'Serviços de manutenção e reparação de produtos metálicos, maquinários e equipamentos'
); -- 1.2001.82.00 (normalized: 120018200)

INSERT INTO lbr_nbs (
    lbr_nbs_id,
    lbr_nbs_uu,
    ad_client_id,
    ad_org_id,
    isactive,
    created,
    createdby,
    updated,
    updatedby,
    value,
    name,
    description
) VALUES (
    11018,
    '7abfe8ef-7d61-413b-86ea-f4bc46dc0b5a',
    0,
    0,
    'Y',
    NOW(),
    100,
    NOW(),
    100,
    '1.2001.83.00',
    'Serviços de manutenção e reparação de equipamentos militares',
    'Serviços de manutenção e reparação de produtos metálicos, maquinários e equipamentos'
); -- 1.2001.83.00 (normalized: 120018300)

INSERT INTO lbr_nbs (
    lbr_nbs_id,
    lbr_nbs_uu,
    ad_client_id,
    ad_org_id,
    isactive,
    created,
    createdby,
    updated,
    updatedby,
    value,
    name,
    description
) VALUES (
    11019,
    '1bf7d64c-f0db-4b4a-8faa-d3b3b0b35832',
    0,
    0,
    'Y',
    NOW(),
    100,
    NOW(),
    100,
    '1.2001.89.00',
    'Serviços de manutenção e reparação de outros maquinários e equipamentos não classificados em subposições anteriores',
    'Serviços de manutenção e reparação de produtos metálicos, maquinários e equipamentos'
); -- 1.2001.89.00 (normalized: 120018900)

INSERT INTO lbr_nbs (
    lbr_nbs_id,
    lbr_nbs_uu,
    ad_client_id,
    ad_org_id,
    isactive,
    created,
    createdby,
    updated,
    updatedby,
    value,
    name,
    description
) VALUES (
    11020,
    '07b19cd3-0a6d-433b-be9b-004a65b65230',
    0,
    0,
    'Y',
    NOW(),
    100,
    NOW(),
    100,
    '1.2002',
    'Serviços de manutenção e reparação de outros bens de consumo',
    ''
); -- 1.2002 (normalized: 12002)

INSERT INTO lbr_nbs (
    lbr_nbs_id,
    lbr_nbs_uu,
    ad_client_id,
    ad_org_id,
    isactive,
    created,
    createdby,
    updated,
    updatedby,
    value,
    name,
    description
) VALUES (
    11021,
    '96e86e1e-2406-44c7-bad0-bd1a0c35ca01',
    0,
    0,
    'Y',
    NOW(),
    100,
    NOW(),
    100,
    '1.2002.10.00',
    'Serviços de manutenção e reparação de produtos de couro, calçados, malas e bolsas',
    'Serviços de manutenção e reparação de outros bens de consumo'
); -- 1.2002.10.00 (normalized: 120021000)

INSERT INTO lbr_nbs (
    lbr_nbs_id,
    lbr_nbs_uu,
    ad_client_id,
    ad_org_id,
    isactive,
    created,
    createdby,
    updated,
    updatedby,
    value,
    name,
    description
) VALUES (
    11022,
    'd8e50ce7-5f9d-45b4-b945-a8d11f5899b5',
    0,
    0,
    'Y',
    NOW(),
    100,
    NOW(),
    100,
    '1.2002.20.00',
    'Serviços de manutenção e reparação de relógios e joias',
    'Serviços de manutenção e reparação de outros bens de consumo'
); -- 1.2002.20.00 (normalized: 120022000)

INSERT INTO lbr_nbs (
    lbr_nbs_id,
    lbr_nbs_uu,
    ad_client_id,
    ad_org_id,
    isactive,
    created,
    createdby,
    updated,
    updatedby,
    value,
    name,
    description
) VALUES (
    11023,
    '71ba3f5d-bb18-48f3-a687-6e20f6641062',
    0,
    0,
    'Y',
    NOW(),
    100,
    NOW(),
    100,
    '1.2002.30.00',
    'Serviços de manutenção e reparação de móveis',
    'Serviços de manutenção e reparação de outros bens de consumo'
); -- 1.2002.30.00 (normalized: 120023000)

INSERT INTO lbr_nbs (
    lbr_nbs_id,
    lbr_nbs_uu,
    ad_client_id,
    ad_org_id,
    isactive,
    created,
    createdby,
    updated,
    updatedby,
    value,
    name,
    description
) VALUES (
    11024,
    '7af922b7-04ff-4699-a249-e466992f5ca7',
    0,
    0,
    'Y',
    NOW(),
    100,
    NOW(),
    100,
    '1.2002.40.00',
    'Serviços de manutenção de roupas e outros produtos têxteis',
    'Serviços de manutenção e reparação de outros bens de consumo'
); -- 1.2002.40.00 (normalized: 120024000)

INSERT INTO lbr_nbs (
    lbr_nbs_id,
    lbr_nbs_uu,
    ad_client_id,
    ad_org_id,
    isactive,
    created,
    createdby,
    updated,
    updatedby,
    value,
    name,
    description
) VALUES (
    11025,
    '549434ea-da8f-4e46-9f1a-3cdf7e5e0471',
    0,
    0,
    'Y',
    NOW(),
    100,
    NOW(),
    100,
    '1.2002.90.00',
    'Serviços de manutenção e reparação de outros bens de consumo não classificados em subposições anteriores',
    'Serviços de manutenção e reparação de outros bens de consumo'
); -- 1.2002.90.00 (normalized: 120029000)

INSERT INTO lbr_nbs (
    lbr_nbs_id,
    lbr_nbs_uu,
    ad_client_id,
    ad_org_id,
    isactive,
    created,
    createdby,
    updated,
    updatedby,
    value,
    name,
    description
) VALUES (
    11026,
    '92bbb14a-e1d9-4d0d-9b8d-ad55afbc7832',
    0,
    0,
    'Y',
    NOW(),
    100,
    NOW(),
    100,
    '1.2003',
    'Serviços de instalação, exceto os de construção',
    ''
); -- 1.2003 (normalized: 12003)

INSERT INTO lbr_nbs (
    lbr_nbs_id,
    lbr_nbs_uu,
    ad_client_id,
    ad_org_id,
    isactive,
    created,
    createdby,
    updated,
    updatedby,
    value,
    name,
    description
) VALUES (
    11027,
    '06f643b9-2fbf-424c-9f7d-196ff66296dd',
    0,
    0,
    'Y',
    NOW(),
    100,
    NOW(),
    100,
    '1.2003.10.00',
    'Serviços de instalação de produtos metálicos, exceto maquinário e equipamentos',
    'Serviços de instalação, exceto os de construção'
); -- 1.2003.10.00 (normalized: 120031000)

INSERT INTO lbr_nbs (
    lbr_nbs_id,
    lbr_nbs_uu,
    ad_client_id,
    ad_org_id,
    isactive,
    created,
    createdby,
    updated,
    updatedby,
    value,
    name,
    description
) VALUES (
    11028,
    'df1891b3-600d-417d-866f-80bf453c1dce',
    0,
    0,
    'Y',
    NOW(),
    100,
    NOW(),
    100,
    '1.2003.2',
    'Serviços de instalação de maquinários, aparelhos e equipamentos',
    'Serviços de instalação, exceto os de construção'
); -- 1.2003.2 (normalized: 120032)

INSERT INTO lbr_nbs (
    lbr_nbs_id,
    lbr_nbs_uu,
    ad_client_id,
    ad_org_id,
    isactive,
    created,
    createdby,
    updated,
    updatedby,
    value,
    name,
    description
) VALUES (
    11029,
    '2c8e321f-c3ee-45e1-81ad-0e7107c724de',
    0,
    0,
    'Y',
    NOW(),
    100,
    NOW(),
    100,
    '1.2003.21',
    'Serviços de instalação de maquinários, aparelhos e equipamentos industriais',
    'Serviços de instalação, exceto os de construção'
); -- 1.2003.21 (normalized: 1200321)

INSERT INTO lbr_nbs (
    lbr_nbs_id,
    lbr_nbs_uu,
    ad_client_id,
    ad_org_id,
    isactive,
    created,
    createdby,
    updated,
    updatedby,
    value,
    name,
    description
) VALUES (
    11030,
    'f21a98a7-de62-4225-9873-0065ce7729fa',
    0,
    0,
    'Y',
    NOW(),
    100,
    NOW(),
    100,
    '1.2003.21.10',
    'Serviços de montagem sob encomenda de turbinas industriais',
    'Serviços de instalação, exceto os de construção'
); -- 1.2003.21.10 (normalized: 120032110)

INSERT INTO lbr_nbs (
    lbr_nbs_id,
    lbr_nbs_uu,
    ad_client_id,
    ad_org_id,
    isactive,
    created,
    createdby,
    updated,
    updatedby,
    value,
    name,
    description
) VALUES (
    11031,
    '5fa1f2c6-3b8c-4467-86f6-717a4bfa7472',
    0,
    0,
    'Y',
    NOW(),
    100,
    NOW(),
    100,
    '1.2003.21.90',
    'Serviços de instalação de maquinários, aparelhos e equipamentos industriais não classificados em itens anteriores',
    'Serviços de instalação, exceto os de construção'
); -- 1.2003.21.90 (normalized: 120032190)

INSERT INTO lbr_nbs (
    lbr_nbs_id,
    lbr_nbs_uu,
    ad_client_id,
    ad_org_id,
    isactive,
    created,
    createdby,
    updated,
    updatedby,
    value,
    name,
    description
) VALUES (
    11032,
    '6107565b-59b9-48b4-8506-c6c8233ea0a9',
    0,
    0,
    'Y',
    NOW(),
    100,
    NOW(),
    100,
    '1.2003.22.00',
    'Serviços de instalação de computadores e seus periféricos e maquinário de escritório',
    'Serviços de instalação, exceto os de construção'
); -- 1.2003.22.00 (normalized: 120032200)

INSERT INTO lbr_nbs (
    lbr_nbs_id,
    lbr_nbs_uu,
    ad_client_id,
    ad_org_id,
    isactive,
    created,
    createdby,
    updated,
    updatedby,
    value,
    name,
    description
) VALUES (
    11033,
    'a74702d0-367a-4e2f-97a9-bf64fc49fd49',
    0,
    0,
    'Y',
    NOW(),
    100,
    NOW(),
    100,
    '1.2003.23.00',
    'Serviços de instalação de equipamentos e aparelhos de comunicação, incluindo de rádio e de televisão',
    'Serviços de instalação, exceto os de construção'
); -- 1.2003.23.00 (normalized: 120032300)

INSERT INTO lbr_nbs (
    lbr_nbs_id,
    lbr_nbs_uu,
    ad_client_id,
    ad_org_id,
    isactive,
    created,
    createdby,
    updated,
    updatedby,
    value,
    name,
    description
) VALUES (
    11034,
    '1fed4608-bf44-4f5d-bef6-416dddc0f73b',
    0,
    0,
    'Y',
    NOW(),
    100,
    NOW(),
    100,
    '1.2003.24.00',
    'Serviços de instalação de maquinários, equipamentos, instrumentos e aparelhos médico-hospitalares, óticos e de precisão',
    'Serviços de instalação, exceto os de construção'
); -- 1.2003.24.00 (normalized: 120032400)

INSERT INTO lbr_nbs (
    lbr_nbs_id,
    lbr_nbs_uu,
    ad_client_id,
    ad_org_id,
    isactive,
    created,
    createdby,
    updated,
    updatedby,
    value,
    name,
    description
) VALUES (
    11035,
    '308fb7f2-52e5-4115-b5d6-56c90729307a',
    0,
    0,
    'Y',
    NOW(),
    100,
    NOW(),
    100,
    '1.2003.25',
    'Serviços de instalação de sensores e sistemas de armas e de instalação de maquinários, aparelhos e equipamentos de emprego militar',
    'Serviços de instalação, exceto os de construção'
); -- 1.2003.25 (normalized: 1200325)

INSERT INTO lbr_nbs (
    lbr_nbs_id,
    lbr_nbs_uu,
    ad_client_id,
    ad_org_id,
    isactive,
    created,
    createdby,
    updated,
    updatedby,
    value,
    name,
    description
) VALUES (
    11036,
    'dd09ca9c-2f5c-4053-8585-f77cbc684fd0',
    0,
    0,
    'Y',
    NOW(),
    100,
    NOW(),
    100,
    '1.2003.25.10',
    'Serviços de instalação de sensores e sistemas de armas',
    'Serviços de instalação, exceto os de construção'
); -- 1.2003.25.10 (normalized: 120032510)

INSERT INTO lbr_nbs (
    lbr_nbs_id,
    lbr_nbs_uu,
    ad_client_id,
    ad_org_id,
    isactive,
    created,
    createdby,
    updated,
    updatedby,
    value,
    name,
    description
) VALUES (
    11037,
    '8016505b-ae5b-48d8-b67e-6b200fde69e2',
    0,
    0,
    'Y',
    NOW(),
    100,
    NOW(),
    100,
    '1.2003.25.20',
    'Serviços de instalação de maquinários, aparelhos e equipamentos de emprego militar',
    'Serviços de instalação, exceto os de construção'
); -- 1.2003.25.20 (normalized: 120032520)

INSERT INTO lbr_nbs (
    lbr_nbs_id,
    lbr_nbs_uu,
    ad_client_id,
    ad_org_id,
    isactive,
    created,
    createdby,
    updated,
    updatedby,
    value,
    name,
    description
) VALUES (
    11038,
    '12dbc902-8d15-425d-8115-46de8964589d',
    0,
    0,
    'Y',
    NOW(),
    100,
    NOW(),
    100,
    '1.2003.26',
    'Serviços de instalação de maquinários e equipamentos de transporte',
    'Serviços de instalação, exceto os de construção'
); -- 1.2003.26 (normalized: 1200326)

INSERT INTO lbr_nbs (
    lbr_nbs_id,
    lbr_nbs_uu,
    ad_client_id,
    ad_org_id,
    isactive,
    created,
    createdby,
    updated,
    updatedby,
    value,
    name,
    description
) VALUES (
    11039,
    '7b1d1f1a-038d-43c1-b2ab-dfb092ba4f81',
    0,
    0,
    'Y',
    NOW(),
    100,
    NOW(),
    100,
    '1.2003.26.10',
    'Serviços de montagem sob encomenda de motores, turborreatores e turbopropulsores aeronáuticos',
    'Serviços de instalação, exceto os de construção'
); -- 1.2003.26.10 (normalized: 120032610)

INSERT INTO lbr_nbs (
    lbr_nbs_id,
    lbr_nbs_uu,
    ad_client_id,
    ad_org_id,
    isactive,
    created,
    createdby,
    updated,
    updatedby,
    value,
    name,
    description
) VALUES (
    11040,
    '242f303f-b4a1-4c32-9a12-a1f208ac882a',
    0,
    0,
    'Y',
    NOW(),
    100,
    NOW(),
    100,
    '1.2003.26.90',
    'Serviços de instalação de maquinários e equipamentos de transporte não classificados em itens anteriores',
    'Serviços de instalação, exceto os de construção'
); -- 1.2003.26.90 (normalized: 120032690)

INSERT INTO lbr_nbs (
    lbr_nbs_id,
    lbr_nbs_uu,
    ad_client_id,
    ad_org_id,
    isactive,
    created,
    createdby,
    updated,
    updatedby,
    value,
    name,
    description
) VALUES (
    11041,
    '27725b44-781a-45fc-b93f-dc9cfff41d65',
    0,
    0,
    'Y',
    NOW(),
    100,
    NOW(),
    100,
    '1.2003.29.00',
    'Serviços de instalação de maquinários, aparelhos e equipamentos não classificados em subposições anteriores',
    'Serviços de instalação, exceto os de construção'
); -- 1.2003.29.00 (normalized: 120032900)

INSERT INTO lbr_nbs (
    lbr_nbs_id,
    lbr_nbs_uu,
    ad_client_id,
    ad_org_id,
    isactive,
    created,
    createdby,
    updated,
    updatedby,
    value,
    name,
    description
) VALUES (
    11042,
    '695adc7e-2b26-4458-87f9-181eded840c1',
    0,
    0,
    'Y',
    NOW(),
    100,
    NOW(),
    100,
    '1.2101',
    'Serviços de editoração, impressão, reprodução e publicação',
    ''
); -- 1.2101 (normalized: 12101)

INSERT INTO lbr_nbs (
    lbr_nbs_id,
    lbr_nbs_uu,
    ad_client_id,
    ad_org_id,
    isactive,
    created,
    createdby,
    updated,
    updatedby,
    value,
    name,
    description
) VALUES (
    11043,
    '25184651-9347-4804-ae6a-f7c3c3bbd454',
    0,
    0,
    'Y',
    NOW(),
    100,
    NOW(),
    100,
    '1.2101.10.00',
    'Serviços de editoração',
    'Serviços de editoração, impressão, reprodução e publicação'
); -- 1.2101.10.00 (normalized: 121011000)

INSERT INTO lbr_nbs (
    lbr_nbs_id,
    lbr_nbs_uu,
    ad_client_id,
    ad_org_id,
    isactive,
    created,
    createdby,
    updated,
    updatedby,
    value,
    name,
    description
) VALUES (
    11044,
    '3d83c1aa-893b-42a1-9815-45a51149d569',
    0,
    0,
    'Y',
    NOW(),
    100,
    NOW(),
    100,
    '1.2101.2',
    'Serviços de impressão e reprodução de mídia gravada',
    'Serviços de editoração, impressão, reprodução e publicação'
); -- 1.2101.2 (normalized: 121012)

INSERT INTO lbr_nbs (
    lbr_nbs_id,
    lbr_nbs_uu,
    ad_client_id,
    ad_org_id,
    isactive,
    created,
    createdby,
    updated,
    updatedby,
    value,
    name,
    description
) VALUES (
    11045,
    '3a29550c-4859-4cc2-895c-987cbaac6503',
    0,
    0,
    'Y',
    NOW(),
    100,
    NOW(),
    100,
    '1.2101.21.00',
    'Serviços de impressão',
    'Serviços de editoração, impressão, reprodução e publicação'
); -- 1.2101.21.00 (normalized: 121012100)

INSERT INTO lbr_nbs (
    lbr_nbs_id,
    lbr_nbs_uu,
    ad_client_id,
    ad_org_id,
    isactive,
    created,
    createdby,
    updated,
    updatedby,
    value,
    name,
    description
) VALUES (
    11046,
    'b06d1680-e72e-4eb1-bff1-c04d0161d443',
    0,
    0,
    'Y',
    NOW(),
    100,
    NOW(),
    100,
    '1.2101.22.00',
    'Serviços relacionados à impressão',
    'Serviços de editoração, impressão, reprodução e publicação'
); -- 1.2101.22.00 (normalized: 121012200)

INSERT INTO lbr_nbs (
    lbr_nbs_id,
    lbr_nbs_uu,
    ad_client_id,
    ad_org_id,
    isactive,
    created,
    createdby,
    updated,
    updatedby,
    value,
    name,
    description
) VALUES (
    11047,
    'c9f95c42-94f2-4c76-96ee-6b3883eb836f',
    0,
    0,
    'Y',
    NOW(),
    100,
    NOW(),
    100,
    '1.2101.23.00',
    'Serviços de reprodução de mídia gravada',
    'Serviços de editoração, impressão, reprodução e publicação'
); -- 1.2101.23.00 (normalized: 121012300)

INSERT INTO lbr_nbs (
    lbr_nbs_id,
    lbr_nbs_uu,
    ad_client_id,
    ad_org_id,
    isactive,
    created,
    createdby,
    updated,
    updatedby,
    value,
    name,
    description
) VALUES (
    11048,
    'e16b096c-8039-4da6-a2f9-b4ce87b92c02',
    0,
    0,
    'Y',
    NOW(),
    100,
    NOW(),
    100,
    '1.2101.30.00',
    'Serviços de publicação',
    'Serviços de editoração, impressão, reprodução e publicação'
); -- 1.2101.30.00 (normalized: 121013000)

INSERT INTO lbr_nbs (
    lbr_nbs_id,
    lbr_nbs_uu,
    ad_client_id,
    ad_org_id,
    isactive,
    created,
    createdby,
    updated,
    updatedby,
    value,
    name,
    description
) VALUES (
    11049,
    '97ca9034-4d69-44d9-83ba-f8d96822287d',
    0,
    0,
    'Y',
    NOW(),
    100,
    NOW(),
    100,
    '1.2201',
    'Serviços de educação básica',
    ''
); -- 1.2201 (normalized: 12201)

INSERT INTO lbr_nbs (
    lbr_nbs_id,
    lbr_nbs_uu,
    ad_client_id,
    ad_org_id,
    isactive,
    created,
    createdby,
    updated,
    updatedby,
    value,
    name,
    description
) VALUES (
    11050,
    '2d9922df-5f35-4271-a345-dc143382aa7c',
    0,
    0,
    'Y',
    NOW(),
    100,
    NOW(),
    100,
    '1.2201.1',
    'Serviços de educação infantil',
    'Serviços de educação básica'
); -- 1.2201.1 (normalized: 122011)

INSERT INTO lbr_nbs (
    lbr_nbs_id,
    lbr_nbs_uu,
    ad_client_id,
    ad_org_id,
    isactive,
    created,
    createdby,
    updated,
    updatedby,
    value,
    name,
    description
) VALUES (
    11051,
    'c8b7c94f-fe43-44a3-a9d1-6c89f4af93a2',
    0,
    0,
    'Y',
    NOW(),
    100,
    NOW(),
    100,
    '1.2201.11.00',
    'Serviços de creches ou de entidade equivalente',
    'Serviços de educação básica'
); -- 1.2201.11.00 (normalized: 122011100)

INSERT INTO lbr_nbs (
    lbr_nbs_id,
    lbr_nbs_uu,
    ad_client_id,
    ad_org_id,
    isactive,
    created,
    createdby,
    updated,
    updatedby,
    value,
    name,
    description
) VALUES (
    11052,
    '594baccb-4db6-491b-90e2-161d066a50a8',
    0,
    0,
    'Y',
    NOW(),
    100,
    NOW(),
    100,
    '1.2201.12.00',
    'Serviços de pré-escola',
    'Serviços de educação básica'
); -- 1.2201.12.00 (normalized: 122011200)

INSERT INTO lbr_nbs (
    lbr_nbs_id,
    lbr_nbs_uu,
    ad_client_id,
    ad_org_id,
    isactive,
    created,
    createdby,
    updated,
    updatedby,
    value,
    name,
    description
) VALUES (
    11053,
    '78ff0b61-d47a-425b-ac24-f0980eb50f7d',
    0,
    0,
    'Y',
    NOW(),
    100,
    NOW(),
    100,
    '1.2201.19.00',
    'Serviços de educação infantil não classificados em subposições anteriores',
    'Serviços de educação básica'
); -- 1.2201.19.00 (normalized: 122011900)

INSERT INTO lbr_nbs (
    lbr_nbs_id,
    lbr_nbs_uu,
    ad_client_id,
    ad_org_id,
    isactive,
    created,
    createdby,
    updated,
    updatedby,
    value,
    name,
    description
) VALUES (
    11054,
    '1516c94e-4122-4528-913e-7d6e36e1c9f9',
    0,
    0,
    'Y',
    NOW(),
    100,
    NOW(),
    100,
    '1.2201.20.00',
    'Serviços de ensino fundamental',
    'Serviços de educação básica'
); -- 1.2201.20.00 (normalized: 122012000)

INSERT INTO lbr_nbs (
    lbr_nbs_id,
    lbr_nbs_uu,
    ad_client_id,
    ad_org_id,
    isactive,
    created,
    createdby,
    updated,
    updatedby,
    value,
    name,
    description
) VALUES (
    11055,
    'cbd5165d-3b81-40b2-a34b-28141622f973',
    0,
    0,
    'Y',
    NOW(),
    100,
    NOW(),
    100,
    '1.2201.30.00',
    'Serviços de ensino médio',
    'Serviços de educação básica'
); -- 1.2201.30.00 (normalized: 122013000)

INSERT INTO lbr_nbs (
    lbr_nbs_id,
    lbr_nbs_uu,
    ad_client_id,
    ad_org_id,
    isactive,
    created,
    createdby,
    updated,
    updatedby,
    value,
    name,
    description
) VALUES (
    11056,
    '0c406713-cb2a-4a8b-a473-29c104fd716a',
    0,
    0,
    'Y',
    NOW(),
    100,
    NOW(),
    100,
    '1.2202.00.00',
    'Serviços de educação técnica de nível médio',
    'Serviços de educação básica'
); -- 1.2202.00.00 (normalized: 122020000)

INSERT INTO lbr_nbs (
    lbr_nbs_id,
    lbr_nbs_uu,
    ad_client_id,
    ad_org_id,
    isactive,
    created,
    createdby,
    updated,
    updatedby,
    value,
    name,
    description
) VALUES (
    11057,
    '72a1df65-fe78-4779-9340-713347c0dbe6',
    0,
    0,
    'Y',
    NOW(),
    100,
    NOW(),
    100,
    '1.2203',
    'Serviços de educação de jovens e adultos',
    ''
); -- 1.2203 (normalized: 12203)

INSERT INTO lbr_nbs (
    lbr_nbs_id,
    lbr_nbs_uu,
    ad_client_id,
    ad_org_id,
    isactive,
    created,
    createdby,
    updated,
    updatedby,
    value,
    name,
    description
) VALUES (
    11058,
    '18ce1eb6-05c6-4ea2-ab6d-d9a17adefaef',
    0,
    0,
    'Y',
    NOW(),
    100,
    NOW(),
    100,
    '1.2203.10.00',
    'Serviços de ensino fundamental de jovens e adultos',
    'Serviços de educação de jovens e adultos'
); -- 1.2203.10.00 (normalized: 122031000)

INSERT INTO lbr_nbs (
    lbr_nbs_id,
    lbr_nbs_uu,
    ad_client_id,
    ad_org_id,
    isactive,
    created,
    createdby,
    updated,
    updatedby,
    value,
    name,
    description
) VALUES (
    11059,
    'dcfc0be8-55e0-4ff6-b324-5f5e46238d51',
    0,
    0,
    'Y',
    NOW(),
    100,
    NOW(),
    100,
    '1.2203.20.00',
    'Serviços de ensino médio de jovens e adultos',
    'Serviços de educação de jovens e adultos'
); -- 1.2203.20.00 (normalized: 122032000)

INSERT INTO lbr_nbs (
    lbr_nbs_id,
    lbr_nbs_uu,
    ad_client_id,
    ad_org_id,
    isactive,
    created,
    createdby,
    updated,
    updatedby,
    value,
    name,
    description
) VALUES (
    11060,
    '7279878e-3aef-456a-ac08-38aa55170a23',
    0,
    0,
    'Y',
    NOW(),
    100,
    NOW(),
    100,
    '1.2204',
    'Serviços de educação superior',
    ''
); -- 1.2204 (normalized: 12204)

INSERT INTO lbr_nbs (
    lbr_nbs_id,
    lbr_nbs_uu,
    ad_client_id,
    ad_org_id,
    isactive,
    created,
    createdby,
    updated,
    updatedby,
    value,
    name,
    description
) VALUES (
    11061,
    'e0419897-6db3-49f4-aad2-665eed9adc6d',
    0,
    0,
    'Y',
    NOW(),
    100,
    NOW(),
    100,
    '1.2204.10.00',
    'Serviços educacionais de graduação',
    'Serviços de educação superior'
); -- 1.2204.10.00 (normalized: 122041000)

INSERT INTO lbr_nbs (
    lbr_nbs_id,
    lbr_nbs_uu,
    ad_client_id,
    ad_org_id,
    isactive,
    created,
    createdby,
    updated,
    updatedby,
    value,
    name,
    description
) VALUES (
    11062,
    '7846b3f4-a4a0-4efe-91b6-8fc7be66a0ab',
    0,
    0,
    'Y',
    NOW(),
    100,
    NOW(),
    100,
    '1.2204.20.00',
    'Serviços educacionais de pós-graduação',
    'Serviços de educação superior'
); -- 1.2204.20.00 (normalized: 122042000)

INSERT INTO lbr_nbs (
    lbr_nbs_id,
    lbr_nbs_uu,
    ad_client_id,
    ad_org_id,
    isactive,
    created,
    createdby,
    updated,
    updatedby,
    value,
    name,
    description
) VALUES (
    11063,
    'ff085d0f-fa26-4ca0-a289-bdaa67e74fd7',
    0,
    0,
    'Y',
    NOW(),
    100,
    NOW(),
    100,
    '1.2204.30.00',
    'Serviços educacionais de extensão',
    'Serviços de educação superior'
); -- 1.2204.30.00 (normalized: 122043000)

INSERT INTO lbr_nbs (
    lbr_nbs_id,
    lbr_nbs_uu,
    ad_client_id,
    ad_org_id,
    isactive,
    created,
    createdby,
    updated,
    updatedby,
    value,
    name,
    description
) VALUES (
    11064,
    'e4d6eae3-2f20-4316-aa17-558dbd85def1',
    0,
    0,
    'Y',
    NOW(),
    100,
    NOW(),
    100,
    '1.2204.40.00',
    'Serviços educacionais de cursos sequenciais',
    'Serviços de educação superior'
); -- 1.2204.40.00 (normalized: 122044000)

INSERT INTO lbr_nbs (
    lbr_nbs_id,
    lbr_nbs_uu,
    ad_client_id,
    ad_org_id,
    isactive,
    created,
    createdby,
    updated,
    updatedby,
    value,
    name,
    description
) VALUES (
    11065,
    '35fa2796-0e1e-4f06-9a67-fe6f689e0136',
    0,
    0,
    'Y',
    NOW(),
    100,
    NOW(),
    100,
    '1.2205',
    'Outros serviços educacionais, incluindo de treinamento, e serviços de apoio aos serviços educacionais',
    ''
); -- 1.2205 (normalized: 12205)

INSERT INTO lbr_nbs (
    lbr_nbs_id,
    lbr_nbs_uu,
    ad_client_id,
    ad_org_id,
    isactive,
    created,
    createdby,
    updated,
    updatedby,
    value,
    name,
    description
) VALUES (
    11066,
    'f47a10b7-e197-4d4d-9b51-12f9ef651e8b',
    0,
    0,
    'Y',
    NOW(),
    100,
    NOW(),
    100,
    '1.2205.1',
    'Outros serviços de educação, inclusive treinamento',
    'Outros serviços educacionais, incluindo de treinamento, e serviços de apoio aos serviços educacionais'
); -- 1.2205.1 (normalized: 122051)

INSERT INTO lbr_nbs (
    lbr_nbs_id,
    lbr_nbs_uu,
    ad_client_id,
    ad_org_id,
    isactive,
    created,
    createdby,
    updated,
    updatedby,
    value,
    name,
    description
) VALUES (
    11067,
    'afb61858-6abb-45c2-a997-662084d9ee0f',
    0,
    0,
    'Y',
    NOW(),
    100,
    NOW(),
    100,
    '1.2205.11.00',
    'Serviços de educação com enfoque cultural',
    'Outros serviços educacionais, incluindo de treinamento, e serviços de apoio aos serviços educacionais'
); -- 1.2205.11.00 (normalized: 122051100)

INSERT INTO lbr_nbs (
    lbr_nbs_id,
    lbr_nbs_uu,
    ad_client_id,
    ad_org_id,
    isactive,
    created,
    createdby,
    updated,
    updatedby,
    value,
    name,
    description
) VALUES (
    11068,
    'a8d6d371-5c50-40ba-8a10-4c6589988933',
    0,
    0,
    'Y',
    NOW(),
    100,
    NOW(),
    100,
    '1.2205.12.00',
    'Serviços de educação desportiva e recreacional',
    'Outros serviços educacionais, incluindo de treinamento, e serviços de apoio aos serviços educacionais'
); -- 1.2205.12.00 (normalized: 122051200)

INSERT INTO lbr_nbs (
    lbr_nbs_id,
    lbr_nbs_uu,
    ad_client_id,
    ad_org_id,
    isactive,
    created,
    createdby,
    updated,
    updatedby,
    value,
    name,
    description
) VALUES (
    11069,
    '2aa391c6-e5e4-4a6d-aab3-ba528db65a54',
    0,
    0,
    'Y',
    NOW(),
    100,
    NOW(),
    100,
    '1.2205.13.00',
    'Serviços de educação em línguas estrangeiras e de sinais',
    'Outros serviços educacionais, incluindo de treinamento, e serviços de apoio aos serviços educacionais'
); -- 1.2205.13.00 (normalized: 122051300)

INSERT INTO lbr_nbs (
    lbr_nbs_id,
    lbr_nbs_uu,
    ad_client_id,
    ad_org_id,
    isactive,
    created,
    createdby,
    updated,
    updatedby,
    value,
    name,
    description
) VALUES (
    11070,
    'bc628d4e-2143-4cce-b020-0030f49e24f2',
    0,
    0,
    'Y',
    NOW(),
    100,
    NOW(),
    100,
    '1.2205.14.00',
    'Serviços de palestras e conferências',
    'Outros serviços educacionais, incluindo de treinamento, e serviços de apoio aos serviços educacionais'
); -- 1.2205.14.00 (normalized: 122051400)

INSERT INTO lbr_nbs (
    lbr_nbs_id,
    lbr_nbs_uu,
    ad_client_id,
    ad_org_id,
    isactive,
    created,
    createdby,
    updated,
    updatedby,
    value,
    name,
    description
) VALUES (
    11071,
    'd645858e-d3c6-4607-97db-224aac1677dc',
    0,
    0,
    'Y',
    NOW(),
    100,
    NOW(),
    100,
    '1.2205.19.00',
    'Outros serviços de educação, inclusive treinamento, não classificados em subposições anteriores',
    'Outros serviços educacionais, incluindo de treinamento, e serviços de apoio aos serviços educacionais'
); -- 1.2205.19.00 (normalized: 122051900)

INSERT INTO lbr_nbs (
    lbr_nbs_id,
    lbr_nbs_uu,
    ad_client_id,
    ad_org_id,
    isactive,
    created,
    createdby,
    updated,
    updatedby,
    value,
    name,
    description
) VALUES (
    11072,
    '90ee53ee-0310-4ef8-9ff7-481a5766fe27',
    0,
    0,
    'Y',
    NOW(),
    100,
    NOW(),
    100,
    '1.2205.20.00',
    'Serviços de apoio aos serviços educacionais',
    'Outros serviços educacionais, incluindo de treinamento, e serviços de apoio aos serviços educacionais'
); -- 1.2205.20.00 (normalized: 122052000)

INSERT INTO lbr_nbs (
    lbr_nbs_id,
    lbr_nbs_uu,
    ad_client_id,
    ad_org_id,
    isactive,
    created,
    createdby,
    updated,
    updatedby,
    value,
    name,
    description
) VALUES (
    11073,
    'e8516366-7894-4b85-b64f-47905bde2690',
    0,
    0,
    'Y',
    NOW(),
    100,
    NOW(),
    100,
    '1.2301',
    'Serviços de saúde humana',
    ''
); -- 1.2301 (normalized: 12301)

INSERT INTO lbr_nbs (
    lbr_nbs_id,
    lbr_nbs_uu,
    ad_client_id,
    ad_org_id,
    isactive,
    created,
    createdby,
    updated,
    updatedby,
    value,
    name,
    description
) VALUES (
    11074,
    'c411a398-961f-4d99-a1bf-f1c1d66d02c3',
    0,
    0,
    'Y',
    NOW(),
    100,
    NOW(),
    100,
    '1.2301.1',
    'Serviços hospitalares',
    'Serviços de saúde humana'
); -- 1.2301.1 (normalized: 123011)

INSERT INTO lbr_nbs (
    lbr_nbs_id,
    lbr_nbs_uu,
    ad_client_id,
    ad_org_id,
    isactive,
    created,
    createdby,
    updated,
    updatedby,
    value,
    name,
    description
) VALUES (
    11075,
    '7609ebb3-5ed8-4c98-9637-3eea8e64042d',
    0,
    0,
    'Y',
    NOW(),
    100,
    NOW(),
    100,
    '1.2301.11.00',
    'Serviços cirúrgicos',
    'Serviços de saúde humana'
); -- 1.2301.11.00 (normalized: 123011100)

INSERT INTO lbr_nbs (
    lbr_nbs_id,
    lbr_nbs_uu,
    ad_client_id,
    ad_org_id,
    isactive,
    created,
    createdby,
    updated,
    updatedby,
    value,
    name,
    description
) VALUES (
    11076,
    '7d151d4a-04c8-4a88-b310-f7044e5d4818',
    0,
    0,
    'Y',
    NOW(),
    100,
    NOW(),
    100,
    '1.2301.12.00',
    'Serviços ginecológicos e obstétricos',
    'Serviços de saúde humana'
); -- 1.2301.12.00 (normalized: 123011200)

INSERT INTO lbr_nbs (
    lbr_nbs_id,
    lbr_nbs_uu,
    ad_client_id,
    ad_org_id,
    isactive,
    created,
    createdby,
    updated,
    updatedby,
    value,
    name,
    description
) VALUES (
    11077,
    'b4550b3d-5143-4e77-94a8-1ee1361fe9cb',
    0,
    0,
    'Y',
    NOW(),
    100,
    NOW(),
    100,
    '1.2301.13.00',
    'Serviços psiquiátricos',
    'Serviços de saúde humana'
); -- 1.2301.13.00 (normalized: 123011300)

INSERT INTO lbr_nbs (
    lbr_nbs_id,
    lbr_nbs_uu,
    ad_client_id,
    ad_org_id,
    isactive,
    created,
    createdby,
    updated,
    updatedby,
    value,
    name,
    description
) VALUES (
    11078,
    'd8b7381c-b034-4a57-b24b-106142c587f0',
    0,
    0,
    'Y',
    NOW(),
    100,
    NOW(),
    100,
    '1.2301.14.00',
    'Serviços prestados em Unidades de Terapia Intensiva',
    'Serviços de saúde humana'
); -- 1.2301.14.00 (normalized: 123011400)

INSERT INTO lbr_nbs (
    lbr_nbs_id,
    lbr_nbs_uu,
    ad_client_id,
    ad_org_id,
    isactive,
    created,
    createdby,
    updated,
    updatedby,
    value,
    name,
    description
) VALUES (
    11079,
    'e7d7f648-338b-4e89-95b0-f46cf751402c',
    0,
    0,
    'Y',
    NOW(),
    100,
    NOW(),
    100,
    '1.2301.15.00',
    'Serviços de atendimento de urgência',
    'Serviços de saúde humana'
); -- 1.2301.15.00 (normalized: 123011500)

INSERT INTO lbr_nbs (
    lbr_nbs_id,
    lbr_nbs_uu,
    ad_client_id,
    ad_org_id,
    isactive,
    created,
    createdby,
    updated,
    updatedby,
    value,
    name,
    description
) VALUES (
    11080,
    'ee381f83-019f-4c9a-86fa-085f64aeb2dc',
    0,
    0,
    'Y',
    NOW(),
    100,
    NOW(),
    100,
    '1.2301.19.00',
    'Serviços hospitalares não classificados em subposições anteriores',
    'Serviços de saúde humana'
); -- 1.2301.19.00 (normalized: 123011900)

INSERT INTO lbr_nbs (
    lbr_nbs_id,
    lbr_nbs_uu,
    ad_client_id,
    ad_org_id,
    isactive,
    created,
    createdby,
    updated,
    updatedby,
    value,
    name,
    description
) VALUES (
    11081,
    'a01f6fa5-4cb4-4673-895f-4c4ddd43c98c',
    0,
    0,
    'Y',
    NOW(),
    100,
    NOW(),
    100,
    '1.2301.2',
    'Serviços médicos não hospitalares e serviços odontológicos',
    'Serviços de saúde humana'
); -- 1.2301.2 (normalized: 123012)

INSERT INTO lbr_nbs (
    lbr_nbs_id,
    lbr_nbs_uu,
    ad_client_id,
    ad_org_id,
    isactive,
    created,
    createdby,
    updated,
    updatedby,
    value,
    name,
    description
) VALUES (
    11082,
    '4deb1742-0faa-4f3f-8c15-68a61322cf4f',
    0,
    0,
    'Y',
    NOW(),
    100,
    NOW(),
    100,
    '1.2301.21.00',
    'Serviços de clínica médica',
    'Serviços de saúde humana'
); -- 1.2301.21.00 (normalized: 123012100)

INSERT INTO lbr_nbs (
    lbr_nbs_id,
    lbr_nbs_uu,
    ad_client_id,
    ad_org_id,
    isactive,
    created,
    createdby,
    updated,
    updatedby,
    value,
    name,
    description
) VALUES (
    11083,
    '4e533d53-dec7-4c47-8c70-6f8cb21e193c',
    0,
    0,
    'Y',
    NOW(),
    100,
    NOW(),
    100,
    '1.2301.22.00',
    'Serviços médicos especializados',
    'Serviços de saúde humana'
); -- 1.2301.22.00 (normalized: 123012200)

INSERT INTO lbr_nbs (
    lbr_nbs_id,
    lbr_nbs_uu,
    ad_client_id,
    ad_org_id,
    isactive,
    created,
    createdby,
    updated,
    updatedby,
    value,
    name,
    description
) VALUES (
    11084,
    '261b7a43-deaf-46c1-9e1c-292721693f75',
    0,
    0,
    'Y',
    NOW(),
    100,
    NOW(),
    100,
    '1.2301.23.00',
    'Serviços odontológicos',
    'Serviços de saúde humana'
); -- 1.2301.23.00 (normalized: 123012300)

INSERT INTO lbr_nbs (
    lbr_nbs_id,
    lbr_nbs_uu,
    ad_client_id,
    ad_org_id,
    isactive,
    created,
    createdby,
    updated,
    updatedby,
    value,
    name,
    description
) VALUES (
    11085,
    '8fcb6097-e751-41e0-b1f6-72b6f5915611',
    0,
    0,
    'Y',
    NOW(),
    100,
    NOW(),
    100,
    '1.2301.9',
    'Outros serviços de saúde humana',
    'Serviços de saúde humana'
); -- 1.2301.9 (normalized: 123019)

INSERT INTO lbr_nbs (
    lbr_nbs_id,
    lbr_nbs_uu,
    ad_client_id,
    ad_org_id,
    isactive,
    created,
    createdby,
    updated,
    updatedby,
    value,
    name,
    description
) VALUES (
    11086,
    '4bfc5f42-f2da-4e6b-b6a9-75d87eb01629',
    0,
    0,
    'Y',
    NOW(),
    100,
    NOW(),
    100,
    '1.2301.91.00',
    'Serviços de enfermagem',
    'Serviços de saúde humana'
); -- 1.2301.91.00 (normalized: 123019100)

INSERT INTO lbr_nbs (
    lbr_nbs_id,
    lbr_nbs_uu,
    ad_client_id,
    ad_org_id,
    isactive,
    created,
    createdby,
    updated,
    updatedby,
    value,
    name,
    description
) VALUES (
    11087,
    'd2d51c27-56e6-4a31-ac8c-40ef5a1e841b',
    0,
    0,
    'Y',
    NOW(),
    100,
    NOW(),
    100,
    '1.2301.92.00',
    'Serviços de fisioterapia',
    'Serviços de saúde humana'
); -- 1.2301.92.00 (normalized: 123019200)

INSERT INTO lbr_nbs (
    lbr_nbs_id,
    lbr_nbs_uu,
    ad_client_id,
    ad_org_id,
    isactive,
    created,
    createdby,
    updated,
    updatedby,
    value,
    name,
    description
) VALUES (
    11088,
    'f7b4c314-814d-40cd-a003-8365b73ed07b',
    0,
    0,
    'Y',
    NOW(),
    100,
    NOW(),
    100,
    '1.2301.93.00',
    'Serviços laboratoriais',
    'Serviços de saúde humana'
); -- 1.2301.93.00 (normalized: 123019300)

INSERT INTO lbr_nbs (
    lbr_nbs_id,
    lbr_nbs_uu,
    ad_client_id,
    ad_org_id,
    isactive,
    created,
    createdby,
    updated,
    updatedby,
    value,
    name,
    description
) VALUES (
    11089,
    'e84c6b8a-19c2-4cba-92f8-548f343d020e',
    0,
    0,
    'Y',
    NOW(),
    100,
    NOW(),
    100,
    '1.2301.94.00',
    'Serviços de diagnóstico por imagem',
    'Serviços de saúde humana'
); -- 1.2301.94.00 (normalized: 123019400)

INSERT INTO lbr_nbs (
    lbr_nbs_id,
    lbr_nbs_uu,
    ad_client_id,
    ad_org_id,
    isactive,
    created,
    createdby,
    updated,
    updatedby,
    value,
    name,
    description
) VALUES (
    11090,
    '4b1a961f-abbd-4479-b6e9-cd8ea2d9dde1',
    0,
    0,
    'Y',
    NOW(),
    100,
    NOW(),
    100,
    '1.2301.95.00',
    'Serviços de bancos de material biológico humano',
    'Serviços de saúde humana'
); -- 1.2301.95.00 (normalized: 123019500)

INSERT INTO lbr_nbs (
    lbr_nbs_id,
    lbr_nbs_uu,
    ad_client_id,
    ad_org_id,
    isactive,
    created,
    createdby,
    updated,
    updatedby,
    value,
    name,
    description
) VALUES (
    11091,
    '7540b121-674d-4477-9509-da4cb3248c94',
    0,
    0,
    'Y',
    NOW(),
    100,
    NOW(),
    100,
    '1.2301.96.00',
    'Serviços de ambulância',
    'Serviços de saúde humana'
); -- 1.2301.96.00 (normalized: 123019600)

INSERT INTO lbr_nbs (
    lbr_nbs_id,
    lbr_nbs_uu,
    ad_client_id,
    ad_org_id,
    isactive,
    created,
    createdby,
    updated,
    updatedby,
    value,
    name,
    description
) VALUES (
    11092,
    '06c81569-78ee-46e3-8c7d-3066380c42d3',
    0,
    0,
    'Y',
    NOW(),
    100,
    NOW(),
    100,
    '1.2301.97.00',
    'Serviços de assistência ao parto e pós-parto',
    'Serviços de saúde humana'
); -- 1.2301.97.00 (normalized: 123019700)

INSERT INTO lbr_nbs (
    lbr_nbs_id,
    lbr_nbs_uu,
    ad_client_id,
    ad_org_id,
    isactive,
    created,
    createdby,
    updated,
    updatedby,
    value,
    name,
    description
) VALUES (
    11093,
    'f94bee93-3bd0-4349-9a22-4101fda8798c',
    0,
    0,
    'Y',
    NOW(),
    100,
    NOW(),
    100,
    '1.2301.98.00',
    'Serviços de psicologia',
    'Serviços de saúde humana'
); -- 1.2301.98.00 (normalized: 123019800)

INSERT INTO lbr_nbs (
    lbr_nbs_id,
    lbr_nbs_uu,
    ad_client_id,
    ad_org_id,
    isactive,
    created,
    createdby,
    updated,
    updatedby,
    value,
    name,
    description
) VALUES (
    11094,
    'de3a4965-6a82-4363-8b25-334347229c0a',
    0,
    0,
    'Y',
    NOW(),
    100,
    NOW(),
    100,
    '1.2301.99.00',
    'Outros serviços de saúde humana não classificados em subposições anteriores',
    'Serviços de saúde humana'
); -- 1.2301.99.00 (normalized: 123019900)

INSERT INTO lbr_nbs (
    lbr_nbs_id,
    lbr_nbs_uu,
    ad_client_id,
    ad_org_id,
    isactive,
    created,
    createdby,
    updated,
    updatedby,
    value,
    name,
    description
) VALUES (
    11095,
    '7bec8bd9-f20a-4752-8008-179af565feb6',
    0,
    0,
    'Y',
    NOW(),
    100,
    NOW(),
    100,
    '1.2302',
    'Serviços de cuidado e assistência a idosos e pessoas com deficiência em unidades de acolhimento',
    ''
); -- 1.2302 (normalized: 12302)

INSERT INTO lbr_nbs (
    lbr_nbs_id,
    lbr_nbs_uu,
    ad_client_id,
    ad_org_id,
    isactive,
    created,
    createdby,
    updated,
    updatedby,
    value,
    name,
    description
) VALUES (
    11096,
    '110d3b72-ee62-411e-ab58-5ab9a8d9d9d1',
    0,
    0,
    'Y',
    NOW(),
    100,
    NOW(),
    100,
    '1.2302.10.00',
    'Serviços de cuidado em saúde em unidades de acolhimento',
    'Serviços de cuidado e assistência a idosos e pessoas com deficiência em unidades de acolhimento'
); -- 1.2302.10.00 (normalized: 123021000)

INSERT INTO lbr_nbs (
    lbr_nbs_id,
    lbr_nbs_uu,
    ad_client_id,
    ad_org_id,
    isactive,
    created,
    createdby,
    updated,
    updatedby,
    value,
    name,
    description
) VALUES (
    11097,
    '514431c2-de47-4b9c-a774-208cc2e3399d',
    0,
    0,
    'Y',
    NOW(),
    100,
    NOW(),
    100,
    '1.2302.2',
    'Serviços de assistência a idosos e pessoas com deficiência em unidades de acolhimento',
    'Serviços de cuidado e assistência a idosos e pessoas com deficiência em unidades de acolhimento'
); -- 1.2302.2 (normalized: 123022)

INSERT INTO lbr_nbs (
    lbr_nbs_id,
    lbr_nbs_uu,
    ad_client_id,
    ad_org_id,
    isactive,
    created,
    createdby,
    updated,
    updatedby,
    value,
    name,
    description
) VALUES (
    11098,
    '2da17845-7d94-4c26-bc85-3e988c2c49a9',
    0,
    0,
    'Y',
    NOW(),
    100,
    NOW(),
    100,
    '1.2302.21.00',
    'Serviços de assistência a idosos em unidades de acolhimento',
    'Serviços de cuidado e assistência a idosos e pessoas com deficiência em unidades de acolhimento'
); -- 1.2302.21.00 (normalized: 123022100)

INSERT INTO lbr_nbs (
    lbr_nbs_id,
    lbr_nbs_uu,
    ad_client_id,
    ad_org_id,
    isactive,
    created,
    createdby,
    updated,
    updatedby,
    value,
    name,
    description
) VALUES (
    11099,
    '2bbb5ad3-9260-41ec-be25-0ab8c309e74d',
    0,
    0,
    'Y',
    NOW(),
    100,
    NOW(),
    100,
    '1.2302.22.00',
    'Serviços de assistência a crianças e adolescentes com deficiência em unidades de acolhimento',
    'Serviços de cuidado e assistência a idosos e pessoas com deficiência em unidades de acolhimento'
); -- 1.2302.22.00 (normalized: 123022200)

INSERT INTO lbr_nbs (
    lbr_nbs_id,
    lbr_nbs_uu,
    ad_client_id,
    ad_org_id,
    isactive,
    created,
    createdby,
    updated,
    updatedby,
    value,
    name,
    description
) VALUES (
    11100,
    '570fbd62-2605-4196-86c2-5f53c483c92e',
    0,
    0,
    'Y',
    NOW(),
    100,
    NOW(),
    100,
    '1.2302.23.00',
    'Serviços de assistência a adultos com deficiência em unidades de acolhimento',
    'Serviços de cuidado e assistência a idosos e pessoas com deficiência em unidades de acolhimento'
); -- 1.2302.23.00 (normalized: 123022300)

INSERT INTO lbr_nbs (
    lbr_nbs_id,
    lbr_nbs_uu,
    ad_client_id,
    ad_org_id,
    isactive,
    created,
    createdby,
    updated,
    updatedby,
    value,
    name,
    description
) VALUES (
    11101,
    'e6be7802-8ed6-4612-bb76-119b3b9c6cc1',
    0,
    0,
    'Y',
    NOW(),
    100,
    NOW(),
    100,
    '1.2303.00.00',
    'Serviços de assistência prestados a pessoas em situação de vulnerabilidade social com acomodação',
    'Serviços de cuidado e assistência a idosos e pessoas com deficiência em unidades de acolhimento'
); -- 1.2303.00.00 (normalized: 123030000)

INSERT INTO lbr_nbs (
    lbr_nbs_id,
    lbr_nbs_uu,
    ad_client_id,
    ad_org_id,
    isactive,
    created,
    createdby,
    updated,
    updatedby,
    value,
    name,
    description
) VALUES (
    11102,
    'a2ee0d5c-b5ae-48b2-91df-88156065d104',
    0,
    0,
    'Y',
    NOW(),
    100,
    NOW(),
    100,
    '1.2304',
    'Serviços de assistência social sem acomodação',
    ''
); -- 1.2304 (normalized: 12304)

INSERT INTO lbr_nbs (
    lbr_nbs_id,
    lbr_nbs_uu,
    ad_client_id,
    ad_org_id,
    isactive,
    created,
    createdby,
    updated,
    updatedby,
    value,
    name,
    description
) VALUES (
    11103,
    'e0d2f820-983f-4e97-918c-37912de93dbf',
    0,
    0,
    'Y',
    NOW(),
    100,
    NOW(),
    100,
    '1.2304.1',
    'Serviços de reabilitação vocacional',
    'Serviços de assistência social sem acomodação'
); -- 1.2304.1 (normalized: 123041)

INSERT INTO lbr_nbs (
    lbr_nbs_id,
    lbr_nbs_uu,
    ad_client_id,
    ad_org_id,
    isactive,
    created,
    createdby,
    updated,
    updatedby,
    value,
    name,
    description
) VALUES (
    11104,
    '143a2239-4914-4b77-9fdb-be317f343b14',
    0,
    0,
    'Y',
    NOW(),
    100,
    NOW(),
    100,
    '1.2304.11.00',
    'Serviços de reabilitação vocacional para pessoas com deficiência',
    'Serviços de assistência social sem acomodação'
); -- 1.2304.11.00 (normalized: 123041100)

INSERT INTO lbr_nbs (
    lbr_nbs_id,
    lbr_nbs_uu,
    ad_client_id,
    ad_org_id,
    isactive,
    created,
    createdby,
    updated,
    updatedby,
    value,
    name,
    description
) VALUES (
    11105,
    '0c1477a6-0dd5-469a-8d41-3bd4eac5784b',
    0,
    0,
    'Y',
    NOW(),
    100,
    NOW(),
    100,
    '1.2304.12.00',
    'Serviços de reabilitação vocacional para desempregados',
    'Serviços de assistência social sem acomodação'
); -- 1.2304.12.00 (normalized: 123041200)

INSERT INTO lbr_nbs (
    lbr_nbs_id,
    lbr_nbs_uu,
    ad_client_id,
    ad_org_id,
    isactive,
    created,
    createdby,
    updated,
    updatedby,
    value,
    name,
    description
) VALUES (
    11106,
    'e7ecd652-bbe7-4e8b-9c43-f5f30b797f4a',
    0,
    0,
    'Y',
    NOW(),
    100,
    NOW(),
    100,
    '1.2304.19.00',
    'Serviço de reabilitação vocacional não classificados nas subposições anteriores',
    'Serviços de assistência social sem acomodação'
); -- 1.2304.19.00 (normalized: 123041900)

INSERT INTO lbr_nbs (
    lbr_nbs_id,
    lbr_nbs_uu,
    ad_client_id,
    ad_org_id,
    isactive,
    created,
    createdby,
    updated,
    updatedby,
    value,
    name,
    description
) VALUES (
    11107,
    '88a6901e-baed-4948-84a1-a87dc020d567',
    0,
    0,
    'Y',
    NOW(),
    100,
    NOW(),
    100,
    '1.2304.20.00',
    'Serviços de orientação e aconselhamento relacionados a crianças e adolescentes',
    'Serviços de assistência social sem acomodação'
); -- 1.2304.20.00 (normalized: 123042000)

INSERT INTO lbr_nbs (
    lbr_nbs_id,
    lbr_nbs_uu,
    ad_client_id,
    ad_org_id,
    isactive,
    created,
    createdby,
    updated,
    updatedby,
    value,
    name,
    description
) VALUES (
    11108,
    '552488a2-5f99-41de-9924-86baf3858df8',
    0,
    0,
    'Y',
    NOW(),
    100,
    NOW(),
    100,
    '1.2304.90.00',
    'Serviços de assistência social sem acomodação não classificados em subposições anteriores',
    'Serviços de assistência social sem acomodação'
); -- 1.2304.90.00 (normalized: 123049000)

INSERT INTO lbr_nbs (
    lbr_nbs_id,
    lbr_nbs_uu,
    ad_client_id,
    ad_org_id,
    isactive,
    created,
    createdby,
    updated,
    updatedby,
    value,
    name,
    description
) VALUES (
    11109,
    'aff5b3f3-64b7-4e53-8d49-94bc9827c115',
    0,
    0,
    'Y',
    NOW(),
    100,
    NOW(),
    100,
    '1.2401.00.00',
    'Serviços de tratamento de água',
    'Serviços de assistência social sem acomodação'
); -- 1.2401.00.00 (normalized: 124010000)

INSERT INTO lbr_nbs (
    lbr_nbs_id,
    lbr_nbs_uu,
    ad_client_id,
    ad_org_id,
    isactive,
    created,
    createdby,
    updated,
    updatedby,
    value,
    name,
    description
) VALUES (
    11110,
    '944e4589-708a-482b-8b0b-fb3cc71a96a6',
    0,
    0,
    'Y',
    NOW(),
    100,
    NOW(),
    100,
    '1.2402',
    'Serviços de esgoto, tratamento de esgotos e limpeza de fossas sépticas',
    ''
); -- 1.2402 (normalized: 12402)

INSERT INTO lbr_nbs (
    lbr_nbs_id,
    lbr_nbs_uu,
    ad_client_id,
    ad_org_id,
    isactive,
    created,
    createdby,
    updated,
    updatedby,
    value,
    name,
    description
) VALUES (
    11111,
    '9085417c-a6d1-4783-bfe9-5d87ff051003',
    0,
    0,
    'Y',
    NOW(),
    100,
    NOW(),
    100,
    '1.2402.10.00',
    'Serviços de esgoto e tratamento de esgotos',
    'Serviços de esgoto, tratamento de esgotos e limpeza de fossas sépticas'
); -- 1.2402.10.00 (normalized: 124021000)

INSERT INTO lbr_nbs (
    lbr_nbs_id,
    lbr_nbs_uu,
    ad_client_id,
    ad_org_id,
    isactive,
    created,
    createdby,
    updated,
    updatedby,
    value,
    name,
    description
) VALUES (
    11112,
    'bff73c74-20ea-406a-ab68-6f54136641ec',
    0,
    0,
    'Y',
    NOW(),
    100,
    NOW(),
    100,
    '1.2402.20.00',
    'Serviços de esvaziamento e limpeza de fossas sépticas',
    'Serviços de esgoto, tratamento de esgotos e limpeza de fossas sépticas'
); -- 1.2402.20.00 (normalized: 124022000)

INSERT INTO lbr_nbs (
    lbr_nbs_id,
    lbr_nbs_uu,
    ad_client_id,
    ad_org_id,
    isactive,
    created,
    createdby,
    updated,
    updatedby,
    value,
    name,
    description
) VALUES (
    11113,
    'f2be8f1f-2498-4770-b58c-f198eb99d853',
    0,
    0,
    'Y',
    NOW(),
    100,
    NOW(),
    100,
    '1.2403',
    'Serviços de coleta de resíduos',
    ''
); -- 1.2403 (normalized: 12403)

INSERT INTO lbr_nbs (
    lbr_nbs_id,
    lbr_nbs_uu,
    ad_client_id,
    ad_org_id,
    isactive,
    created,
    createdby,
    updated,
    updatedby,
    value,
    name,
    description
) VALUES (
    11114,
    'fdeb352a-38f3-4a44-b9e0-d0eec78ca0fa',
    0,
    0,
    'Y',
    NOW(),
    100,
    NOW(),
    100,
    '1.2403.1',
    'Serviços de coleta de resíduos perigosos',
    'Serviços de coleta de resíduos'
); -- 1.2403.1 (normalized: 124031)

INSERT INTO lbr_nbs (
    lbr_nbs_id,
    lbr_nbs_uu,
    ad_client_id,
    ad_org_id,
    isactive,
    created,
    createdby,
    updated,
    updatedby,
    value,
    name,
    description
) VALUES (
    11115,
    'e9692ea8-ed14-442d-911a-75458962970b',
    0,
    0,
    'Y',
    NOW(),
    100,
    NOW(),
    100,
    '1.2403.11.00',
    'Serviços de coleta de resíduos de serviços de saúde e outros resíduos biológicos',
    'Serviços de coleta de resíduos'
); -- 1.2403.11.00 (normalized: 124031100)

INSERT INTO lbr_nbs (
    lbr_nbs_id,
    lbr_nbs_uu,
    ad_client_id,
    ad_org_id,
    isactive,
    created,
    createdby,
    updated,
    updatedby,
    value,
    name,
    description
) VALUES (
    11116,
    '11fce431-e54d-4941-abac-c8738a21d897',
    0,
    0,
    'Y',
    NOW(),
    100,
    NOW(),
    100,
    '1.2403.12.00',
    'Serviços de coleta de resíduos perigosos industriais, exceto resíduos de serviços de saúde e outros resíduos biológicos',
    'Serviços de coleta de resíduos'
); -- 1.2403.12.00 (normalized: 124031200)

INSERT INTO lbr_nbs (
    lbr_nbs_id,
    lbr_nbs_uu,
    ad_client_id,
    ad_org_id,
    isactive,
    created,
    createdby,
    updated,
    updatedby,
    value,
    name,
    description
) VALUES (
    11117,
    '13cf13fa-d99d-4df9-93a0-ecce778720e1',
    0,
    0,
    'Y',
    NOW(),
    100,
    NOW(),
    100,
    '1.2403.19.00',
    'Serviços de coleta de outros resíduos perigosos não classificados em subposições anteriores',
    'Serviços de coleta de resíduos'
); -- 1.2403.19.00 (normalized: 124031900)

INSERT INTO lbr_nbs (
    lbr_nbs_id,
    lbr_nbs_uu,
    ad_client_id,
    ad_org_id,
    isactive,
    created,
    createdby,
    updated,
    updatedby,
    value,
    name,
    description
) VALUES (
    11118,
    '231c165d-7bef-4d76-aabb-c5497705726d',
    0,
    0,
    'Y',
    NOW(),
    100,
    NOW(),
    100,
    '1.2403.2',
    'Serviços de coleta de resíduos recicláveis não perigosos',
    'Serviços de coleta de resíduos'
); -- 1.2403.2 (normalized: 124032)

INSERT INTO lbr_nbs (
    lbr_nbs_id,
    lbr_nbs_uu,
    ad_client_id,
    ad_org_id,
    isactive,
    created,
    createdby,
    updated,
    updatedby,
    value,
    name,
    description
) VALUES (
    11119,
    'd947bfdb-dff9-4ca3-82aa-1b95fe978be6',
    0,
    0,
    'Y',
    NOW(),
    100,
    NOW(),
    100,
    '1.2403.21.00',
    'Serviços de coleta de resíduos recicláveis, não perigosos, de origem doméstica',
    'Serviços de coleta de resíduos'
); -- 1.2403.21.00 (normalized: 124032100)

INSERT INTO lbr_nbs (
    lbr_nbs_id,
    lbr_nbs_uu,
    ad_client_id,
    ad_org_id,
    isactive,
    created,
    createdby,
    updated,
    updatedby,
    value,
    name,
    description
) VALUES (
    11120,
    '4b97f901-6681-4d47-8d90-c2621bb64214',
    0,
    0,
    'Y',
    NOW(),
    100,
    NOW(),
    100,
    '1.2403.22.00',
    'Serviços de coleta de resíduos recicláveis, não perigosos, exceto de origem doméstica',
    'Serviços de coleta de resíduos'
); -- 1.2403.22.00 (normalized: 124032200)

INSERT INTO lbr_nbs (
    lbr_nbs_id,
    lbr_nbs_uu,
    ad_client_id,
    ad_org_id,
    isactive,
    created,
    createdby,
    updated,
    updatedby,
    value,
    name,
    description
) VALUES (
    11121,
    '6784cc44-d2f1-44cc-86c5-ecf519c28c63',
    0,
    0,
    'Y',
    NOW(),
    100,
    NOW(),
    100,
    '1.2403.3',
    'Serviços de coleta de resíduos gerais',
    'Serviços de coleta de resíduos'
); -- 1.2403.3 (normalized: 124033)

INSERT INTO lbr_nbs (
    lbr_nbs_id,
    lbr_nbs_uu,
    ad_client_id,
    ad_org_id,
    isactive,
    created,
    createdby,
    updated,
    updatedby,
    value,
    name,
    description
) VALUES (
    11122,
    '368846e1-f08e-4262-bab2-9eced66a8873',
    0,
    0,
    'Y',
    NOW(),
    100,
    NOW(),
    100,
    '1.2403.31.00',
    'Serviços de coleta de resíduos gerais de origem doméstica',
    'Serviços de coleta de resíduos'
); -- 1.2403.31.00 (normalized: 124033100)

INSERT INTO lbr_nbs (
    lbr_nbs_id,
    lbr_nbs_uu,
    ad_client_id,
    ad_org_id,
    isactive,
    created,
    createdby,
    updated,
    updatedby,
    value,
    name,
    description
) VALUES (
    11123,
    'ce86e62e-4aa2-43a4-a3d1-c0291d9c8708',
    0,
    0,
    'Y',
    NOW(),
    100,
    NOW(),
    100,
    '1.2403.32.00',
    'Serviços de coleta de resíduos gerais, exceto de origem doméstica',
    'Serviços de coleta de resíduos'
); -- 1.2403.32.00 (normalized: 124033200)

INSERT INTO lbr_nbs (
    lbr_nbs_id,
    lbr_nbs_uu,
    ad_client_id,
    ad_org_id,
    isactive,
    created,
    createdby,
    updated,
    updatedby,
    value,
    name,
    description
) VALUES (
    11124,
    'd9411924-0bd7-4bc5-8125-a43d32c9284b',
    0,
    0,
    'Y',
    NOW(),
    100,
    NOW(),
    100,
    '1.2404',
    'Serviços de tratamento e eliminação de resíduos',
    ''
); -- 1.2404 (normalized: 12404)

INSERT INTO lbr_nbs (
    lbr_nbs_id,
    lbr_nbs_uu,
    ad_client_id,
    ad_org_id,
    isactive,
    created,
    createdby,
    updated,
    updatedby,
    value,
    name,
    description
) VALUES (
    11125,
    '711a448f-0835-4753-b12e-69a8374cc3ca',
    0,
    0,
    'Y',
    NOW(),
    100,
    NOW(),
    100,
    '1.2404.1',
    'Serviços de triagem, preparação, consolidação e estocagem de resíduos',
    'Serviços de tratamento e eliminação de resíduos'
); -- 1.2404.1 (normalized: 124041)

INSERT INTO lbr_nbs (
    lbr_nbs_id,
    lbr_nbs_uu,
    ad_client_id,
    ad_org_id,
    isactive,
    created,
    createdby,
    updated,
    updatedby,
    value,
    name,
    description
) VALUES (
    11126,
    'b231fe83-458b-49e4-a946-e479bb62f695',
    0,
    0,
    'Y',
    NOW(),
    100,
    NOW(),
    100,
    '1.2404.11.00',
    'Serviços de triagem, preparação, consolidação e estocagem de resíduos perigosos',
    'Serviços de tratamento e eliminação de resíduos'
); -- 1.2404.11.00 (normalized: 124041100)

INSERT INTO lbr_nbs (
    lbr_nbs_id,
    lbr_nbs_uu,
    ad_client_id,
    ad_org_id,
    isactive,
    created,
    createdby,
    updated,
    updatedby,
    value,
    name,
    description
) VALUES (
    11127,
    '873ed4d9-3751-45ae-9913-20f3d7227c3e',
    0,
    0,
    'Y',
    NOW(),
    100,
    NOW(),
    100,
    '1.2404.12.00',
    'Serviços de demolição e desmantelamento de embarcações, veículos e outros bens',
    'Serviços de tratamento e eliminação de resíduos'
); -- 1.2404.12.00 (normalized: 124041200)

INSERT INTO lbr_nbs (
    lbr_nbs_id,
    lbr_nbs_uu,
    ad_client_id,
    ad_org_id,
    isactive,
    created,
    createdby,
    updated,
    updatedby,
    value,
    name,
    description
) VALUES (
    11128,
    '6d183de5-1404-4bd0-aab9-dda28822d1ca',
    0,
    0,
    'Y',
    NOW(),
    100,
    NOW(),
    100,
    '1.2404.13.00',
    'Serviços de triagem, preparação, consolidação e estocagem de resíduos recicláveis não perigosos',
    'Serviços de tratamento e eliminação de resíduos'
); -- 1.2404.13.00 (normalized: 124041300)

INSERT INTO lbr_nbs (
    lbr_nbs_id,
    lbr_nbs_uu,
    ad_client_id,
    ad_org_id,
    isactive,
    created,
    createdby,
    updated,
    updatedby,
    value,
    name,
    description
) VALUES (
    11129,
    '08d05f60-e9f8-4c37-ab61-12de18ee502e',
    0,
    0,
    'Y',
    NOW(),
    100,
    NOW(),
    100,
    '1.2404.19.00',
    'Serviços de triagem, preparação, consolidação e estocagem de resíduos não perigosos, exceto os recicláveis',
    'Serviços de tratamento e eliminação de resíduos'
); -- 1.2404.19.00 (normalized: 124041900)

INSERT INTO lbr_nbs (
    lbr_nbs_id,
    lbr_nbs_uu,
    ad_client_id,
    ad_org_id,
    isactive,
    created,
    createdby,
    updated,
    updatedby,
    value,
    name,
    description
) VALUES (
    11130,
    '8400f5f3-4d58-406b-8ed4-e61058f4a26b',
    0,
    0,
    'Y',
    NOW(),
    100,
    NOW(),
    100,
    '1.2404.2',
    'Serviços de tratamento e eliminação de resíduos perigosos',
    'Serviços de tratamento e eliminação de resíduos'
); -- 1.2404.2 (normalized: 124042)

INSERT INTO lbr_nbs (
    lbr_nbs_id,
    lbr_nbs_uu,
    ad_client_id,
    ad_org_id,
    isactive,
    created,
    createdby,
    updated,
    updatedby,
    value,
    name,
    description
) VALUES (
    11131,
    'e3e7a0c2-32a2-405d-98b4-09fedef2d69f',
    0,
    0,
    'Y',
    NOW(),
    100,
    NOW(),
    100,
    '1.2404.21.00',
    'Serviços de tratamento de resíduos perigosos',
    'Serviços de tratamento e eliminação de resíduos'
); -- 1.2404.21.00 (normalized: 124042100)

INSERT INTO lbr_nbs (
    lbr_nbs_id,
    lbr_nbs_uu,
    ad_client_id,
    ad_org_id,
    isactive,
    created,
    createdby,
    updated,
    updatedby,
    value,
    name,
    description
) VALUES (
    11132,
    'c581f636-5dd4-4282-8d70-96ddf3aecfed',
    0,
    0,
    'Y',
    NOW(),
    100,
    NOW(),
    100,
    '1.2404.22.00',
    'Serviços de eliminação de resíduos perigosos',
    'Serviços de tratamento e eliminação de resíduos'
); -- 1.2404.22.00 (normalized: 124042200)

INSERT INTO lbr_nbs (
    lbr_nbs_id,
    lbr_nbs_uu,
    ad_client_id,
    ad_org_id,
    isactive,
    created,
    createdby,
    updated,
    updatedby,
    value,
    name,
    description
) VALUES (
    11133,
    'e469e1b2-1dc2-4cf4-a080-8f25e99e5070',
    0,
    0,
    'Y',
    NOW(),
    100,
    NOW(),
    100,
    '1.2404.3',
    'Serviços de tratamento e eliminação de resíduos não perigosos',
    'Serviços de tratamento e eliminação de resíduos'
); -- 1.2404.3 (normalized: 124043)

INSERT INTO lbr_nbs (
    lbr_nbs_id,
    lbr_nbs_uu,
    ad_client_id,
    ad_org_id,
    isactive,
    created,
    createdby,
    updated,
    updatedby,
    value,
    name,
    description
) VALUES (
    11134,
    '5e7cac1c-e6a8-44c7-bedd-f1d60120c262',
    0,
    0,
    'Y',
    NOW(),
    100,
    NOW(),
    100,
    '1.2404.31.00',
    'Serviços de tratamento e eliminação de resíduos não perigosos em aterros sanitários',
    'Serviços de tratamento e eliminação de resíduos'
); -- 1.2404.31.00 (normalized: 124043100)

INSERT INTO lbr_nbs (
    lbr_nbs_id,
    lbr_nbs_uu,
    ad_client_id,
    ad_org_id,
    isactive,
    created,
    createdby,
    updated,
    updatedby,
    value,
    name,
    description
) VALUES (
    11135,
    '8dd4e031-2653-4e29-901c-3106aab0fc10',
    0,
    0,
    'Y',
    NOW(),
    100,
    NOW(),
    100,
    '1.2404.32.00',
    'Serviços de tratamento e eliminação de resíduos não perigosos em aterros, exceto os sanitários',
    'Serviços de tratamento e eliminação de resíduos'
); -- 1.2404.32.00 (normalized: 124043200)

INSERT INTO lbr_nbs (
    lbr_nbs_id,
    lbr_nbs_uu,
    ad_client_id,
    ad_org_id,
    isactive,
    created,
    createdby,
    updated,
    updatedby,
    value,
    name,
    description
) VALUES (
    11136,
    '2549f712-0d24-40c0-9188-2508ce4509dc',
    0,
    0,
    'Y',
    NOW(),
    100,
    NOW(),
    100,
    '1.2404.33.00',
    'Serviços de incineração de resíduos não perigosos',
    'Serviços de tratamento e eliminação de resíduos'
); -- 1.2404.33.00 (normalized: 124043300)

INSERT INTO lbr_nbs (
    lbr_nbs_id,
    lbr_nbs_uu,
    ad_client_id,
    ad_org_id,
    isactive,
    created,
    createdby,
    updated,
    updatedby,
    value,
    name,
    description
) VALUES (
    11137,
    '9eb21c03-f48e-4bf7-a4da-374145500c94',
    0,
    0,
    'Y',
    NOW(),
    100,
    NOW(),
    100,
    '1.2404.39.00',
    'Serviços de tratamento e eliminação de resíduos não perigosos não classificados em subposições anteriores',
    'Serviços de tratamento e eliminação de resíduos'
); -- 1.2404.39.00 (normalized: 124043900)

INSERT INTO lbr_nbs (
    lbr_nbs_id,
    lbr_nbs_uu,
    ad_client_id,
    ad_org_id,
    isactive,
    created,
    createdby,
    updated,
    updatedby,
    value,
    name,
    description
) VALUES (
    11138,
    'fdcf1868-b1a5-4f4e-9979-5d3c3cbe4132',
    0,
    0,
    'Y',
    NOW(),
    100,
    NOW(),
    100,
    '1.2405',
    'Serviços de remediação e contenção de contaminantes',
    ''
); -- 1.2405 (normalized: 12405)

INSERT INTO lbr_nbs (
    lbr_nbs_id,
    lbr_nbs_uu,
    ad_client_id,
    ad_org_id,
    isactive,
    created,
    createdby,
    updated,
    updatedby,
    value,
    name,
    description
) VALUES (
    11139,
    '985c63b3-0556-41e1-8a4a-5d185913adde',
    0,
    0,
    'Y',
    NOW(),
    100,
    NOW(),
    100,
    '1.2405.1',
    'Serviços de remediação e limpeza de áreas contaminadas',
    'Serviços de remediação e contenção de contaminantes'
); -- 1.2405.1 (normalized: 124051)

INSERT INTO lbr_nbs (
    lbr_nbs_id,
    lbr_nbs_uu,
    ad_client_id,
    ad_org_id,
    isactive,
    created,
    createdby,
    updated,
    updatedby,
    value,
    name,
    description
) VALUES (
    11140,
    'cbf026ad-6096-4a94-8569-d4d625a9eda8',
    0,
    0,
    'Y',
    NOW(),
    100,
    NOW(),
    100,
    '1.2405.11.00',
    'Serviços de remediação e limpeza do ar',
    'Serviços de remediação e contenção de contaminantes'
); -- 1.2405.11.00 (normalized: 124051100)

INSERT INTO lbr_nbs (
    lbr_nbs_id,
    lbr_nbs_uu,
    ad_client_id,
    ad_org_id,
    isactive,
    created,
    createdby,
    updated,
    updatedby,
    value,
    name,
    description
) VALUES (
    11141,
    'a54c693a-fc66-4c88-bfdf-dfd22147ed43',
    0,
    0,
    'Y',
    NOW(),
    100,
    NOW(),
    100,
    '1.2405.12.00',
    'Serviços de remediação e limpeza de águas de superfície',
    'Serviços de remediação e contenção de contaminantes'
); -- 1.2405.12.00 (normalized: 124051200)

INSERT INTO lbr_nbs (
    lbr_nbs_id,
    lbr_nbs_uu,
    ad_client_id,
    ad_org_id,
    isactive,
    created,
    createdby,
    updated,
    updatedby,
    value,
    name,
    description
) VALUES (
    11142,
    '53c9f84f-5edd-4a16-8976-dd7e24772591',
    0,
    0,
    'Y',
    NOW(),
    100,
    NOW(),
    100,
    '1.2405.13.00',
    'Serviços de remediação e limpeza do solo e de águas subterrâneas',
    'Serviços de remediação e contenção de contaminantes'
); -- 1.2405.13.00 (normalized: 124051300)

INSERT INTO lbr_nbs (
    lbr_nbs_id,
    lbr_nbs_uu,
    ad_client_id,
    ad_org_id,
    isactive,
    created,
    createdby,
    updated,
    updatedby,
    value,
    name,
    description
) VALUES (
    11143,
    '44984625-8011-4354-8f1a-495298e4d9af',
    0,
    0,
    'Y',
    NOW(),
    100,
    NOW(),
    100,
    '1.2405.14.00',
    'Serviços de remediação em edificações',
    'Serviços de remediação e contenção de contaminantes'
); -- 1.2405.14.00 (normalized: 124051400)

INSERT INTO lbr_nbs (
    lbr_nbs_id,
    lbr_nbs_uu,
    ad_client_id,
    ad_org_id,
    isactive,
    created,
    createdby,
    updated,
    updatedby,
    value,
    name,
    description
) VALUES (
    11144,
    '1ebf0035-2f59-4d65-8182-c1ee8196be38',
    0,
    0,
    'Y',
    NOW(),
    100,
    NOW(),
    100,
    '1.2405.20.00',
    'Serviços de contenção, controle e monitoramento de áreas contaminadas',
    'Serviços de remediação e contenção de contaminantes'
); -- 1.2405.20.00 (normalized: 124052000)

INSERT INTO lbr_nbs (
    lbr_nbs_id,
    lbr_nbs_uu,
    ad_client_id,
    ad_org_id,
    isactive,
    created,
    createdby,
    updated,
    updatedby,
    value,
    name,
    description
) VALUES (
    11145,
    'f80d41d0-b158-4952-8f99-141da242bc7a',
    0,
    0,
    'Y',
    NOW(),
    100,
    NOW(),
    100,
    '1.2405.90.00',
    'Serviços de remediação não classificados em subposições anteriores',
    'Serviços de remediação e contenção de contaminantes'
); -- 1.2405.90.00 (normalized: 124059000)

INSERT INTO lbr_nbs (
    lbr_nbs_id,
    lbr_nbs_uu,
    ad_client_id,
    ad_org_id,
    isactive,
    created,
    createdby,
    updated,
    updatedby,
    value,
    name,
    description
) VALUES (
    11146,
    'a4efc4d6-0b2f-4f0e-867d-5e22b843a84c',
    0,
    0,
    'Y',
    NOW(),
    100,
    NOW(),
    100,
    '1.2406',
    'Serviços de limpeza urbana e similares',
    ''
); -- 1.2406 (normalized: 12406)

INSERT INTO lbr_nbs (
    lbr_nbs_id,
    lbr_nbs_uu,
    ad_client_id,
    ad_org_id,
    isactive,
    created,
    createdby,
    updated,
    updatedby,
    value,
    name,
    description
) VALUES (
    11147,
    'af1c5cd4-d74e-49e4-a5e5-8ab36790d745',
    0,
    0,
    'Y',
    NOW(),
    100,
    NOW(),
    100,
    '1.2406.10.00',
    'Serviços de varrição de vias e áreas públicas',
    'Serviços de limpeza urbana e similares'
); -- 1.2406.10.00 (normalized: 124061000)

INSERT INTO lbr_nbs (
    lbr_nbs_id,
    lbr_nbs_uu,
    ad_client_id,
    ad_org_id,
    isactive,
    created,
    createdby,
    updated,
    updatedby,
    value,
    name,
    description
) VALUES (
    11148,
    '341a25e2-d3ab-4d4d-912b-bac2b571a849',
    0,
    0,
    'Y',
    NOW(),
    100,
    NOW(),
    100,
    '1.2406.90.00',
    'Serviços de limpeza urbana e similares não classificados em subposições anteriores',
    'Serviços de limpeza urbana e similares'
); -- 1.2406.90.00 (normalized: 124069000)

INSERT INTO lbr_nbs (
    lbr_nbs_id,
    lbr_nbs_uu,
    ad_client_id,
    ad_org_id,
    isactive,
    created,
    createdby,
    updated,
    updatedby,
    value,
    name,
    description
) VALUES (
    11149,
    '20d6b3e4-6489-4959-b06a-66aa975ce627',
    0,
    0,
    'Y',
    NOW(),
    100,
    NOW(),
    100,
    '1.2407.00.00',
    'Serviços de proteção ambiental não classificados em posições anteriores',
    'Serviços de limpeza urbana e similares'
); -- 1.2407.00.00 (normalized: 124070000)

INSERT INTO lbr_nbs (
    lbr_nbs_id,
    lbr_nbs_uu,
    ad_client_id,
    ad_org_id,
    isactive,
    created,
    createdby,
    updated,
    updatedby,
    value,
    name,
    description
) VALUES (
    11150,
    '59f35c22-b019-4585-9fb4-3f1a486e4f73',
    0,
    0,
    'Y',
    NOW(),
    100,
    NOW(),
    100,
    '1.2501',
    'Serviços de produção audiovisual, de apoio e relacionados',
    ''
); -- 1.2501 (normalized: 12501)

INSERT INTO lbr_nbs (
    lbr_nbs_id,
    lbr_nbs_uu,
    ad_client_id,
    ad_org_id,
    isactive,
    created,
    createdby,
    updated,
    updatedby,
    value,
    name,
    description
) VALUES (
    11151,
    '6f6c000a-b709-46b5-b8a6-95747063516d',
    0,
    0,
    'Y',
    NOW(),
    100,
    NOW(),
    100,
    '1.2501.1',
    'Serviços de gravação de som',
    'Serviços de produção audiovisual, de apoio e relacionados'
); -- 1.2501.1 (normalized: 125011)

INSERT INTO lbr_nbs (
    lbr_nbs_id,
    lbr_nbs_uu,
    ad_client_id,
    ad_org_id,
    isactive,
    created,
    createdby,
    updated,
    updatedby,
    value,
    name,
    description
) VALUES (
    11152,
    'f1a3f60f-608c-4cc3-b982-3b00bca37029',
    0,
    0,
    'Y',
    NOW(),
    100,
    NOW(),
    100,
    '1.2501.11.00',
    'Serviços de gravação de som em estúdio',
    'Serviços de produção audiovisual, de apoio e relacionados'
); -- 1.2501.11.00 (normalized: 125011100)

INSERT INTO lbr_nbs (
    lbr_nbs_id,
    lbr_nbs_uu,
    ad_client_id,
    ad_org_id,
    isactive,
    created,
    createdby,
    updated,
    updatedby,
    value,
    name,
    description
) VALUES (
    11153,
    'd1e33052-e68e-42fc-b0ee-362ec3f8af37',
    0,
    0,
    'Y',
    NOW(),
    100,
    NOW(),
    100,
    '1.2501.12.00',
    'Serviços de gravação de som ao vivo',
    'Serviços de produção audiovisual, de apoio e relacionados'
); -- 1.2501.12.00 (normalized: 125011200)

INSERT INTO lbr_nbs (
    lbr_nbs_id,
    lbr_nbs_uu,
    ad_client_id,
    ad_org_id,
    isactive,
    created,
    createdby,
    updated,
    updatedby,
    value,
    name,
    description
) VALUES (
    11154,
    'af69e3fb-876e-4e32-8991-552fd65ae73f',
    0,
    0,
    'Y',
    NOW(),
    100,
    NOW(),
    100,
    '1.2501.2',
    'Serviços de produção de programas de rádio e televisão, videoteipes e filmes',
    'Serviços de produção audiovisual, de apoio e relacionados'
); -- 1.2501.2 (normalized: 125012)

INSERT INTO lbr_nbs (
    lbr_nbs_id,
    lbr_nbs_uu,
    ad_client_id,
    ad_org_id,
    isactive,
    created,
    createdby,
    updated,
    updatedby,
    value,
    name,
    description
) VALUES (
    11155,
    'c8b85ed0-ec85-49c7-b2e7-5de941df03ac',
    0,
    0,
    'Y',
    NOW(),
    100,
    NOW(),
    100,
    '1.2501.21.00',
    'Serviços de produção de programas de televisão, videoteipes e filmes',
    'Serviços de produção audiovisual, de apoio e relacionados'
); -- 1.2501.21.00 (normalized: 125012100)

INSERT INTO lbr_nbs (
    lbr_nbs_id,
    lbr_nbs_uu,
    ad_client_id,
    ad_org_id,
    isactive,
    created,
    createdby,
    updated,
    updatedby,
    value,
    name,
    description
) VALUES (
    11156,
    '08671acd-1b2a-411b-a5ee-cbd9b4c9a794',
    0,
    0,
    'Y',
    NOW(),
    100,
    NOW(),
    100,
    '1.2501.22.00',
    'Serviços de produção de programas de rádio',
    'Serviços de produção audiovisual, de apoio e relacionados'
); -- 1.2501.22.00 (normalized: 125012200)

INSERT INTO lbr_nbs (
    lbr_nbs_id,
    lbr_nbs_uu,
    ad_client_id,
    ad_org_id,
    isactive,
    created,
    createdby,
    updated,
    updatedby,
    value,
    name,
    description
) VALUES (
    11157,
    'b22a36cf-6b6c-4564-b131-03afb9aae059',
    0,
    0,
    'Y',
    NOW(),
    100,
    NOW(),
    100,
    '1.2501.3',
    'Serviços de pós-produção de obras audiovisuais',
    'Serviços de produção audiovisual, de apoio e relacionados'
); -- 1.2501.3 (normalized: 125013)

INSERT INTO lbr_nbs (
    lbr_nbs_id,
    lbr_nbs_uu,
    ad_client_id,
    ad_org_id,
    isactive,
    created,
    createdby,
    updated,
    updatedby,
    value,
    name,
    description
) VALUES (
    11158,
    'd2eaf2da-3463-4fb8-af99-c45a81145092',
    0,
    0,
    'Y',
    NOW(),
    100,
    NOW(),
    100,
    '1.2501.31.00',
    'Serviços de edição de obras audiovisuais',
    'Serviços de produção audiovisual, de apoio e relacionados'
); -- 1.2501.31.00 (normalized: 125013100)

INSERT INTO lbr_nbs (
    lbr_nbs_id,
    lbr_nbs_uu,
    ad_client_id,
    ad_org_id,
    isactive,
    created,
    createdby,
    updated,
    updatedby,
    value,
    name,
    description
) VALUES (
    11159,
    '5fccf55b-0615-4e2a-a994-786d5ac10d6c',
    0,
    0,
    'Y',
    NOW(),
    100,
    NOW(),
    100,
    '1.2501.32.00',
    'Serviços de duplicação e transferência de obras audiovisuais',
    'Serviços de produção audiovisual, de apoio e relacionados'
); -- 1.2501.32.00 (normalized: 125013200)

INSERT INTO lbr_nbs (
    lbr_nbs_id,
    lbr_nbs_uu,
    ad_client_id,
    ad_org_id,
    isactive,
    created,
    createdby,
    updated,
    updatedby,
    value,
    name,
    description
) VALUES (
    11160,
    '98aaee13-da3b-460c-9ff9-028ed04acbed',
    0,
    0,
    'Y',
    NOW(),
    100,
    NOW(),
    100,
    '1.2501.33.00',
    'Serviços de correção de cor e restauração digital de obras audiovisuais',
    'Serviços de produção audiovisual, de apoio e relacionados'
); -- 1.2501.33.00 (normalized: 125013300)

INSERT INTO lbr_nbs (
    lbr_nbs_id,
    lbr_nbs_uu,
    ad_client_id,
    ad_org_id,
    isactive,
    created,
    createdby,
    updated,
    updatedby,
    value,
    name,
    description
) VALUES (
    11161,
    '6062da7a-a952-4766-a9f6-578d88f1a68a',
    0,
    0,
    'Y',
    NOW(),
    100,
    NOW(),
    100,
    '1.2501.34.00',
    'Serviços de efeitos visuais em obras audiovisuais',
    'Serviços de produção audiovisual, de apoio e relacionados'
); -- 1.2501.34.00 (normalized: 125013400)

INSERT INTO lbr_nbs (
    lbr_nbs_id,
    lbr_nbs_uu,
    ad_client_id,
    ad_org_id,
    isactive,
    created,
    createdby,
    updated,
    updatedby,
    value,
    name,
    description
) VALUES (
    11162,
    '07add7e9-52b2-41f8-98a1-69cf1906cb0e',
    0,
    0,
    'Y',
    NOW(),
    100,
    NOW(),
    100,
    '1.2501.35.00',
    'Serviços de animação',
    'Serviços de produção audiovisual, de apoio e relacionados'
); -- 1.2501.35.00 (normalized: 125013500)

INSERT INTO lbr_nbs (
    lbr_nbs_id,
    lbr_nbs_uu,
    ad_client_id,
    ad_org_id,
    isactive,
    created,
    createdby,
    updated,
    updatedby,
    value,
    name,
    description
) VALUES (
    11163,
    '0d571e58-c184-4bf0-be67-3a832e11e819',
    0,
    0,
    'Y',
    NOW(),
    100,
    NOW(),
    100,
    '1.2501.36.00',
    'Serviços de legendas, títulos e dublagem em obras audiovisuais',
    'Serviços de produção audiovisual, de apoio e relacionados'
); -- 1.2501.36.00 (normalized: 125013600)

INSERT INTO lbr_nbs (
    lbr_nbs_id,
    lbr_nbs_uu,
    ad_client_id,
    ad_org_id,
    isactive,
    created,
    createdby,
    updated,
    updatedby,
    value,
    name,
    description
) VALUES (
    11164,
    '9725228b-9aea-4fbc-8830-807ba42348c5',
    0,
    0,
    'Y',
    NOW(),
    100,
    NOW(),
    100,
    '1.2501.37.00',
    'Serviços de projeto e edição de som em obras audiovisuais',
    'Serviços de produção audiovisual, de apoio e relacionados'
); -- 1.2501.37.00 (normalized: 125013700)

INSERT INTO lbr_nbs (
    lbr_nbs_id,
    lbr_nbs_uu,
    ad_client_id,
    ad_org_id,
    isactive,
    created,
    createdby,
    updated,
    updatedby,
    value,
    name,
    description
) VALUES (
    11165,
    '32c330d5-ed2a-42e8-8d36-9b85d2152d8d',
    0,
    0,
    'Y',
    NOW(),
    100,
    NOW(),
    100,
    '1.2501.39.00',
    'Serviços de pós-produção de obras audiovisuais não classificados em subposições anteriores',
    'Serviços de produção audiovisual, de apoio e relacionados'
); -- 1.2501.39.00 (normalized: 125013900)

INSERT INTO lbr_nbs (
    lbr_nbs_id,
    lbr_nbs_uu,
    ad_client_id,
    ad_org_id,
    isactive,
    created,
    createdby,
    updated,
    updatedby,
    value,
    name,
    description
) VALUES (
    11166,
    '1a2c340c-177d-44f3-81a8-7a8afa13d934',
    0,
    0,
    'Y',
    NOW(),
    100,
    NOW(),
    100,
    '1.2501.40.00',
    'Serviços de agenciamento para a comercialização de obras audiovisuais',
    'Serviços de produção audiovisual, de apoio e relacionados'
); -- 1.2501.40.00 (normalized: 125014000)

INSERT INTO lbr_nbs (
    lbr_nbs_id,
    lbr_nbs_uu,
    ad_client_id,
    ad_org_id,
    isactive,
    created,
    createdby,
    updated,
    updatedby,
    value,
    name,
    description
) VALUES (
    11167,
    '68314ee3-4d4c-4eb9-9c86-9de0ec007de3',
    0,
    0,
    'Y',
    NOW(),
    100,
    NOW(),
    100,
    '1.2501.50.00',
    'Serviços de projeção de filmes',
    'Serviços de produção audiovisual, de apoio e relacionados'
); -- 1.2501.50.00 (normalized: 125015000)

INSERT INTO lbr_nbs (
    lbr_nbs_id,
    lbr_nbs_uu,
    ad_client_id,
    ad_org_id,
    isactive,
    created,
    createdby,
    updated,
    updatedby,
    value,
    name,
    description
) VALUES (
    11168,
    '42aec630-4ea3-4a7d-832b-5b8b2408c36d',
    0,
    0,
    'Y',
    NOW(),
    100,
    NOW(),
    100,
    '1.2501.90.00',
    'Serviços de produção audiovisual, de apoio e relacionados não classificados em subposições anteriores',
    'Serviços de produção audiovisual, de apoio e relacionados'
); -- 1.2501.90.00 (normalized: 125019000)

INSERT INTO lbr_nbs (
    lbr_nbs_id,
    lbr_nbs_uu,
    ad_client_id,
    ad_org_id,
    isactive,
    created,
    createdby,
    updated,
    updatedby,
    value,
    name,
    description
) VALUES (
    11169,
    '29c18baa-0288-43ca-9fdd-746d3429d9c2',
    0,
    0,
    'Y',
    NOW(),
    100,
    NOW(),
    100,
    '1.2502',
    'Serviços de apresentação e promoção de atuações artísticas e outros serviços de entretenimento ao vivo',
    ''
); -- 1.2502 (normalized: 12502)

INSERT INTO lbr_nbs (
    lbr_nbs_id,
    lbr_nbs_uu,
    ad_client_id,
    ad_org_id,
    isactive,
    created,
    createdby,
    updated,
    updatedby,
    value,
    name,
    description
) VALUES (
    11170,
    '1096e572-587f-44f0-bb9d-c050b7d350d1',
    0,
    0,
    'Y',
    NOW(),
    100,
    NOW(),
    100,
    '1.2502.10.00',
    'Serviços de organização e promoção de atuações artísticas ao vivo',
    'Serviços de apresentação e promoção de atuações artísticas e outros serviços de entretenimento ao vivo'
); -- 1.2502.10.00 (normalized: 125021000)

INSERT INTO lbr_nbs (
    lbr_nbs_id,
    lbr_nbs_uu,
    ad_client_id,
    ad_org_id,
    isactive,
    created,
    createdby,
    updated,
    updatedby,
    value,
    name,
    description
) VALUES (
    11171,
    '2e3dc186-417b-47af-8931-05c63d30828f',
    0,
    0,
    'Y',
    NOW(),
    100,
    NOW(),
    100,
    '1.2502.20.00',
    'Serviços de produção e apresentação de atuações artísticas ao vivo',
    'Serviços de apresentação e promoção de atuações artísticas e outros serviços de entretenimento ao vivo'
); -- 1.2502.20.00 (normalized: 125022000)

INSERT INTO lbr_nbs (
    lbr_nbs_id,
    lbr_nbs_uu,
    ad_client_id,
    ad_org_id,
    isactive,
    created,
    createdby,
    updated,
    updatedby,
    value,
    name,
    description
) VALUES (
    11172,
    '6a17c07f-aa54-40e0-80dd-ea1ec3f566a5',
    0,
    0,
    'Y',
    NOW(),
    100,
    NOW(),
    100,
    '1.2502.30.00',
    'Serviços de apoio para atuações artísticas ao vivo',
    'Serviços de apresentação e promoção de atuações artísticas e outros serviços de entretenimento ao vivo'
); -- 1.2502.30.00 (normalized: 125023000)

INSERT INTO lbr_nbs (
    lbr_nbs_id,
    lbr_nbs_uu,
    ad_client_id,
    ad_org_id,
    isactive,
    created,
    createdby,
    updated,
    updatedby,
    value,
    name,
    description
) VALUES (
    11173,
    '5df42cbd-8b79-4f5d-8549-075c50cd199a',
    0,
    0,
    'Y',
    NOW(),
    100,
    NOW(),
    100,
    '1.2502.90.00',
    'Serviços de apresentação e promoção de atuações artísticas e outros serviços de entretenimento ao vivo não classificados em subposições anteriores',
    'Serviços de apresentação e promoção de atuações artísticas e outros serviços de entretenimento ao vivo'
); -- 1.2502.90.00 (normalized: 125029000)

INSERT INTO lbr_nbs (
    lbr_nbs_id,
    lbr_nbs_uu,
    ad_client_id,
    ad_org_id,
    isactive,
    created,
    createdby,
    updated,
    updatedby,
    value,
    name,
    description
) VALUES (
    11174,
    '8cb1c922-6bca-4e1d-b10d-d11f15bb18f5',
    0,
    0,
    'Y',
    NOW(),
    100,
    NOW(),
    100,
    '1.2503',
    'Serviços de atuação artística e outros serviços artísticos',
    ''
); -- 1.2503 (normalized: 12503)

INSERT INTO lbr_nbs (
    lbr_nbs_id,
    lbr_nbs_uu,
    ad_client_id,
    ad_org_id,
    isactive,
    created,
    createdby,
    updated,
    updatedby,
    value,
    name,
    description
) VALUES (
    11175,
    '4540f1de-0cb4-4cc0-8c1e-2d2bbbe83cce',
    0,
    0,
    'Y',
    NOW(),
    100,
    NOW(),
    100,
    '1.2503.10.00',
    'Serviços de atuação artística',
    'Serviços de atuação artística e outros serviços artísticos'
); -- 1.2503.10.00 (normalized: 125031000)

INSERT INTO lbr_nbs (
    lbr_nbs_id,
    lbr_nbs_uu,
    ad_client_id,
    ad_org_id,
    isactive,
    created,
    createdby,
    updated,
    updatedby,
    value,
    name,
    description
) VALUES (
    11176,
    '5d7337d5-47b8-4f5d-95db-177c2f9e1228',
    0,
    0,
    'Y',
    NOW(),
    100,
    NOW(),
    100,
    '1.2503.20.00',
    'Serviços de autores, compositores, escultores, pintores e outros artistas, exceto os de atuação artística',
    'Serviços de atuação artística e outros serviços artísticos'
); -- 1.2503.20.00 (normalized: 125032000)

INSERT INTO lbr_nbs (
    lbr_nbs_id,
    lbr_nbs_uu,
    ad_client_id,
    ad_org_id,
    isactive,
    created,
    createdby,
    updated,
    updatedby,
    value,
    name,
    description
) VALUES (
    11177,
    'd0fea001-5f10-4afb-83bd-35004a2fd236',
    0,
    0,
    'Y',
    NOW(),
    100,
    NOW(),
    100,
    '1.2504',
    'Serviços de museus e de preservação e serviços de reservas botânica, zoológica e natural',
    ''
); -- 1.2504 (normalized: 12504)

INSERT INTO lbr_nbs (
    lbr_nbs_id,
    lbr_nbs_uu,
    ad_client_id,
    ad_org_id,
    isactive,
    created,
    createdby,
    updated,
    updatedby,
    value,
    name,
    description
) VALUES (
    11178,
    '43b7f5e4-d320-4ed0-9fce-cc59cc01ce51',
    0,
    0,
    'Y',
    NOW(),
    100,
    NOW(),
    100,
    '1.2504.1',
    'Serviços de museus e de preservação de locais e construções históricas',
    'Serviços de museus e de preservação e serviços de reservas botânica, zoológica e natural'
); -- 1.2504.1 (normalized: 125041)

INSERT INTO lbr_nbs (
    lbr_nbs_id,
    lbr_nbs_uu,
    ad_client_id,
    ad_org_id,
    isactive,
    created,
    createdby,
    updated,
    updatedby,
    value,
    name,
    description
) VALUES (
    11179,
    'd2d530c9-fe2f-466f-8333-791dbb368776',
    0,
    0,
    'Y',
    NOW(),
    100,
    NOW(),
    100,
    '1.2504.11.00',
    'Serviços de museus',
    'Serviços de museus e de preservação e serviços de reservas botânica, zoológica e natural'
); -- 1.2504.11.00 (normalized: 125041100)

INSERT INTO lbr_nbs (
    lbr_nbs_id,
    lbr_nbs_uu,
    ad_client_id,
    ad_org_id,
    isactive,
    created,
    createdby,
    updated,
    updatedby,
    value,
    name,
    description
) VALUES (
    11180,
    '6ffbdfdd-d918-4865-aef8-7ec3d4e0ee79',
    0,
    0,
    'Y',
    NOW(),
    100,
    NOW(),
    100,
    '1.2504.12.00',
    'Serviços de preservação e operação de locais e construções históricas',
    'Serviços de museus e de preservação e serviços de reservas botânica, zoológica e natural'
); -- 1.2504.12.00 (normalized: 125041200)

INSERT INTO lbr_nbs (
    lbr_nbs_id,
    lbr_nbs_uu,
    ad_client_id,
    ad_org_id,
    isactive,
    created,
    createdby,
    updated,
    updatedby,
    value,
    name,
    description
) VALUES (
    11181,
    '08b31608-872b-48ee-83fa-707740ca6b7b',
    0,
    0,
    'Y',
    NOW(),
    100,
    NOW(),
    100,
    '1.2504.2',
    'Serviços de reservas botânica, zoológica e natural',
    'Serviços de museus e de preservação e serviços de reservas botânica, zoológica e natural'
); -- 1.2504.2 (normalized: 125042)

INSERT INTO lbr_nbs (
    lbr_nbs_id,
    lbr_nbs_uu,
    ad_client_id,
    ad_org_id,
    isactive,
    created,
    createdby,
    updated,
    updatedby,
    value,
    name,
    description
) VALUES (
    11182,
    'ca4f248e-b466-475a-be61-4e3f4284410c',
    0,
    0,
    'Y',
    NOW(),
    100,
    NOW(),
    100,
    '1.2504.21.00',
    'Serviços de jardins botânico e zoológico',
    'Serviços de museus e de preservação e serviços de reservas botânica, zoológica e natural'
); -- 1.2504.21.00 (normalized: 125042100)

INSERT INTO lbr_nbs (
    lbr_nbs_id,
    lbr_nbs_uu,
    ad_client_id,
    ad_org_id,
    isactive,
    created,
    createdby,
    updated,
    updatedby,
    value,
    name,
    description
) VALUES (
    11183,
    '8dd0fad9-22c5-4c12-8099-df1bc95886e9',
    0,
    0,
    'Y',
    NOW(),
    100,
    NOW(),
    100,
    '1.2504.22.00',
    'Serviços de reserva natural, incluindo preservação de vida selvagem',
    'Serviços de museus e de preservação e serviços de reservas botânica, zoológica e natural'
); -- 1.2504.22.00 (normalized: 125042200)

INSERT INTO lbr_nbs (
    lbr_nbs_id,
    lbr_nbs_uu,
    ad_client_id,
    ad_org_id,
    isactive,
    created,
    createdby,
    updated,
    updatedby,
    value,
    name,
    description
) VALUES (
    11184,
    'd8a7d7e1-f4e1-4fb5-8d7f-0af8add2b093',
    0,
    0,
    'Y',
    NOW(),
    100,
    NOW(),
    100,
    '1.2505',
    'Serviços desportivos e recreacionais desportivos',
    ''
); -- 1.2505 (normalized: 12505)

INSERT INTO lbr_nbs (
    lbr_nbs_id,
    lbr_nbs_uu,
    ad_client_id,
    ad_org_id,
    isactive,
    created,
    createdby,
    updated,
    updatedby,
    value,
    name,
    description
) VALUES (
    11185,
    'fc81dd72-23e1-48d2-aeee-811e5540c946',
    0,
    0,
    'Y',
    NOW(),
    100,
    NOW(),
    100,
    '1.2505.10.00',
    'Serviços de organização e promoção de eventos desportivos e recreacionais desportivos',
    'Serviços desportivos e recreacionais desportivos'
); -- 1.2505.10.00 (normalized: 125051000)

INSERT INTO lbr_nbs (
    lbr_nbs_id,
    lbr_nbs_uu,
    ad_client_id,
    ad_org_id,
    isactive,
    created,
    createdby,
    updated,
    updatedby,
    value,
    name,
    description
) VALUES (
    11186,
    'f8c35951-c97e-4673-a476-fa3059538a20',
    0,
    0,
    'Y',
    NOW(),
    100,
    NOW(),
    100,
    '1.2505.20.00',
    'Serviços de clubes desportivos',
    'Serviços desportivos e recreacionais desportivos'
); -- 1.2505.20.00 (normalized: 125052000)

INSERT INTO lbr_nbs (
    lbr_nbs_id,
    lbr_nbs_uu,
    ad_client_id,
    ad_org_id,
    isactive,
    created,
    createdby,
    updated,
    updatedby,
    value,
    name,
    description
) VALUES (
    11187,
    '80fa1566-b183-47f0-b1ce-e44869609b56',
    0,
    0,
    'Y',
    NOW(),
    100,
    NOW(),
    100,
    '1.2505.90.00',
    'Serviços desportivos e recreacionais desportivos não classificados em subposições anteriores',
    'Serviços desportivos e recreacionais desportivos'
); -- 1.2505.90.00 (normalized: 125059000)

INSERT INTO lbr_nbs (
    lbr_nbs_id,
    lbr_nbs_uu,
    ad_client_id,
    ad_org_id,
    isactive,
    created,
    createdby,
    updated,
    updatedby,
    value,
    name,
    description
) VALUES (
    11188,
    'f353bb5b-3c78-4aba-989d-91bc713f1abe',
    0,
    0,
    'Y',
    NOW(),
    100,
    NOW(),
    100,
    '1.2506.00.00',
    'Serviços fornecidos por atletas e desportistas, por conta própria, e serviços de apoio relacionados com desportes e recreação desportiva',
    'Serviços desportivos e recreacionais desportivos'
); -- 1.2506.00.00 (normalized: 125060000)

INSERT INTO lbr_nbs (
    lbr_nbs_id,
    lbr_nbs_uu,
    ad_client_id,
    ad_org_id,
    isactive,
    created,
    createdby,
    updated,
    updatedby,
    value,
    name,
    description
) VALUES (
    11189,
    '4efbac67-16e6-4bb2-9683-795a454bb323',
    0,
    0,
    'Y',
    NOW(),
    100,
    NOW(),
    100,
    '1.2507',
    'Serviços de parques de diversão e atrações similares',
    ''
); -- 1.2507 (normalized: 12507)

INSERT INTO lbr_nbs (
    lbr_nbs_id,
    lbr_nbs_uu,
    ad_client_id,
    ad_org_id,
    isactive,
    created,
    createdby,
    updated,
    updatedby,
    value,
    name,
    description
) VALUES (
    11190,
    'b3a99cf5-031f-43be-9a0c-1569f650322f',
    0,
    0,
    'Y',
    NOW(),
    100,
    NOW(),
    100,
    '1.2507.10.00',
    'Serviços de parques temáticos de diversão',
    'Serviços de parques de diversão e atrações similares'
); -- 1.2507.10.00 (normalized: 125071000)

INSERT INTO lbr_nbs (
    lbr_nbs_id,
    lbr_nbs_uu,
    ad_client_id,
    ad_org_id,
    isactive,
    created,
    createdby,
    updated,
    updatedby,
    value,
    name,
    description
) VALUES (
    11191,
    '83187677-191b-4987-b880-daa2aef6f628',
    0,
    0,
    'Y',
    NOW(),
    100,
    NOW(),
    100,
    '1.2507.90.00',
    'Serviços de parques de diversão e atrações similares não classificados em subposições anteriores',
    'Serviços de parques de diversão e atrações similares'
); -- 1.2507.90.00 (normalized: 125079000)

INSERT INTO lbr_nbs (
    lbr_nbs_id,
    lbr_nbs_uu,
    ad_client_id,
    ad_org_id,
    isactive,
    created,
    createdby,
    updated,
    updatedby,
    value,
    name,
    description
) VALUES (
    11192,
    'e9e15ff8-ba74-404f-a720-f420f6156ee1',
    0,
    0,
    'Y',
    NOW(),
    100,
    NOW(),
    100,
    '1.2508.00.00',
    'Serviços recreativos, culturais e desportivos não classificados em posições anteriores',
    'Serviços de parques de diversão e atrações similares'
); -- 1.2508.00.00 (normalized: 125080000)

INSERT INTO lbr_nbs (
    lbr_nbs_id,
    lbr_nbs_uu,
    ad_client_id,
    ad_org_id,
    isactive,
    created,
    createdby,
    updated,
    updatedby,
    value,
    name,
    description
) VALUES (
    11193,
    'b20fd6e7-eae5-4e87-838b-0f200c5d9f07',
    0,
    0,
    'Y',
    NOW(),
    100,
    NOW(),
    100,
    '1.2601',
    'Serviços de lavanderia e tinturaria',
    ''
); -- 1.2601 (normalized: 12601)

INSERT INTO lbr_nbs (
    lbr_nbs_id,
    lbr_nbs_uu,
    ad_client_id,
    ad_org_id,
    isactive,
    created,
    createdby,
    updated,
    updatedby,
    value,
    name,
    description
) VALUES (
    11194,
    '885e6bf1-4cd1-49a8-a436-75b9c739d1a3',
    0,
    0,
    'Y',
    NOW(),
    100,
    NOW(),
    100,
    '1.2601.10.00',
    'Serviços de limpeza de têxteis, exceto quando realizados a seco',
    'Serviços de lavanderia e tinturaria'
); -- 1.2601.10.00 (normalized: 126011000)

INSERT INTO lbr_nbs (
    lbr_nbs_id,
    lbr_nbs_uu,
    ad_client_id,
    ad_org_id,
    isactive,
    created,
    createdby,
    updated,
    updatedby,
    value,
    name,
    description
) VALUES (
    11195,
    'e9acffe3-f7fd-4fcb-86d7-4a9986cda89f',
    0,
    0,
    'Y',
    NOW(),
    100,
    NOW(),
    100,
    '1.2601.20.00',
    'Serviços de limpeza a seco',
    'Serviços de lavanderia e tinturaria'
); -- 1.2601.20.00 (normalized: 126012000)

INSERT INTO lbr_nbs (
    lbr_nbs_id,
    lbr_nbs_uu,
    ad_client_id,
    ad_org_id,
    isactive,
    created,
    createdby,
    updated,
    updatedby,
    value,
    name,
    description
) VALUES (
    11196,
    'd41c41f2-791f-41ec-ae7f-698c15b14a5b',
    0,
    0,
    'Y',
    NOW(),
    100,
    NOW(),
    100,
    '1.2601.30.00',
    'Serviços de tinturaria',
    'Serviços de lavanderia e tinturaria'
); -- 1.2601.30.00 (normalized: 126013000)

INSERT INTO lbr_nbs (
    lbr_nbs_id,
    lbr_nbs_uu,
    ad_client_id,
    ad_org_id,
    isactive,
    created,
    createdby,
    updated,
    updatedby,
    value,
    name,
    description
) VALUES (
    11197,
    'a4411630-9786-496b-ae8f-1592815dd267',
    0,
    0,
    'Y',
    NOW(),
    100,
    NOW(),
    100,
    '1.2601.40.00',
    'Serviços de passadoria de roupas e outros artigos têxteis',
    'Serviços de lavanderia e tinturaria'
); -- 1.2601.40.00 (normalized: 126014000)

INSERT INTO lbr_nbs (
    lbr_nbs_id,
    lbr_nbs_uu,
    ad_client_id,
    ad_org_id,
    isactive,
    created,
    createdby,
    updated,
    updatedby,
    value,
    name,
    description
) VALUES (
    11198,
    '1acb14ff-fd88-4011-961d-e9fa9b3269e6',
    0,
    0,
    'Y',
    NOW(),
    100,
    NOW(),
    100,
    '1.2601.90.00',
    'Serviços de lavanderia não classificados em subposições anteriores',
    'Serviços de lavanderia e tinturaria'
); -- 1.2601.90.00 (normalized: 126019000)

INSERT INTO lbr_nbs (
    lbr_nbs_id,
    lbr_nbs_uu,
    ad_client_id,
    ad_org_id,
    isactive,
    created,
    createdby,
    updated,
    updatedby,
    value,
    name,
    description
) VALUES (
    11199,
    'cf600df5-8337-4ee1-b806-ac598eac3e5d',
    0,
    0,
    'Y',
    NOW(),
    100,
    NOW(),
    100,
    '1.2602',
    'Serviços de tratamento de beleza e bem-estar físico',
    ''
); -- 1.2602 (normalized: 12602)

INSERT INTO lbr_nbs (
    lbr_nbs_id,
    lbr_nbs_uu,
    ad_client_id,
    ad_org_id,
    isactive,
    created,
    createdby,
    updated,
    updatedby,
    value,
    name,
    description
) VALUES (
    11200,
    '5981f16e-1428-4be1-b41a-a3d128eae4d0',
    0,
    0,
    'Y',
    NOW(),
    100,
    NOW(),
    100,
    '1.2602.10.00',
    'Serviços de cabeleireiros e barbeiros',
    'Serviços de tratamento de beleza e bem-estar físico'
); -- 1.2602.10.00 (normalized: 126021000)

INSERT INTO lbr_nbs (
    lbr_nbs_id,
    lbr_nbs_uu,
    ad_client_id,
    ad_org_id,
    isactive,
    created,
    createdby,
    updated,
    updatedby,
    value,
    name,
    description
) VALUES (
    11201,
    '0cb3a487-3751-45ff-8610-85f19ceab1e4',
    0,
    0,
    'Y',
    NOW(),
    100,
    NOW(),
    100,
    '1.2602.20.00',
    'Serviços de manicure, pedicure e tratamento cosmético',
    'Serviços de tratamento de beleza e bem-estar físico'
); -- 1.2602.20.00 (normalized: 126022000)

INSERT INTO lbr_nbs (
    lbr_nbs_id,
    lbr_nbs_uu,
    ad_client_id,
    ad_org_id,
    isactive,
    created,
    createdby,
    updated,
    updatedby,
    value,
    name,
    description
) VALUES (
    11202,
    '98fd4bec-cdea-4489-84f5-0bfe38f170f3',
    0,
    0,
    'Y',
    NOW(),
    100,
    NOW(),
    100,
    '1.2602.30.00',
    'Serviços de bem-estar físico',
    'Serviços de tratamento de beleza e bem-estar físico'
); -- 1.2602.30.00 (normalized: 126023000)

INSERT INTO lbr_nbs (
    lbr_nbs_id,
    lbr_nbs_uu,
    ad_client_id,
    ad_org_id,
    isactive,
    created,
    createdby,
    updated,
    updatedby,
    value,
    name,
    description
) VALUES (
    11203,
    'b0fd3d96-fabf-4115-8e49-17e113efdeae',
    0,
    0,
    'Y',
    NOW(),
    100,
    NOW(),
    100,
    '1.2602.90.00',
    'Serviços de tratamento de beleza e bem-estar físico não classificados em subposições anteriores',
    'Serviços de tratamento de beleza e bem-estar físico'
); -- 1.2602.90.00 (normalized: 126029000)

INSERT INTO lbr_nbs (
    lbr_nbs_id,
    lbr_nbs_uu,
    ad_client_id,
    ad_org_id,
    isactive,
    created,
    createdby,
    updated,
    updatedby,
    value,
    name,
    description
) VALUES (
    11204,
    '4aa5bb8a-8f80-4bb7-8383-0f254245a793',
    0,
    0,
    'Y',
    NOW(),
    100,
    NOW(),
    100,
    '1.2603.00.00',
    'Serviços funerários, de cremação e de embalsamamento',
    'Serviços de tratamento de beleza e bem-estar físico'
); -- 1.2603.00.00 (normalized: 126030000)

INSERT INTO lbr_nbs (
    lbr_nbs_id,
    lbr_nbs_uu,
    ad_client_id,
    ad_org_id,
    isactive,
    created,
    createdby,
    updated,
    updatedby,
    value,
    name,
    description
) VALUES (
    11205,
    'faa88345-8c0d-400a-bb72-9198d6c6eabb',
    0,
    0,
    'Y',
    NOW(),
    100,
    NOW(),
    100,
    '1.2604.00.00',
    'Serviços de confecção de roupas e outros artigos têxteis',
    'Serviços de tratamento de beleza e bem-estar físico'
); -- 1.2604.00.00 (normalized: 126040000)

INSERT INTO lbr_nbs (
    lbr_nbs_id,
    lbr_nbs_uu,
    ad_client_id,
    ad_org_id,
    isactive,
    created,
    createdby,
    updated,
    updatedby,
    value,
    name,
    description
) VALUES (
    11206,
    '775fcbf8-75e7-4124-a335-98db2a817bbc',
    0,
    0,
    'Y',
    NOW(),
    100,
    NOW(),
    100,
    '1.2605.00.00',
    'Serviços domésticos',
    'Serviços de tratamento de beleza e bem-estar físico'
); -- 1.2605.00.00 (normalized: 126050000)

INSERT INTO lbr_nbs (
    lbr_nbs_id,
    lbr_nbs_uu,
    ad_client_id,
    ad_org_id,
    isactive,
    created,
    createdby,
    updated,
    updatedby,
    value,
    name,
    description
) VALUES (
    11207,
    '0275f9be-d586-4d25-bef8-2f349cb79fae',
    0,
    0,
    'Y',
    NOW(),
    100,
    NOW(),
    100,
    '1.2606.00.00',
    'Serviços pessoais não classificados em posições anteriores',
    'Serviços de tratamento de beleza e bem-estar físico'
); -- 1.2606.00.00 (normalized: 126060000)

-- Step 5: Restore references in M_Product
UPDATE m_product p SET
    lbr_nbs_id = n.lbr_nbs_id,
    updated = NOW(),
    updatedby = 100
FROM tmp_product_nbs tmp
INNER JOIN lbr_nbs n ON REPLACE(n.value, '.', '') = REPLACE(tmp.old_nbs_value, '.', '')
WHERE p.m_product_id = tmp.m_product_id
AND n.ad_client_id = 0;

-- Step 5: Restore references in LBR_NotaFiscalLine
UPDATE lbr_notafiscalline nfl SET
    lbr_nbs_id = n.lbr_nbs_id,
    updated = NOW(),
    updatedby = 100
FROM tmp_notafiscalline_nbs tmp
INNER JOIN lbr_nbs n ON REPLACE(n.value, '.', '') = REPLACE(tmp.old_nbs_value, '.', '')
WHERE nfl.lbr_notafiscalline_id = tmp.lbr_notafiscalline_id
AND n.ad_client_id = 0;

-- Step 6: Drop temporary tables
DROP TABLE IF EXISTS tmp_product_nbs;
DROP TABLE IF EXISTS tmp_notafiscalline_nbs;

-- Summary
SELECT
    'LBR_NBS' as table_name,
    COUNT(*) as total_records,
    COUNT(*) FILTER (WHERE isactive = 'Y') as active_records
FROM lbr_nbs
WHERE ad_client_id = 0
UNION ALL
SELECT
    'M_Product (with NBS)',
    COUNT(*),
    COUNT(*) FILTER (WHERE lbr_nbs_id IS NOT NULL)
FROM m_product
UNION ALL
SELECT
    'LBR_NotaFiscalLine (with NBS)',
    COUNT(*),
    COUNT(*) FILTER (WHERE lbr_nbs_id IS NOT NULL)
FROM lbr_notafiscalline;


-- 17 de dez de 2025 19:46:53 BRT
SELECT Register_Migration_Script ('202512191500_NBS_List.sql') FROM DUAL
;