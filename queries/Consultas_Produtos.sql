-- Consultas de Produtos

USE techstore;

-- 5. Quais são os 5 produtos mais vendidos?
-- Objetivo: saber quais produtos têm mais saída
SELECT
    Nome_Produtos,
    SUM(Quantidade) AS Total_Vendido
FROM
    Itens_Da_Venda
INNER JOIN
    Produtos ON Produtos_idProdutos = idProdutos
GROUP BY
    Nome_Produtos
ORDER BY
    Total_Vendido DESC
LIMIT 5;

-- 6. Quais são os 5 produtos menos vendidos?
-- Objetivo: saber quais produtos têm pouca saída
-- Obs: não mostra produtos que nunca foram vendidos
SELECT
    Nome_Produtos,
    SUM(Quantidade) AS Total_Vendido
FROM
    Itens_Da_Venda
INNER JOIN
    Produtos ON Produtos_idProdutos = idProdutos
GROUP BY
    Nome_Produtos
ORDER BY
    Total_Vendido ASC
LIMIT 5;

-- 7. Qual foi o faturamento de cada categoria?
-- Objetivo: saber qual categoria dá mais dinheiro
SELECT
    Categoria,
    SUM(Quantidade * Preco_Unitario) AS Faturamento
FROM
    Itens_Da_Venda
INNER JOIN
    Produtos ON Produtos_idProdutos = idProdutos
GROUP BY
    Categoria
ORDER BY
    Faturamento DESC;

-- 8. Quais produtos estão com estoque baixo?
-- Objetivo: saber o que precisa repor
SELECT
    Nome_Produtos,
    Estoque
FROM
    Produtos
WHERE
    Estoque <= 5
ORDER BY
    Estoque ASC;