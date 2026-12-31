-- Run on a fresh database. On an existing installation, drop/recreate dependent
-- reporting views before running this script because KPI column names have changed.
-- ============================================
-- NutriGlobal Sales Analysis
-- Script 5: Reporting Views
-- ============================================

-- View 1: Overall Sales Overview (vw_sales_overview)

CREATE OR REPLACE VIEW vw_sales_overview AS
SELECT
    SUM(revenue) AS total_revenue,
    SUM(units_sold) AS total_units_sold,
    SUM(units_returned) AS total_units_returned,
    ROUND(AVG(revenue), 2) AS avg_revenue_per_record,
    ROUND(SUM(units_returned) * 100.0 / NULLIF(SUM(units_sold), 0), 2) AS unit_return_rate_pct,
    ROUND(SUM(revenue) / NULLIF(SUM(units_sold), 0), 2) AS revenue_per_unit,
    COUNT(*) AS observation_count
FROM cleaned_supplement_sales;

-- View 2: Country Performance (vw_country_performance)

CREATE OR REPLACE VIEW vw_country_performance AS
SELECT
    location,
    SUM(revenue) AS total_revenue,
    SUM(units_sold) AS total_units_sold,
    SUM(units_returned) AS total_units_returned,
    ROUND(AVG(revenue), 2) AS avg_revenue_per_record,
    COUNT(*) AS observation_count
FROM cleaned_supplement_sales
GROUP BY location
ORDER BY total_revenue DESC;

-- View 3: Category Performance (vw_category_performance)

CREATE OR REPLACE VIEW vw_category_performance AS
SELECT
    category,
    SUM(revenue) AS total_revenue,
    SUM(units_sold) AS total_units_sold,
    SUM(units_returned) AS total_units_returned,
    ROUND(AVG(discount), 2) AS avg_discount,
    ROUND(
        SUM(revenue) * 100.0 /
        SUM(SUM(revenue)) OVER (),
        2
    ) AS revenue_pct,
    COUNT(DISTINCT product_name) AS product_count,
    COUNT(*) AS observation_count,
    ROUND(AVG(revenue), 2) AS avg_revenue_per_product_week,
    ROUND(AVG(units_sold), 2) AS avg_units_per_product_week
FROM cleaned_supplement_sales
GROUP BY category
ORDER BY total_revenue DESC;

-- View 4: Platform Performance (vw_platform_performance)

CREATE OR REPLACE VIEW vw_platform_performance AS
SELECT
    platform,
    SUM(revenue) AS total_revenue,
    SUM(units_sold) AS total_units_sold,
    SUM(units_returned) AS total_units_returned,
    ROUND(AVG(revenue), 2) AS avg_revenue_per_record,
    COUNT(*) AS observation_count
FROM cleaned_supplement_sales
GROUP BY platform
ORDER BY total_revenue DESC;

-- View 5: Monthly Sales Trend (vw_monthly_sales_trend)

CREATE OR REPLACE VIEW vw_monthly_sales_trend AS
SELECT
    DATE_TRUNC('month', date)::date AS month,
    SUM(revenue) AS total_revenue,
    SUM(units_sold) AS total_units_sold,
    SUM(units_returned) AS total_units_returned,
    COUNT(DISTINCT date) AS observed_weeks,
    ROUND(SUM(revenue) / NULLIF(COUNT(DISTINCT date), 0), 2) AS revenue_per_week,
    ROUND(SUM(units_sold)::numeric / NULLIF(COUNT(DISTINCT date), 0), 2) AS units_per_week
FROM cleaned_supplement_sales
GROUP BY DATE_TRUNC('month', date)
ORDER BY month;

-- View 6: Product Performance (vw_product_performance)

CREATE OR REPLACE VIEW vw_product_performance AS
SELECT
    product_name,
    category,
    SUM(revenue) AS total_revenue,
    SUM(units_sold) AS total_units_sold,
    SUM(units_returned) AS total_units_returned,
    ROUND(
        SUM(units_returned) * 100.0 / NULLIF(SUM(units_sold), 0),
        2
    ) AS unit_return_rate_pct
FROM cleaned_supplement_sales
GROUP BY product_name, category
ORDER BY total_revenue DESC;

-- Quarter/platform totals on complete years, normalized by all observed weeks
-- in each quarter (including weeks with no observations for a given platform).
CREATE OR REPLACE VIEW vw_quarterly_platform_performance AS
WITH weeks AS (
    SELECT EXTRACT(QUARTER FROM date)::INT AS quarter,
           COUNT(DISTINCT date) AS observed_weeks
    FROM cleaned_supplement_sales
    WHERE date >= DATE '2020-01-01' AND date < DATE '2025-01-01'
    GROUP BY 1
), totals AS (
    SELECT EXTRACT(QUARTER FROM date)::INT AS quarter, platform,
           SUM(revenue) AS total_revenue
    FROM cleaned_supplement_sales
    WHERE date >= DATE '2020-01-01' AND date < DATE '2025-01-01'
    GROUP BY 1, 2
)
SELECT t.quarter, t.platform, t.total_revenue, w.observed_weeks,
       ROUND(t.total_revenue / NULLIF(w.observed_weeks, 0), 2) AS revenue_per_week
FROM totals t JOIN weeks w USING (quarter);
