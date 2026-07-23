-- ==========================================
-- ASSIGNMENT 2: NORTHWIND SQL ANALYSIS
-- ==========================================

-- 1. Top 10 Selling Products
SELECT 
    p.ProductName, 
    SUM(od.Quantity) AS TotalQuantitySold
FROM OrderDetails od
JOIN Products p ON od.ProductID = p.ProductID
GROUP BY p.ProductName
ORDER BY TotalQuantitySold DESC
LIMIT 10;

-- 2. Top 10 Customers by Revenue
SELECT 
    c.CompanyName, 
    SUM(od.UnitPrice * od.Quantity * (1 - od.Discount)) AS TotalRevenue
FROM Orders o
JOIN Customers c ON o.CustomerID = c.CustomerID
JOIN OrderDetails od ON o.OrderID = od.OrderID
GROUP BY c.CompanyName
ORDER BY TotalRevenue DESC
LIMIT 10;

-- 3. Monthly Sales Trends
SELECT 
    STRFTIME('%Y-%m', o.OrderDate) AS SalesMonth,
    SUM(od.UnitPrice * od.Quantity * (1 - od.Discount)) AS MonthlyRevenue
FROM Orders o
JOIN OrderDetails od ON o.OrderID = od.OrderID
GROUP BY SalesMonth
ORDER BY SalesMonth;

-- 4. Best-Performing Product Categories
SELECT 
    cat.CategoryName,
    SUM(od.UnitPrice * od.Quantity * (1 - od.Discount)) AS CategoryRevenue
FROM Categories cat
JOIN Products p ON cat.CategoryID = p.CategoryID
JOIN OrderDetails od ON p.ProductID = od.ProductID
GROUP BY cat.CategoryName
ORDER BY CategoryRevenue DESC;

-- 5. Customer Purchase Frequency
SELECT 
    c.CompanyName,
    COUNT(o.OrderID) AS TotalOrders
FROM Customers c
JOIN Orders o ON c.CustomerID = o.CustomerID
GROUP BY c.CompanyName
ORDER BY TotalOrders DESC;