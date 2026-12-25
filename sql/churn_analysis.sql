-- =====================================================================
-- Bank Customer Churn Analysis (Compatible with SQLite & MySQL Workbench)
-- Table: customers (10,000 rows, 13 columns, no Surname / RowNumber)
-- Source: data/cleaned/churn_cleaned.csv
--
-- If running in MySQL Workbench:
--   1. Create a schema named `bank_churn`
--   2. Import `data/cleaned/churn_cleaned.csv` into table `customers`
--   3. Uncomment the next line and run the queries below:
-- USE bank_churn;
--
-- Goals:
--   Q1. How many customers are leaving?
--   Q2. Which groups are most likely to leave?
--
-- Note: In SQLite, dividing two whole numbers drops decimals.
--       We multiply by 100.0 so churn_rate_pct shows accurate decimals.
--       (This also works cleanly in MySQL.)
--       Correlation/association only: these queries show patterns,
--       NOT proof that any single factor causes churn.
-- =====================================================================


-- ---------------------------------------------------------------------
-- 0. Quick Data Check: verify row count and unique customers
-- ---------------------------------------------------------------------
SELECT
    COUNT(*) AS total_rows,
    COUNT(DISTINCT CustomerId) AS unique_customers,
    SUM(CASE WHEN Geography IS NULL OR age_group IS NULL OR Exited IS NULL THEN 1 ELSE 0 END) AS key_nulls
FROM customers;


-- ---------------------------------------------------------------------
-- 1. Q1 — Overall Churn: How many customers are leaving?
-- ---------------------------------------------------------------------
SELECT
    COUNT(*) AS total_customers,
    SUM(Exited) AS churned_customers,
    COUNT(*) - SUM(Exited) AS retained_customers,
    ROUND(100.0 * SUM(Exited) / COUNT(*), 2) AS churn_rate_pct
FROM customers;


-- ---------------------------------------------------------------------
-- 2. Q2a — Churn by Country (Geography)
--    Shows customer count, churned count, churn rate, and group-size flag
-- ---------------------------------------------------------------------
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


-- ---------------------------------------------------------------------
-- 3. Q2b — Churn by Age Group
--    Age bands were created during cleaning from real ages (18 to 92).
-- ---------------------------------------------------------------------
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


-- ---------------------------------------------------------------------
-- 4. Q2c — Churn by Number of Products (NumOfProducts)
--    Watch the group_size_flag! Customers with 3 or 4 products are small groups.
-- ---------------------------------------------------------------------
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


-- ---------------------------------------------------------------------
-- 5. Q2d — Churn by Active Member Status (IsActiveMember)
--    1 = Active, 0 = Inactive
-- ---------------------------------------------------------------------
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


-- ---------------------------------------------------------------------
-- 6. Bonus Context Check — Country x Activity Status
--    Helps spot combined patterns (e.g., inactive customers in high-churn countries)
-- ---------------------------------------------------------------------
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


-- ---------------------------------------------------------------------
-- 7. Bonus Context Check — Churn by Gender & Zero vs Positive Balance
-- ---------------------------------------------------------------------
SELECT
    Gender,
    COUNT(*) AS total_customers,
    SUM(Exited) AS churned_customers,
    ROUND(100.0 * SUM(Exited) / COUNT(*), 2) AS churn_rate_pct
FROM customers
GROUP BY Gender
ORDER BY churn_rate_pct DESC;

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
