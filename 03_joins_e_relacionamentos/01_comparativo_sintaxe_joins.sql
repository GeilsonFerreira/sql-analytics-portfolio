-- Joins --

-- 1. Introdução
-- Os Joins no SQL têm como objetivo relacionar as diferentes tabelas em um banco de dados
-- Com eles, conseguimos dar um passo além nas nossas análises, permitindo cruzar as informações de diferentes tabelas.

-- Para criar Joins, o primeiro passo é descobrir qual coluna as tabelas que queremos têm em comum.
-- Será através dessas colunas que o SQL saberá a forma como ele deve cruzar os dados.

-- Exemplo: as tabelas 'products' e 'order_details' possuem uma coluna em comum, chamada 'product_id'.

-- É daí que vem os conceitos de CHAVE PRIMÁRIA e CHAVE ESTRANGEIRA, já explicados nos módulos anteriores

-- II. SINTAXE

-- A sintaxe mais simples para relacionar 2 tabelas (que tenham a 'Coluna1' em comum) é a seguinte:

SELECT 
	*
FROM
	Tabela_A -- Nesse caso, a 'order_details' é a principal
LEFT JOIN Tabela_B
ON Tabela_A.Coluna1 = Tabela_B.Coluna1

-- Com a opção acima, estamos trazendo para uma mesma tabela todas as colunas das duas tabelas relacionadas, isso porque usamos o *.

-- Caso queiramos escolher colunas específicas para visualizar na consulta final, seguimos a seguinte estrutura:

SELECT 
	Tabela_A.Coluna1,
	Tabela_A.Coluna2,
	Tabela_A.Coluna3,
	Tabela_B.Coluna4
FROM
	Tabela_A
LEFT JOIN tabela_B
ON Tabela_A.Coluna1 = Tabela_B.Coluna1

-- Ou (opção 2)

SELECT 
	ta.Coluna1,
	ta.Coluna2,
	ta.Coluna3,
	tb.Coluna4
FROM
	Tabela_A ta
LEFT JOIN tabela_B tb
ON ta.Coluna1 = tb.Coluna1;