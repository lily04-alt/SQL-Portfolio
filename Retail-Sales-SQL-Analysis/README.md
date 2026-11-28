# Product Pricing & Profitability Analysis (T-SQL)

Four T-SQL queries on Microsoft's **AdventureWorksLT** sample database. They compare product **cost**, **list price** and **actual selling price** to find pricing and profitability risks.

**Jump to:** [Questions](#business-questions) · [Data](#data) · [Queries](#queries) · [Takeaways](#takeaways) · [Status](#status)

- **Tools:** SQL Server / T-SQL, Microsoft Fabric
- **Techniques:** scalar subqueries, `IN` subqueries, correlated subqueries, `AVG()`
- **Script:** [`SaleLT.SalesOrderDetails.sql`](SaleLT.SalesOrderDetails.sql)

---

## Business questions

1. Which products are **listed above** the average selling price?
2. Which products **listed at 100+** have been **sold below 100**?
3. What are each product's **cost, list price and average selling price**?
4. Which products **sell below cost** on average?

## Data

Two tables from AdventureWorksLT, linked by `ProductID`:

- **`SalesLT.Product`:** product name, standard cost, list price
- **`SalesLT.SalesOrderDetail`:** one row per order line, with the unit price actually charged

---

## Queries

### Q1. Listed above the average selling price
Scalar subquery: one overall average, compared with every product.

```sql
SELECT ProductID, Name, ListPrice
FROM SalesLT.Product
WHERE ListPrice > (
    SELECT AVG(UnitPrice)
    FROM SalesLT.SalesOrderDetail
)
ORDER BY ProductID;
```

### Q2. Listed at 100+, sold below 100
`IN` subquery plus a second condition.

```sql
SELECT ProductID, Name, ListPrice
FROM SalesLT.Product
WHERE ProductID IN (
    SELECT ProductID
    FROM SalesLT.SalesOrderDetail
    WHERE UnitPrice < 100
)
AND ListPrice >= 100
ORDER BY ProductID;
```

### Q3. Cost, list price and average selling price
Correlated subquery: the average is recalculated for each product. Products with no sales return `NULL`.

```sql
SELECT
    p.ProductID,
    p.Name,
    p.StandardCost,
    p.ListPrice,
    (
        SELECT AVG(o.UnitPrice)
        FROM SalesLT.SalesOrderDetail AS o
        WHERE o.ProductID = p.ProductID
    ) AS AvgSellingPrice
FROM SalesLT.Product AS p
ORDER BY p.ProductID;
```

### Q4. Selling below cost on average
The Q3 logic, filtered to products whose average selling price is below standard cost.

```sql
SELECT
    p.ProductID,
    p.Name,
    p.StandardCost,
    p.ListPrice,
    (
        SELECT AVG(o.UnitPrice)
        FROM SalesLT.SalesOrderDetail AS o
        WHERE o.ProductID = p.ProductID
    ) AS AvgSellingPrice
FROM SalesLT.Product AS p
WHERE p.StandardCost > (
    SELECT AVG(op.UnitPrice)
    FROM SalesLT.SalesOrderDetail AS op
    WHERE op.ProductID = p.ProductID
)
ORDER BY p.ProductID;
```

---

## Takeaways

- **Q1** benchmarks list prices against what customers actually pay.
- **Q2** finds premium products sold at deep discounts.
- **Q3** puts cost, list price and selling price side by side for each product.
- **Q4** flags products that **lose money on average**. Investigate discounts, pricing errors or cost changes.

**SQL learned:** a scalar subquery returns one value; `IN` tests membership of a filtered list; a correlated subquery runs once per outer row.

## Status

- ✅ Four queries written and formatted.
- ⏳ **Result tables and screenshots are not included yet.** Next: add row counts and the products flagged by Q4, then rewrite Q3/Q4 with `JOIN` + `GROUP BY` and compare the two approaches.
- Note: `AVG(UnitPrice)` doesn't weight by `OrderQty`. A quantity-weighted average would be more precise.

## Learning resources

- [Microsoft Learn: Subqueries](https://learn.microsoft.com/en-us/sql/relational-databases/performance/subqueries?view=sql-server-ver16)
- [Microsoft Learn: Querying with T-SQL](https://learn.microsoft.com/en-us/training/paths/get-started-querying-with-transact-sql/)

---

**Vivian Sampson** · [GitHub profile](https://github.com/lily04-alt) · [SQL Portfolio home](../README.md)
