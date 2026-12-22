
-- ==========================================
-- PROJECT 02
-- DAILY, WEEKLY & MONTHLY MIS REPORTS
-- ==========================================

-- 1. DAILY MIS REPORT

CREATE OR REPLACE VIEW vw_daily_mis AS
SELECT
    order_date,
    COUNT(*) AS total_transactions,
    COUNT(DISTINCT order_id) AS total_orders,
    SUM(quantity) AS total_quantity,
    ROUND(SUM(sales), 2) AS total_sales,
    ROUND(SUM(profit), 2) AS total_profit,
    ROUND(AVG(discount), 4) AS average_discount

FROM fact_sales

WHERE order_date <= CURRENT_DATE

GROUP BY order_date;


-- 2. WEEKLY MIS REPORT

CREATE OR REPLACE VIEW vw_weekly_mis AS
SELECT
    DATE_TRUNC('week', order_date)::DATE AS week_start_date,
    (DATE_TRUNC('week', order_date)::DATE + 6)
        AS week_end_date,

    COUNT(*) AS total_transactions,
    COUNT(DISTINCT order_id) AS total_orders,
    SUM(quantity) AS total_quantity,
    ROUND(SUM(sales), 2) AS total_sales,
    ROUND(SUM(profit), 2) AS total_profit,
    ROUND(AVG(discount), 4) AS average_discount

FROM fact_sales

WHERE order_date <= CURRENT_DATE

GROUP BY DATE_TRUNC('week', order_date)::DATE;


-- 3. MONTHLY MIS REPORT

CREATE OR REPLACE VIEW vw_monthly_mis AS
SELECT
    DATE_TRUNC('month', order_date)::DATE AS month_start_date,

    COUNT(*) AS total_transactions,
    COUNT(DISTINCT order_id) AS total_orders,
    SUM(quantity) AS total_quantity,
    ROUND(SUM(sales), 2) AS total_sales,
    ROUND(SUM(profit), 2) AS total_profit,
    ROUND(AVG(discount), 4) AS average_discount

FROM fact_sales

WHERE order_date <= CURRENT_DATE

GROUP BY DATE_TRUNC('month', order_date)::DATE;


-- 4. VIEW SUMMARY

SELECT
    'Daily MIS' AS report_name,
    COUNT(*) AS reporting_periods
FROM vw_daily_mis

UNION ALL

SELECT
    'Weekly MIS',
    COUNT(*)
FROM vw_weekly_mis

UNION ALL

SELECT
    'Monthly MIS',
    COUNT(*)
FROM vw_monthly_mis;
