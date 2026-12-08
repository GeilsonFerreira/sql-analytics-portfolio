-- WHERE + BETWEEN --

-- Essa combinação é uma alternativa ao uso do AND para filtrar intervalos de números e datas

-- 1. Selecione a tabela products
-- a) Quais produtos têm um unit_price entre 50 e 100 (utilize o método AND para resolver)
SELECT * FROM products
WHERE unit_price >= 50 AND unit_price <= 100; 

-- b) Quais produtos têm unit_price entre 50 e 100 (utilize o método BETWEEN para resolver)
SELECT * FROM products
WHERE unit_price BETWEEN 50 AND 100; -- Método mais simples (filtro inclui os números pedidos nos extremos)



-- 2. Selecione a tabela orders
-- a) Quais pedidos foram feitos entre 01/01/1997 e 31/12/1997 (utilize o método AND para resolver)
SELECT * FROM orders
WHERE order_date >= '1997-01-01' AND order_date <= '1997-12-31';


-- b) Quais pedidos foram feitos entre 01/01/1997 e 31/12/1997 (utilize o método BETWEEN para resolver)
SELECT * FROM orders
WHERE order_date BETWEEN '1997-01-01' AND '1997-12-31';

