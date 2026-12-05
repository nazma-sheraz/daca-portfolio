--Toomas's Report Queries:
-- Question 1: How many duplicates are there?
SELECT 
  COUNT(*) AS total_rows,
  COUNT(DISTINCT invoice_id) AS unique_invoices,
  COUNT(*) - COUNT(DISTINCT invoice_id) AS extra_copies
FROM sales;
--5116

-- Question 2: Are there any empty values?
SELECT COUNT(*) AS missing_customer_rows
FROM sales
WHERE customer_id IS NULL;
--1487

-- Question 3: What are the 10 largest sales?
SELECT sale_id, customer_id, total_price
FROM sales
ORDER BY total_price DESC
LIMIT 10;
--2170.40, 2170.40, 2013.10, 1881.65, 1881.65, 1876.70, 1872.70, 1872.70, 1858.95, 1858.95

-- Question 4: How many sales are 0 euros or less?
SELECT 
  COUNT(*) AS refund_rows,
  COUNT(DISTINCT invoice_id) AS refund_invoices
FROM sales
WHERE total_price <= 0;
--305

--3 try it yourself queries:
-- Question 5: What is the smallest sale?
SELECT sale_id, total_price
FROM sales
ORDER BY total_price ASC
LIMIT 5;
--  -1405.32

-- Question 6: How many customers are in Tartu?
SELECT COUNT(*) AS tartu_customers
FROM customers
WHERE city = 'Tartu';
--607

-- Question 7: How many products, categories, and missing prices are there?
SELECT COUNT(*) AS products,
       COUNT(DISTINCT category) AS categories,
       COUNT(*) - COUNT(retail_price) AS price_missing
FROM products;
--362 products, 5 categories, 0 prices missing
