-- WHERE + IN --

-- Essa combinação é uma alternativa ao uso de múltiplos OR

-- 1. Selecione a tabela customers
-- a) Quais clientes são do país 'Mexico', 'UK', 'Canada' (utilize o método OR para resolver)

SELECT * FROM customers
WHERE country = 'Mexico' OR country = 'UK' OR country = 'Canada';


-- b) Quais clientes são do país 'Mexico', 'UK', 'Canada' (utilize o método IN para resolver)
SELECT * FROM customers
WHERE country IN ('Mexico', 'UK', 'Canada'); -- Melhor opção para não repetir o OR várias vezes
