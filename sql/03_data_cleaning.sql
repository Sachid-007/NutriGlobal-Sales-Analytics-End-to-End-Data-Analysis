-- 03: Data cleaning. Run only after reviewing the quality checks.
-- Preserve raw source values; trim surrounding whitespace in text fields.
-- No imputation or deletion is needed for the expected source dataset.
BEGIN;

CREATE TABLE cleaned_supplement_sales AS
SELECT date,
       TRIM(product_name) AS product_name,
       TRIM(category) AS category,
       units_sold, price, revenue, discount, units_returned,
       TRIM(location) AS location,
       TRIM(platform) AS platform
FROM raw_supplement_sales;

ALTER TABLE cleaned_supplement_sales
    ADD PRIMARY KEY (date, product_name),
    ALTER COLUMN category SET NOT NULL,
    ALTER COLUMN units_sold SET NOT NULL,
    ALTER COLUMN price SET NOT NULL,
    ALTER COLUMN revenue SET NOT NULL,
    ALTER COLUMN discount SET NOT NULL,
    ALTER COLUMN units_returned SET NOT NULL,
    ALTER COLUMN location SET NOT NULL,
    ALTER COLUMN platform SET NOT NULL,
    ADD CHECK (product_name <> '' AND category <> '' AND location <> '' AND platform <> ''),
    ADD CHECK (units_sold > 0 AND price > 0 AND revenue > 0),
    ADD CHECK (discount BETWEEN 0 AND 1),
    ADD CHECK (units_returned BETWEEN 0 AND units_sold);

-- Reconcile aggregate counts and metrics after cleaning.
SELECT 'raw' AS stage, COUNT(*) AS rows, SUM(revenue) AS revenue,
       SUM(units_sold) AS units_sold, SUM(units_returned) AS units_returned
FROM raw_supplement_sales
UNION ALL
SELECT 'cleaned', COUNT(*), SUM(revenue), SUM(units_sold), SUM(units_returned)
FROM cleaned_supplement_sales;

COMMIT;
