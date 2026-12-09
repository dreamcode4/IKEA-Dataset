# IKEA Gifting: Customer Analytics and RFM Segmentation

*An end-to-end data analytics project using SQL, Python, and Power BI*

---

## Disclaimer

**IKEA Gifting** is a fictional company name created for this educational portfolio project. It is not affiliated with, endorsed by, or representative of the real IKEA corporation in any way. All financial figures, customer counts, and business metrics shown in this project are derived entirely from a public, anonymized transactional dataset and do not reflect any real company's actual performance. The IKEA visual branding used in the dashboard is for design and storytelling purposes only.

---

## Project Overview

This project simulates a real-world analytics engagement for a fictional UK-based gifting and home decor e-commerce brand, **IKEA Gifting**. The objective was to take raw, messy transactional data all the way through to a decision-ready business intelligence dashboard, mirroring the workflow a data analyst follows in a production environment: define the business problem first, clean and validate the data in SQL, build the analytical and segmentation logic in Python, and deliver actionable insights through an interactive Power BI report.

---

## Business Problem

The business wants to identify its most valuable customers and reduce churn among customers who are at risk of leaving. Leadership currently lacks a structured view of customer value, making retention efforts reactive rather than targeted.

### Key Business Questions Answered
- Who are our most valuable customers, and how much revenue do they actually contribute?
- Which customers have gone quiet and are at risk of churning?
- How do customer value and retention trend across time (by month, quarter, and year)?
- How do customer value and churn differ across geographic markets?
- What specific, concrete actions should the business take for each customer segment?

---

## Key Findings

- **Champions** represent roughly **22%** of the customer base but generate close to **68%** of total revenue—demonstrating a clear 80/20 revenue concentration.
- Overall customer churn sits at **50.86%** (based on a 90-day inactivity threshold), indicating that retention is a significant business risk rather than a marginal issue.
- Average customer value varies sharply across segments, ranging from a few hundred for *Lost* customers to several thousand for *Champions*.
- Revenue shows clear seasonal spikes in Q4, aligning with a gifting-focused product catalog.

---

## Data Source

**Online Retail II** (UCI Machine Learning Repository, donated by Daqing Chen).  
- A real, anonymized transactional dataset from a UK-based, non-store online retailer selling all-occasion giftware, covering **December 2009 to December 2011**.
- Contains **1,067,371 raw transaction rows** across two sheets (`2009–2010` and `2010–2011`).
- Licensed under Creative Commons Attribution 4.0 International (CC BY 4.0).

---

## Tools and Tech Stack

| Tool | Purpose in This Project |
|---|---|
| **SQL Server / SSMS** | Data ingestion, type conversion, cleaning, deduplication, and exploratory querying on the 1M+ row dataset |
| **Python (`pandas`)** | RFM metric calculation, quintile scoring, customer segmentation logic, and churn flagging |
| **Jupyter Notebook** | Interactive development environment for Exploratory Data Analysis (EDA) and RFM modeling |
| **Power BI Desktop** | Three-page interactive dashboard featuring executive summaries, custom JSON theming, and RFM deep dives |
| **DAX** | Custom measures for dynamic customer counts, revenue totals, churn rates, and average customer value |

---

## Core Concepts Demonstrated

- **RFM Analysis:** Scoring customers on Recency, Frequency, and Monetary value to quantify customer worth on a comparable scale.
- **Customer Segmentation:** Translating raw RFM scores into actionable business segments (*Champions, Loyal, At Risk, New, Needs Attention, Lost*).
- **Churn Definition & Flagging:** Applying a fixed 90-day inactivity threshold to identify customers at risk of lapsing.
- **Data Quality & Hygiene:** Resolving mixed date formats, invalid type conversions, null identifiers, negative quantities, and exact duplicate records using SQL window functions.
- **Dimensional Modeling for BI:** Structuring a single enriched, analysis-ready table so multiple report pages share a unified source cleanly.
- **Interactive BI Design:** Implementing custom JSON themes, slicers, bookmark-based toggles, and multi-page navigation inside Power BI.

---

## Project Workflow

1. **Step 1 — Business Requirements Document (BRD):** Defined project scope, business questions, key metric definitions, and success criteria before touching any data.
2. **Step 2 — SQL Data Cleaning & Exploration:** Imported both raw sheets into SQL Server, unified them via `UNION ALL`, resolved mixed date formats affecting over half the dataset, removed 32,907 exact duplicate rows using `ROW_NUMBER()`, and validated row counts at every stage.
3. **Step 3 — Python RFM Segmentation:** Loaded the cleaned master dataset into `pandas`, calculated Recency, Frequency, and Monetary values per customer, scored each of the 5,881 unique customers on a 1–5 scale per dimension, assigned them to six segments, and added a 90-day churn flag.
4. **Step 4 — Power BI Dashboard Build:** Exported the enriched dataset and built a three-page interactive dashboard styled with a custom IKEA brand JSON theme.

---

## Project Folder Structure

```text
IKEA/
├── SQL queries/
│   ├── SQLQuery(Cleaned table).sql
│   ├── SQLQuery(data exploration).sql
│   └── SQLQuery1.sql
├── Cleaned_Dashboard_ready_dataset.zip
├── IKEA Gifting BRD.docx
├── IKEA Project Theme.json
├── IKEA RFM Segmentation.ipynb
├── Ikea Dashboard as PDF.pdf
├── Ikea Gifting raw dataset.zip
├── IkeaDashboard.pbix
└── RetailCombined_clean_dataset.zip
```

---

## Dashboard Structure

- **Page 1 — Home:** Features the project title, interactive navigation buttons to the analytical report pages, and a metric glossary defining *Recency*, *Frequency*, *Monetary*, and *Churned %*.
- **Page 2 — Business Overview:** Displays headline KPIs (Total Customers, Total Revenue, Churn %, and Average Customer Value), an interactive Revenue/Customer toggle, segment breakdowns, and Month/Quarter/Year trend views. Filterable by Month, Quarter, Year, Country, Segment, and Churn Status.
- **Page 3 — RFM Analysis:** Presents a segment performance summary table (customer count, revenue, and average R/F/M scores per segment), average customer value by segment, and Churn % trended over time.

---

## How to Reproduce This Project

Follow these steps to run the entire pipeline from raw data to the final dashboard:

### 1. Prerequisites
- **SQL Server** & **SQL Server Management Studio (SSMS)** (or Azure Data Studio)
- **Python 3.8+** with `pandas`, `numpy`, and `jupyter` installed (`pip install pandas numpy jupyter`)
- **Microsoft Power BI Desktop**

### 2. Data Ingestion & Cleaning (SQL)
1. Extract `Ikea Gifting raw dataset.zip` (or download the raw CSV files from the UCI Machine Learning Repository).
2. Open SSMS, create a database (e.g., `IKEAGiftingDB`), and import both raw datasets as tables.
3. Navigate to the `SQL queries/` folder and execute the scripts in order:
   - Run `SQLQuery1.sql` to combine both tables using `UNION ALL` and safely standardize dates and numeric types.
   - Run `SQLQuery(data exploration).sql` to inspect nulls, returns/negative quantities, and duplicate records.
   - Run `SQLQuery(Cleaned table).sql` to deduplicate the records using a CTE and `ROW_NUMBER()`, generating the final `dbo.RetailCleaned` table.
4. Export `dbo.RetailCleaned` (matching `RetailCombined_clean_dataset.zip`).

### 3. RFM Modeling & Segmentation (Python)
1. Launch Jupyter Notebook and open `IKEA RFM Segmentation.ipynb`.
2. Verify that the file path points to your cleaned dataset from SQL.
3. Run all cells sequentially to compute R, F, and M metrics, assign quintile scores (1–5), map customers into segments, and flag 90-day churn.
4. Confirm that the notebook produces the dashboard-ready dataset (matching `Cleaned_Dashboard_ready_dataset.zip`).

### 4. Interactive Visualization (Power BI)
1. Open `IkeaDashboard.pbix` in **Power BI Desktop**.
2. Go to **Transform data > Data source settings** and update the source file path to point to your local dashboard-ready dataset (extracted from `Cleaned_Dashboard_ready_dataset.zip`).
3. Click **Refresh** on the Home ribbon to load the data into the model.
4. *(Optional)* If creating visuals from scratch, import `IKEA Project Theme.json` via **View > Themes > Browse for themes** to apply the custom styling.