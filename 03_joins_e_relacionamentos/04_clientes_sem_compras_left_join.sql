-- 2 Avalie como as tabelas 'customers' e 'orders' podem se relacionar. Qual coluna as duas têm em comum?

SELECT * FROM customers;
 
SELECT * FROM orders; 

-- Como poderíamos criar uma consulta que retornasse order_id, customer_id, order_date(tabela orders)
-- e contact_name (customers)? Será que existem clientes que não fizeram compras?

SELECT
	orders.order_id, 
	orders.customer_id, 
	orders.order_date,
	customers.contact_name
FROM orders
LEFT JOIN customers
ON orders.customer_id = customers.customer_id;

-- Clientes que não fizeram compra

SELECT DISTINCT customer_id FROM orders; -- Existem 89 ids distintos (clientes que fizeram uma compra)
SELECT DISTINCT customer_id FROM customers; -- Existem 91 ids distintos (clientes cadastrados na base)






-- Faça um Join entre as tabelas. Você seria capaz de descobrir qual o nome dos clientes que não fizeram nenhuma compra?