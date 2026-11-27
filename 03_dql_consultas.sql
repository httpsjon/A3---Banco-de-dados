-- ============================================================================
-- PROJETO A3: SISTEMA DE LOCADORA DE VIDEOGAMES
-- ARQUIVO 03: DQL (Data Query Language) - Consultas e Relatórios de Negócio
-- ============================================================================

USE locadora_videogames;

-- Consulta 1: Quais são os detalhes completos das locações registradas, incluindo
-- nome do cliente, modelo do console, filial de origem e data de devolução?
SELECT 
    l.id_locacao,
    c.nome AS cliente,
    co.modelo AS console,
    f.nome AS filial,
    l.data_devolucao_prevista
FROM locacao l
INNER JOIN cliente c ON l.id_cliente = c.id_cliente
INNER JOIN filial f ON l.id_filial = f.id_filial
INNER JOIN item_locacao il ON l.id_locacao = il.id_locacao
INNER JOIN console co ON il.id_console = co.id_console;

-- Consulta 2: Qual é a quantidade total de locações realizadas e o faturamento
-- financeiro acumulado por cada filial?
SELECT 
    f.nome AS filial,
    COUNT(l.id_locacao) AS qtd_locacoes,
    SUM(l.valor_total) AS faturamento_acumulado
FROM locacao l
INNER JOIN filial f ON l.id_filial = f.id_filial
GROUP BY f.id_filial, f.nome;

-- Consulta 3: Quais consoles estão atualmente disponíveis para aluguel, possuem
-- diária superior a R$ 60,00 e em qual cidade estão localizados?
SELECT 
    co.modelo,
    co.valor_diaria,
    f.nome AS filial,
    e.cidade
FROM console co
INNER JOIN filial f ON co.id_filial = f.id_filial
INNER JOIN endereco e ON f.id_endereco = e.id_endereco
WHERE co.valor_diaria > 60.00 AND co.status = 'Disponivel'
ORDER BY co.valor_diaria DESC;

-- Consulta 4: Quais clientes são recorrentes (alugaram 1 ou mais vezes) e qual é
-- o ticket médio gasto por eles?
SELECT 
    c.nome AS cliente,
    COUNT(l.id_locacao) AS total_locacoes,
    AVG(l.valor_total) AS ticket_medio_gasto
FROM cliente c
INNER JOIN locacao l ON c.id_cliente = l.id_cliente
GROUP BY c.id_cliente, c.nome
HAVING COUNT(l.id_locacao) >= 1;

-- Consulta 5: Qual foi a data da última locação realizada por cada cliente
-- cadastrado na base (incluindo aqueles que ainda não alugaram nada)?
SELECT 
    c.nome AS cliente,
    MAX(l.data_locacao) AS data_ultima_locacao
FROM cliente c
LEFT JOIN locacao l ON c.id_cliente = l.id_cliente
GROUP BY c.id_cliente, c.nome;