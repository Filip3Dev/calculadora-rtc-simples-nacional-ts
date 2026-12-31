-- =====================================================
-- MIGRAÇÃO DE MANUTENÇÃO
-- Data: 2026-12-30
-- =====================================================

-- *****************************************************************************************
-- ************** É OBRIGATÓRIO INCLUIR O REGISTRO NA TABELA VERSAO_BASE_DADO **************
-- *****************************************************************************************

INSERT INTO VERSAO_BASE_DADO (VRBD_DATA, VRBD_VERSAO_BASE_DADO, VRBD_DESCRICAO) VALUES
(
    datetime('2026-12-30'),
    'V0077',
    'Atualiza as alíquotas dos cClassTrib vinculados ao Art. 5º do Ato Conjunto RFB/CGIBS nº 29/2026 para 2027.'
);

-- Novas alíquotas de 01/01/2027 a 31/12/2027.
-- 010002 - Serviços financeiros: CBS 10,746%; IBS UF 0,052%; IBS Município 0,052%.
INSERT INTO ALIQUOTA_AD_VALOREM
    (AADV_ID, AADV_VALOR, AADV_TBTO_ID, AADV_INICIO_VIGENCIA, AADV_FIM_VIGENCIA, AADV_CLTR_ID)
VALUES
    (72, 10.746, 2, '2027-01-01', '2027-12-31', 6),
    (73,  0.052, 3, '2027-01-01', '2027-12-31', 6),
    (74,  0.052, 4, '2027-01-01', '2027-12-31', 6);

-- 010001 - Operações do FGTS: CBS 0,99%; IBS UF 0,005%; IBS Município 0,005%.
INSERT INTO ALIQUOTA_AD_VALOREM
    (AADV_ID, AADV_VALOR, AADV_TBTO_ID, AADV_INICIO_VIGENCIA, AADV_FIM_VIGENCIA, AADV_CLTR_ID)
VALUES
    (75, 0.990, 2, '2027-01-01', '2027-12-31', 5),
    (76, 0.005, 3, '2027-01-01', '2027-12-31', 5),
    (77, 0.005, 4, '2027-01-01', '2027-12-31', 5);

-- 221002 - Incorporação imobiliária - RET (Art. 461, I).
INSERT INTO ALIQUOTA_AD_VALOREM
    (AADV_ID, AADV_VALOR, AADV_TBTO_ID, AADV_INICIO_VIGENCIA, AADV_FIM_VIGENCIA, AADV_CLTR_ID)
VALUES
    (78, 2.060, 2, '2027-01-01', '2027-12-31', 187),
    (79, 0.010, 3, '2027-01-01', '2027-12-31', 187),
    (80, 0.010, 4, '2027-01-01', '2027-12-31', 187);

-- 221003 - Incorporação imobiliária - RET (Art. 461, II).
INSERT INTO ALIQUOTA_AD_VALOREM
    (AADV_ID, AADV_VALOR, AADV_TBTO_ID, AADV_INICIO_VIGENCIA, AADV_FIM_VIGENCIA, AADV_CLTR_ID)
VALUES
    (81, 0.524, 2, '2027-01-01', '2027-12-31', 188),
    (82, 0.003, 3, '2027-01-01', '2027-12-31', 188),
    (83, 0.003, 4, '2027-01-01', '2027-12-31', 188);

-- 221004 - Alienação de imóvel decorrente de parcelamento do solo.
INSERT INTO ALIQUOTA_AD_VALOREM
    (AADV_ID, AADV_VALOR, AADV_TBTO_ID, AADV_INICIO_VIGENCIA, AADV_FIM_VIGENCIA, AADV_CLTR_ID)
VALUES
    (84, 3.616, 2, '2027-01-01', '2027-12-31', 189),
    (85, 0.017, 3, '2027-01-01', '2027-12-31', 189),
    (86, 0.017, 4, '2027-01-01', '2027-12-31', 189);

-- 221001 - Locação, cessão onerosa ou arrendamento de bem imóvel.
INSERT INTO ALIQUOTA_AD_VALOREM
    (AADV_ID, AADV_VALOR, AADV_TBTO_ID, AADV_INICIO_VIGENCIA, AADV_FIM_VIGENCIA, AADV_CLTR_ID)
VALUES
    (87, 3.616, 2, '2027-01-01', '2027-12-31', 67),
    (88, 0.017, 3, '2027-01-01', '2027-12-31', 67),
    (89, 0.017, 4, '2027-01-01', '2027-12-31', 67);

-- Reativa os tratamentos dos cClassTrib imobiliários 221002, 221003 e 221004.
-- Eles haviam sido desabilitados quando não existiam alíquotas fixas vigentes.
UPDATE TRATAMENTO_TRIBUTARIO
SET    TRTR_IN_POSSUI_AJUSTE = 0
WHERE  TRTR_ID IN (34, 35, 36);
