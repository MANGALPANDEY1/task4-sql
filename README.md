# Task 4 — SQL for Data Analysis

## Objective
Extract and analyze data from an e-commerce dataset using SQL. This repository contains the SQL queries, database, query outputs and screenshots required for submission.

## Contents (in this package)
- `ecommerce.db` — SQLite database with an `orders` table (full dataset).
- `task4_helper.sql` — CREATE TABLE statement and example queries (useful for SQLite Online).
- `task4_queries.sql` — Full set of labeled SQL queries used for analysis.
- `outputs/` — CSV results and PNG plots created from queries:
  - `q01_basic_select.csv`
  - `q02_count_rows.csv`
  - `q03_country_counts.csv`, `q03_country_counts.png`
  - `q04_top_customers.csv`, `q04_top_customers.png`
  - `q05_top_products.csv`, `q05_top_products.png`
  - `q06_arpu.csv`
- `README.md` — this file.

## How to open and verify (quick)
1. Download `ecommerce.db` and open with **DB Browser for SQLite** (or upload to https://sqliteonline.com/).
2. Run the queries in `task4_queries.sql` or `task4_helper.sql` to reproduce results.
3. Check the `outputs/` folder for CSV and PNG results (these are screenshots/exports you can include in your submission).

## GitHub submission instructions
Run these commands locally in your project folder (replace <your-repo-url>):

```bash
# create local repo (if not already)
git init
git add ecommerce.db task4_helper.sql task4_queries.sql outputs/ README.md
git commit -m "Task 4: SQL queries, outputs and DB for submission"
git branch -M main
git remote add origin https://github.com/<yourusername>/task4-sql.git
git push -u origin main
```

## Notes & Tips
- If the platform requires only SQL & screenshots (not the full DB), upload `task4_queries.sql`, `task4_helper.sql`, and the PNGs from `outputs/` instead of `ecommerce.db` to save space.
- `task4_helper.sql` contains the CREATE TABLE used and example queries tailored for SQLite Online.
- If you need me to directly create a GitHub repo and push these files, share your GitHub username and whether you want the DB included (it may be large).

---
Generated on: 1754624754.515917
