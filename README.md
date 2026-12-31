

# Project Background

> **💡 This project is based on a fictional company using a publicly available dataset from Kaggle.**

NutriGlobal is a global health and wellness company specializing in nutritional supplements and wellness products, selling through online marketplaces across multiple countries.

The company offers supplements—including proteins, vitamins, and omega products—through Amazon, Walmart, and iHerb across the USA, UK, and Canada.

This fictional case study examines which products, markets and channels contribute to recorded sales and how performance compares after accounting for observation coverage. This project analyzes NutriGlobal's historical sales data to uncover actionable insights and support data-driven business decision-making.

This analysis focuses on the following key business areas:

- **Sales Performance:** Evaluate overall revenue, units sold, average revenue per product-week, and unit return rate.
- **Product Performance:** Identify top-performing product categories and products based on revenue.
- **Platform Performance:** Compare sales performance across Amazon, Walmart, and iHerb.
- **Geographic Performance:** Analyze revenue across the USA, UK, and Canada.
- **Sales Trends:** Examine monthly and quarterly sales patterns to identify business trends.

  The interactive Tableau dashboard can be viewed here.

> 🔗 **Tableau Public Dashboard:** *([here](https://public.tableau.com/app/profile/sachidananda.swain6437/viz/NutriGlobalSalesDashboard/GlobalNutritionSalesDashboard?publish=yes))*

The SQL queries used to inspect and perform data quality checks can be found [here](sql/02_data_quality_checks.sql).

The SQL queries used to clean and prepare the dataset can be found [here](sql/03_data_cleaning.sql).

The SQL queries used to answer key business questions can be found [here](sql/04_business_questions.sql).

The SQL reporting views created for dashboard development can be found [here](sql/05_reporting_views.sql).

The complete exploratory data analysis (EDA) and visualization notebook can be found [here](notebooks/nutriglobal_analysis.ipynb).

# Data Structure & Initial Checks

The analysis is based on a cleaned sales dataset containing **4,384 weekly product-sales observations** of nutritional supplement sales across **three countries (USA, UK, and Canada)** from **January 6, 2020 to March 31, 2025**. Each record represents one product in one week, associated with a country and marketplace with information on product category, sales platform, pricing, discounts, revenue, units sold, and product returns.

> **Dataset Source:** [Supplement Sales Data Dataset (Kaggle)](https://www.kaggle.com/datasets/zahidmughal2343/supplement-sales-data)

The dataset includes the following key business dimensions:

![Data Structure](Images/NutriGlobal_schema_reference_style.png)

Prior to beginning the analysis, a series of SQL-based data quality checks were performed to validate data completeness, identify missing values, detect duplicate records, verify numeric ranges, and ensure consistency across business fields.

The SQL queries used to inspect and perform data quality checks can be found [here](sql/02_data_quality_checks.sql).

# Executive Summary

This analysis examines NutriGlobal's historical sales performance from **January 6, 2020 to March 31, 2025** to identify the products, sales channels, and markets contributing most to overall business performance.

Overall, NutriGlobal generated **$22.91M** in revenue from **658,478 units sold**, with a **1.02% unit return rate** and an **average revenue per product-week of $5,227**. Full-year revenue remained relatively stable from 2020 through 2024.

Among product categories, **Vitamins** and **Minerals** generated the highest revenue, together contributing more than one-third of total sales. From a geographic perspective, **Canada** recorded the highest total revenue, while **iHerb** led total platform revenue. These rankings should be interpreted alongside observation counts and normalized measures.

The dashboard below covers January 2020–March 2025. The quarterly heatmap is restricted to 2020–2024: cell labels show total recorded revenue and colour represents average weekly revenue. The monthly line shows total monthly revenue, with average weekly revenue available in the tooltip.

![NutriGlobal Sales Dashboard — January 2020 to March 2025](Images/dashboard%20for%20nutriglob.png)

The remainder of this report explores these findings in greater detail, highlighting performance across products, markets, sales platforms, and time to identify opportunities for continued business growth.

# Insights Deep Dive

The following sections explore the key drivers of NutriGlobal's sales performance, focusing on product categories, geographic markets, sales platforms, and long-term sales trends. The insights below are supported by the SQL reporting views and the executed Python notebook.

### Product Performance

Product category analysis shows that **Vitamins** and **Minerals** were the company's strongest revenue-generating categories, contributing approximately **$4.30M** and **$4.28M** in total revenue, respectively.

Vitamin and Mineral each contain three products. After normalization, Amino Acid leads average revenue per product-week ($5,346), versus $5,231 for Vitamin and $5,202 for Mineral. Average units sold per product-week are similar across categories; total revenue alone does not establish stronger demand.

![Revenue by Product Category](Images/output3.png)

   ### Geographic Performance

Among the three markets analyzed, **Canada** generated the highest total revenue at approximately **$7.85M**, outperforming both the USA and the UK.

Canada also has the most observations (1,507). The USA leads average revenue per observation ($5,250 versus Canada's $5,208); this does not establish market penetration or customer demand.

![Revenue by country](Images/output4.png)

   ### Platform Performance

Sales performance across online marketplaces remained competitive, with **iHerb** generating approximately **$7.86M** in total revenue, making it the company's highest-performing sales platform.

Amazon and Walmart followed closely. iHerb's average revenue per observation ($5,240) is only about 0.15% higher than Walmart's ($5,233).

![Revenue by Platform](Images/output5.png)
   ### Sales Trend Analysis

Monthly sales remained relatively stable throughout the analysis period, with revenue generally ranging between **$300K** and **$450K** per month.

Monthly totals reflect four or five weekly observation dates. May 2023 recorded $450,801 over five weeks; June recorded $377,007 over four weeks, but weekly revenue rose from $90,160 to $94,252. For quarterly seasonality, compare 2020–2024 only and normalize by observed weeks ($83.2K–$84.5K per week). Q1 2025 remains included in historical totals, not full-year YoY comparisons.

![Average weekly revenue by month](Images/output6.png)

   ### Top Products

Product-level analysis highlights the individual supplements contributing the highest revenue across the business. Biotin leads total recorded revenue ($1.49M), but the difference between the highest and lowest products is only about 9.2% relative to the lowest. Cumulative rankings do not establish consistent outperformance over time.

Monitor product-level sales and unit returns before making inventory or promotional decisions.

![Top 10 Products by Revenue](Images/output7.png)

   # Recommendations

Based on the findings from this analysis, the following recommendations could help NutriGlobal strengthen business performance and support future growth:

- **Compare products on equal footing:** Use revenue and units per product-week alongside category totals before prioritizing investment.
- **Investigate country and marketplace differences:** Compare observation counts and normalized metrics before recommending changes in channel or market allocation.
- **Monitor weekly-normalized trends:** Compare equivalent time periods and track unit return rates without inferring customer satisfaction.
- **Evaluate discounts with additional evidence:** The observed association does not establish causal effectiveness; pricing definitions and controlled comparisons are needed.



  # Assumptions & Caveats

Throughout this analysis, the following assumptions and limitations should be considered when interpreting the results:

- **Fictional Company:** NutriGlobal is a fictional company created for this portfolio project. The analysis is based on a real, publicly available dataset from Kaggle.

- **Dataset Scope:** The dataset contains weekly product-sales observations from **2020 to 2025** across the USA, UK, and Canada. Results are limited to the available data and may not represent the company's complete business operations.

- **Partial 2025 Data:** The dataset includes sales records only through the first quarter of **2025**. As a result, year-over-year comparisons involving 2025 were excluded to avoid misleading conclusions.

- **Revenue-Based Analysis:** Business performance was evaluated using revenue, units sold, average revenue per product-week, and unit return rate. Since product cost and profit margin information were not available, profitability could not be analyzed.

- **Historical Analysis:** This project focuses on descriptive analytics using historical sales data. The findings explain past business performance and should not be interpreted as predictive forecasts.

  # Metric Definitions & Setup

| Metric | Definition |
|---|---|
| Recorded revenue | Sum of source revenue; reconciles to price × units sold in the matching public dataset |
| Average revenue per product-week | Total revenue / observed product-week records; not average order value |
| Unit return rate | Total units returned / total units sold × 100 |
| Revenue per unit | Recorded revenue / units sold |
| Revenue per week | Recorded revenue / distinct observed weekly dates in the period |

The data has 16 products and 274 weekly dates (4,384 product-week observations). Each observation has a country and platform; this is not a complete product × country × platform panel. Orders, customers, costs, inventory and causal promotion effects are not measured. Recorded revenue equals price × units sold in the matching dataset; whether price already reflects discount is unconfirmed. Do not subtract discount again without a source definition.

## Reproduce locally

1. Install PostgreSQL and Python. Download the CSV from the Kaggle source above; its columns must match the schema order.
2. Create a fresh database called `nutriglobal`. From the repository root run the following in a terminal (replace the CSV path):

```sh
psql -U postgres -d nutriglobal -v ON_ERROR_STOP=1 -f sql/01_schema.sql
psql -U postgres -d nutriglobal -v ON_ERROR_STOP=1 -c "\\copy raw_supplement_sales FROM '/path/to/Supplement_Sales_Weekly_Expanded.csv' WITH (FORMAT csv, HEADER true)"
psql -U postgres -d nutriglobal -v ON_ERROR_STOP=1 -f sql/02_data_quality_checks.sql
```

Review quality-check results before continuing (expected 4,384 rows, no invalid required values or duplicate product-weeks, and no price × units revenue mismatches). The discounted-formula mismatch count is diagnostic, not a failing check.

```sh
psql -U postgres -d nutriglobal -v ON_ERROR_STOP=1 -f sql/03_data_cleaning.sql
psql -U postgres -d nutriglobal -v ON_ERROR_STOP=1 -f sql/04_business_questions.sql
psql -U postgres -d nutriglobal -v ON_ERROR_STOP=1 -f sql/05_reporting_views.sql
python -m venv .venv
# Activate the virtual environment for your operating system.
python -m pip install -r requirements.txt
```

3. Set the environment variable `DB_PASSWORD` locally (never commit it); optional variables are `DB_USER`, `DB_HOST`, `DB_PORT`, and `DB_NAME`. Defaults are postgres, localhost, 5432 and nutriglobal. Launch JupyterLab from the same environment and run [the notebook](notebooks/nutriglobal_analysis.ipynb) from top to bottom. Existing database installations should use a fresh database or explicitly migrate the renamed views. The committed notebook includes verified outputs from the automated execution described below.
4. To reproduce the Tableau dashboard, connect Tableau to the cleaned product-week data. Use `AVG([Revenue])` for Average Revenue per Product-Week and `SUM([Units Returned]) / SUM([Units Sold])` for Unit Return Rate (percentage format). For the quarterly heatmap, restrict the year context filter to 2020–2024 on that worksheet only; show `SUM([Revenue])` as labels and `SUM([Revenue]) / MIN({ FIXED DATEPART('quarter', [Date]) : COUNTD([Date]) })` as colour. For the monthly chart, retain all dates, plot monthly `SUM([Revenue])`, and include `SUM([Revenue]) / COUNTD([Date])` in the tooltip. These calculations are equivalent to the corresponding SQL metrics at the displayed grain. The published workbook is linked above; the editable workbook is not included in this repository.

## Validation

All five SQL scripts and all notebook code cells were successfully executed on PostgreSQL 16 and Python 3.12 in [GitHub Actions](https://github.com/Sachid-007/NutriGlobal-Sales-Analytics-End-to-End-Data-Analysis/actions/runs/52896134611). The validation uses a [pinned public dataset copy](https://github.com/sanjyay/whey-protein-demand-forecasting/blob/5e8a1207f507329987b4c87ec041c1d55e6e2543/data/Supplement_Sales_Weekly_Expanded.csv) whose row count, revenue, units and returns match the original analysis. The original Kaggle download was not independently byte-compared. The automated run checks key totals, time coverage and executes the notebook; the corrected notebook outputs and EDA figures are committed.

## Repository structure

```text
sql/                  Schema, quality checks, cleaning, analysis, views
notebooks/            Executed Python EDA notebook
Images/               Schema, EDA figures and published dashboard image
.github/workflows/    SQL and notebook validation
requirements.txt      Python dependencies
README.md             Case study and setup instructions
```

# Tools Used

<p align="left">
  <img src="https://img.shields.io/badge/PostgreSQL-4169E1?style=for-the-badge&logo=postgresql&logoColor=white"/>
  <img src="https://img.shields.io/badge/Python-3776AB?style=for-the-badge&logo=python&logoColor=white"/>
  <img src="https://img.shields.io/badge/Pandas-150458?style=for-the-badge&logo=pandas&logoColor=white"/>
  <img src="https://img.shields.io/badge/NumPy-013243?style=for-the-badge&logo=numpy&logoColor=white"/>
  <img src="https://img.shields.io/badge/Matplotlib-11557C?style=for-the-badge"/>
  <img src="https://img.shields.io/badge/Seaborn-4C72B0?style=for-the-badge"/>
  <img src="https://img.shields.io/badge/Tableau-E97627?style=for-the-badge&logo=tableau&logoColor=white"/>
  <img src="https://img.shields.io/badge/Jupyter-FA0F00?style=for-the-badge&logo=jupyter&logoColor=white"/>
  <img src="https://img.shields.io/badge/GitHub-181717?style=for-the-badge&logo=github&logoColor=white"/>
</p>


