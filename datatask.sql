-- 1️⃣ Create Database
CREATE DATABASE sales_analysis;
USE sales_analysis;

-- 2️⃣ Create Table
CREATE TABLE online_sales (
    order_id INT,
    product_id INT,
    order_date DATE,
    amount DECIMAL(10,2)
);

-- 3️⃣ Insert Sample Data
INSERT INTO online_sales (order_id, product_id, order_date, amount) VALUES
(101, 1, '2024-01-05', 1200),
(102, 2, '2024-01-08', 850),
(103, 1, '2024-02-12', 950),
(104, 5, '2024-02-25', 1300),
(105, 3, '2024-03-03', 1100),
(106, 4, '2024-03-21', 1400),
(107, 2, '2024-03-27', 1600),
(108, 1, '2024-04-10', 1800),
(109, 3, '2024-04-17', 900),
(110, 4, '2024-05-01', 2000);

-- 4️⃣ Monthly Revenue + Order Volume Analysis
SELECT
    YEAR(order_date) AS year,
    MONTH(order_date) AS month,
    SUM(amount) AS total_revenue,
    COUNT(DISTINCT order_id) AS order_volume
FROM
    online_sales
GROUP BY
    YEAR(order_date),
    MONTH(order_date)
ORDER BY
    year, month;

-- 5️⃣ Monthly Trend for a Specific Year (Example: 2024)
SELECT
    YEAR(order_date) AS year,
    MONTH(order_date) AS month,
    SUM(amount) AS total_revenue,
    COUNT(DISTINCT order_id) AS order_volume
FROM
    online_sales
WHERE
    YEAR(order_date) = 2024
GROUP BY
    year, month
ORDER BY
    month;

-- 6️⃣ Trend Between Date Range
SELECT
    YEAR(order_date) AS year,
    MONTH(order_date) AS month,
    SUM(amount) AS total_revenue,
    COUNT(DISTINCT order_id) AS order_volume
FROM
    online_sales
WHERE
    order_date BETWEEN '2024-01-01' AND '2024-06-30'
GROUP BY
    year, month
ORDER BY
    year, month;

-- 7️⃣ Limit Results (Top 6 Months)
SELECT
    YEAR(order_date) AS year,
    MONTH(order_date) AS month,
    SUM(amount) AS total_revenue,
    COUNT(DISTINCT order_id) AS order_volume
FROM
    online_sales
GROUP BY
    YEAR(order_date),
    MONTH(order_date)
ORDER BY
    year, month
LIMIT 6;
