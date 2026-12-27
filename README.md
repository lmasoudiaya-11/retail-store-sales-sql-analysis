# retail-store-sales-sql-analysis
End-to-end SQL Data Cleaning and Exploratory Data Analysis on 12,575 retail store transactions using MySQL.

# 🛒 Retail Store Sales Data Cleaning & Exploratory Analysis (MySQL)

## Project Overview
This end-to-end SQL portfolio project transforms a messy dataset of **12,575 retail store transactions** (`retail_store_sales.csv`) into a clean, analysis-ready table and answers **8 core business questions** covering category revenue share, discount impact, order size tiers, VIP customer loyalty, and channel performance.

- **Tools Used:** MySQL 8.0+, MySQL Workbench
- **SQL Techniques:** Common Table Expressions (CTEs), Window Functions (`SUM() OVER`, `DENSE_RANK()`, `ROW_NUMBER()`), Two-Column Self Joins, Conditional Logic (`CASE WHEN`), Date Parsing (`STR_TO_DATE`), DDL Schema Management (`ALTER TABLE`), and Aggregations.
- **Data Source:** [Retail Store Sales: Dirty for Data Cleaning (Kaggle)]([https://kaggle.com](https://www.kaggle.com/datasets/ahmedmohamed2003/retail-store-sales-dirty-for-data-cleaning))

---

## 📂 Repository Structure
```text
├── 01_data_cleaning.sql          # Full SQL data cleaning & standardization script
├── 02_exploratory_analysis.sql   # 8 business EDA queries & insights
├── README.md                     # Project documentation & key findings
└── retail_store_sales.csv        # Original raw dataset (12,575 rows)
```

---

## 🧹 Data Cleaning Workflow (`01_data_cleaning.sql`)

To preserve all 12,575 raw records without silent row drops during CSV import, numeric and date columns were imported as `TEXT` into `retail_store_sales` and cleaned inside a staging table (`retail_store_sales1`).

1. **Staging & Duplicate Audit:**
   - Cloned the raw schema and records into `retail_store_sales1`.
   - Verified uniqueness across all 11 columns using `ROW_NUMBER() OVER(PARTITION BY ...)`.
2. **Mathematical & Relational Imputation:**
   - **Recovered Missing Unit Prices:** Calculated `Price Per Unit = Total Spent / Quantity` for rows with blank prices.
   - **Backfilled Missing Product Names (Two-Column Self Join):** Joined `retail_store_sales1` to itself on **both** `Category` and `Price Per Unit` to accurately recover missing `Item` names without cross-category mismatches.
3. **Standardizing Unrecoverable Missing Values:**
   - Converted remaining blank strings (`''`) across `Item`, `Quantity`, `Total Spent`, and `Discount Applied` into true SQL `NULL` values so aggregations and `CASE WHEN` logic behave accurately.
4. **Data Type Enforcement:**
   - Parsed text dates via `STR_TO_DATE(`Transaction Date`, '%Y-%m-%d')` and enforced proper types (`DECIMAL(10,2)`, `INT`, `DATE`) using `ALTER TABLE ... MODIFY COLUMN`.

---

## 📊 Exploratory Data Analysis (`02_exploratory_analysis.sql`)

| # | Business Question | Key SQL Concepts Used |
| :--- | :--- | :--- |
| **1** | Overall revenue, total transactions, units sold, unique customers, and Average Order Value (AOV) | `SUM()`, `COUNT(DISTINCT)`, `AVG()` |
| **2** | Product category ranking by orders, units sold, revenue, and percentage share of overall revenue | CTE (`WITH`), Window Function `SUM() OVER()` |
| **3** | Discount impact comparison (`True` vs. `False` vs. `Not Recorded`) | `CASE WHEN`, `GROUP BY`, `AVG()` |
| **4** | Order size segmentation (`Small < $50`, `Medium $50–$149.99`, `Large $150+`) | `CASE WHEN` buckets, `GROUP BY` |
| **5** | Top 10 VIP customers ranked by total spend, order frequency, and units purchased | `GROUP BY`, `ORDER BY ... DESC LIMIT 10` |
| **6** | Sales channel (`Online` vs. `In-store`) and payment method performance matrix | Multi-column `GROUP BY` |
| **7** | Month-by-month revenue trend (`YYYY-MM`) with cumulative rolling revenue | CTE, `SUBSTRING()`, `SUM() OVER(ORDER BY ...)` |
| **8** | #1 best-selling item inside each of the 8 product categories | CTE, `DENSE_RANK() OVER(PARTITION BY ...)` |

### 💡 Key Takeaways
- **Overall Performance:** Generated **\$1,552,071.00** across **12,575** transactions (**66,276** total units sold) from **25** unique customers, with an Average Order Value (AOV) of **\$129.65**.
- **Top Category & Volume:** **Butchers** led total revenue at **\$208,118.00** (**13.41%** of overall sales).
- **Discount & Basket Behavior:** **True** orders generated **\$524,443.50** in revenue, while **Large** baskets accounted for the largest share of spend (**\$1,017,581.50**).
- **Top Channel & Payment Combo:** **Online + Cash** was the highest-revenue combination at **\$275,550.50**.

---

## How to Reproduce
1. Create a schema in MySQL Workbench (`CREATE DATABASE retail_sales_project;`).
2. Import `retail_store_sales.csv` as `retail_store_sales` using the **Table Data Import Wizard** (set `Price Per Unit`, `Quantity`, `Total Spent`, and `Transaction Date` to `TEXT` during import).
3. Run `01_data_cleaning.sql` to build and clean `retail_store_sales1`.
4. Run `02_exploratory_analysis.sql` to reproduce all 8 business analyses.
