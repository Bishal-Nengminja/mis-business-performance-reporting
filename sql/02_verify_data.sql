
-- 1. TABLE RECORD COUNTS

SELECT 'dim_customer' AS table_name, COUNT(*) AS total_records
FROM dim_customer

UNION ALL

SELECT 'dim_product', COUNT(*)
FROM dim_product

UNION ALL

SELECT 'dim_location', COUNT(*)
FROM dim_location

UNION ALL

SELECT 'fact_sales', COUNT(*)
FROM fact_sales;


-- 2. DUPLICATE ROW ID CHECK

SELECT
    COUNT(*) AS total_records,
    COUNT(DISTINCT row_id) AS unique_row_ids
FROM fact_sales;


-- 3. FOREIGN KEY RELATIONSHIP CHECK

SELECT COUNT(*) AS unmatched_customers
FROM fact_sales f
LEFT JOIN dim_customer c
    ON f.customer_id = c.customer_id
WHERE c.customer_id IS NULL;


SELECT COUNT(*) AS unmatched_products
FROM fact_sales f
LEFT JOIN dim_product p
    ON f.product_id = p.product_id
WHERE p.product_id IS NULL;


SELECT COUNT(*) AS unmatched_locations
FROM fact_sales f
LEFT JOIN dim_location l
    ON f.location_id = l.location_id
WHERE l.location_id IS NULL;


-- 4. SALES SUMMARY

SELECT
    COUNT(*) AS total_transactions,
    ROUND(SUM(sales), 2) AS total_sales,
    ROUND(SUM(profit), 2) AS total_profit,
    SUM(quantity) AS total_quantity,
    ROUND(AVG(discount), 4) AS average_discount
FROM fact_sales;


-- 5. DATE VALIDATION

SELECT
    COUNT(*) FILTER (
        WHERE order_date > CURRENT_DATE
    ) AS future_orders,

    COUNT(*) FILTER (
        WHERE ship_date > CURRENT_DATE
    ) AS future_shipments,

    COUNT(*) FILTER (
        WHERE ship_date < order_date
    ) AS invalid_shipping_dates
FROM fact_sales;
