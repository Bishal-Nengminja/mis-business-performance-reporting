
-- ==========================================
-- PROJECT
-- BUSINESS PERFORMANCE REPORTS
-- ==========================================


-- 1. REGION PERFORMANCE

CREATE OR REPLACE VIEW vw_region_performance AS

SELECT
    l.region,

    COUNT(*) AS total_transactions,
    COUNT(DISTINCT f.order_id) AS total_orders,

    SUM(f.quantity) AS total_quantity,

    ROUND(SUM(f.sales), 2) AS total_sales,
    ROUND(SUM(f.profit), 2) AS total_profit,

    ROUND(AVG(f.discount), 4) AS average_discount

FROM fact_sales f

JOIN dim_location l
    ON f.location_id = l.location_id

WHERE f.order_date <= CURRENT_DATE

GROUP BY l.region;


-- 2. CATEGORY PERFORMANCE

CREATE OR REPLACE VIEW vw_category_performance AS

SELECT
    p.category,

    COUNT(*) AS total_transactions,
    COUNT(DISTINCT f.order_id) AS total_orders,

    SUM(f.quantity) AS total_quantity,

    ROUND(SUM(f.sales), 2) AS total_sales,
    ROUND(SUM(f.profit), 2) AS total_profit,

    ROUND(AVG(f.discount), 4) AS average_discount

FROM fact_sales f

JOIN dim_product p
    ON f.product_id = p.product_id

WHERE f.order_date <= CURRENT_DATE

GROUP BY p.category;


-- 3. SUB-CATEGORY PERFORMANCE

CREATE OR REPLACE VIEW vw_subcategory_performance AS

SELECT
    p.category,
    p.sub_category,

    COUNT(*) AS total_transactions,
    COUNT(DISTINCT f.order_id) AS total_orders,

    SUM(f.quantity) AS total_quantity,

    ROUND(SUM(f.sales), 2) AS total_sales,
    ROUND(SUM(f.profit), 2) AS total_profit,

    ROUND(AVG(f.discount), 4) AS average_discount

FROM fact_sales f

JOIN dim_product p
    ON f.product_id = p.product_id

WHERE f.order_date <= CURRENT_DATE

GROUP BY
    p.category,
    p.sub_category;


-- 4. CUSTOMER SEGMENT PERFORMANCE

CREATE OR REPLACE VIEW vw_segment_performance AS

SELECT
    c.segment,

    COUNT(*) AS total_transactions,
    COUNT(DISTINCT f.order_id) AS total_orders,
    COUNT(DISTINCT f.customer_id) AS total_customers,

    SUM(f.quantity) AS total_quantity,

    ROUND(SUM(f.sales), 2) AS total_sales,
    ROUND(SUM(f.profit), 2) AS total_profit,

    ROUND(AVG(f.discount), 4) AS average_discount

FROM fact_sales f

JOIN dim_customer c
    ON f.customer_id = c.customer_id

WHERE f.order_date <= CURRENT_DATE

GROUP BY c.segment;


-- 5. REPORT VALIDATION

SELECT
    'Region Performance' AS report_name,
    COUNT(*) AS total_groups
FROM vw_region_performance

UNION ALL

SELECT
    'Category Performance',
    COUNT(*)
FROM vw_category_performance

UNION ALL

SELECT
    'Sub-category Performance',
    COUNT(*)
FROM vw_subcategory_performance

UNION ALL

SELECT
    'Customer Segment Performance',
    COUNT(*)
FROM vw_segment_performance;
