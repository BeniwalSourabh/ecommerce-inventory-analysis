-- 1. How many products are active? How many are discontinued?
SELECT Discontinued, COUNT(*) AS ProductCount
FROM Products
GROUP BY Discontinued;

-- 2. Stock and average list price by category (active products only)
SELECT c.CategoryName,
       COUNT(*) AS Products,
       SUM(p.UnitsInStock) AS StockUnits,
       ROUND(AVG(p.UnitPrice), 2) AS AvgPrice
FROM Products p
JOIN Categories c ON p.CategoryID = c.CategoryID
WHERE p.Discontinued = 0
GROUP BY c.CategoryName
ORDER BY StockUnits DESC;

-- 3. Which active products are out of stock?
SELECT ProductName, UnitsInStock, UnitsOnOrder
FROM Products
WHERE UnitsInStock = 0 AND Discontinued = 0
ORDER BY ProductName;

-- 4. What should be reviewed for reorder?
-- Show items below reorder level and check whether incoming stock covers them.
SELECT ProductName, UnitsInStock, UnitsOnOrder, ReorderLevel,
       CASE WHEN UnitsInStock + UnitsOnOrder < ReorderLevel
            THEN 'Check reorder' ELSE 'Incoming stock covers threshold'
       END AS ReorderStatus
FROM Products
WHERE Discontinued = 0 AND UnitsInStock < ReorderLevel
ORDER BY UnitsInStock;

-- 5. Average historical discount by category (one observation per order line).
SELECT c.CategoryName, COUNT(*) AS OrderLines,
       ROUND(AVG(d.Discount) * 100, 2) AS AvgDiscountPct
FROM OrderDetails d
JOIN Products p ON d.ProductID = p.ProductID
JOIN Categories c ON p.CategoryID = c.CategoryID
GROUP BY c.CategoryName
ORDER BY AvgDiscountPct DESC;

-- 6. Stock value at list price, not inventory cost.
SELECT c.CategoryName,
       ROUND(SUM(p.UnitPrice * p.UnitsInStock), 2) AS StockValueAtListPrice
FROM Products p
JOIN Categories c ON p.CategoryID = c.CategoryID
WHERE p.Discontinued = 0
GROUP BY c.CategoryName
ORDER BY StockValueAtListPrice DESC;
