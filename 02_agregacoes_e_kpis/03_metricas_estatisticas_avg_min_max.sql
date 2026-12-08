-- 3. AVG, MIN, MAX

-- a) Descubra a média, mínimo e máximo de unit_price da tabela products
SELECT * FROM products;


SELECT
	AVG(unit_price) AS "Preço Médio",
	MIN(unit_price) AS "Menor Preço",
	MAX(unit_price) AS "Maior Preço"
FROM products;


-- CONSULTAS SEPARADAS POR INTENÇÃO

-- Preço médio (AVG)

SELECT
	AVG(unit_price) AS "PRECO MEDIO"
FROM products;

-- Menor preço

SELECT 
	MIN(unit_price) AS 	"MENOR PRECO"
FROM products;

-- Maior preço

SELECT 
	MAX(unit_price) AS 	"MAIOR PRECO"
FROM products;

