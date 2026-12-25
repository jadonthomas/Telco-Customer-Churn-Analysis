-- Compares the average tenure of customers who stayed and left

SELECT Churn, AVG(tenure) AS average_tenure_months
FROM customers
GROUP BY Churn;

-- Compares customer counts and tenure statistics by churn status

SELECT Churn, COUNT(*) AS total_customers, AVG(tenure) AS average_tenure, MIN(tenure) AS shortest_tenure, MAX(tenure) AS longest_tenure
FROM customers
GROUP BY Churn;