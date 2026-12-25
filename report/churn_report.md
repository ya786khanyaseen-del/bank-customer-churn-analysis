# Bank Customer Churn Analysis — Findings & Recommendations Report

**Author:** Yaseen Khan
**Date:** December 25, 2026
**Data Source:** Kaggle "Churn Modelling" dataset (cleaned copy: `data/cleaned/churn_cleaned.csv`, customer surnames and row index removed)
**Interactive Dashboard:** [Bank Customer Churn Analysis (Tableau Public)](https://public.tableau.com/app/profile/yaseen.khan1095/viz/BankCustomerChurnAnalysis_17982211145820/Dashboard1)

---

## Executive Summary

This analysis answers three business questions using **10,000** bank customer records verified identically across **Google Sheets**, **SQL (SQLite & MySQL Workbench)**, and **Tableau Public**:

1. **How many customers are leaving?**
   **2,037 of 10,000 customers (20.37%)** churned; **7,963 (79.63%)** remained with the bank.
2. **Which groups are most likely to leave?**
   Higher churn rates are associated with **Germany** (32.44%), **inactive members** (26.85%), customers aged **40–59** (especially **50–59** at 56.04%), and customers with **1 product** (27.71%). Customers with **3 products** (82.71%, n=266) and **4 products** (100.00%, n=60) also show very high rates, though both are small groups and should be interpreted with caution.
3. **What should the bank do to keep them?**
   Run targeted retention pilots, collect real customer feedback (since this dataset does not record *why* customers left), review product fit for 1-product and multi-product accounts, and measure results against a control group before scaling bank-wide.

---

## Key Numbers Snapshot

| Breakdown | Group | Customers | Churned | Churn Rate | Note |
|---|---|---:|---:|---:|---|
| **Overall** | All customers | 10,000 | 2,037 | **20.37%** | Verified across Sheets, SQL & Tableau |
| **Country** | Germany | 2,509 | 814 | **32.44%** | Highest among countries |
| | Spain | 2,477 | 413 | 16.67% | — |
| | France | 5,014 | 810 | 16.15% | Largest customer base |
| **Age Group** | 18–29 | 1,641 | 124 | 7.56% | Lowest churn age band |
| | 30–39 | 4,346 | 473 | 10.88% | Largest age band |
| | 40–49 | 2,618 | 806 | **30.79%** | Highest count of churned customers |
| | 50–59 | 869 | 487 | **56.04%** | Highest churn rate age band |
| | 60+ | 526 | 147 | 27.95% | — |
| **Products** | 1 product | 5,084 | 1,409 | **27.71%** | 69.17% of all churned customers |
| | 2 products | 4,590 | 348 | 7.58% | Lowest churn product group |
| | 3 products | 266 | 220 | 82.71% | **Smaller group (<500) — interpret with caution** |
| | 4 products | 60 | 60 | 100.00% | **Small group (<100) — interpret with caution** |
| **Activity** | Inactive | 4,849 | 1,302 | **26.85%** | Nearly 2× active churn rate |
| | Active | 5,151 | 735 | 14.27% | — |

---

## Three Key Findings

> *Important note:* These findings describe **patterns and associations** in the dataset. They do **not** prove that country, age, activity status, or product count *cause* customers to leave.

### Finding 1 — Churn is concentrated in Germany and among inactive customers
- Customers in **Germany** churned at **32.44%** (814 of 2,509) — about **twice** the rate of **France** (16.15%, 810 of 5,014) and **Spain** (16.67%, 413 of 2,477).
- **Inactive customers** churned at **26.85%** (1,302 of 4,849), compared with **14.27%** (735 of 5,151) for active customers.
- Combining both factors in SQL shows **inactive German customers** have the highest churn rate among all major segments: **41.08%** (518 of 1,261).

### Finding 2 — Customers aged 40–59 account for most churned accounts
- Churn rates rise sharply starting at age 40: **30.79%** for ages **40–49** (806 of 2,618) and **56.04%** for ages **50–59** (487 of 869), versus **7.56%** for **18–29** (124 of 1,641) and **10.88%** for **30–39** (473 of 4,346).
- Although ages **40–59** make up **34.87%** of customers (3,487 of 10,000), they account for **63.48%** of all churned customers (1,293 of 2,037).

### Finding 3 — Product count shows a sharp split, with small-group caveats
- Customers holding **1 product** represent **5,084** accounts and **1,409 churned customers (27.71%)** — **69.17%** of everyone who left.
- In contrast, customers holding **2 products** have a much lower churn rate of **7.58%** (348 of 4,590).
- Customers with **3 products** (82.71%, 220 of 266) and **4 products** (100.00%, 60 of 60) show very high churn rates, **but both groups are small** and should not be used alone for big policy changes without investigating individual account records.

---

## Three Data-Backed Recommendations

### Recommendation 1 — Launch a re-engagement & feedback pilot in Germany *(linked to Finding 1)*
- **Action:** Start a 90-day outreach pilot focused on **inactive German customers** (1,261 accounts, 41.08% churn rate). Use brief check-in messages and a 2-question survey to identify common pain points (digital experience, fees, branch service, or competitor offers), then follow up with timely support.
- **How to measure success:** Compare active-member rate and 90-day churn against a similar holdout group in Germany before expanding the program to inactive customers in France (21.13%, n=2,423) and Spain (23.35%, n=1,165).

### Recommendation 2 — Review product fit & service experience for customers aged 40–59 *(linked to Finding 2)*
- **Action:** Conduct structured exit and retention interviews with a sample of customers aged **40–59** (especially **50–59**). Check whether their needs (such as fee clarity, savings/retirement options, or personal banking support) match current offerings, and pilot proactive annual account check-ins.
- **How to measure success:** Track response rates, top stated reasons for leaving, and retention compared with non-contacted peers in the same age band.

### Recommendation 3 — Improve 1-product retention and audit 3–4 product accounts *(linked to Finding 3)*
- **Action:** Two separate checks rather than blindly pushing extra products:
  1. For **1-product customers** (5,084 accounts, 27.71% churn), test onboarding improvements and offer a *relevant* second product (for example, low-fee savings or card pairing) only where it fits the customer's needs.
  2. For **3- and 4-product customers** (small groups: n=266 and n=60), manually review a sample of closed accounts to check for fee stacking, bundle friction, or operational issues before expanding cross-sell campaigns.
- **How to measure success:** Track 1-product retention after onboarding changes, and document concrete causes found during the 3–4 product account audit.

---

## Data Limitations & Next Steps for Deeper Analysis

- **Association, not causation:** This dataset captures a snapshot of customer attributes and whether each account exited (`0/1`). It does not prove why any customer left.
- **Small groups flagged:** Only **266** customers have 3 products and **60** have 4 products. High percentages in small groups can shift dramatically with just a few customers.
- **Missing context:** No exit-survey text, complaint logs, branch visit history, transaction frequency, or dates/timeframes are included.
- **Unusual values noted:** `EstimatedSalary` ranges down to **11.58**, and **3,617** accounts have a **0** balance. Both were kept as-is for transparency rather than altered without business rules.
- **Privacy & scope:** Customer surnames and row indices were removed from the cleaned dataset, SQLite/MySQL tables, dashboard, and report. This is a public Kaggle benchmark dataset covering France, Germany, and Spain.
- **Recommended next step:** Collect exit reasons, account-level timestamps, and customer service tickets so future analysis can test specific causes and track churn trends over time.
