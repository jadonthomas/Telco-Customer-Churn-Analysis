-- Calculate churn rates based on technical support
SELECT TechSupport, COUNT(*) AS total_customers, SUM(Churn = 'Yes') AS churned_customers, ROUND(SUM(Churn = 'Yes') * 100.0 / COUNT(*), 2) AS churn_rate
FROM customers
GROUP BY TechSupport
ORDER BY churn_rate DESC;

-- Calculate churn rates based on online security
SELECT OnlineSecurity, COUNT(*) AS total_customers, SUM(Churn = 'Yes') AS churned_customers, ROUND(SUM(Churn = 'Yes') * 100.0 / COUNT(*), 2) AS churn_rate
FROM customers
GROUP BY OnlineSecurity
ORDER BY churn_rate DESC;

-- Calculate churn rates based on online backup

SELECT OnlineBackup, COUNT(*) AS total_customers, SUM(Churn = 'Yes') AS churned_customers, ROUND(SUM(Churn = 'Yes') * 100.0 / COUNT(*), 2) AS churn_rate
FROM customers
GROUP BY OnlineBackup
ORDER BY churn_rate DESC;

-- Calculate churn rates based on device protection

SELECT DeviceProtection, COUNT(*) AS total_customers, SUM(Churn = 'Yes') AS churned_customers, ROUND(SUM(Churn = 'Yes') * 100.0 / COUNT(*), 2) AS churn_rate
FROM customers
GROUP BY DeviceProtection
ORDER BY churn_rate DESC;

-- Calculate churn rates based on streaming TV

SELECT StreamingTV, COUNT(*) AS total_customers, SUM(Churn = 'Yes') AS churned_customers, ROUND(SUM(Churn = 'Yes') * 100.0 / COUNT(*), 2) AS churn_rate
FROM customers
GROUP BY StreamingTV
ORDER BY churn_rate DESC;

-- Calculate churn rates based on streaming movies

SELECT StreamingMovies, COUNT(*) AS total_customers, SUM(Churn = 'Yes') AS churned_customers, ROUND(SUM(Churn = 'Yes') * 100.0 / COUNT(*), 2) AS churn_rate
FROM customers
GROUP BY StreamingMovies
ORDER BY churn_rate DESC;