# SQL Analytics Portfolio — PostgreSQL

Repositório dedicado à resolução de problemas de negócio, exploração relacional e análise de métricas utilizando **PostgreSQL** (base de dados relacional Northwind).

## Objetivo
Demonstrar aplicação prática de SQL para análise e engenharia de dados, traduzindo perguntas de negócio em consultas legíveis, eficientes e documentadas.

## Base de Dados
O diretório [`database/`](database/) reúne os artefatos de referência do banco utilizado nos estudos:
- [`database/schema_northwind.sql`](database/schema_northwind.sql): script completo de criação e carga das tabelas do banco **Northwind**.
- [`database/diagrama_er.png`](database/diagrama_er.png): diagrama entidade-relacionamento para consulta das chaves primárias e estrangeiras.

## Estrutura do Repositório

| Pasta | Tema Técnico | Principais Recursos SQL | Status |
| :--- | :--- | :--- | :--- |
| `01_exploracao_e_filtros/` | Exploração inicial e segmentação de registros | `SELECT`, `DISTINCT`, `LIMIT`, `AS`, `WHERE`, `BETWEEN`, `IN`, `LIKE` | Concluído |
| `02_agregacoes_e_kpis/` | Indicadores de receita, volume e filtros pós-agregação | `COUNT`, `SUM`, `AVG`, `MIN`, `MAX`, `GROUP BY`, `HAVING`, `ORDER BY` | Concluído |
| `03_joins_e_relacionamentos/` | Cruzamento entre pedidos, itens, produtos, categorias e clientes | `INNER JOIN`, `LEFT JOIN` | Concluído |
| `04_ctes_e_subqueries/` | Consultas intermediárias e modularização de lógica | `WITH` (CTEs), subqueries escalares e correlacionadas | Em breve |
| `05_window_functions/` | Ranqueamento, acumulados e comparações entre linhas | `OVER`, `PARTITION BY`, `ROW_NUMBER`, `RANK`, `LAG`, `LEAD` | Em breve |
| `06_cases_de_negocio/` | Análises completas orientadas a perguntas de negócio | Combinação de CTEs, `JOIN`s, KPIs e Window Functions | Em breve |
| `07_views_e_modelagem/` | Reutilização de consultas e manutenção de exibições | `CREATE OR REPLACE VIEW`, `ALTER VIEW`, `DROP VIEW` | Concluído |
| `08_crud_e_ddl/` | Criação de bancos, tabelas, restrições e manipulação de dados | `CREATE DATABASE/TABLE`, `PRIMARY/FOREIGN KEY`, `INSERT`, `UPDATE`, `DELETE`, `TRUNCATE`, `DROP` | Concluído |

## Como Reproduzir
1. Clone este repositório:
   ```bash
   git clone https://github.com/GeilsonFerreira/sql-analytics-portfolio.git
   cd sql-analytics-portfolio
   ```
2. Crie um banco de dados no PostgreSQL (via pgAdmin ou DBeaver) e execute o script [`database/schema_northwind.sql`](database/schema_northwind.sql) para criar e popular as tabelas.
3. Execute os arquivos `.sql` numerados em ordem crescente dentro de cada pasta temática.
