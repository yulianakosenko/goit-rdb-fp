-- Завдання 1
-- 1. Створення схеми
CREATE SCHEMA pandemic;

-- Обрати схему
USE pandemic;
SHOW TABLES;

-- Перевірка кількості записів
SELECT COUNT(*) FROM infectious_cases;

-- Перегляд даних
SELECT * FROM infectious_cases LIMIT 10;

-- Завдання2 
-- Структура таблиці
DESCRIBE infectious_cases;
-- Створення таблиці країн
CREATE TABLE locations (
    id INT AUTO_INCREMENT PRIMARY KEY,
    entity VARCHAR(255),
    code VARCHAR(10)
);

-- Заповнення унікальними значеннями
INSERT INTO locations (entity, code)
SELECT DISTINCT Entity, Code
FROM infectious_cases;
SELECT * FROM locations LIMIT 10;


-- Створення таблиці випадків
CREATE TABLE cases (
    id INT AUTO_INCREMENT PRIMARY KEY,
    location_id INT,
    year INT,
    number_rabies FLOAT,
    FOREIGN KEY (location_id) REFERENCES locations(id)
);

-- Заповнення таблиці cases
INSERT INTO cases (location_id, year, number_rabies)
SELECT 
    l.id,
    ic.Year,
    CAST(ic.Number_rabies AS DECIMAL(10,2))
FROM infectious_cases ic
JOIN locations l 
ON ic.Entity = l.entity AND ic.Code = l.code
WHERE ic.Number_rabies IS NOT NULL
AND ic.Number_rabies != '';

SELECT * FROM cases LIMIT 10;

-- Завдання 3 - аналіз даних
SELECT 
    Entity,
    Code,

    AVG(CAST(Number_rabies AS DECIMAL(10,2))) AS avg_rabies,
    MIN(CAST(Number_rabies AS DECIMAL(10,2))) AS min_rabies,
    MAX(CAST(Number_rabies AS DECIMAL(10,2))) AS max_rabies,
    SUM(CAST(Number_rabies AS DECIMAL(10,2))) AS sum_rabies

FROM infectious_cases

WHERE Number_rabies IS NOT NULL
AND Number_rabies != ''

GROUP BY Entity, Code

ORDER BY avg_rabies DESC

LIMIT 10;

-- Завдання 4 - робота з даними
SELECT 
    Year,

    MAKEDATE(Year, 1) AS start_of_year,

    CURDATE() AS today_date,

    TIMESTAMPDIFF(
        YEAR,
        MAKEDATE(Year, 1),
        CURDATE()
    ) AS year_diff

FROM infectious_cases;

-- Завдання 5
-- Видалити функцію якщо вже існує
DROP FUNCTION IF EXISTS year_difference;

DELIMITER //

CREATE FUNCTION year_difference(input_year INT)
RETURNS INT
DETERMINISTIC
BEGIN
    RETURN TIMESTAMPDIFF(
        YEAR,
        MAKEDATE(input_year, 1),
        CURDATE()
    );
END //

DELIMITER ;

-- Використання функції
SELECT 
    Year,
    year_difference(Year) AS diff_years
FROM infectious_cases;