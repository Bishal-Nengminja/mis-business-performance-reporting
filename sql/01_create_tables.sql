
-- ==========================================
-- PROJECT 02
-- MIS & BUSINESS PERFORMANCE REPORTING
-- DATABASE SCHEMA
-- ==========================================

-- 1. CUSTOMER DIMENSION
CREATE TABLE IF NOT EXISTS dim_customer (
    customer_id VARCHAR(50) PRIMARY KEY,
    customer_name VARCHAR(150) NOT NULL,
    segment VARCHAR(50)
);

-- 2. PRODUCT DIMENSION
CREATE TABLE IF NOT EXISTS dim_product (
    product_id VARCHAR(50) PRIMARY KEY,
    category VARCHAR(100),
    sub_category VARCHAR(100),
    product_name VARCHAR(255)
);

-- 3. LOCATION DIMENSION
CREATE TABLE IF NOT EXISTS dim_location (
    location_id BIGINT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    country_region VARCHAR(100),
    city VARCHAR(100),
    state_province VARCHAR(100),
    postal_code VARCHAR(20),
    region VARCHAR(50),

    CONSTRAINT uq_location UNIQUE (
        country_region,
        city,
        state_province,
        postal_code,
        region
    )
);

-- 4. SALES FACT TABLE
CREATE TABLE IF NOT EXISTS fact_sales (
    row_id BIGINT PRIMARY KEY,
    order_id VARCHAR(50) NOT NULL,

    order_date DATE NOT NULL,
    ship_date DATE NOT NULL,
    ship_mode VARCHAR(50),

    customer_id VARCHAR(50) NOT NULL,
    product_id VARCHAR(50) NOT NULL,
    location_id BIGINT NOT NULL,

    sales NUMERIC(12,2) NOT NULL,
    quantity INTEGER NOT NULL,
    discount NUMERIC(5,4) NOT NULL,
    profit NUMERIC(12,2) NOT NULL,

    CONSTRAINT fk_sales_customer
        FOREIGN KEY (customer_id)
        REFERENCES dim_customer(customer_id),

    CONSTRAINT fk_sales_product
        FOREIGN KEY (product_id)
        REFERENCES dim_product(product_id),

    CONSTRAINT fk_sales_location
        FOREIGN KEY (location_id)
        REFERENCES dim_location(location_id),

    CONSTRAINT chk_sales_nonnegative
        CHECK (sales >= 0),

    CONSTRAINT chk_quantity_positive
        CHECK (quantity > 0),

    CONSTRAINT chk_discount_range
        CHECK (discount BETWEEN 0 AND 1),

    CONSTRAINT chk_shipping_dates
        CHECK (ship_date >= order_date)
);
