-- Projeto Integrado UNIFEOB - Modelagem de Dados e BI
-- Banco de dados das vendas da NB Maquinas
-- Aluno: Mateus Goncalves Domingos

CREATE DATABASE IF NOT EXISTS nb_maquinas_db;
USE nb_maquinas_db;

-- apaga as tabelas se ja existirem (a fato primeiro, porque ela depende das outras)
DROP TABLE IF EXISTS fato_vendas;
DROP TABLE IF EXISTS dim_transporte;
DROP TABLE IF EXISTS dim_filial;
DROP TABLE IF EXISTS dim_produto;
DROP TABLE IF EXISTS dim_cliente;

-- ===== CRIANDO AS TABELAS =====

CREATE TABLE dim_cliente (
    id_cliente INT AUTO_INCREMENT PRIMARY KEY,
    razao_social VARCHAR(255) NOT NULL,
    municipio VARCHAR(100) NOT NULL,
    estado CHAR(2) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

CREATE TABLE dim_produto (
    codigo_produto VARCHAR(50) PRIMARY KEY,
    descricao_maquina VARCHAR(255) NOT NULL,
    valor_unitario DECIMAL(12, 2) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

CREATE TABLE dim_filial (
    id_filial INT PRIMARY KEY,
    local_filial VARCHAR(50) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

CREATE TABLE dim_transporte (
    id_transporte INT AUTO_INCREMENT PRIMARY KEY,
    tipo_frete CHAR(3) NOT NULL,  -- CIF ou FOB
    transportadora VARCHAR(255) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

CREATE TABLE fato_vendas (
    id_venda INT AUTO_INCREMENT PRIMARY KEY,
    numero_pedido INT NOT NULL,
    numero_item INT NOT NULL,
    ref_alt VARCHAR(50) NULL,
    data_prev_producao DATE NOT NULL,
    id_cliente INT NOT NULL,
    codigo_produto VARCHAR(50) NOT NULL,
    id_filial INT NOT NULL,
    id_transporte INT NOT NULL,
    quantidade INT NOT NULL,
    valor_unitario DECIMAL(12, 2) NOT NULL,
    valor_total DECIMAL(12, 2) NOT NULL,
    -- um pedido pode ter varios itens, mas o mesmo item nao pode repetir
    UNIQUE (numero_pedido, numero_item),
    FOREIGN KEY (id_cliente) REFERENCES dim_cliente(id_cliente),
    FOREIGN KEY (codigo_produto) REFERENCES dim_produto(codigo_produto),
    FOREIGN KEY (id_filial) REFERENCES dim_filial(id_filial),
    FOREIGN KEY (id_transporte) REFERENCES dim_transporte(id_transporte)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

-- ===== INSERINDO OS DADOS DA PLANILHA =====
-- primeiro as dimensoes, senao a fato da erro de chave estrangeira

INSERT INTO dim_cliente (id_cliente, razao_social, municipio, estado) VALUES
    (1,  'ERA COMERCIO DE PRODUTOS AGRICOLAS',          'PAULA CANDIDO',         'MG'),
    (2,  'RC MAQUINAS E IMPLEMENTOS',                   'SORRISO',               'MT'),
    (3,  'INTERIOR TRATORES LTDA',                      'JALES',                 'SP'),
    (4,  'J C SILVA CRUZ MAQUINAS AGRICOLAS',           'MANOEL RIBAS',          'PR'),
    (5,  'PRINCIPIO AGROPECUARIA E PARTICIPACOES',      'CAPINOPOLIS',           'MG'),
    (6,  'DJAN JOSE SILVA',                             'ELDORADO DOS CARAJAS',  'PA'),
    (7,  'PIONEIRA - COMERCIO DE MAQUINAS AGRICOLAS',   'FORTALEZA',             'CE'),
    (8,  'SISPLAN COMERCIO E DISTRIBUICAO DE MAQUINAS', 'GOIANIA',               'GO'),
    (9,  'FELIPE NOVAES DE MOURA LEITE',                'PARNARAMA',             'MA'),
    (10, 'MANJATO TRATORES LTDA',                       'SANTO AUGUSTO',         'RS'),
    (11, 'RAIZ MAQUINAS E IMPLEMENTOS AGRICOLAS',       'JUMIRIM',               'SP'),
    (12, 'ASSOCIACAO DOS PRODUTORES RURAIS',            'ANGICAL',               'BA'),
    (13, 'FABIO BORDIGNON',                             'MONTE ALEGRE DO PISCO', 'PI'),
    (14, 'AGRO TERRA VIVA MAQUINAS E IMPLEMENTOS',      'MAFRA',                 'SC'),
    (15, 'BEDA TRATORES LTDA ME',                       'PALMEIRA DOS INDIOS',   'AL'),
    (16, 'DA TERRA LTDA',                               'SAO JOAO DA BOA VISTA', 'SP'),
    (17, 'AGROPECAS LTDA',                              'TRES CORACOES',         'MG');

INSERT INTO dim_produto (codigo_produto, descricao_maquina, valor_unitario) VALUES
    ('01.105664MM',  'COLHEDORA JFC120 S3 HIDRAULICA CAIXA',         85000.00),
    ('01.114000MM',  'COLHEDORA JFC120AT SS HIDRAULICA CAIXA',       92000.00),
    ('01.602007MM',  'MISTURADOR VMN 6.0 H S/ DESENSILADOR',         48000.00),
    ('01.602108MM',  'MISTURADOR VMN 6.0 CISNE C/ ESTEIRA',          54000.00),
    ('01.603380MM',  'MISTURADOR VMN 8.5 PA/GC',                     68000.00),
    ('01.603500MM',  'COLHEDORA FTN1150',                           115000.00),
    ('01.603010MM',  'COLHEDORA FTN1600 540RPM',                    145000.00),
    ('01.603350MM',  'COLHEDORA FTN1000 POWER HIDRAULICA',          105000.00),
    ('01.126350MM',  'COLHEDORA JF1600AT S3 540RPM',                138000.00),
    ('01.602040MM',  'MISTURADOR VMN 2.0 G2 C/ DESENSILADOR',        38000.00),
    ('6800750MM',    'DISTRIBUIDOR MONODISCO SOFT 900',              18500.00),
    ('6800720MM',    'DISTRIBUIDOR MONODISCO SOFT 600',              14200.00),
    ('01.603511MM',  'COLHEDORA FTN2300 C/ BRACO 540RPM',           180000.00),
    ('01.601272MM',  'ENFARDADEIRA JF PRISMA 4000',                  62000.00),
    ('01.129001MM',  'SEGADEIRA DE DISCOS JF2100D',                  32000.00),
    ('AI0000108221', 'TRATOR XERION 5000 TRAC-STAGE IIIA C/ CABINE', 850000.00);

-- a coluna local_filial veio da planilha so com numero
INSERT INTO dim_filial (id_filial, local_filial) VALUES
    (0, '1'), (1, '5'), (2, '1'), (3, '2'), (4, '2'),
    (5, '1'), (6, '1'), (7, '1'), (8, '2'), (9, '2');

-- o id 2 ficou CIF com RETIRA, veio assim da planilha (perguntar pra empresa)
INSERT INTO dim_transporte (id_transporte, tipo_frete, transportadora) VALUES
    (1, 'CIF', 'INFORMAR TRANSPORTADORA'),
    (2, 'CIF', 'RETIRA'),
    (3, 'FOB', 'RETIRA'),
    (4, 'CIF', 'AGG TRANSPORTES DE IMPLEMENTOS LTDA EPP');

INSERT INTO fato_vendas (numero_pedido, numero_item, ref_alt, data_prev_producao, id_cliente,
                         codigo_produto, id_filial, id_transporte, quantidade, valor_unitario, valor_total) VALUES
    (539949,  2, NULL,           '2026-11-23',  1, '01.105664MM',  1, 1, 10,  85000.00, 850000.00),
    (539949,  4, NULL,           '2026-11-23',  1, '01.114000MM',  1, 1,  2,  92000.00, 184000.00),
    (563045,  2, 'ALT000001842', '2026-11-24',  2, '01.602007MM',  1, 2,  2,  48000.00,  96000.00),
    (563045,  4, 'ALT000001842', '2026-11-24',  2, '01.602108MM',  1, 2,  2,  54000.00, 108000.00),
    (563045,  6, 'ALT000001842', '2026-11-24',  2, '01.603380MM',  1, 2,  1,  68000.00,  68000.00),
    (563045,  8, 'ALT000001842', '2026-11-24',  2, '01.603500MM',  1, 2,  1, 115000.00, 115000.00),
    (563045, 10, 'ALT000001842', '2026-11-24',  2, '01.603010MM',  1, 2,  1, 145000.00, 145000.00),
    (540030,  2, NULL,           '2026-11-24',  3, '01.114000MM',  1, 3,  1,  92000.00,  92000.00),
    (563108,  1, 'ALT000002020', '2026-11-25',  4, '01.603350MM',  1, 1,  1, 105000.00, 105000.00),
    (546801,  2, NULL,           '2026-11-27',  5, '01.126350MM',  1, 2,  1, 138000.00, 138000.00),
    (228088,  1, 'ALT000001367', '2026-11-30',  6, '01.602040MM',  3, 1,  1,  38000.00,  38000.00),
    (229883,  1, 'ALT000002283', '2026-11-30',  7, '6800750MM',    4, 1,  4,  18500.00,  74000.00),
    (229883,  2, 'ALT000002283', '2026-11-30',  7, '6800720MM',    4, 1,  1,  14200.00,  14200.00),
    (537286,  4, NULL,           '2026-11-30',  8, '01.114000MM',  6, 4,  4,  92000.00, 368000.00),
    (562993,  2, 'ALT000001660', '2026-11-30',  9, '01.603511MM',  7, 1,  1, 180000.00, 180000.00),
    (228440,  2, NULL,           '2026-12-01', 10, '01.601272MM',  8, 1,  1,  62000.00,  62000.00),
    (229049,  2, NULL,           '2026-12-01', 11, '01.129001MM',  9, 3,  1,  32000.00,  32000.00),
    (538774,  2, NULL,           '2026-12-01', 12, '01.114000MM',  0, 4,  1,  92000.00,  92000.00),
    (541764,  1, NULL,           '2026-12-01', 13, 'AI0000108221', 1, 1,  1, 850000.00, 850000.00),
    (542355,  2, NULL,           '2026-12-01', 14, '01.114000MM',  2, 1,  1,  92000.00,  92000.00),
    (544172,  2, NULL,           '2026-12-01', 15, '01.114000MM',  3, 2,  1,  92000.00,  92000.00),
    (545382,  1, NULL,           '2026-12-01', 16, '01.114000MM',  4, 3,  3,  92000.00, 276000.00),
    (563068,  2, 'ALT000001900', '2026-12-01', 17, '01.603350MM',  5, 3,  5, 105000.00, 525000.00);

-- ===== CONSULTAS =====

-- conferir com a planilha: tem que dar 23 itens, 17 pedidos, 47 unidades e 4596200.00
SELECT COUNT(*) AS itens,
       COUNT(DISTINCT numero_pedido) AS pedidos,
       SUM(quantidade) AS unidades,
       SUM(valor_total) AS total
FROM fato_vendas;

-- faturamento por produto
SELECT p.descricao_maquina,
       SUM(f.quantidade) AS unidades,
       SUM(f.valor_total) AS faturamento
FROM fato_vendas f
JOIN dim_produto p ON f.codigo_produto = p.codigo_produto
GROUP BY p.descricao_maquina
ORDER BY faturamento DESC;

-- clientes que mais compraram
SELECT c.razao_social, c.estado,
       SUM(f.valor_total) AS total_comprado
FROM fato_vendas f
JOIN dim_cliente c ON f.id_cliente = c.id_cliente
GROUP BY c.razao_social, c.estado
ORDER BY total_comprado DESC;

-- vendas por filial
SELECT f.id_filial,
       COUNT(DISTINCT f.numero_pedido) AS pedidos,
       SUM(f.valor_total) AS faturamento
FROM fato_vendas f
GROUP BY f.id_filial
ORDER BY faturamento DESC;

-- quanto foi CIF e quanto foi FOB
SELECT t.tipo_frete,
       SUM(f.valor_total) AS faturamento
FROM fato_vendas f
JOIN dim_transporte t ON f.id_transporte = t.id_transporte
GROUP BY t.tipo_frete;
