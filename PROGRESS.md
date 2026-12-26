# Bank Customer Churn Analysis — Progress Tracker

**Project Goal:** Answer three questions using real bank customer data:
1. How many customers are leaving?
2. Which groups are most likely to leave?
3. What should the bank do to keep them?

**Workflow:** Download → Clean → Query → Visualise → Recommend → Publish

---

## Step Status

| Step | Phase | Title | Status | Notes |
|------|-------|-------|--------|-------|
| 1 | Setup | Set up project folders & `PROGRESS.md` | ✅ Done | Created folders, `PROGRESS.md`, and `.gitignore`. |
| 2 | Download | Download raw Kaggle CSV & inspect columns | ✅ Done | Downloaded & extracted `data/raw/Churn_Modelling.csv` (10,000 rows, 14 columns). Raw file untouched. |
| 3 | Clean | Check & clean data in Google Sheets | ✅ Done | Saved `data/cleaned/churn_cleaned.csv` (13 cols, 10,000 rows, no `Surname`/`RowNumber`, added `age_group`) & verified in Google Sheets `Checks` tab. |
| 4 | Query | Set up database (SQLite + MySQL Workbench 26.10) | ✅ Done | Created `sql/bank_churn.db` (10,000 rows). User also created `bank_churn.customers` & loaded CSV in MySQL Workbench 26.10. |
| 5 | Query | Write & run commented SQL analysis | ✅ Done | Saved & ran `sql/churn_analysis.sql` against `sql/bank_churn.db` (zero errors). |
| 6 | Query | Cross-check totals: Sheets vs SQL | ✅ Done | Verified 100% match across Google Sheets, SQLite, and MySQL Workbench (`10,000` / `2,037` / `20.37%`). All group sums match; zero surnames. |
| 7 | Visualise | Build one-page Tableau Public dashboard | ✅ Done | Published live dashboard & saved crisp `1366×795` PNG to `dashboard/dashboard_screenshot.png` + link in `dashboard/dashboard_link.txt`. |
| 8 | Recommend | Write findings & recommendations report | ✅ Done | Saved verified report with 3 findings + 3 linked recommendations to `report/churn_report.md` (ready to paste into Google Docs). |
| 9 | Publish | Final review, privacy check & `README.md` | ✅ Done | Verified all deliverables, confirmed zero surnames in publishable files, wrote `README.md`. |
| 10 | Publish | Publish to GitHub | ✅ Done | Live public repo: https://github.com/ya786khanyaseen-del/bank-customer-churn-analysis (all 8 approved files verified; no `data/raw/` or `.db`). |

---

## Cross-Check Log (Sheets vs SQL vs Tableau)

| Metric | Google Sheets | SQL (SQLite) | Tableau Public | Match? |
|--------|--------------|--------------|----------------|--------|
| Total Customers | 10,000 | 10,000 (SQLite & MySQL) | 10,000 | All Match ✅ |
| Churned Customers | 2,037 | 2,037 (SQLite & MySQL) | 2,037 | All Match ✅ |
| Overall Churn Rate | 20.37% | 20.37% (SQLite & MySQL) | 20.37% | All Match ✅ |

---

## Quality & Privacy Checklist

- [x] Original raw CSV kept untouched inside `data/raw/`
- [x] Cleaned data saved as a new file inside `data/cleaned/`
- [x] Customer surnames removed from cleaned CSV and all published files
- [x] Every group breakdown shows both customer count and churn rate
- [x] Small groups clearly flagged
- [x] No causal claims made from correlation alone
- [x] Every recommendation tied directly to a data finding
- [x] Totals verified across Google Sheets, SQL, and Tableau
- [x] Explicit approval received before publishing to Tableau Public and GitHub
