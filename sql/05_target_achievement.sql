
-- ==========================================
-- TARGET VS ACHIEVEMENT
-- ==========================================

CREATE TABLE IF NOT EXISTS sales_targets (
    target_id BIGINT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,

    target_month DATE NOT NULL,
    region VARCHAR(50) NOT NULL,

    sales_target NUMERIC(14,2) NOT NULL,
    profit_target NUMERIC(14,2),

    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,

    CONSTRAINT uq_month_region
        UNIQUE (target_month, region),

    CONSTRAINT chk_sales_target
        CHECK (sales_target > 0)
);


-- MONTHLY TARGET VS ACTUAL REPORT

CREATE OR REPLACE VIEW vw_target_achievement AS

WITH actual_sales AS (

    SELECT
        DATE_TRUNC('month', f.order_date)::DATE AS target_month,
        l.region,

        ROUND(SUM(f.sales), 2) AS actual_sales,
        ROUND(SUM(f.profit), 2) AS actual_profit,
        COUNT(DISTINCT f.order_id) AS total_orders

    FROM fact_sales f

    JOIN dim_location l
        ON f.location_id = l.location_id

    WHERE f.order_date <= CURRENT_DATE

    GROUP BY
        DATE_TRUNC('month', f.order_date)::DATE,
        l.region
)

SELECT
    t.target_month,
    t.region,

    t.sales_target,
    COALESCE(a.actual_sales, 0) AS actual_sales,

    ROUND(
        COALESCE(a.actual_sales, 0) - t.sales_target,
        2
    ) AS sales_variance,

    ROUND(
        COALESCE(a.actual_sales, 0) * 100.0
        / NULLIF(t.sales_target, 0),
        2
    ) AS achievement_percentage,

    t.profit_target,
    COALESCE(a.actual_profit, 0) AS actual_profit,

    COALESCE(a.total_orders, 0) AS total_orders,

    CASE
        WHEN COALESCE(a.actual_sales, 0) >= t.sales_target
            THEN 'Target Achieved'
        ELSE 'Below Target'
    END AS performance_status

FROM sales_targets t

LEFT JOIN actual_sales a
    ON t.target_month = a.target_month
    AND t.region = a.region;
