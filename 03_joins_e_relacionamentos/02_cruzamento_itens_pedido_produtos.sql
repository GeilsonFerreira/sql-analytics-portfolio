-- Criando o primeiro Join

-- Faça um Join entre as tabelas 'products' e 'orders_details'. Você deve retornar todas as colunas dessas tabelas

SELECT * FROM products;
SELECT * FROM order_details;


SELECT
	*
FROM order_details
LEFT JOIN products
ON order_details.product_id = products.product_id;
