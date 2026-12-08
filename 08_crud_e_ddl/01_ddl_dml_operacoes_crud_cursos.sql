-- === Operações CRUD === ---

-- Introdução

-- Operações CRUD são operações que conseguimos fazer no Banco de Dados. Essa sigla significa o seguinte:

-- Create: permite criar Banco de Dados, tabelas e exibições (Views)
-- Read: permite ler os dados do banco de dados, o que mais fizemos por meio do SELECT;
-- Update: permite atualizar os dados do banco de dados, tabelas e views
-- Delete: permite deletar dados de um banco de dados, tabelas e views

-- No módulo anterior, vimos como criar Views (exibições) com os operadores CRUD.


-- 1. CRIANDO UM NOVO BANCO DE DADOS

-- Para criar um banco de dados, usamos o seguinte comando:

CREATE DATABASE teste;       -- cria um novo banco de dados
DROP DATABASE teste;         -- exclui um banco de dados criado

-- Vamos criar um banco de dados de exemplo para esse módulo do curso

CREATE DATABASE hashtag;

-- 2. Tipos de Dados para criação de tabelas

-- Uma tabela tem como objetivo armazenar informações dispostas em diferentes colunas. Cada uma das colunas dessa tabela será de um tipo específico.

CREATE TABLE tabela (coluna1 TIPO1, coluna2 TIPO2);

-- # Tipos de dados no Postgress
-- Quando criamos uma nova tabela, precisamos especificar quais são as colunas que essa tabela deve conter. 
-- Cada uma dessas colunas vai armazenar um tipo de dado específico.
-- Os principais tipos de dados são listados abaixo:

-- INT: um número inteiro

-- NUMERIC(M, D): M é o número total de dígitos e D é a quantidade de casas decimais permitidas.
-- Exemplo: 1500,59 --> NUMERIC(6, 2)

-- VARCHAR(N): Uma sting de comprimento VARIÁVEL (pode conter letras, números, caracteres especiais). O parâmetro N especifica o comprimento máximo da coluna em caracteres. 

-- DATE: Uma data no formato YYYY-MM-DD

-- TIMESTAMP: uma combinação de data e hora. Formato: YYYY-MM-DD HH:MM:SS

-- Sabendo que os principais tipos de dados, a criação das nossas tabelas seguiria a estrutura abaixo:

CREATE TABLE alunos(
	ID_Aluno INT, 
	Nome_Aluno VARCHAR(100),
	Email VARCHAR(100)
);

CREATE TABLE cursos(
	ID_Curso INT,
	Nome_Curso VARCHAR(100),
	Preco_Curso NUMERIC(10, 2)

);

CREATE TABLE matriculas(
	ID_Matricula INT,
	ID_Aluno INT,
	ID_Curso INT,
	Data_Cadastro DATE
);


-- Visualizar as tabelas

SELECT * FROM alunos;
SELECT * FROM cursos;
SELECT * FROM matriculas; 


-- Mas, ainda podemos incluir CONSTRAINTS, ou seja, restrições na criação das tabelas. Não é obrigatório, mas...


DROP TABLE alunos;
DROP TABLE cursos;
DROP TABLE matriculas;

-- 3. Restrições (CONSTRAINTS) para a criação de tabelas

-- Restrições (Constraints) são regras aplicadas nas colunas de uma tabela
	-- Ex1: Podemos especificar que uma coluna não pode ter valores nulos NULL;
	-- Ex2: Podemos especificar que uma coluna deverá ser chave primária ou chave estrangeira.
-- São usadas para limitar os tipos de dados que são inseridos.

-- Principais:

-- I. NOT NULL:
-- A constraint NOT NULL faz com que uma coluna não aceite valores NULL. Ele identifica que nenhum valor foi definido.
-- A constraint NOT NULL obriga um campo a possuir valor.
-- Dessa forma, uma coluna com restrição NOT NULL não aceita valores vazios. 

		-- Nome_Cliente VARCHAR(100) NOT NULL

-- II. PRIMARY KEY (Chave primária)
-- A PRIMARY KEY identifica de forma única cada registro da tabela de banco do dados. 
-- Chaves primárias devem conter valores únicos.
-- Uma coluna de chave primária não pode conter valores NULL. 
-- Cada tabela deve conter 1 e apenas 1 chave primária.

-- III. FOREIGN KEY (Chave estrangeira)
-- Uma FOREIGN KEY em uma tabela é o campo que aponta para uma chave primária de outra tabela. 


-- CREATE TABLE

-- 4. Criando as tabelas do banco de dados

CREATE TABLE alunos(
	Id_Aluno INT,
	Nome_Aluno VARCHAR(100) NOT NULL,
	Email VARCHAR(100) NOT NULL,
	PRIMARY KEY (Id_Aluno)
);

CREATE TABLE cursos(
	Id_Curso INT,
	Nome_Curso VARCHAR(100) NOT NULL,
	Preco_Curso NUMERIC(10, 2) NOT NULL,
	PRIMARY KEY(Id_curso)
);

CREATE TABLE matriculas(
	Id_Matricula INT,
	Id_Aluno INT NOT NULL,
	Id_Curso INT NOT NULL,
	Data_Cadastro DATE NOT NULL,
	PRIMARY KEY(Id_Matricula),
	FOREIGN KEY(Id_Aluno) REFERENCES alunos(Id_Aluno),
	FOREIGN KEY(Id_Curso) REFERENCES cursos(Id_Curso)
);



-- 	INSERT INTO 

-- 5. Inserindo dados nas tabelas. 

INSERT INTO alunos(ID_Aluno, Nome_Aluno, Email)
VALUES
	(1,  'Ana'    ,   'ana123@gmail.com'	      ),
	(2,  'Bruno'  ,   'bruno_vargas@outlook.com'  ),
	(3,  'Carla'  ,   'carlinha1999@gmail.com'    ),
	(4,  'Diego'  ,   'diicastroneves@gmail.com'  );

SELECT * FROM alunos;




INSERT INTO cursos(Id_Curso, Nome_Curso, Preco_Curso)
VALUES
	(1, 'Excel'	   , 100),
	(2, 'VBA'      , 200),
	(3, 'Power BI' , 150);

SELECT * FROM cursos;




INSERT INTO matriculas(Id_Matricula, Id_Aluno, Id_Curso, Data_Cadastro)
VALUES
	(1, 1, 1, '2021/03/11' ),
	(2, 1, 2, '2021/06/21'  ),
	(3, 2, 3, '2021/01/08' ),
	(4, 3, 1, '2021/04/03' ),
	(5, 4, 1, '2021/05/10' ),
	(6, 4, 3, '2021/05/10' );

SELECT * FROM matriculas;


-- UPDATE

--6. Atualizando dados de uma tabela com o UPDATE

SELECT * FROM alunos;
SELECT * FROM cursos;
SELECT * FROM matriculas;

UPDATE cursos
SET Preco_Curso = 300
WHERE Id_Curso = 1;


-- DELETE

-- 7. Deletando registros de uma tabela

SELECT * FROM matriculas;
SELECT * FROM alunos;
SELECT * FROM cursos;

DELETE FROM matriculas
WHERE Id_Matricula = 6;


-- TRUNCATE TABLE

-- 8. Deletando todos os registros da tabela de uma vez, mas a tabela continua existindo

SELECT * FROM matriculas;

TRUNCATE TABLE matriculas;

-- DROP TABLE

-- 9. Deletando tabelas de banco de dados

-- Atenção: cuidado ao dropar uma tabela que contenha restrições de PRIMARY KEY

DROP TABLE alunos CASCADE; -- Deletar tudo em cascata
DROP TABLE cursos;
DROP TABLE matriculas;