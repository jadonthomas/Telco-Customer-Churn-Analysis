-- Compare average monthly charges between customers who stayed and left

SELECT Churn, COUNT(*) AS total_customers, ROUND(AVG(MonthlyCharges), 2) AS average_monthly_charges
FROM customers
GROUP BY Churn;

-- Compare average total charges between customers who stayed and left

SELECT Churn, COUNT(*) AS total_customers, ROUND(AVG(TotalCharges), 2) AS average_total_charges
FROM customers
GROUP BY Churn;

-- Calculate combined monthly charges by churn status

SELECT Churn, COUNT(*) AS total_customers, ROUND(SUM(MonthlyCharges), 2) AS combined_monthly_charges
FROM customers
GROUP BY Churn;


-- Replace blank TotalCharges values with NULL

UPDATE customers
SET TotalCharges = NULL
WHERE customerID IN (
    SELECT customerID
    FROM (
        SELECT customerID
        FROM customers
        WHERE TRIM(TotalCharges) = ''
    ) AS blank_customers
);

-- Count missing TotalCharges values

SELECT COUNT(*) AS missing_total_charges
FROM customers
WHERE TotalCharges IS NULL;

-- Convert TotalCharges from text to a numeric data type

ALTER TABLE customers
MODIFY TotalCharges DECIMAL(10,2) NULL;
-- Check the customers table structure

DESCRIBE customers;