
-- ==========================================
-- SYNTHETIC MONTHLY SALES TARGETS
-- ==========================================

INSERT INTO sales_targets (
    target_month,
    region,
    sales_target,
    profit_target
)

SELECT
    months.month_start,
    regions.region,
    regions.monthly_sales_target,
    regions.monthly_profit_target

FROM generate_series(
    DATE '2026-01-01',
    DATE '2026-12-01',
    INTERVAL '1 month'
) AS months(month_start)

CROSS JOIN (
    VALUES
        ('West', 65000.00, 9000.00),
        ('East', 60000.00, 8500.00),
        ('Central', 55000.00, 7500.00),
        ('South', 45000.00, 6000.00)
) AS regions(
    region,
    monthly_sales_target,
    monthly_profit_target
)

ON CONFLICT (target_month, region)
DO NOTHING;
