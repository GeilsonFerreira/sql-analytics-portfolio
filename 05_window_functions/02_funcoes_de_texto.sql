-- Aula 2 - Funções de Texto: Upper, Lower, Length, Initcap

-- Vamos selecionar a tabela de funcionários
SELECT * FROM employees;

-- Tabela de primeiro nome (first_name)

SELECT
	first_name,
	UPPER(first_name),
	LOWER(first_name),
	LENGTH(first_name), -- número de caracteres do texto selecionado
	INITCAP('sql impressionador')
FROM employees;

-- Funções ajudam a padronizar o banco de dados


-- Replace

-- Vamos selecionar a tabela de clientes (customers)

SELECT * FROM customers;

-- Vamos mudar o cargo de alguns deles

SELECT
	contact_name,
	contact_title,
	REPLACE(contact_title, 'Owner', 'CEO')
FROM customers;


-- Substring e Strpos