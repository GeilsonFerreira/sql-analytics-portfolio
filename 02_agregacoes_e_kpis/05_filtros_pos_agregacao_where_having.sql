-- Criando agrupamentos --

--GROUP BY + WHERE vs GROUP BY + HAVING

-- 1. Faça um agrupamento para descobrir a quantidade total de clientes por country. O seu agrupamento deve conter apenas os clientes de contact_title 'Owner'
SELECT * FROM customers;

SELECT 
	country,
	COUNT(*)
FROM customers 
WHERE contact_title = 'Owner'
GROUP BY country;
	



-- 2. Faça um agrupamento para descobrir a quantidade total de clientes por country. A query resultante deve conter apenas os países que tem mais de 10 clientes

SELECT 
	country,
	COUNT(*)
FROM customers 
GROUP BY country 
HAVING COUNT(*)>= 10;