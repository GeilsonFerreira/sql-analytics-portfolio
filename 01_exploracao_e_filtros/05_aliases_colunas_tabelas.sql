-- ALIAS: Renomeando colunas e tabelas com o AS

SELECT
	product_id AS "ID_Produto", -- tem que ser aspas duplas para manter o maiusculo
	product_name AS Nome_Produto,
	unit_price AS "Preco_Unitario"
FROM products AS p; -- Renomear as tabelas

-- nomes não alteram a coluna original da planilha



