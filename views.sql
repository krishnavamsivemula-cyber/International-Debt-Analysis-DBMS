-- View 1: Country Debt View
CREATE VIEW Country_Debt_View AS
SELECT c.country_name, d.year, d.total_debt
FROM Country c
JOIN Debt d ON c.country_id = d.country_id;

-- View 2: Debt-GDP Analysis View
CREATE VIEW Debt_GDP_View AS
SELECT c.country_name, d.year, d.total_debt, e.gdp,
       (d.total_debt / e.gdp) AS ratio
FROM Country c
JOIN Debt d ON c.country_id = d.country_id
JOIN Economy e ON c.country_id = e.country_id
WHERE d.year = e.year;