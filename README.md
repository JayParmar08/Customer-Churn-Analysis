# Customer-Churn-Analysis
# 📊 Customer Churn Analysis | Python, SQL & Power BI

## 📌 Project Overview

Customer Churn Analysis is an end-to-end data analytics project focused on understanding customer retention, identifying churn patterns, and analyzing factors that influence customer decisions to discontinue a service.

The project involves cleaning and preprocessing customer data using Python, performing business-oriented SQL analysis using MySQL, and developing an interactive Power BI dashboard to visualize customer churn and retention trends.

The primary objective is to identify customer segments with higher churn, understand customer spending behaviour, evaluate subscription patterns, and generate actionable business insights that can help improve customer retention.

## 🎯 Business Objectives

- Analyze overall customer churn and retention rates.
- Identify factors associated with customer churn.
- Compare churn across different contract types.
- Analyze customer behaviour based on subscription types.
- Understand the relationship between customer tenure and churn.
- Identify high-value customers who have discontinued services.
- Analyze monthly charges and customer revenue.
- Evaluate churn across gender, age groups, and regions.
- Analyze the impact of internet services and technical support.
- Develop an interactive Power BI dashboard.
- Generate data-driven business recommendations.

## 📂 Dataset Information

**Dataset:** Cleaned_churn_data.csv

| Dataset Details | Value |
|---|---:|
| Total Records | 490 |
| Total Columns | 24 |
| Churned Customers | 116 |
| Retained Customers | 374 |
| Churn Rate | 23.67% |
| Retention Rate | 76.33% |
| Missing Values in Cleaned Dataset | 0 |
| Duplicate Complete Rows | 0 |

### Important Dataset Columns

| Column | Description |
|---|---|
| Customer_ID | Unique customer identifier |
| Customer_Name | Customer name |
| Gender | Customer gender |
| Age | Customer age |
| State | Customer state |
| City | Customer city |
| Tenure_Months | Customer subscription duration |
| Subscription_Type | Customer subscription category |
| Monthly_Charges | Monthly subscription charges |
| Total_Charges | Total accumulated customer charges |
| Contract_Type | Customer contract category |
| Payment_Method | Customer payment method |
| Internet_Service | Type of internet service |
| Tech_Support | Technical support availability |
| Senior_Citizen | Senior citizen classification |
| Dependents | Customer dependent status |
| Churn | Customer churn status |
| Last_Interaction_Date | Last customer interaction date |

### Additional Features Created

The following features were created during feature engineering:

- Customer_value
- Monthly_Revenue
- Tenure_Group
- Senior_Flag
- Avg_monthly_spend
- Churn_Flag

## 🛠️ Tools & Technologies

| Technology | Purpose |
|---|---|
| Python | Data cleaning and preprocessing |
| Pandas | Data manipulation and analysis |
| NumPy | Numerical calculations and feature engineering |
| Matplotlib | Visualization library |
| MySQL | SQL queries and business analysis |
| Power BI | Interactive dashboard development |
| Excel | Initial dataset format and inspection |

## 🔄 Project Workflow

### 1. Data Loading & Understanding

Imported the raw customer churn dataset into Python using Pandas.

Performed initial data inspection using:

- `df.head()`
- `df.shape`
- `df.describe()`
- `df.info()`
- `df.columns`
- `df.isnull().sum()`
- `df.duplicated().sum()`

### 2. Data Cleaning & Preprocessing (Python)

Performed data cleaning to improve dataset quality and consistency.

Key activities:

- Checked missing values across all columns.
- Identified and removed duplicate records.
- Replaced inconsistent values such as N/A, NULL, and empty strings.
- Removed unnecessary leading and trailing spaces.
- Standardized categorical values using proper casing.
- Cleaned Subscription_Type, Gender, State, City, Contract_Type, Payment_Method, and Internet_Service.
- Removed invalid age records outside the 18–100 range.
- Filtered negative Monthly_Charges and Total_Charges.
- Converted Last_Interaction_Date into datetime format.
- Handled missing values using fillna() and forward filling.
- Exported the cleaned dataset into CSV format.

### 3. Feature Engineering (Python)

Created additional columns to improve customer analysis.

**Customer_value**

Calculated customer value using:

Monthly_Charges × Tenure_Months

**Monthly_Revenue**

Created using Monthly_Charges to represent monthly customer revenue.

**Tenure_Group**

Categorized customers based on their subscription duration using Pandas `pd.cut()`.

Customer categories:

- New Customer
- Regular Customer
- Established Customer
- Loyal Customer
- Long-term Customer
- Very Long-term Customer

**Senior_Flag**

Classified customers based on age:

- Age >= 60: Senior
- Age < 60: Adult

**Avg_monthly_spend**

Calculated using:

Total_Charges / Tenure_Months

**Churn_Flag**

Converted categorical churn values into numerical format:

- Yes = 1
- No = 0

### 4. SQL Analysis (MySQL)

Imported the cleaned dataset into MySQL and performed business-oriented queries.

**Database:** churn_db

**Table:** customer_churn

SQL analysis covered the following business questions:

1. What is the total number of customers?
2. How many customers have churned?
3. What is the overall customer churn rate?
4. What is the average monthly charge?
5. What is the average customer tenure?
6. How does churn vary across contract types?
7. How does churn vary across internet services?
8. Which states have the highest customer counts?
9. How do monthly charges vary by payment method?
10. Which state generates the highest total charges?
11. How many senior citizens have churned?
12. Who are the top 10 valuable customers?
13. How many customers do not have technical support?
14. How does churn vary by gender?
15. What is the revenue comparison between churned and retained customers?
16. Who are the highest-value customers among churned customers?
17. Which customers have monthly charges above the overall average?

SQL concepts used:

- SELECT
- WHERE
- GROUP BY
- ORDER BY
- LIMIT
- CASE WHEN
- COUNT()
- SUM()
- AVG()
- ROUND()
- Subqueries
- Aggregate Functions

### 5. Power BI Dashboard Development

Developed an interactive Power BI dashboard to visualize customer churn and retention performance.

The dashboard provides insights into:

- Total customers.
- Churned customers.
- Retained customers.
- Customer churn percentage.
- Customer demographics.
- Subscription types.
- Contract types.
- Customer tenure.
- Monthly charges.
- Customer value.
- Regional performance.

The dashboard helps transform customer data into meaningful visual insights for business decision-making.

## 📈 Key Business Insights

Based on the cleaned dataset and SQL analysis:

### 1. Customer Churn Overview

- Total Customers: 490
- Churned Customers: 116
- Retained Customers: 374
- Churn Rate: 23.67%
- Retention Rate: 76.33%

### 2. Customer Tenure Analysis

- Average tenure of all customers: 35.97 months.
- Average tenure of churned customers: 32.43 months.
- Average tenure of retained customers: 37.07 months.

This indicates that churned customers had a lower average tenure than retained customers.

### 3. Monthly Charges Analysis

- Average monthly charges: 1,358.47
- Average monthly charges of churned customers: 1,349.74
- Average monthly charges of retained customers: 1,361.18

### 4. Revenue Analysis

Sum of monthly charges by customer status:

| Customer Status | Monthly Charges |
|---|---:|
| Retained Customers | 509,081.87 |
| Churned Customers | 156,570.36 |

### 5. State-wise Revenue Analysis

Based on total customer charges, the highest-performing states included:

- Delhi
- Gujarat
- Uttar Pradesh
- Karnataka
- Maharashtra

## 💡 Business Recommendations

Based on the analysis, the following strategies can be considered:

1. **Improve Customer Retention:** Develop targeted retention campaigns for customers who are more likely to discontinue services.

2. **Monitor Customer Tenure:** Pay special attention to customers with shorter subscription durations.

3. **Focus on High-Value Customers:** Identify valuable customers who have churned and investigate possible reasons.

4. **Improve Technical Support:** Evaluate the relationship between technical support availability and customer retention.

5. **Analyze Contract Types:** Compare churn patterns across contract categories to identify retention opportunities.

6. **Optimize Subscription Plans:** Understand customer preferences across subscription types and improve service offerings.

7. **Monitor Revenue Trends:** Track monthly charges from retained and churned customers to understand revenue implications.

## 📊 Power BI Dashboard

An interactive Power BI dashboard was developed to visualize customer churn, retention, and revenue-related metrics.

The dashboard helps users explore customer behaviour and identify important business patterns.

### Dashboard Preview

Add your Power BI dashboard screenshot here.

![Customer Churn Dashboard](Screenshots/Churn_Dashboard.png)

Power BI File: `Churn Dashboard.pbix`

## 📁 Project Structure

```text
Customer-Churn-Analysis/
│
├── Dataset/
│   └── Cleaned_churn_data.csv
│
├── Python/
│   └── churn_analysis.ipynb
│
├── SQL/
│   └── churn_analysis.sql
│
├── PowerBI/
│   └── Churn Dashboard.pbix
│
├── Screenshots/
│   └── Churn_Dashboard.png
│
└── README.md
```

## 🚀 Skills Demonstrated

- Data Cleaning & Preprocessing
- Exploratory Data Analysis
- Feature Engineering
- Python Programming
- Pandas & NumPy
- SQL & MySQL
- Data Aggregation
- Customer Churn Analysis
- Customer Retention Analysis
- Power BI Dashboard Development
- Data Visualization
- Business Intelligence
- Analytical Thinking
- Business Problem Solving

## 👨‍💻 Author

**Jay Parmar**

Aspiring Data Analyst

**Technical Skills:** Python | SQL | MySQL | Power BI | Excel | Pandas | NumPy

- LinkedIn: https://www.linkedin.com/in/jay-parmar-87bb57292/

---

⭐ If you find this project useful, feel free to explore the repository!
