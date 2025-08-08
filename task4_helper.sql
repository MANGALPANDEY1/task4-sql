-- CREATE TABLE used (already executed when importing):
CREATE TABLE IF NOT EXISTS "orders" (
  "InvoiceNo" TEXT,
  "StockCode" TEXT,
  "Description" TEXT,
  "Quantity" INTEGER,
  "InvoiceDate" TEXT,
  "UnitPrice" REAL,
  "CustomerID" REAL,
  "Country" TEXT
);

-- Example queries:
-- q01_basic_select
SELECT * FROM orders LIMIT 10;

-- q02_count_rows
SELECT COUNT(*) AS total_rows FROM orders;

-- q03_country_counts
SELECT Country, COUNT(*) AS cnt FROM orders GROUP BY Country ORDER BY cnt DESC LIMIT 20;

-- q04_top_customers
SELECT CustomerID, SUM(UnitPrice * Quantity) AS total_spent FROM orders WHERE CustomerID IS NOT NULL GROUP BY "CustomerID" ORDER BY total_spent DESC LIMIT 20;

-- q05_top_products
SELECT StockCode, Description, SUM(Quantity) AS qty_sold FROM orders GROUP BY StockCode, Description ORDER BY qty_sold DESC LIMIT 20;

-- q06_arpu
SELECT AVG(user_spent) AS arpu FROM (SELECT CustomerID, SUM(UnitPrice * Quantity) AS user_spent FROM orders WHERE CustomerID IS NOT NULL GROUP BY "CustomerID") t;

