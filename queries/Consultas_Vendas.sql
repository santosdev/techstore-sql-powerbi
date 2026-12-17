-- Consultas de Vendas

USE techstore;

-- 1. Qual foi o faturamento total?
-- Objetivo: saber quanto a loja faturou no período
SELECT
    SUM(Valor_Total) AS 'Faturamento Total'
FROM
	vendas;

-- 2. Quantas vendas foram realizadas?
-- Objetivo: saber o volume total de vendas
SELECT
    COUNT(*) AS 'Total de Vendas'
FROM
	vendas;

-- 3. Quantas vendas foram feitas em cada mês?
-- Objetivo: ver em quais meses a loja vendeu mais
SELECT
    MONTH(Data_Venda) AS 'Mês',
    COUNT(*) AS 'Total de Vendas'
FROM
	vendas
GROUP BY
	MONTH(Data_Venda)
ORDER BY
	MONTH(Data_Venda);

-- 4. Quais vendas passaram de R$ 5.000?
-- Objetivo: identificar as vendas de maior valor
SELECT
    *
FROM
	vendas
WHERE
	Valor_Total > 5000
ORDER BY
	Valor_Total
DESC;