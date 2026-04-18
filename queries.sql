-- Query 1
SELECT c.country_name, d.year, d.total_debt
FROM Country c
JOIN Debt d ON c.country_id = d.country_id;

--Query 2
SELECT c.country_name, d.year,
       (d.total_debt / e.gdp) AS debt_to_gdp
FROM Country c
JOIN Debt d ON c.country_id = d.country_id
JOIN Economy e ON c.country_id = e.country_id
WHERE d.year = e.year;

--Query 3
SELECT SUM(total_debt) AS total_global_debt
FROM Debt;

--Query 4
SELECT AVG(gdp) AS average_gdp
FROM Economy;

--Query 5
SELECT country_id, total_debt
FROM Debt
WHERE total_debt = (SELECT MAX(total_debt) FROM Debt);

--Query 6
SELECT country_id, total_debt
FROM Debt
WHERE total_debt > (SELECT AVG(total_debt) FROM Debt);

--Query 7
SELECT year, SUM(total_debt) AS total_debt
FROM Debt
GROUP BY year;

--Query 8
SELECT c.country_name, d.total_debt
FROM Country c
JOIN Debt d ON c.country_id = d.country_id
ORDER BY d.total_debt DESC
LIMIT 3;

--Query 9
SELECT year, SUM(total_debt) AS total_debt
FROM Debt
GROUP BY year
ORDER BY total_debt DESC
LIMIT 1;

--Query 10
SELECT c.country_name, d.year,
       (d.total_debt / e.gdp) AS ratio
FROM Country c
JOIN Debt d ON c.country_id = d.country_id
JOIN Economy e ON c.country_id = e.country_id
WHERE d.year = e.year
AND (d.total_debt / e.gdp) > 1;