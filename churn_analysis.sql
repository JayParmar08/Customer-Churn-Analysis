CREATE DATABASE churn_db;
USE churn_db;

SELECT * FROM customer_churn;

-- 	Total Number Of customers
SELECT COUNT(*) AS total_customers 
FROM customer_churn;

-- Total Churn Customers

SELECT COUNT(*) AS total_customers FROM customer_churn
WHERE churn = 'Yes';

-- Churn Rate

SELECT ROUND(
SUM(CASE WHEN churn = 'Yes' then 1 else 0 end) * 100 / COUNT(*),2) as Churn_Rate
FROM customer_churn;

-- Average Monthly charges

SELECT AVG(Monthly_Charges) as Monthly_Avg_Charge
FROM customer_churn;

-- Average Tenure

SELECT AVG(Tenure_Months) as Avg_Tenure 
FROM customer_churn;

-- Count churned and retained customers

SELECT
Contract_Type,
COUNT(*) AS Total_Customers,
SUM(CASE WHEN Churn = 'Yes' THEN 1 ELSE 0 END) AS Churned_Customers,
SUM(CASE WHEN Churn = 'No' THEN 1 ELSE 0 END) AS Retained_Customers
FROM customer_churn
GROUP BY Contract_Type;

-- Churn By Internet Services
SELECT
Internet_Service,
COUNT(*) AS Total_Customers,
SUM(CASE WHEN Churn = 'Yes' THEN 1 ELSE 0 END) AS Churned_Customers,
SUM(CASE WHEN Churn = 'No' THEN 1 ELSE 0 END) AS Retained_Customers
FROM customer_churn
GROUP BY Internet_Service;

-- Churn By state

SELECT
State,
COUNT(*) AS Total_Customers,
SUM(CASE WHEN Churn = 'Yes' THEN 1 ELSE 0 END) AS Churned_Customers,
SUM(CASE WHEN Churn = 'No' THEN 1 ELSE 0 END) AS Retained_Customers
FROM customer_churn
GROUP BY State;

-- Payment Method wise Monthly Charges

SELECT 
Payment_Method,
SUM(Monthly_Charges)
FROM customer_churn
GROUP BY Payment_Method;

-- Highest Revenue State

SELECT 
State,
SUM(Total_Charges) as State_Charges
FROM customer_churn
GROUP BY State
ORDER BY State_Charges DESC;

-- Senior Citizens Churn

SELECT Senior_Citizen, COUNT(*)
FROM customer_churn WHERE Churn = "Yes"
GROUP BY Senior_Citizen;

-- Top 10 Valuable customers

SELECT Customer_Id, Customer_Name,
Customer_Value 
FROM customer_churn
ORDER BY Customer_Value DESC
LIMIT 10 ;

-- Customer without tech support

SELECT * FROM customer_churn
WHERE Tech_Support = 'No';

-- Calculate churn by gender

SELECT Gender,
COUNT(*) as Total_customer,
SUM(CASE WHEN Churn = 'Yes' Then 1 ELSE 0 END) as Churned_Customer 
FROM customer_churn
GROUP BY Gender;

-- Revenue from Churned vs Retained Customers
SELECT Churn, 
ROUND(SUM(Monthly_Charges),2) AS total_revnue,
ROUND(AVG(Monthly_Charges),2) AS avg_Revenue
FROM customer_churn
GROUP BY Churn;

-- Identify High-Value Churned Customers
SELECT
Customer_ID,
Customer_value,
Contract_Type,
Subscription_Type,
Tenure_Months
FROM customer_churn
WHERE Churn = 'Yes'
ORDER BY Customer_value DESC
LIMIT 10;

SELECT Customer_Id, Customer_Name,
Subscription_Type,
Churn
FROM customer_churn
WHERE Monthly_Charges > (
SELECT AVG(Monthly_Charges) from customer_churn
);