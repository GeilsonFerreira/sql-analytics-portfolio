-- 2. SUM

-- a) Qual é a soma total de estoque de produtos?
SELECT * FROM products;

SELECT
	SUM(units_in_stock)
FROM products

-- Para renomear a coluna com o resultado

SELECT 
	SUM(units_in_stock) AS Total_Estoque
FROM products;

-- Para renomear com letras em maiúsculo:

SELECT 
	SUM(units_in_stock) AS "Total_Estoque"
FROM products;


-- b) Qual é a soma total de vendas de produtos? (Lembre-se que existem 2 tabelas de orders)
SELECT * FROM orders;

SELECT * FROM order_details;

SELECT 
	SUM(quantity) AS total_de_vendas
FROM order_details;

