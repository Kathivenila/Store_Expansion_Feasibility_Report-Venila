CREATE DATABASE TASK;
USE TASK;

CREATE TABLE demographics (
    location_id INT PRIMARY KEY,
    population INT,
    median_income DECIMAL(10,2),
    households INT,
    avg_age DECIMAL(4,1)
);

CREATE TABLE site_sales (
    location_id INT PRIMARY KEY,
    est_annual_sales DECIMAL(12,2),
    store_sqft INT,
    competition_index DECIMAL(3,2)
);

INSERT INTO demographics VALUES
(101, 55000, 62000, 21000, 36.2),
(102, 42000, 58000, 16500, 38.1),
(103, 61000, 67000, 23500, 35.4),
(104, NULL, 52000, 15000, 40.2),
(105, 47000, NULL, 18000, 37.6);

INSERT INTO site_sales VALUES
(101, 4800000, 12000, 0.35),
(102, 3600000, 10000, 0.60),
(103, 5400000, 11000, 0.40),
(104, 3000000, 9500, 0.70),
(105, 4100000, 10500, 0.55);

SELECT * FROM site_sales;

UPDATE demographics
SET population = 51250
WHERE location_id = 104;

UPDATE demographics
SET median_income = 59750
WHERE location_id = 105;

SELECT * FROM demographics;

SELECT
    d.location_id,
    d.population,
    d.median_income,
    d.households,
    d.avg_age,
    s.est_annual_sales,
    s.store_sqft,
    s.competition_index,
    s.est_annual_sales / d.population AS sales_per_capita,
    s.est_annual_sales / s.store_sqft AS sales_per_sqft
FROM demographics d
JOIN site_sales s
ON d.location_id = s.location_id;
