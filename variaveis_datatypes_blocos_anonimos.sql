-- Variáveis, Datatypes e Blocos Anônimos

-- Aula 1 - VARIÁVEIS
-- São pedaços da memória onde armazenamos alguma informação. Uma variável está sempre associada a um tipo de dado em particular.

-- Os tipos mais comuns de dados são:

-- 1. Numéricos: int e decimal
-- 2. Textos: varchar(n)
-- 3. Datas: date

-- Bloco Anônimo (Introdução)

-- No PostgreSQL é possível criar os chamados Blocos Anônimos, blocos de código que são a base para Functions e Procedures.
-- Abaixo, temos a estrutura de um bloco anônimo 

/*

<< label >>
declare
	declaração;
begin
	corpo do código;

end label;
*/

-- Cada bloco possui duas sessões: declaração e corpo. 
-- A sessão de declaração é opcional e é onde declaramos todas as variáveis usadas no corpo do código. 
-- A sessão do corpo é obrigatória e é onde criamos os nossos códigos
-- Em ambas as sessões é obrigatório o uso do ponto e virgula ao final da instrução. 

-- Abaixo temos um exemplo de bloco anônimo:

DO $$
DECLARE
		nome VARCHAR(100);
		salario DECIMAL;
		data_contratacao DATE;
BEGIN
	nome := 'André';
	salario := 3500;
	data_contratacao := '2018-10-25';
	RAISE NOTICE 'O funcionário % foi contratado em % e recebe um salário de R$ %.', nome, data_contratacao, salario;
END $$;


-- Aula 2: Blocos Anônimos - Exemplos

-- Exemplo 1: criando uma calculadora simples de valor vendido. Utilize as variáveis 'quantidade', 'preco', 'valor_vendido' e 'vendedor'

DO $$
DECLARE
	quantidade int := 50;
	preco decimal := 100;
	valor_vendido int;
	vendedor varchar(100) := 'Bruna';

BEGIN
	valor_vendido := quantidade * preco;

	RAISE NOTICE 'O vendedor % vendeu um total de R$ %', vendedor, valor_vendido;	

END $$;



-- Exemplo 2: Quantos produtos têm o preço acima da média de preços

DO $$
DECLARE
	media_preco decimal;
	qtd_produtos_acima_media int;
	
BEGIN
	media_preco = (SELECT AVG(unit_price) FROM products);
	qtd_produtos_acima_media = (SELECT COUNT(*) FROM products WHERE unit_price >= media_preco);

	RAISE NOTICE 'A quantidade de produtos com preço acima da média é de: % produtos', qtd_produtos_acima_media;

END $$