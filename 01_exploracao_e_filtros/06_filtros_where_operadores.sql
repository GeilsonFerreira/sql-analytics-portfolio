-- WHERE --

-- Permite criar filtros nas consultas. Obs: o Postgres é case-sensitive.


-- FILTRO COM TEXTO --

-- a) Crie um filtro para que sejam mostrados apenas os clientes com contact-title = 'Owner'. 

SELECT * FROM customers
WHERE contact_title = 'Owner';


-- b) Crie um filtro para que sejam mostrados apenas os clientes do país France.

SELECT * FROM customers
WHERE country = 'France';



-- FILTRO COM NÚMEROS ---

-- 2. Selecione a tabela products

-- a) Crie um filtro para que sejam mostrados os produtos com estoque igual a zero (units_in_stock)
SELECT * FROM products
WHERE units_in_stock = 0;

-- b) Crie um filtro para mostrar os produtos com unit_price maior ou igual a 50
SELECT * FROM products
WHERE unit_price >= 50
ORDER BY unit_price DESC;




-- FILTRO COM DATAS --

-- 3. Selecione a tabela orders

-- Crie um filtro para mostrar apenas os pedidos feitos depois do dia '01/01/1998'
SELECT * FROM orders
WHERE order_date >= '1998-01-01';

-- Tem que manter a data em aspas simples e observar o padrão norte-americano de datas 'aaaa-mm-dd'



-- WHERE + AND e OR --

-- Permite criar filtros com mais de uma coluna
-- AND: o filtro será realizado se todas as condições forem verdadeiras
-- OR: o filtro será realizado desde que PELO MENOS uma condição seja verdadeira.


-- 1. Selecione a tabela customers
-- a) Crie um filtro para que sejam mostrados apenas os clientes com contact_title = 'Owner' e do país France
SELECT * FROM customers
WHERE contact_title = 'Owner' AND country = 'France';




-- b) Crie um filtro para que sejam mostrados apenas os clientes do Mexico ou France
SELECT * FROM customers
WHERE country = 'Mexico' OR country = 'France';


