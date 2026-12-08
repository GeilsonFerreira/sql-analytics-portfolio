-- 1. Avalie como as tabelas 'products' e 'categories' podem se relacionar. Qual coluna as duas têm em comum?

SELECT * FROM products;
SELECT * FROM categories;

-- Sim, é possível relacionar as tabelas por meio da 'category_id'


/* 

Como poderíamos criar uma consulta que retornasse product-id, product_name, category_id,
unit_price (tabela products) e category_name (categories)?

*/

-- A tabela 'products' é a principal. E vamos começar vendo os produtos que têm categories:

SELECT 
	*
FROM products
INNER JOIN categories
ON products.category_id = categories.category_id;

-- Resolvendo o exercício

SELECT 
	products.product_id,
	products.product_name,
	products.category_id,
	products.unit_price,
	categories.category_name
FROM products
INNER JOIN categories
ON products.category_id = categories.category_id;

-- Se quiser renomear as tabelas para simplificar

SELECT 
	p.product_id,
	p.product_name,
	p.category_id,
	p.unit_price,
	c.category_name
FROM products p
INNER JOIN categories c
ON p.category_id = c.category_id;