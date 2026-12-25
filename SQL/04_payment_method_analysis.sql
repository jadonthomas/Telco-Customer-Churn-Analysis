-- Counts customers using each payment method
SELECT PaymentMethod, COUNT(*) AS total_customers
FROM customers
GROUP BY PaymentMethod;

-- Counts customers who left for each payment method
SELECT PaymentMethod, COUNT(*) AS churned_customers
FROM customers 
WHERE Churn = "Yes"
Group BY PaymentMethod
ORDER BY churned_customers DESC;

-- Calculate the percentage of customers who left for each payment method

SELECT PaymentMethod, COUNT(*) AS total_customers, SUM(Churn = 'Yes') AS churned_customers, ROUND(SUM(Churn = 'Yes') * 100.0 / COUNT(*), 2) AS churn_rate
FROM customers
GROUP BY PaymentMethod
ORDER BY churn_rate DESC;