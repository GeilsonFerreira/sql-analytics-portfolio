-- ## Join + Group by + Order By ## --

-- Exemplo 1.  Utilize os comandos JOIN, GROUP BY, ORDER BY para criar um agrupamento que retorne como
-- resultado a quantidade_total (SUM(quantity)) para cada product_name. Ordene o resultado, do maior 
-- para o menor, considerando a quantidade_total.

SELECT * FROM products;

SELECT * FROM order_details;


SELECT
	product_name,
	SUM(quantity) AS quantidade_total
FROM order_details
LEFT JOIN products
ON order_details.product_id = products.product_id
GROUP BY product_name
ORDER BY quantidade_total DESC;


-- Exemplo . Ainda utilizando o código da análise anterior, faça um agrupamento de quantidade_total por 
-- product_name considerando apenas os produtos da classe luxo (produtos com preço acima de R$ 80)

SELECT
	p.product_name,
	SUM(od.quantity) AS quantidade_total
FROM order_details od -- apelido da tabela
LEFT JOIN products p -- apelido da tabela
ON od.product_id = p.product_id
WHERE p.unit_price >= 80
GROUP BY p.product_name
ORDER BY quantidade_total DESC;


-- Exemplo 3. Ainda utilizando o código da análise do Exemplo 1, faça agrupamentos de quantidade_total por
-- product_name considerando apenas os produtos que tiveram 
-- uma quantidade_total maior ou igual a 1000. Obs: estamos considerando a quantidade_total DEPOIS que o
-- agrupamento foi feito.

SELECT
	p.product_name,
	SUM(od.quantity) AS quantidade_total
FROM order_details od -- apelido da tabela
LEFT JOIN products p -- apelido da tabela
ON od.product_id = p.product_id
GROUP BY p.product_name
HAVING SUM(od.quantity) >= 1000
ORDER BY quantidade_total DESC;
