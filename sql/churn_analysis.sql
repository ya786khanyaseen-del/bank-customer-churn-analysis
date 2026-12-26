-- Bank Customer Churn Analysis
-- Works in both SQLite and MySQL Workbench (table: customers, from data/cleaned/churn_cleaned.csv)
-- If using MySQL Workbench, uncomment the line below first:
-- USE bank_churn;

-- Quick sanity check: row count, unique IDs, and nulls in key columns
SELECT
    COUNT(*) AS total_rows,
    COUNT(DISTINCT CustomerId) AS unique_customers,
    SUM(CASE WHEN Geography IS NULL OR age_group IS NULL OR Exited IS NULL THEN 1 ELSE 0 END) AS key_nulls
FROM customers;

-- Q1: How many customers are leaving overall?
-- Using 100.0 so SQLite doesn't do integer division and drop decimals.
SELECT
    COUNT(*) AS total_customers,
    SUM(Exited) AS churned_customers,
    COUNT(*) - SUM(Exited) AS retained_customers,
    ROUND(100.0 * SUM(Exited) / COUNT(*), 2) AS churn_rate_pct
FROM customers;

-- Q2a: Churn by country (flagging small groups so rates aren't misleading)
SELECT
    Geography AS country,
    COUNT(*) AS total_customers,
    SUM(Exited) AS churned_customers,
    ROUND(100.0 * SUM(Exited) / COUNT(*), 2) AS churn_rate_pct,
    CASE
        WHEN COUNT(*) < 100 THEN 'Small (<100) - caution'
        WHEN COUNT(*) < 500 THEN 'Smaller (<500) - note'
        ELSE 'OK'
    END AS group_size_flag
FROM customers
GROUP BY Geography
ORDER BY churn_rate_pct DESC;

-- Q2b: Churn by age group (bands built in Google Sheets from real ages 18-92)
SELECT
    age_group,
    COUNT(*) AS total_customers,
    SUM(Exited) AS churned_customers,
    ROUND(100.0 * SUM(Exited) / COUNT(*), 2) AS churn_rate_pct,
    CASE
        WHEN COUNT(*) < 100 THEN 'Small (<100) - caution'
        WHEN COUNT(*) < 500 THEN 'Smaller (<500) - note'
        ELSE 'OK'
    END AS group_size_flag
FROM customers
GROUP BY age_group
ORDER BY age_group;

-- Q2c: Churn by number of products
-- Note: 3 products (266) and 4 products (60) are small groups, interpret carefully.
SELECT
    NumOfProducts AS num_products,
    COUNT(*) AS total_customers,
    SUM(Exited) AS churned_customers,
    ROUND(100.0 * SUM(Exited) / COUNT(*), 2) AS churn_rate_pct,
    CASE
        WHEN COUNT(*) < 100 THEN 'Small (<100) - caution'
        WHEN COUNT(*) < 500 THEN 'Smaller (<500) - note'
        ELSE 'OK'
    END AS group_size_flag
FROM customers
GROUP BY NumOfProducts
ORDER BY NumOfProducts;

-- Q2d: Churn by active member status (1 = Active, 0 = Inactive)
SELECT
    CASE
        WHEN IsActiveMember = 1 THEN 'Active'
        ELSE 'Inactive'
    END AS activity_status,
    COUNT(*) AS total_customers,
    SUM(Exited) AS churned_customers,
    ROUND(100.0 * SUM(Exited) / COUNT(*), 2) AS churn_rate_pct,
    CASE
        WHEN COUNT(*) < 100 THEN 'Small (<100) - caution'
        WHEN COUNT(*) < 500 THEN 'Smaller (<500) - note'
        ELSE 'OK'
    END AS group_size_flag
FROM customers
GROUP BY IsActiveMember
ORDER BY churn_rate_pct DESC;

-- Extra check: country + activity together
-- Helps spot segments like inactive customers in Germany.
SELECT
    Geography AS country,
    CASE
        WHEN IsActiveMember = 1 THEN 'Active'
        ELSE 'Inactive'
    END AS activity_status,
    COUNT(*) AS total_customers,
    SUM(Exited) AS churned_customers,
    ROUND(100.0 * SUM(Exited) / COUNT(*), 2) AS churn_rate_pct
FROM customers
GROUP BY Geography, IsActiveMember
ORDER BY churn_rate_pct DESC;

-- Extra check: gender
SELECT
    Gender,
    COUNT(*) AS total_customers,
    SUM(Exited) AS churned_customers,
    ROUND(100.0 * SUM(Exited) / COUNT(*), 2) AS churn_rate_pct
FROM customers
GROUP BY Gender
ORDER BY churn_rate_pct DESC;

-- Extra check: zero balance vs positive balance
-- Many accounts (3,617) sit at 0 balance, worth comparing rather than dropping.
SELECT
    CASE
        WHEN Balance = 0 THEN 'Zero Balance'
        ELSE 'Positive Balance'
    END AS balance_group,
    COUNT(*) AS total_customers,
    SUM(Exited) AS churned_customers,
    ROUND(100.0 * SUM(Exited) / COUNT(*), 2) AS churn_rate_pct
FROM customers
GROUP BY balance_group
ORDER BY churn_rate_pct DESC;
