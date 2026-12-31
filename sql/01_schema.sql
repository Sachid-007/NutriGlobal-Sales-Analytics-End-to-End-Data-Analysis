-- NutriGlobal Sales Analysis
-- 01: Raw staging table. Run against a fresh PostgreSQL database.
-- Import the Kaggle CSV after this script (see README setup instructions).
-- The CSV column order matches the table below.

CREATE TABLE raw_supplement_sales (
    date DATE,
    product_name TEXT,
    category TEXT,
    units_sold INT,
    price NUMERIC(10,2),
    revenue NUMERIC(10,2),
    discount NUMERIC(10,2),
    units_returned INT,
    location TEXT,
    platform TEXT
);
