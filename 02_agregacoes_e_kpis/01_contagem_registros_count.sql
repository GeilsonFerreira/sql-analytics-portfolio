-- Funções de agregação -- 

-- 1. COUNT
-- a) Descubra a quantidade de clientes
SELECT COUNT (contact_name) FROM customers;

-- O COUNT não conta valores nulos, ele ignora colunas sem valores
SELECT COUNT (*) FROM customers; -- Se quiser contar o número de linhas sem se preocupar se está preenchida ou não


-- b) Descubra a quantidade de produtos
SELECT * FROM products; -- Exibe todas as informações (linhas e colunas)
SELECT COUNT (quantity_per_unit) FROM products; -- Sem valors nulos
SELECT COUNT (*) FROM products; -- Com valores nulos

