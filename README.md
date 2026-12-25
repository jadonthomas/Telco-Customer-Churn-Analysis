# IBM Telco Customer Churn Analysis

I built an end-to-end data analytics project looking at customer churn, customer behavior, and revenue patterns using Python, MySQL, and Power BI.

## Project Overview

Customer churn is a challenge for subscription-based businesses. When customers leave, businesses lose recurring revenue and may need to spend additional resources acquiring new customers.

For this project, I decided to analyze the IBM Telco Customer Churn dataset to better understand customer retention and identify patterns associated with customers leaving the company.

I used Python to explore and clean the data, MySQL to answer business questions, and Power BI to build an interactive dashboard presenting the findings.

## Tools I Used

- **Python:** Pandas, NumPy, Matplotlib, Seaborn
- **SQL:** MySQL and MySQL Workbench
- **Data Visualization:** Microsoft Power BI
- **Development Environment:** Google Colab, Visual Studio Code

## Project Workflow

### 1. Data Cleaning & Exploration — Python

I started by exploring the dataset to understand how it was structures, identify data quality issues, and examine initial customer churn patterns.

Using Pandas and NumPy, I:
- Inspected the dataset and its data types.
- Checked for missing values and duplicate records.
- Cleaned the `TotalCharges` column by converting it from text to a numeric data type.
- Identified and handled 11 blank `TotalCharges` values.
- Explored customer demographics, services, contracts, payment methods, and churn.

### 2. SQL Analysis — MySQL

After cleaning the data, I imported the it into MySQL to answer different business questions.

The analysis focused on:

1. Overall customer churn.
2. Churn rates by contract type.
3. Customer tenure and churn.
4. Churn rates by payment method.
5. The relationship between subscribed services and churn.
6. Monthly and total charges by churn status.

### 3. Data Visualization — Power BI

I created a three-page interactive dashboard to show the results of the analysis.

####  Overview

![Overview](Reports/Dashboard%20Screenshots/01_Overview.png)

This page looks at customer retention, overall churn, contract types, and payment methods.

#### Customer Behavior Analysis

![Customer Behavior](Reports/Dashboard%20Screenshots/02_customer_behavior.png)

This page shows how customer tenure, senior citizen status, technical support, and monthly charges relate to churn.

#### Revenue Analysis

![Revenue Analysis](Reports/Dashboard%20Screenshots/03_revenue_analysis.png)

This page looks at customer spending patterns, average total charges, and the monthly charges associated with customers who have churned.

## My Findings

The analysis identified several patterns:

- **Overall churn:** 1,869 of 7,043 customers churned, representing approximately 26.54% of the customer base.
- **Contract type:** Month-to-month customers had the highest churn rate at 42.71%, compared with 11.27% for one-year contracts and 2.83% for two-year contracts.
- **Customer tenure:** Customers who churned had an average tenure of approximately 18 months, compared with 37.57 months for customers who stayed.
- **Payment method:** Customers using electronic checks had the highest churn rate at 45.29%.
- **Technical support:** Customers without technical support had a churn rate of 41.64%, compared with 15.17% among customers with technical support.
- **Monthly charges:** Customers who churned had higher average monthly charges (74.44 dollars) than customers who stayed (61.27 dollars).

## Business Recommendations

Based on these findings, the company could investigate some opportunities to improve retention:

- Test different retention incentives or alternative contract options for month-to-month customers.
- Review the electronic check payment experience and identify potential billing or payment concerns.
- Evaluate how technical support availability and customer service experiences relate to retention.
- Investigate whether pricing and perceived service value contribute to higher churn.
- Focus on improving the early customer experience, especially during the first months of service.

These findings represent patterns and associations in the dataset. They do not establish that any individual factor directly causes customer churn.

## Dataset

This project uses the IBM Telco Customer Churn sample dataset, which contains 7,043 customer records and 21 columns describing customer demographics, subscribed services, account information, and churn status.

The dataset is intended for educational and analytical purposes and does not represent actual customer records from a live telecommunications company.

**Dataset Source:** [IBM Telco Customer Churn Dataset](https://github.com/IBM/telco-customer-churn-on-icp4d)

---

*This project was completed as a hands-on opportunity to develop practical skills in data cleaning, SQL analysis, data visualization, and communicating business insights.*