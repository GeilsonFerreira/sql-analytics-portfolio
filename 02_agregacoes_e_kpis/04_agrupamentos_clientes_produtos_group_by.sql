-- Criando agrupamentos --

-- GROUP BY --

-- 1. Faça um agrupamento para descobrir a quantidade de clientes por country.

SELECT * FROM customers;

SELECT DISTINCT country FROM customers

-- solução

SELECT
	country,
	COUNT(*) 
FROM customers
GROUP BY country
ORDER BY COUNT(*) DESC;


-- 2. Faça um agrupamento para descobrir a quantidade de clientes por title.

SELECT 
	contact_title AS "Profissão do Cliente",
	COUNT(*)
FROM customers 
GROUP BY contact_title 
ORDER BY COUNT(*) DESC;


-- 3. Faça um agrupamento para descobrir a soma total de estoque por supplier_id.
SELECT * FROM products;

SELECT
	supplier_id,
	SUM(units_in_stock)
FROM products
GROUP BY supplier_id;



-- 4. Faça um agrupamento para descobrir a média de unit_price por supplier_id.

SELECT 
	supplier_id,
	AVG(unit_price) AS "Media de Preco"
FROM products
GROUP BY supplier_id;