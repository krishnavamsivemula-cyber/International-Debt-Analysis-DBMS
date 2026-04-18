CREATE DATABASE IF NOT EXISTS debt_analysis;
USE debt_analysis;

DROP TABLE IF EXISTS Economy;
DROP TABLE IF EXISTS Debt;
DROP TABLE IF EXISTS Country;

CREATE TABLE Country (
    country_id INT PRIMARY KEY,
    country_name VARCHAR(50),
    region VARCHAR(50)
);

CREATE TABLE Debt (
    debt_id INT PRIMARY KEY,
    country_id INT,
    year INT,
    total_debt BIGINT,
    FOREIGN KEY (country_id) REFERENCES Country(country_id)
);

CREATE TABLE Economy (
    eco_id INT PRIMARY KEY,
    country_id INT,
    year INT,
    gdp BIGINT,
    population BIGINT,
    FOREIGN KEY (country_id) REFERENCES Country(country_id)
);