-- ==========================================
-- BUSINESS QUESTION 2: CHURN BY CONTRACT TYPE
-- QUERY 1: COUNT CUSTOMERS BY CONTRACT TYPE
-- ==========================================

SELECT contract, COUNT(*) AS total_customers
FROM customers
GROUP BY Contract;

-- ==========================================
-- QUERY 2: COUNT CHURNED CUSTOMERS BY CONTRACT
-- ==========================================

SELECT Contract, COUNT(*) AS churned_customers
FROM customers
WHERE Churn = 'Yes'
GROUP BY Contract;

-- ==========================================
-- QUERY 3: CALCULATE CHURN RATE BY CONTRACT
-- ==========================================

SELECT Contract, COUNT(*) AS total_customers, SUM(Churn = 'Yes') AS churned_customers, ROUND(SUM(Churn = 'Yes') * 100.0 / COUNT(*),2) AS churn_rate
FROM customers
GROUP BY Contract 
ORDER BY churn_rate DESC;