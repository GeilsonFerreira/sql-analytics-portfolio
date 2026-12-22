-- Subquery

-- Aula 1 - O que é uma Subquery?

-- Subquery no SQL são queries dentro de queries. É a possibilidade de reaproveitar o resultado de uma querie (select) dentro de outra.

-- Exemplo: Quais os produtos que têm preço acima da média?

SELECT * FROM products;

SELECT AVG (unit_price) FROM products; -- A média de preços é 28.8338960920061.


-- O jeito errado
SELECT * FROM products 
WHERE unit_price >= 28.8338960920061;

-- Esse valor pode mudar se os preços alterarem.

-- Jeito correto
SELECT * FROM products 
WHERE unit_price >= (SELECT AVG (unit_price) FROM products); -- Isso é uma subquery


-- Aula 2 - Subquery: Cláusula WHERE
-- Exemplo: Quais os pedidos que têm quantidade vendida acima da quantidade vendida média?

SELECT * FROM order_details;

SELECT AVG (quantity) FROM order_details; -- 23.8129930394431555

SELECT * FROM order_details
WHERE quantity >= (
					SELECT 
						AVG (quantity) 
					FROM order_details
					);

-- Essa análise está incorreta, já que têm pedidos com mais de um produto. Precisa agrupar os produtos para depois fazer o cálculo da média. 



-- Aula - Subquery: Cláusula FROM 
-- Exemplo: Qual é a média de clientes de acordo com o cargo?

SELECT * FROM customers;

SELECT 
	contact_title,
	COUNT(*)
FROM customers
GROUP BY contact_title;


/*
Para tirar a média, aproveitamos o resultado da consulta anterior, que nos retorna a 
tabela com o total de cargos dos clientes.
*/

SELECT
	AVG (total_clientes)
FROM(
	SELECT 
		contact_title,
		COUNT(*) total_clientes
	FROM customers
	GROUP BY contact_title) t;


-- Aula 4 - Subquery: Cláusula SELECT
-- Exemplo: Faça uma consulta à tabela products e adicione uma coluna que contenha a média geral dos preços dos produtos.

SELECT * FROM products;

SELECT 
	*, 
	(SELECT AVG (unit_price) FROM products) media_preco
FROM products;


-- Aula 5 - Subquery: Corrigindo a análise de pedidos acima da média
-- Exemplo: QUais pedidos têm uma quantidade vendida acima da quantidade vendida média?

SELECT * FROM order_details;


/* Cada linha é um pedido contendo produtos associados. Mas, é possível ter mais de um produto 
em cada pedido. Nesse caso, a média calculada no exercício 3 está errada. Primeiro é preciso fazer a média de cada pedido
depois calcular a média geral. */

SELECT * FROM order_details;

-- Aqui encontramos o total de vendas e criamos uma subquerie na cláusula from

SELECT
	order_id,
	SUM(quantity)
FROM order_details
GROUP BY order_id
HAVING SUM(quantity) >= (
	SELECT 
		AVG(total_vendido)
	FROM(
		SELECT
			order_id,
			SUM(quantity) total_vendido
		FROM order_details
		GROUP BY order_id) t);
		
