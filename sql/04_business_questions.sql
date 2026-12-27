-- Sales Performance
-- 1. Total revenue and total units sold 

SELECT 
    SUM(revenue) AS total_revenue,
    SUM(units_sold) AS total_units_sold,
    SUM(units_returned) AS total_units_returned
FROM cleaned_supplement_sales;
 -- 22913280.45 total revenue, 658478 total units sold, 6714 total units returned

-- 2. Revenue by product — which products generate the most recorded revenue
SELECT 
    product_name,
    SUM(revenue) AS total_revenue,
    SUM(units_sold) AS total_units_sold
FROM cleaned_supplement_sales
GROUP BY product_name
ORDER BY total_revenue DESC;
-- Biotin makes the most money and Zinc comes second



-- 3. Revenue by category
SELECT 
    category,
    SUM(revenue) AS total_revenue,
    ROUND(SUM(revenue) * 100.0 / SUM(SUM(revenue)) OVER (), 2) AS revenue_pct
FROM cleaned_supplement_sales
GROUP BY category
ORDER BY total_revenue DESC;

-- Vitamin is the top category and Mineral is the 2nd



-- Geographic Performance
-- 4. Revenue by country
SELECT 
    location,
    SUM(revenue) AS total_revenue,
    SUM(units_sold) AS total_units_sold,
    ROUND(AVG(revenue), 2) AS avg_revenue_per_record
FROM cleaned_supplement_sales
GROUP BY location
ORDER BY total_revenue DESC;




-- Marketplace Performance
-- 5. Revenue by platform:
SELECT 
    platform,
    SUM(revenue) AS total_revenue,
    SUM(units_sold) AS total_units_sold,
    ROUND(AVG(revenue), 2) AS avg_revenue_per_record
FROM cleaned_supplement_sales
GROUP BY platform
ORDER BY total_revenue DESC;




-- Product Performance
--6. Return rate by product — compares unit return rates:
SELECT 
    product_name,
    SUM(units_sold) AS total_units_sold,
    SUM(units_returned) AS total_units_returned,
    ROUND(SUM(units_returned) * 100.0 / NULLIF(SUM(units_sold), 0), 2) AS unit_return_rate_pct
FROM cleaned_supplement_sales
GROUP BY product_name
ORDER BY unit_return_rate_pct DESC;




--Time Analysis
--7. Revenue by year — shows overall growth or decline:
SELECT 
    EXTRACT(YEAR FROM date) AS year,
    SUM(revenue) AS total_revenue,
    SUM(units_sold) AS total_units_sold
FROM cleaned_supplement_sales
GROUP BY year
ORDER BY year;




-- 8. Revenue by month across all years — describes monthly totals within each year:
WITH monthly_revenue AS (
    SELECT
        EXTRACT(YEAR FROM date)::INT AS year,
        EXTRACT(MONTH FROM date)::INT AS month_num,
        TO_CHAR(date, 'Month') AS month_name,
        SUM(revenue) AS total_revenue
    FROM cleaned_supplement_sales
    GROUP BY
        EXTRACT(YEAR FROM date),
        EXTRACT(MONTH FROM date),
        TO_CHAR(date, 'Month')
		),
ranked_months AS (
    SELECT
        year,
        month_num,
        month_name,
        total_revenue,
        ROW_NUMBER() OVER (PARTITION BY year ORDER BY total_revenue DESC) AS high_rank,
        ROW_NUMBER() OVER (PARTITION BY year ORDER BY total_revenue ASC) AS low_rank
    FROM monthly_revenue
)
SELECT
    year,
    MAX(CASE WHEN high_rank = 1 THEN month_name END) AS highest_revenue_month,
    MAX(CASE WHEN high_rank = 1 THEN total_revenue END) AS highest_revenue,
    MAX(CASE WHEN low_rank = 1 THEN month_name END) AS lowest_revenue_month,
    MAX(CASE WHEN low_rank = 1 THEN total_revenue END) AS lowest_revenue
FROM ranked_months
GROUP BY year
ORDER BY year;




-- 9. Monthly revenue trend over time — full time series:
SELECT 
    DATE_TRUNC('month', date)::date AS month,
    SUM(revenue) AS total_revenue,
    SUM(units_sold) AS total_units_sold
FROM cleaned_supplement_sales
GROUP BY 1
ORDER BY 1;



-- 10. Revenue and units by category AND location — which category dominates in which country:

SELECT 
    location,
    category,
    SUM(revenue) AS total_revenue,
    ROUND(SUM(revenue) * 100.0 / SUM(SUM(revenue)) OVER (PARTITION BY location), 2) AS pct_of_country_revenue
FROM cleaned_supplement_sales
GROUP BY location, category
ORDER BY location, total_revenue DESC;




-- 11. Platform performance by country — which platform dominates where:
SELECT 
    location,
    platform,
    SUM(revenue) AS total_revenue,
    SUM(units_sold) AS total_units_sold,
    ROUND(SUM(revenue) * 100.0 / SUM(SUM(revenue)) OVER (PARTITION BY location), 2) AS pct_of_country_revenue
FROM cleaned_supplement_sales
GROUP BY location, platform
ORDER BY location, total_revenue DESC;



-- 12. ========================================================
-- Trend Analysis 2: Year-over-Year (YoY) Performance Growth
-- NOTE: We filter out 2025 because it contains partial-year 
-- data (up to March 2025), which would skew annual trends.
-- ========================================================
WITH yearly AS (
    SELECT
        EXTRACT(YEAR FROM date)::INT AS year,
        SUM(revenue) AS total_revenue
    FROM cleaned_supplement_sales
    WHERE EXTRACT(YEAR FROM date) < 2025 -- Excludes incomplete 2025 data
    GROUP BY year
)
SELECT
    year,
    total_revenue,
    LAG(total_revenue) OVER (ORDER BY year) AS prev_year_revenue,
    ROUND(
        (total_revenue - LAG(total_revenue) OVER (ORDER BY year)) * 100.0 / 
        NULLIF(LAG(total_revenue) OVER (ORDER BY year), 0), 
        2
    ) AS yoy_growth_pct
FROM yearly
ORDER BY year;




-- Discount Analysis
-- 13. Average discount by category — compares observed discount levels

SELECT
    category,
    ROUND(AVG(discount), 2) AS avg_discount,
    ROUND(MAX(discount), 2) AS max_discount,
    ROUND(MIN(discount), 2) AS min_discount
FROM cleaned_supplement_sales
GROUP BY category
ORDER BY avg_discount DESC;



-- 14. Category performance normalized by observed product-week records.
SELECT category, COUNT(DISTINCT product_name) AS products,
       COUNT(*) AS product_week_records,
       SUM(revenue) AS total_revenue,
       ROUND(AVG(revenue), 2) AS avg_revenue_per_product_week,
       ROUND(AVG(units_sold), 2) AS avg_units_per_product_week
FROM cleaned_supplement_sales
GROUP BY category
ORDER BY avg_revenue_per_product_week DESC;

-- 15. Quarterly comparison: complete years only, normalized by observed weeks.
SELECT EXTRACT(QUARTER FROM date)::INT AS quarter,
       COUNT(DISTINCT date) AS observed_weeks,
       SUM(revenue) AS total_revenue,
       ROUND(SUM(revenue) / NULLIF(COUNT(DISTINCT date), 0), 2) AS revenue_per_week
FROM cleaned_supplement_sales
WHERE date >= DATE '2020-01-01' AND date < DATE '2025-01-01'
GROUP BY 1
ORDER BY 1;

-- 16. Monthly totals and weekly-normalized trend (all available dates).
SELECT DATE_TRUNC('month', date)::date AS month,
       COUNT(DISTINCT date) AS observed_weeks,
       SUM(revenue) AS total_revenue,
       ROUND(SUM(revenue) / NULLIF(COUNT(DISTINCT date), 0), 2) AS revenue_per_week,
       ROUND(SUM(units_sold)::numeric / NULLIF(COUNT(DISTINCT date), 0), 2) AS units_per_week
FROM cleaned_supplement_sales
GROUP BY 1
ORDER BY 1;

-- 17. Country/platform comparisons account for unequal observation counts.
SELECT location, platform, COUNT(*) AS records, SUM(revenue) AS total_revenue,
       ROUND(AVG(revenue), 2) AS avg_revenue_per_record,
       ROUND(AVG(units_sold), 2) AS avg_units_per_record
FROM cleaned_supplement_sales
GROUP BY location, platform
ORDER BY location, total_revenue DESC;
