-- Comandos de Seleção de Tabelas

SELECT * FROM categories;

SELECT * FROM customers;

SELECT * FROM employees;

-- Selecionar apenas uma coluna da tabela

SELECT first_name FROM employees;

SELECT product_name FROM products;

-- Selecionar mais de uma coluna

SELECT 
	product_id, 
	product_name, 
	unit_price 
FROM products;

