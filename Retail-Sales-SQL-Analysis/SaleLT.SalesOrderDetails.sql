
/*
Project: Adventure Works Product Price and Sales Analysis
Database: AdventureWorksLT
Platform: Microsoft Fabric / SQL Server
Language: T-SQL

Purpose:
Analyze retail product pricing, actual selling prices,
and potential profitability concerns using subqueries.
*/


/* =====================================================
   QUERY 1: Products Priced Above Overall Average
   =====================================================

   Business question:
   Which products have a list price higher than the
   overall average unit selling price?
*/

SELECT
    ProductID,
    Name,
    ListPrice
FROM SalesLT.Product
WHERE ListPrice > (
    SELECT AVG(UnitPrice)
    FROM SalesLT.SalesOrderDetail
)
ORDER BY ProductID;


/* =====================================================
   QUERY 2: Products Listed at 100 or More but Sold Below 100
   =====================================================

   Business question:
   Which products have a list price of at least 100
   but have appeared in sales transactions below 100?
*/

SELECT
    ProductID,
    Name,
    ListPrice
FROM SalesLT.Product
WHERE ProductID IN (
    SELECT ProductID
    FROM SalesLT.SalesOrderDetail
    WHERE UnitPrice < 100
)
AND ListPrice >= 100
ORDER BY ProductID;


/* =====================================================
   QUERY 3: Cost, List Price, and Average Selling Price
   =====================================================

   Business question:
   What are the standard manufacturing cost, list price,
   and average actual selling price for each product?
*/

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


/* =====================================================
   QUERY 4: Products Sold Below Standard Manufacturing Cost
   =====================================================

   Business question:
   Which products have an average selling price below
   their standard manufacturing cost?
*/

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
