
CREATE OR REPLACE VIEW vw_executive_kpi_summary AS
SELECT
    COUNT(*) AS total_transactions,
    COUNT(DISTINCT order_id) AS total_orders,
    COUNT(DISTINCT customer_id) AS total_customers,
    COUNT(DISTINCT product_id) AS total_products,

    ROUND(SUM(sales), 2) AS total_sales,
    ROUND(SUM(profit), 2) AS total_profit,
    SUM(quantity) AS total_quantity,

    ROUND(AVG(discount)::NUMERIC, 4) AS average_discount,

    ROUND(
        SUM(profit) / NULLIF(SUM(sales), 0) * 100,
        2
    ) AS profit_margin_percentage,

    MIN(order_date) AS first_order_date,
    MAX(order_date) AS last_order_date

FROM fact_sales
WHERE order_date <= CURRENT_DATE;

