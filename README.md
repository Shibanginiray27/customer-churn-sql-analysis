# customer-churn-sql-analysis
SQL-based customer churn and support experience analysis using business KPIs, customer segmentation, CTEs, window functions and rule-based risk classification.
# Customer Churn & Support Experience Analysis

## Project Overview
This project analyses customer churn and customer support experience using MySQL. The objective is to identify factors associated with customer attrition, evaluate support performance, and recommend customer retention strategies.

## Tools & Technologies
- MySQL
- MySQL Workbench
- SQL
- GitHub

## Dataset
The project uses two simulated datasets:
- Customers.csv: 1,000 customer records
- Support_Interactions.csv: 3,000 support ticket records

The datasets are connected using customer_id.

## Business Objectives
- Calculate customer churn and retention rates.
- Analyse monthly recurring revenue.
- Identify churn patterns across subscription tiers and tenure groups.
- Evaluate customer support performance.
- Compare active and churned customers.
- Identify potentially high-risk active customers.

## SQL Concepts Used
- Data Cleaning and Validation
- Aggregate Functions
- GROUP BY and HAVING
- INNER JOIN and LEFT JOIN
- CASE WHEN Statements
- Common Table Expressions (CTEs)
- Window Functions (DENSE_RANK)
- Date Functions
- Customer Segmentation

## Key Performance Indicators

| Metric | Result |
|---|---:|
| Total Customers | 1,000 |
| Active Customers | 793 |
| Churned Customers | 207 |
| Churn Rate | 20.70% |
| Retention Rate | 79.30% |
| Active Monthly Recurring Revenue | 441,407 |
| Monthly Revenue Associated with Churned Customers | 101,393 |
| Average Customer Tenure | 24.67 months |
| Total Support Tickets | 3,000 |

## Customer Support Analysis

| Metric | Active Customers | Churned Customers |
|---|---:|---:|
| Total Support Tickets | 2,353 | 647 |
| Average Resolution Time (Hours) | 19.39 | 23.81 |
| Average CSAT Score | 3.85 | 3.70 |
| First Contact Resolution Rate | 61.75% | 5.57% |

## Key Findings
- The overall customer churn proportion is 20.70%.
- Churned customers experience approximately 22.8% longer support resolution times.
- First contact resolution is 56.18 percentage points lower among tickets associated with churned customers.
- Churned customers have lower average customer satisfaction scores.
- Poor support experience is associated with customer churn in the simulated dataset.

## Business Recommendations
- Improve first contact resolution through customer support training.
- Reduce ticket resolution times.
- Prioritise customers with low satisfaction scores.
- Introduce proactive customer retention strategies.
- Regularly monitor churn, revenue, CSAT and FCR metrics.

## How to Run the Project
1. Install MySQL 8.0 or later and MySQL Workbench.
2. Create the customer_churn_analysis database.
3. Import both CSV files as customers and support_interactions tables.
4. Open Customer_Churn_Analysis.sql.
5. Execute the queries section by section.

## Limitations
- The project uses simulated data rather than real company data.
- Observed relationships do not establish causation.
- Support tickets are not restricted to the period before churn.
- Risk classifications use illustrative business rules rather than a validated predictive model.

## Author
Shibangini Ray

BA Economics (Honours with Research)

Interests: Data Analytics, Business Analytics and Econometrics.
