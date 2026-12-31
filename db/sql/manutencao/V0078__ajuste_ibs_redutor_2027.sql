-- =====================================================
-- MIGRAÇÃO DE MANUTENÇÃO
-- Data: 2026-12-31
-- =====================================================

-- Ajusta as vigências do IBS e do redutor de compras governamentais para
-- 01/01/2027, conforme o Ato Conjunto RFB/CGIBS nº 29/2026, arts. 4º e 6º.
-- Também remove a alíquota padrão de CBS e faz a alíquota de referência passar
-- a ser 10,4% a partir de 01/01/2027.

-- *****************************************************************************************
-- ************** É OBRIGATÓRIO INCLUIR O REGISTRO NA TABELA VERSAO_BASE_DADO **************
-- *****************************************************************************************

INSERT INTO VERSAO_BASE_DADO (VRBD_DATA, VRBD_VERSAO_BASE_DADO, VRBD_DESCRICAO) VALUES
(
    datetime('2026-12-31'),
    'V0078',
    'Antecipar IBS UF/Município e redutor de compras governamentais para 01/01/2027, conforme arts. 4º e 6º do Ato nº 29/2026, e ajustar a CBS para referência de 10,4% sem alíquota própria.'
);

-- =====================================================
-- CBS — referência única de 10,4%
-- =====================================================

-- Excluir a alíquota própria/padrão de 10,4% da CBS.
DELETE FROM ALIQUOTA_PADRAO
WHERE  ALPA_VALOR = 10.4
  AND  ALPA_FORMA_APLICACAO = 'SUBSTITUICAO'
  AND  ALPA_INICIO_VIGENCIA = '2027-01-01'
  AND  ALPA_FIM_VIGENCIA = '2027-12-31';

-- Alterar a alíquota de referência da CBS de 10,5% para 10,4%.
UPDATE ALIQUOTA_REFERENCIA
SET    ALRE_VALOR = 10.4
WHERE  ALRE_TBTO_ID = 2
  AND  ALRE_VALOR = 10.5
  AND  ALRE_INICIO_VIGENCIA = '2027-01-01'
  AND  ALRE_FIM_VIGENCIA = '2027-12-31';

-- =====================================================
-- IBS — vigência a partir de 01/01/2027
-- =====================================================

-- Encerrar as referências antigas em 31/12/2026.
UPDATE ALIQUOTA_REFERENCIA
SET    ALRE_FIM_VIGENCIA = '2026-12-31'
WHERE  (
           (ALRE_TBTO_ID = 3 AND ALRE_VALOR = 0.10)
        OR (ALRE_TBTO_ID = 4 AND ALRE_VALOR = 0.00)
       )
  AND  ALRE_INICIO_VIGENCIA = '2026-01-01'
  AND  ALRE_FIM_VIGENCIA = '2027-02-28';

-- Antecipar as novas referências de IBS UF e Município para 01/01/2027.
UPDATE ALIQUOTA_REFERENCIA
SET    ALRE_INICIO_VIGENCIA = '2027-01-01'
WHERE  (
           (ALRE_TBTO_ID = 3 AND ALRE_VALOR = 0.05)
        OR (ALRE_TBTO_ID = 4 AND ALRE_VALOR = 0.05)
       )
  AND  ALRE_INICIO_VIGENCIA = '2027-03-01'
  AND  ALRE_FIM_VIGENCIA = '2027-12-31';

-- =====================================================
-- REDUTOR_COMPRA_GOVERNAMENTAL — vigência a partir de 01/01/2027
-- =====================================================

-- Encerrar a linha de 0,0% em 31/12/2026.
UPDATE REDUTOR_COMPRA_GOVERNAMENTAL
SET    RCGO_FIM_VIGENCIA = '2026-12-31'
WHERE  RCGO_VALOR = 0.0
  AND  RCGO_INICIO_VIGENCIA = '2026-01-01'
  AND  RCGO_FIM_VIGENCIA = '2027-02-28';

-- Antecipar a linha de 39,7% para 01/01/2027.
UPDATE REDUTOR_COMPRA_GOVERNAMENTAL
SET    RCGO_INICIO_VIGENCIA = '2027-01-01'
WHERE  RCGO_VALOR = 39.7
  AND  RCGO_INICIO_VIGENCIA = '2027-03-01'
  AND  RCGO_FIM_VIGENCIA = '2027-12-31';
