# Exploring Customer Behavior — MS-SQL Server Case Study

![SQL Server](https://img.shields.io/badge/Microsoft_SQL_Server-CC2927?style=for-the-badge&logo=microsoftsqlserver&logoColor=white)
![T-SQL](https://img.shields.io/badge/T--SQL-0078D4?style=for-the-badge&logo=database&logoColor=white)
![SSMS](https://img.shields.io/badge/SSMS-0F172A?style=for-the-badge&logo=microsoft&logoColor=white)
![Status](https://img.shields.io/badge/Status-Completed-0D9488?style=for-the-badge)

## 1. Executive Summary & Business Problem
An online food-ordering platform wants to understand its customers' visiting patterns, total spend, and favorite menu items to decide whether to expand its **Gold loyalty membership program**.

This project reconstructs the **5-table relational database** in **Microsoft SQL Server (SSMS)** and solves **20 analytical business questions** using multi-table `JOIN`s, CTEs, Window Functions (`RANK`, `ROW_NUMBER`, `LAG`), and `CASE` logic—surfacing both commercial winners and critical source-data quality gaps.

---

## 2. Database Schema & Data Audit
The database models platform transactions across 5 tables:

| Table Name | Rows Available | Status / Audit Note |
| :--- | :---: | :--- |
| `product` | 11 / 11 | Complete menu catalog (`product_id`, `product_name`, `price` from ₹80–₹450) |
| `user_name` | 10 / 10 | Complete customer directory (`userid`, `Names`) |
| `users` | 10 / 10 | Account signup dates (2013–2016) |
| `sales` | 29 / 62 | Partial dataset (33 order rows missing from source) |
| `goldusers_signup` | 10 / 10 | **Data Caveat:** Populated with all 10 users' original signup dates, making 100% of users Gold members |

---

## 3. SQL Techniques & Analytical Workflow
1. **Product & Revenue Analytics (Q1–Q2, Q7, Q15):** Multi-table `JOIN`s and `GROUP BY` aggregations to compare order volume against total revenue per dish.
2. **Time-Series & YoY Growth (Q8–Q9):** Common Table Expressions (CTEs) paired with `LAG()` window functions to compute annual revenue trajectories and percentage changes.
3. **Customer Value & Frequency (Q12–Q14, Q16):** Spend ranking, visit counts, first-order analysis, and `RANK() OVER (PARTITION BY userid ...)` to identify each customer's favorite dish.
4. **Gold Loyalty & Pre/Post-Membership Analysis (Q3–Q6, Q10–Q11, Q17–Q20):** `ROW_NUMBER()`, `DATEDIFF()`, `LEFT JOIN`, and conditional `CASE` ranking to evaluate pre-Gold vs. post-Gold purchasing behavior.

---

## 4. Key Findings & Business Insights

| Metric | Value | Business Takeaway |
| :--- | :--- | :--- |
| **Total Recovered Revenue** | **₹6,890** | Across 29 recovered orders and 10 active customers. |
| **Top Revenue Dish** | **Butter Chicken (₹1,700)** | Leads revenue on 5 units (₹340 each), followed by Shahi Paneer (₹1,360) and Mutton Biryani (₹1,350). |
| **Most Popular Dish** | **Shahi Paneer (8 orders)** | Highest order frequency; top 3 dishes generate **₹4,410 (64% of total revenue)**. |
| **Most Valuable Customer** | **Anshul (₹1,510 / 7 visits)** | Drives **~22%** of total revenue; top 3 buyers (Anshul, Rohan, Shreya) drive **~48%**. |
| **Annual Revenue Trend** | **Peak in 2017 (+68% YoY)** | Grew +190% in 2016 and +68% in 2017, then dipped in 2018 (−16%) and 2019 (−52%, provisional due to missing rows). |
| **Gold Loyalty Audit** | **100% Gold (10 / 10)** | Because `goldusers_signup` mirrors `users`, Gold vs. Non-Gold comparisons collapse to 100% vs. 0% (₹6,890 vs. ₹0). |

---

## 5. Actionable Recommendations
1. **Repair Gold Membership Data First:** Re-extract `goldusers_signup` with true, distinct `gold_signup_date` values before making any loyalty expansion decisions.
2. **Recover Missing 33 Sales Rows:** Backfill the missing 53% of Sales transactions to validate the 2019 dip and finalize menu demand forecasts.
3. **Co-Promote Volume & Revenue Leaders:** Feature **Shahi Paneer** (volume leader) alongside **Butter Chicken** and **Mutton Biryani** (revenue leaders) in combos and homepage placement.
4. **Launch Targeted VIP Retention:** Offer personalized perks to top spenders (**Anshul, Rohan, Shreya**) while incentivizing 2-order customers toward their 3rd order.

---

## 6. Repository Contents
* `customer_behavior_analysis.sql` — Full T-SQL script with schema creation, data inserts, and 20 analytical queries.
* `Customer_Behavior_SQL_Case_Study.pptx` — 9-slide executive presentation with charts, KPIs, data audit caveats, and recommendations.
* `README.md` — Project overview, schema, findings, and execution guide.

---

## 7. How to Run Locally
1. Open **SQL Server Management Studio (SSMS)** and connect to your SQL Server instance.
2. Open `customer_behavior_analysis.sql`.
3. Execute the DDL & DML blocks to create `Project_3` and populate the tables.
4. Run the 20 analytical queries sequentially to reproduce all results.

---

## Author
**Aadya Bharadwaj** — [GitHub Profile](https://github.com/aadyabharadwaj)
