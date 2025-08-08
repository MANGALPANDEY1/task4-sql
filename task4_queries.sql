-- task4_queries.sql
-- Queries used for Task 4: SQL for Data Analysis (SQLite compatible)

-- 0) Quick check
SELECT COUNT(*) AS total_rows FROM orders;

-- 1) Basic select (first 10 rows)
SELECT * FROM orders LIMIT 10;

-- 2) Country-wise counts (top 20)
SELECT Country, COUNT(*) AS cnt
FROM orders
GROUP BY Country
ORDER BY cnt DESC
LIMIT 20;

-- 3) Monthly revenue (attempt using InvoiceDate string)
-- Adjust if InvoiceDate format differs. Example conversion for format 'DD/MM/YYYY HH:MM' to YYYY-MM.
SELECT substr(InvoiceDate,7,4) || '-' || substr(InvoiceDate,4,2) || '-01' AS month_start,
       SUM(UnitPrice*Quantity) AS revenue, COUNT(DISTINCT InvoiceNo) AS orders_count
FROM orders
GROUP BY month_start
ORDER BY month_start;

-- 4) Top customers by spend
SELECT CustomerID, SUM(UnitPrice * Quantity) AS total_spent
FROM orders
WHERE CustomerID IS NOT NULL
GROUP BY CustomerID
ORDER BY total_spent DESC
LIMIT 20;

-- 5) Top products by quantity sold
SELECT StockCode, Description, SUM(Quantity) AS qty_sold
FROM orders
GROUP BY StockCode, Description
ORDER BY qty_sold DESC
LIMIT 20;

-- 6) Average Revenue Per User (ARPU)
SELECT AVG(user_spent) AS arpu
FROM (
  SELECT CustomerID, SUM(UnitPrice * Quantity) AS user_spent
  FROM orders
  WHERE CustomerID IS NOT NULL
  GROUP BY CustomerID
) t;

-- 7) Create a view for country sales (optional)
CREATE VIEW IF NOT EXISTS view_country_sales AS
SELECT Country, SUM(UnitPrice*Quantity) AS total_sales, COUNT(*) AS tx_count
FROM orders
GROUP BY Country;

-- 8) Example: use the view
SELECT * FROM view_country_sales ORDER BY total_sales DESC LIMIT 10;

-- 9) Handling NULL values example
SELECT InvoiceNo, COALESCE(CustomerID, 'Unknown') AS customer, UnitPrice, Quantity FROM orders LIMIT 10;
