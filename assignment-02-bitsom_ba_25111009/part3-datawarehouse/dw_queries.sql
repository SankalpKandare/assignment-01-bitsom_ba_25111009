-- ============================================================
-- dw_queries.sql
-- Part 3.2 — Analytical Queries on the Data Warehouse
-- ============================================================

-- Q1: Total sales revenue by product category for each month
SELECT
    dd.year,
    dd.month,
    dd.month_name,
    dp.category,
    SUM(fs.total_revenue)  AS total_revenue,
    SUM(fs.units_sold)     AS total_units
FROM fact_sales fs
JOIN dim_date    dd ON fs.date_id    = dd.date_id
JOIN dim_product dp ON fs.product_id = dp.product_id
GROUP BY dd.year, dd.month, dd.month_name, dp.category
ORDER BY dd.year, dd.month, dp.category;

-- Q2: Top 2 performing stores by total revenue
SELECT
    ds.store_name,
    ds.store_city,
    SUM(fs.total_revenue) AS total_revenue,
    SUM(fs.units_sold)    AS total_units_sold,
    COUNT(fs.sale_id)     AS total_transactions
FROM fact_sales fs
JOIN dim_store ds ON fs.store_id = ds.store_id
GROUP BY ds.store_name, ds.store_city
ORDER BY total_revenue DESC
LIMIT 2;

-- Q3: Month-over-month sales trend across all stores
SELECT
    dd.year,
    dd.month,
    dd.month_name,
    SUM(fs.total_revenue)                                           AS monthly_revenue,
    LAG(SUM(fs.total_revenue)) OVER (ORDER BY dd.year, dd.month)   AS prev_month_revenue,
    ROUND(
        (SUM(fs.total_revenue) - LAG(SUM(fs.total_revenue)) OVER (ORDER BY dd.year, dd.month))
        / NULLIF(LAG(SUM(fs.total_revenue)) OVER (ORDER BY dd.year, dd.month), 0) * 100,
        2
    )                                                               AS mom_growth_pct
FROM fact_sales fs
JOIN dim_date dd ON fs.date_id = dd.date_id
GROUP BY dd.year, dd.month, dd.month_name
ORDER BY dd.year, dd.month;
