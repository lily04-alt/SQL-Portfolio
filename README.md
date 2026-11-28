# SQL Portfolio

SQL projects for data analysis: from subqueries to CTEs and window functions, written to answer business questions.

**Author:** Vivian Sampson · BSc Mathematics · Junior Data Analyst
[GitHub profile](https://github.com/lily04-alt)

---

## Projects

### 1. Retail Financial Performance (MySQL 8)
**Status:** ✅ complete and validated

Margin, operating cost and promotion analysis for a 12-store retailer.

- **CTE:** promotion discount value and sales lift
- **Window functions:** rolling 3-month cost, `NTILE(4)`, `LAG()`
- **Checks:** 57 / 57 results match the validated Power BI model
- **Finding:** promotions didn't lift volume (−3.2%), and Electronics carries the lowest margin on 67% of revenue

➡️ **[View the SQL](https://github.com/lily04-alt/retail-financial-performance-powerbi/tree/main/sql)** (in the Power BI project repository)

---

### 2. Product Pricing & Profitability (T-SQL)
**Status:** ⏳ queries done; results to be added

Four AdventureWorksLT queries comparing cost, list price and selling price.

- **Techniques:** scalar, `IN` and correlated subqueries
- **Finding to report:** products that sell below cost on average

➡️ **[View the project](Retail-Sales-SQL-Analysis/README.md)**

---

## Skills shown

- Filtering, aggregation, `GROUP BY` / `HAVING`
- Subqueries (scalar, `IN`, correlated)
- CTEs and multi-step logic
- Window functions: `RANK`, `NTILE`, `LAG`, rolling `AVG`
- Data-quality checks and result validation
- Schema design: keys, constraints, data loading
