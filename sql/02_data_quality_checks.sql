-- 02: Data quality checks. Run after importing the source CSV.
-- Grain: one weekly observation per product, associated with a country and platform.
SELECT * FROM raw_supplement_sales LIMIT 10;
SELECT COUNT(*) AS total_rows FROM raw_supplement_sales;

SELECT
    COUNT(*) FILTER (WHERE date IS NULL) AS null_date,
    COUNT(*) FILTER (WHERE NULLIF(TRIM(product_name), '') IS NULL) AS missing_product,
    COUNT(*) FILTER (WHERE NULLIF(TRIM(category), '') IS NULL) AS missing_category,
    COUNT(*) FILTER (WHERE units_sold IS NULL) AS null_units_sold,
    COUNT(*) FILTER (WHERE price IS NULL) AS null_price,
    COUNT(*) FILTER (WHERE revenue IS NULL) AS null_revenue,
    COUNT(*) FILTER (WHERE discount IS NULL) AS null_discount,
    COUNT(*) FILTER (WHERE units_returned IS NULL) AS null_units_returned,
    COUNT(*) FILTER (WHERE NULLIF(TRIM(location), '') IS NULL) AS missing_location,
    COUNT(*) FILTER (WHERE NULLIF(TRIM(platform), '') IS NULL) AS missing_platform
FROM raw_supplement_sales;

-- Validate product-week grain, including whitespace variants.
SELECT date, TRIM(product_name) AS product_name, COUNT(*) AS duplicate_count
FROM raw_supplement_sales
GROUP BY date, TRIM(product_name)
HAVING COUNT(*) > 1;

SELECT DISTINCT TRIM(location) AS location FROM raw_supplement_sales;
SELECT DISTINCT TRIM(platform) AS platform FROM raw_supplement_sales;
SELECT DISTINCT TRIM(category) AS category FROM raw_supplement_sales;

SELECT
    COUNT(*) FILTER (WHERE units_sold <= 0) AS invalid_units_sold,
    COUNT(*) FILTER (WHERE price <= 0) AS invalid_price,
    COUNT(*) FILTER (WHERE revenue <= 0) AS invalid_revenue,
    COUNT(*) FILTER (WHERE discount NOT BETWEEN 0 AND 1) AS invalid_discount,
    COUNT(*) FILTER (WHERE units_returned < 0 OR units_returned > units_sold) AS invalid_returns,
    COUNT(*) FILTER (WHERE TRIM(location) NOT IN ('USA', 'UK', 'Canada')) AS unexpected_location,
    COUNT(*) FILTER (WHERE TRIM(platform) NOT IN ('Amazon', 'Walmart', 'iHerb')) AS unexpected_platform
FROM raw_supplement_sales;

-- Compare the observed revenue definition with two candidate formulas.
-- Do not apply discounts again without confirming whether price already reflects them.
SELECT
    COUNT(*) AS records_checked,
    COUNT(*) FILTER (WHERE ABS(revenue - ROUND(price * units_sold, 2)) > 0.01) AS price_units_mismatches,
    COUNT(*) FILTER (WHERE ABS(revenue - ROUND(price * units_sold * (1 - discount), 2)) > 0.01) AS discounted_formula_mismatches
FROM raw_supplement_sales;

SELECT MIN(date) AS earliest, MAX(date) AS latest,
       COUNT(DISTINCT date) AS weeks,
       COUNT(DISTINCT TRIM(product_name)) AS products
FROM raw_supplement_sales;

-- Look for gaps in weekly dates and missing product-week observations.
WITH weeks AS (
    SELECT DISTINCT date FROM raw_supplement_sales
), gaps AS (
    SELECT date, LAG(date) OVER (ORDER BY date) AS previous_date FROM weeks
)
SELECT * FROM gaps WHERE date - previous_date <> 7;

SELECT date, COUNT(DISTINCT TRIM(product_name)) AS products
FROM raw_supplement_sales
GROUP BY date
HAVING COUNT(DISTINCT TRIM(product_name)) <>
       (SELECT COUNT(DISTINCT TRIM(product_name)) FROM raw_supplement_sales);

SELECT TRIM(product_name) AS product_name, COUNT(DISTINCT TRIM(category)) AS categories
FROM raw_supplement_sales
GROUP BY TRIM(product_name)
HAVING COUNT(DISTINCT TRIM(category)) <> 1;
