CREATE DATABASE IF NOT EXISTS customer_churn_analysis;
USE customer_churn_analysis;

USE customer_churn_analysis;
SELECT COUNT(*) FROM customers;
SELECT COUNT(*) FROM support_interactions;

SELECT * FROM customers LIMIT 10;
SELECT * FROM support_interactions LIMIT 10;

DESCRIBE customers;
DESCRIBE support_interactions;


-- SECTION 2: DATA CLEANING AND VALIDATION

SELECT customer_id, COUNT(*) AS duplicate_count
FROM customers
GROUP BY customer_id
HAVING COUNT(*) > 1;

SELECT *
FROM customers
WHERE customer_id IS NULL
   OR customer_name IS NULL
   OR subscription_tier IS NULL
   OR monthly_revenue IS NULL
   OR tenure_months IS NULL
   OR churn_status IS NULL;
   
   SELECT DISTINCT subscription_tier
FROM customers;

SELECT DISTINCT churn_status
FROM customers;

SELECT *
FROM customers
WHERE monthly_revenue <= 0
   OR tenure_months < 0;
   
   SELECT ticket_id, COUNT(*) AS duplicate_count
FROM support_interactions
GROUP BY ticket_id
HAVING COUNT(*) > 1;

SELECT *
FROM support_interactions
WHERE ticket_id IS NULL
   OR customer_id IS NULL
   OR support_channel IS NULL
   OR issue_category IS NULL
   OR resolution_hours IS NULL
   OR first_contact_resolved IS NULL
   OR csat_score IS NULL
   OR ticket_date IS NULL
   OR ticket_status IS NULL;
   
   SELECT *
FROM support_interactions
WHERE resolution_hours < 0
   OR csat_score NOT BETWEEN 1 AND 5
   OR first_contact_resolved NOT IN (0, 1);
   
   SELECT DISTINCT support_channel
FROM support_interactions;
SELECT DISTINCT issue_category
FROM support_interactions;
SELECT s.customer_id
FROM support_interactions s
LEFT JOIN customers c
ON s.customer_id = c.customer_id
WHERE c.customer_id IS NULL;


-- SECTION 3: BUSINESS KPI ANALYSIS


SELECT COUNT(*) AS total_customers
FROM customers;

SELECT COUNT(*) AS active_customers
FROM customers
WHERE churn_status = 0;

SELECT COUNT(*) AS churned_customers
FROM customers
WHERE churn_status = 1;

SELECT ROUND(
    SUM(churn_status) * 100.0 / COUNT(*), 2
) AS churn_rate_percentage
FROM customers;

SELECT ROUND(
    (COUNT(*) - SUM(churn_status)) * 100.0
    / COUNT(*), 2
) AS retention_rate_percentage
FROM customers;

SELECT SUM(monthly_revenue) AS monthly_recurring_revenue
FROM customers
WHERE churn_status = 0;

SELECT SUM(monthly_revenue) AS monthly_revenue_lost
FROM customers
WHERE churn_status = 1;

SELECT ROUND(AVG(tenure_months), 2)
AS average_customer_tenure
FROM customers;


-- SECTION 4: CUSTOMER SEGMENTATION ANALYSIS

SELECT subscription_tier,
       COUNT(*) AS total_customers
FROM customers
GROUP BY subscription_tier
ORDER BY total_customers DESC;

SELECT subscription_tier,
       COUNT(*) AS total_customers,
       SUM(churn_status) AS churned_customers,
       ROUND(SUM(churn_status) * 100.0 /
       COUNT(*), 2) AS churn_rate
FROM customers
GROUP BY subscription_tier
ORDER BY churn_rate DESC;

SELECT subscription_tier,
       SUM(monthly_revenue) AS revenue_lost
FROM customers
WHERE churn_status = 1
GROUP BY subscription_tier
ORDER BY revenue_lost DESC;

SELECT
    CASE
        WHEN tenure_months <= 6 THEN '0-6 Months'
        WHEN tenure_months <= 12 THEN '7-12 Months'
        WHEN tenure_months <= 24 THEN '13-24 Months'
        ELSE '25+ Months'
    END AS tenure_group,
    COUNT(*) AS total_customers,
    SUM(churn_status) AS churned_customers,
    ROUND(SUM(churn_status) * 100.0 /
    COUNT(*), 2) AS churn_rate
FROM customers
GROUP BY tenure_group
ORDER BY churn_rate DESC;

SELECT
    CASE
        WHEN churn_status = 0 THEN 'Active'
        ELSE 'Churned'
    END AS customer_status,
    ROUND(AVG(tenure_months), 2) AS average_tenure
FROM customers
GROUP BY customer_status;


-- SECTION 5: CUSTOMER SUPPORT EXPERIENCE ANALYSIS

SELECT COUNT(*) AS total_support_tickets
FROM support_interactions;

SELECT ROUND(AVG(resolution_hours), 2)
AS average_resolution_hours
FROM support_interactions;

SELECT ROUND(AVG(csat_score), 2)
AS average_csat_score
FROM support_interactions;

SELECT ROUND(
    AVG(first_contact_resolved) * 100, 2
) AS first_contact_resolution_rate
FROM support_interactions;

SELECT issue_category,
       COUNT(*) AS total_tickets
FROM support_interactions
GROUP BY issue_category
ORDER BY total_tickets DESC;

SELECT support_channel,
       COUNT(*) AS total_tickets,
       ROUND(AVG(resolution_hours), 2)
           AS average_resolution_time,
       ROUND(AVG(csat_score), 2)
           AS average_csat,
       ROUND(AVG(first_contact_resolved) * 100, 2)
           AS fcr_rate
FROM support_interactions
GROUP BY support_channel
ORDER BY average_csat DESC;


-- SECTION 6: CUSTOMER SUPPORT AND CHURN ANALYSIS

SELECT
    CASE
        WHEN c.churn_status = 0 THEN 'Active'
        ELSE 'Churned'
    END AS customer_status,
    COUNT(s.ticket_id) AS total_tickets,
    ROUND(AVG(s.resolution_hours), 2)
        AS average_resolution_hours,
    ROUND(AVG(s.csat_score), 2)
        AS average_csat,
    ROUND(AVG(s.first_contact_resolved) * 100, 2)
        AS fcr_rate
FROM customers c
INNER JOIN support_interactions s
ON c.customer_id = s.customer_id
GROUP BY customer_status;


-- SECTION 7: ADVANCED SQL ANALYSIS

WITH customer_tickets AS (
    SELECT c.customer_id,
           c.churn_status,
           COUNT(s.ticket_id) AS ticket_count
    FROM customers c
    LEFT JOIN support_interactions s
    ON c.customer_id = s.customer_id
    GROUP BY c.customer_id, c.churn_status
)
SELECT
    CASE
        WHEN ticket_count = 0 THEN 'No Tickets'
        WHEN ticket_count <= 2 THEN '1-2 Tickets'
        WHEN ticket_count <= 5 THEN '3-5 Tickets'
        ELSE '6+ Tickets'
    END AS ticket_group,
    COUNT(*) AS total_customers,
    SUM(churn_status) AS churned_customers,
    ROUND(SUM(churn_status) * 100.0 /
        COUNT(*), 2) AS churn_rate
FROM customer_tickets
GROUP BY ticket_group
ORDER BY churn_rate DESC;

SELECT DATE_FORMAT(churn_date, '%Y-%m')
       AS churn_month,
       COUNT(*) AS churned_customers,
       SUM(monthly_revenue) AS revenue_lost
FROM customers
WHERE churn_status = 1
GROUP BY churn_month
ORDER BY churn_month;

WITH channel_performance AS (
    SELECT support_channel,
           COUNT(*) AS total_tickets,
           ROUND(AVG(csat_score), 2)
               AS average_csat,
           ROUND(AVG(resolution_hours), 2)
               AS average_resolution_time
    FROM support_interactions
    GROUP BY support_channel
)
SELECT *,
       DENSE_RANK() OVER (
           ORDER BY average_csat DESC
       ) AS satisfaction_rank,
       DENSE_RANK() OVER (
           ORDER BY average_resolution_time ASC
       ) AS resolution_rank
FROM channel_performance;

WITH customer_support AS (
    SELECT c.customer_id,
           c.customer_name,
           c.subscription_tier,
           c.monthly_revenue,
           COUNT(s.ticket_id) AS total_tickets,
           AVG(s.csat_score) AS avg_csat,
           AVG(s.first_contact_resolved) * 100
               AS fcr_rate
    FROM customers c
    INNER JOIN support_interactions s
    ON c.customer_id = s.customer_id
    WHERE c.churn_status = 0
    GROUP BY c.customer_id,
             c.customer_name,
             c.subscription_tier,
             c.monthly_revenue
)
SELECT *,
       CASE
           WHEN avg_csat < 3 AND fcr_rate < 30
               THEN 'High Risk'
           WHEN avg_csat < 4 OR fcr_rate < 50
               THEN 'Medium Risk'
           ELSE 'Low Risk'
       END AS churn_risk
FROM customer_support
ORDER BY
    CASE churn_risk
        WHEN 'High Risk' THEN 1
        WHEN 'Medium Risk' THEN 2
        ELSE 3
    END,
    monthly_revenue DESC;
    
    
    -- SECTION 8: KEY BUSINESS FINDINGS

-- 1. The company has 1,000 customers, of which
--    207 have discontinued their subscriptions.

-- 2. The overall customer churn rate is 20.70%,
--    while the retention rate is 79.30%.

-- 3. Active customers generate monthly recurring
--    revenue of 441,407.

-- 4. Churned customers represent lost monthly
--    subscription revenue of 101,393.

-- 5. Churned customers experience 22.80% longer
--    average support resolution times.

-- 6. First contact resolution is 61.75% for
--    active customers compared to 5.57% for
--    churned customers.

-- 7. Churned customers report lower average
--    customer satisfaction scores.

-- SECTION 9: BUSINESS RECOMMENDATIONS

-- 1. Improve first contact resolution through
--    better customer support training.

-- 2. Reduce ticket resolution time by improving
--    support workflows.

-- 3. Prioritise customers with low satisfaction
--    scores and repeated support issues.

-- 4. Introduce proactive customer retention
--    campaigns for high-risk customers.

-- 5. Monitor churn, CSAT, FCR and monthly
--    recurring revenue regularly.

-- LIMITATIONS:
-- This project uses simulated customer data.
-- Observed associations do not establish causation.
-- Customer risk categories are rule-based and
-- have not been statistically validated.