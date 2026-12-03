# zepto-festive-demand-plan
Zepto festive Demand Plan Project - SQL , Excel and Python
Zepto Festive Demand Plan — SQL, Python & Spreadsheet Stocking-Risk Review

Project Overview
This project builds a data-driven festive stocking plan for 20 Zepto SKUs across four categories:
Sweets & Mithai
Dry Fruits & Gifting
Snacks & Beverages
Pooja & Decor
The objective is to estimate weekly festive demand using 88 weeks of simulated sales history, account for stock-outs that may understate actual demand, compare the resulting plan with supplier commitments, and identify which focus SKUs may need additional stock.
All data in this project is simulated for the exercise and does not describe real Zepto sales.

Business Problem
The category leads have already committed weekly purchase quantities for the upcoming four festive weeks. They need to understand which commitments are sufficient and which may run short.
A simple reading of last year's festive sales can be misleading because stock-outs reduce the units recorded as sold. To reduce this bias, the project calculates baselines and festive uplifts using clean weeks only, then independently validates the key SQL results in Python and assesses stocking risk in a spreadsheet.


Project Objectives
Build and verify a deterministic SQLite database containing SKU, calendar, weekly sales and committed-order data.
Calculate clean-week baselines and category-level festive uplifts in SQL.
Produce a weekly planned quantity for each SKU and compare it with the supplier commitment.
Identify the top two festive-volume SKUs in each category.
Independently cross-check baseline values, stock-out incidence and category uplifts using Python.
Calculate confidence intervals, demand variability and commitment coverage probabilities for the eight focus SKUs.
Prepare a decision memo for the category leads and document the AI-assisted drafting and validation process.


Key Business Rules

Clean weeks
A clean week is a `weekly_sales` row where `stockout_days = 0`. Baselines and uplift calculations use clean weeks unless a task explicitly says otherwise.

Baseline
For each SKU, `baseline_units` is the average `units_sold` over its clean weeks in weeks 77–88.

SKU-level and category-level uplift
SKU-level uplift is:
```text
Average clean-week units in weeks 37–40
------------------------------------------------
Average clean-week units in weeks 25–36
```
The category uplift is the plain average of the eligible SKU-level uplifts in that category. SKUs without at least one clean week in both periods are excluded from that category average.

Planned weekly quantity
```text
planned_weekly_units = ROUND(baseline_units * category_uplift, 0)
```
Stocking-risk rules
For each focus SKU:
`planned_sd` = standard deviation of its clean weekly units in weeks 77–88 multiplied by `category_uplift`.
`cover_probability` estimates the probability that weekly demand will not exceed the committed quantity.
A SKU is Covered when `cover_probability >= 0.80`; otherwise it is Top-up needed.
`full_cover_level` = `planned_weekly_units + 2 * planned_sd`.
A Top-up-needed SKU's `topup_units` is the full-cover level minus the committed quantity, rounded to whole units.

Project Workflow
The project has three connected parts. Each part uses the outputs of the previous part.

Part A — SQL: Baseline, Festive Uplift & Plan Table
Generate the database, verify the data, write foundational and analytical SQL queries, create the plan table, and export the fixed CSV inputs.
Key outputs:
`generate_data.py`
`zepto_festive.db`
`verify.sql`
`01_foundations.sql`
`02_aggregation_joins.sql`
`03_ranking_windows.sql`
`04_plan.sql`
`05_holdback.sql`
`06_index.sql`
`sku_plan.csv`
`focus_weeks.csv`

Part B — Python: Independent Cross-Check
Use plain Python functions, lists, loops and dictionaries to independently recalculate and compare the key Part A results. Record mismatches rather than stopping at the first difference.
Key outputs:
`cross_check.py`
`python_check_output.txt`
The expected final output is `ALL CHECKS PASSED`.

Part C — Spreadsheet Stocking-Risk Review & Decision Memo
Import the exact Part A CSV exports into Google Sheets or Excel. Keep the imported source sheets unmodified, build the category comparison and focus-SKU statistics, calculate coverage probabilities and top-up quantities, and reconcile the spreadsheet baselines with Part A.
Key outputs:
A committed Excel workbook (`.xlsx`) containing the `Plan`, `Focus Weeks`, `Category View` and `Focus Stats` sheets.
`docs/decision_memo.md`
`ai_log.md`


Verified Project Findings
The project brief and completed analysis establish the following checkpoints:
The database contains 21 SKUs, 92 calendar weeks, 1,760 weekly sales rows and 20 committed orders.
The calendar contains 8 Festive weeks and 84 Regular weeks.
Stock-out incidence is 22.50% in Festive SKU-weeks (18 of 80) and 6.01% in Regular SKU-weeks (101 of 1,680).
The eight focus SKUs are 20 and 6 in Dry Fruits & Gifting; 17 and 13 in Pooja & Decor; 10 and 11 in Snacks & Beverages; and 19 and 1 in Sweets & Mithai.
The clean-week category uplifts are 2.0771 for Dry Fruits & Gifting, 3.0651 for Pooja & Decor, 1.4270 for Snacks & Beverages and 2.4028 for Sweets & Mithai.
The spreadsheet risk review identifies three Covered SKUs (20, 6 and 10) and five Top-up-needed SKUs.
The required total top-up for the five Top-up-needed SKUs is approximately 2,117 units.
No focus SKU is marked `Review` by the specified shape-flag rule.
These figures should agree with the committed SQL, Python output and spreadsheet workbook.


Tools
The project can be completed with free tools:
SQLite or a free online SQLite environment for SQL analysis
Python 3.9+ for database generation and independent validation
Google Colab or a local Python environment to run Python scripts
Google Sheets or Excel for spreadsheet analysis
GitHub for version control and final submission
A free AI chat assistant for the AI-assisted drafting task


Suggested Repository Structure
Keep all project work in one public GitHub repository on the `main` branch. A suggested structure is:
```text
zepto-festive-demand-plan/
├── decision_memo.md
├── generate_data.py
├── zepto_festive.db
├── verify.sql
├── 01_foundations.sql
├── 02_aggregation_joins.sql
├── 03_ranking_windows.sql
├── 04_plan.sql
├── 05_holdback.sql
├── 06_index.sql
├── sku_plan.csv
├── focus_weeks.csv
├── cross_check.py
├── python_check_output.txt
├── spreadsheet_workbook.xlsx
├── ai_log.md
└── README.md
```
Conclusion

This project combines SQL, Python, and spreadsheet analysis to create a data-driven approach to festive inventory planning. It identifies potential stocking gaps, estimates additional stock requirements, and provides actionable recommendations to support better inventory decisions.
