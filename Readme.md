# Northwind Database & SQL Analysis - Assignment 2

## 📊 Database Overview

- **Source:** Northwind SQLite3 Database (`northwind.db`)
- **Description:** The Northwind database represents a fictional enterprise (Northwind Traders) that stores sales, products, orders, customers, and employee data for a specialty foods export/import business.
- **Core Schema Components Used:**
  - `Customers`: Client details and company names
  - `Orders`: Order tracking and timestamps
  - `"Order Details"`: Line-item data linking orders and products, accounting for quantities, unit prices, and discounts
  - `Products`: Catalog of items sold
  - `Categories`: Product classification groups

---

## 💼 Business Questions Addressed

1. **Top Selling Products:** Which products sell in the highest quantities overall?
2. **Top Customers by Revenue:** Which clients generate the highest net revenue after factoring in discounts?
3. **Monthly Sales Trends:** How does revenue evolve chronologically month-over-month?
4. **Product Category Performance:** Which broad categories generate the most total sales revenue?
5. **Customer Purchase Frequency:** Which accounts place orders most frequently?

---

## 💻 SQL Output & Execution Results

### 1. Top 10 Selling Products

#### SQL Query
```sql
SELECT 
    p.ProductName, 
    SUM(od.Quantity) AS TotalQuantitySold
FROM "Order Details" od
JOIN Products p ON od.ProductID = p.ProductID
GROUP BY p.ProductName
ORDER BY TotalQuantitySold DESC
LIMIT 10;
```

#### Output Data Table
| Rank | Product Name | Total Quantity Sold |
|:---:|:---|:---:|
| 1 | Louisiana Hot Spiced Okra | 206,213 |
| 2 | Sir Rodney's Marmalade | 205,637 |
| 3 | Teatime Chocolate Biscuits | 205,487 |
| 4 | Sirop d'érable | 205,005 |
| 5 | Gumbär Gummibärchen | 204,761 |
| 6 | Outback Lager | 204,403 |
| 7 | Ravioli Angelo | 204,251 |
| 8 | Raclette Courdavault | 204,137 |
| 9 | Uncle Bob's Organic Dried Pears | 203,970 |
| 10 | Sasquatch Ale | 203,667 |

#### Visual Analysis
![Top 10 Selling Products](Topselling.png)

---

### 2. Top 10 Customers by Revenue

#### SQL Query
```sql
SELECT 
    c.CompanyName, 
    SUM(od.UnitPrice * od.Quantity * (1 - od.Discount)) AS TotalRevenue
FROM Orders o
JOIN Customers c ON o.CustomerID = c.CustomerID
JOIN "Order Details" od ON o.OrderID = od.OrderID
GROUP BY c.CompanyName
ORDER BY TotalRevenue DESC
LIMIT 10;
```

#### Output Data Table
| Rank | Company Name | Total Revenue ($) |
|:---:|:---|:---:|
| 1 | IT | $9,745,371.40 |
| 2 | B's Beverages | $6,154,115.35 |
| 3 | Hungry Coyote Import Store | $5,698,024.15 |
| 4 | Rancho grande | $5,559,110.15 |
| 5 | Gourmet Lanchonetes | $5,552,310.20 |
| 6 | Ana Trujillo Emparedados y helados | $5,534,357.25 |
| 7 | Ricardo Adocicados | $5,524,517.40 |
| 8 | Folies gourmandes | $5,505,503.20 |
| 9 | Let's Stop N Shop | $5,462,198.00 |
| 10 | LILA-Supermercado | $5,437,438.10 |

#### Visual Analysis
![Top 10 Customers by Revenue](Customer.png)

---

### 3. Monthly Sales Trends

#### SQL Query
```sql
SELECT 
    STRFTIME('%Y-%m', o.OrderDate) AS SalesMonth,
    SUM(od.UnitPrice * od.Quantity * (1 - od.Discount)) AS MonthlyRevenue
FROM Orders o
JOIN "Order Details" od ON o.OrderID = od.OrderID
GROUP BY SalesMonth
ORDER BY SalesMonth;
```

#### Output Data Table (Sample Period)
| Sales Month | Monthly Revenue ($) |
|:---:|:---:|
| 2012-07 | $2,066,219.40 |
| 2012-08 | $3,556,875.79 |
| 2012-09 | $3,440,144.98 |
| 2012-10 | $3,201,529.96 |
| 2012-11 | $2,980,494.74 |
| 2012-12 | $3,577,936.85 |
| 2013-01 | $3,075,418.29 |
| 2013-02 | $2,964,192.86 |
| 2013-03 | $3,471,361.21 |
| 2013-04 | $3,262,893.52 |

#### Visual Analysis
![Monthly Sales Trends](<montly trend.png>)

---

### 4. Best-Performing Product Categories

#### SQL Query
```sql
SELECT 
    cat.CategoryName,
    SUM(od.UnitPrice * od.Quantity * (1 - od.Discount)) AS CategoryRevenue
FROM Categories cat
JOIN Products p ON cat.CategoryID = p.CategoryID
JOIN "Order Details" od ON p.ProductID = od.ProductID
GROUP BY cat.CategoryName
ORDER BY CategoryRevenue DESC;
```

#### Output Data Table
| Rank | Category Name | Total Revenue ($) |
|:---:|:---|:---:|
| 1 | Beverages | $92,163,180.20 |
| 2 | Confections | $66,337,798.85 |
| 3 | Meat/Poultry | $64,881,152.10 |
| 4 | Dairy Products | $58,018,121.75 |
| 5 | Condiments | $55,795,127.30 |
| 6 | Seafood | $49,921,595.60 |
| 7 | Produce | $32,701,118.00 |
| 8 | Grains/Cereals | $28,568,531.10 |

#### Visual Analysis
![Product Category Performance](performing.png)

---

### 5. Customer Purchase Frequency

#### SQL Query
```sql
SELECT 
    c.CompanyName,
    COUNT(o.OrderID) AS TotalOrders
FROM Customers c
JOIN Orders o ON c.CustomerID = o.CustomerID
GROUP BY c.CompanyName
ORDER BY TotalOrders DESC
LIMIT 10;
```

#### Output Data Table
| Rank | Company Name | Total Orders |
|:---:|:---|:---:|
| 1 | IT | 335 |
| 2 | B's Beverages | 210 |
| 3 | Ricardo Adocicados | 203 |
| 4 | LILA-Supermercado | 203 |
| 5 | Gourmet Lanchonetes | 202 |
| 6 | Princesa Isabel Vinhos | 200 |
| 7 | Hungry Coyote Import Store | 198 |
| 8 | Tortuga Restaurante | 197 |
| 9 | Folies gourmandes | 195 |
| 10 | Ana Trujillo Emparedados y helados | 195 |

#### Visual Analysis
![Customer Purchase Frequency](Purchase.png)

---

## 📈 Key Insights & Summary

- **Beverages & Confections Dominate:** Beverages generate the highest total revenue ($92.16M), followed by Confections ($66.34M) and Meat/Poultry ($64.88M).
- **Top Client Impact:** Account "IT" leads significantly in both purchase frequency (335 orders) and net revenue generation ($9.75M).
- **Product Demand:** Fast-moving goods such as *Louisiana Hot Spiced Okra* and *Sir Rodney's Marmalade* lead in total volume sold (>200k units each).