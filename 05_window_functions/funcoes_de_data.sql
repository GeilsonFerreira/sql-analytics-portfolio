-- Funções de data

-- Current_Date, Age, Data_Part

SELECT * FROM employees;

SELECT
	first_name,
	birth_date,
	current_date,
	age(birth_date),
	date_part('year', birth_date)
FROM employees;