# Bank Customer Churn Analysis

An end-to-end data analytics project built to answer three practical banking questions using **10,000** customer records:

1. **How many customers are leaving?**
2. **Which groups are most likely to leave?**
3. **What should the bank do to keep them?**

---

## Interactive Dashboard

**[View Live Dashboard on Tableau Public →](https://public.tableau.com/app/profile/yaseen.khan1095/viz/BankCustomerChurnAnalysis_17982211145820/Dashboard1)**

![Bank Customer Churn Analysis Dashboard](dashboard/dashboard_screenshot.png)

---

## Key Numbers (Verified Across Every Tool)

| Metric | Google Sheets | SQL (SQLite & MySQL) | Tableau Public |
|---|---:|---:|---:|
| **Total Customers** | 10,000 | 10,000 | 10,000 |
| **Churned Customers** | 2,037 | 2,037 | 2,037 |
| **Overall Churn Rate** | 20.37% | 20.37% | 20.37% |

*(Retained: **7,963** customers / **79.63%**)*

---

## Summary of Findings & Recommendations

> *Note:* Findings describe **patterns and associations** in this dataset — not proof that any single factor *causes* churn. Full tables and details are in [report/churn_report.md](report/churn_report.md).

1. **Germany & Inactive Customers**
   - **Finding:** Germany's churn rate is **32.44%** (814 of 2,509) — about double France (16.15%, n=5,014) and Spain (16.67%, n=2,477). Inactive members churn at **26.85%** (1,302 of 4,849) vs. **14.27%** (735 of 5,151) for active members. Combined, inactive German customers reach **41.08%** (518 of 1,261).
   - **Recommendation:** Pilot a 90-day re-engagement and feedback survey for inactive German customers and measure active status and churn against a holdout group before expanding.

2. **Ages 40–59**
   - **Finding:** Churn rises sharply in **40–49** (**30.79%**, 806 of 2,618) and **50–59** (**56.04%**, 487 of 869), compared to **18–29** (7.56%, n=1,641) and **30–39** (10.88%, n=4,346). Together, ages 40–59 are **34.87%** of customers but **63.48%** of all churned accounts (1,293 of 2,037).
   - **Recommendation:** Interview a sample of 40–59 customers to check product fit, fee clarity, and support needs, and test proactive account check-ins.

3. **Number of Products *(with small-group cautions)***
   - **Finding:** Customers with **2 products** have the lowest churn (**7.58%**, 348 of 4,590), while **1-product** customers churn at **27.71%** (1,409 of 5,084 — **69.17%** of all churned customers). Customers with **3 products** (82.71%, n=266) and **4 products** (100.00%, n=60) show very high churn rates, **but both are small groups and must be interpreted with caution**.
   - **Recommendation:** Improve onboarding and relevant cross-sell fit for 1-product customers, and separately audit closed 3–4 product accounts before pushing multi-product bundles.

---

## Workflow & Tools Used

`Download → Clean → Query → Visualise → Recommend → Publish`

- **Data Source:** Kaggle "Churn Modelling" dataset (10,000 rows, 14 original columns)
- **Checking & Cleaning:** Google Sheets (`cleaned_data` + `Checks` tabs)
- **SQL Analysis:** SQLite & MySQL Workbench 26.10 (`sql/churn_analysis.sql`)
- **Dashboard:** Tableau Public (`dashboard/dashboard_screenshot.png` + live link)
- **Report:** Markdown / Google Docs (`report/churn_report.md`)
- **Publishing:** GitHub

---

## Repository Structure

```text
├── README.md                              # Project overview & quick results
├── PROGRESS.md                            # Step-by-step progress & reconciliation log
├── .gitignore                             # Keeps data/raw/ and local *.db files off GitHub
├── data/
│   └── cleaned/
│       └── churn_cleaned.csv              # 10,000 rows × 13 cols (no Surname or RowNumber)
├── sql/
│   └── churn_analysis.sql                 # Commented queries (SQLite & MySQL compatible)
├── dashboard/
│   ├── dashboard_screenshot.png           # Full-page 1366×795 dashboard image
│   └── dashboard_link.txt                 # Live Tableau Public URL & share link
└── report/
    └── churn_report.md                    # 3 findings, 3 linked recommendations & limits
```

*(The original raw CSV is kept untouched locally in `data/raw/` and excluded via `.gitignore` so customer surnames are never published.)*

---

## Privacy & Data Limits

- **Privacy:** `Surname` and `RowNumber` columns were removed during cleaning; only the anonymized `churn_cleaned.csv` is published.
- **Small groups flagged:** Only **266** customers hold 3 products and **60** hold 4 products.
- **No causal claims:** Snapshot data shows associations, not root causes. Exit reasons, complaint logs, and timestamps are not included.
- **Unusual values kept transparently:** `EstimatedSalary` reaches a minimum of `11.58`, and `3,617` accounts show a `0` balance.

---

## How to Run the SQL Yourself

### Option A — SQLite (built into macOS)
1. Open [DB Browser for SQLite](https://sqlitebrowser.org/dl/) (or `sqlite3` in Terminal).
2. Import `data/cleaned/churn_cleaned.csv` into a table named `customers`.
3. Open and run `sql/churn_analysis.sql`.

### Option B — MySQL Workbench
1. Create a schema named `bank_churn`.
2. Create the `customers` table and import `data/cleaned/churn_cleaned.csv`.
3. Open `sql/churn_analysis.sql`, uncomment `USE bank_churn;`, and run all queries.
