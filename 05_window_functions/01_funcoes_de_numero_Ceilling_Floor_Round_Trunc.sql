-- INÍCIO MÓDULO 
-- Funções de Número, Texto e Data

-- Aula 1 - Funções de Número: Ceilling, Floor, Round, Trunc

-- Vamos calcular a média de preços da tabela de produtos

-- CEILING - Arredonda os valores para o primeiro número inteiro acima do valor decimal

SELECT 
	AVG(unit_price), -- apresenta resultado 28.83389609200614
	CEILING(AVG(unit_price)) AS valor_arredondado -- informa o valor 29
FROM products;


-- FLOOR: Arredonda o valor para um número inteiro abaixo do valor decimal 

SELECT 
	AVG(unit_price), -- apresenta resultado 28.83389609200614
	FLOOR(AVG(unit_price)) AS valor_arredondado -- informa o valor 28
FROM products;


-- ROUND: Arredondamento parecido com as regras da matemática
-- CAST - converte o valor 

SELECT
	AVG(unit_price),
	round(CAST(AVG(unit_price) AS numeric), 2) -- Tem que converter para valor numérico
FROM products;

-- TRUNC: Corta o que está além do número de casas decimais indicadas

SELECT
	AVG(unit_price),
	trunc(CAST(AVG(unit_price) AS numeric), 2) -- cast faz a conversão - 2 de duas casas decimais
FROM products;

-- Resumindo --

SELECT
	AVG(unit_price) AS media,
	CEILING(AVG(unit_price)),
	FLOOR(AVG(unit_price)),
	round(CAST(AVG(unit_price) AS numeric), 2),
	trunc(CAST(AVG(unit_price) AS numeric), 2) -- cast faz a conversão - 2 de duas casas decimais
FROM products;
