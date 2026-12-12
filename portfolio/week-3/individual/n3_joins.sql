-- ------------------------------------------------------------
-- PART 1: ANNA'S CAMPAIGN PLAN
-- ------------------------------------------------------------

--Question 1. Best customers with their category.
SELECT
    c.customer_id,
    c.first_name,
    c.last_name,
    p.category,
    SUM(s.total_price) AS total_sales
FROM sales s
INNER JOIN customers c ON s.customer_id = c.customer_id
INNER JOIN products p ON s.product_id = p.product_id
GROUP BY c.customer_id, c.first_name, c.last_name, p.category
ORDER BY total_sales DESC
LIMIT 20;
--Result: first row- Tiina Pärn, jalanõusid, 10940.40
--Conclusion: High-spending customers like Tiina Pärn concentrate major spend in specific categories (such as footwear), giving Anna clear targets for personalised  loyalty campaigns.

--Question 2: Customers who never bought, by city.
SELECT
    c.city,
    COUNT(*) AS never_bought_count
FROM customers c
LEFT JOIN sales s ON c.customer_id = s.customer_id
WHERE s.sale_id IS NULL
GROUP BY c.city
ORDER BY never_bought_count DESC;
--Result: never_bought_customers: Tallinn: 231, Tartu: 133, Pärnu: 70, Narva: 32, Valga: 25, Kuressaare: 18, Viljandi: 18, 
----Haapsalu: 17, Rakvere: 17, Võru: 15, Jõhvi: 12,Paide: 11
--Conclusion: Tallinn & Tartu hold the largest pools of registered non-buyers, giving Anna clear geographic priorities for a first-purchase welcome email campaign once the 150 duplicate profiles are removed.

--Question 3: Unsold products by category.
SELECT
    p.category,
    COUNT(*) AS unsold_products
FROM products p
LEFT JOIN sales s ON p.product_id = s.product_id
WHERE s.sale_id IS NULL
GROUP BY p.category
ORDER BY unsold_products DESC;
--Result: aksessuaarid: 5, jalanõusid: 2, laste_riided: 2, naiste_riided: 2, meeste_riide: 1
--Conclusion: All 12 unsold products (led by 5 in aksessuaarid) match the 12 duplicate product rows discovered in Week 2 (meaning all 350 real products actually sell, so Anna does not need to discount genuine stock, just remove the 12 duplicate catalogue entries).

-- ------------------------------------------------------------
-- PART 2: 3 TRY IT YOURSELF QUERIES
-- ------------------------------------------------------------

-- Question 1: How many sales were made to customers in Tartu?
SELECT COUNT(*) AS tartu_sales
FROM sales s
INNER JOIN customers c ON s.customer_id = c.customer_id
WHERE c.city = 'Tartu';
-- Conclusion: Customers in Tartu completed 1,764 orders, confirming Tartu as a key regional market for targeted local promotions.

--Question 2: How many registered customers have an email address on file but have never placed an order?
SELECT COUNT(*) AS never_bought_with_email
FROM customers c
LEFT JOIN sales s ON c.customer_id = s.customer_id
WHERE s.sale_id IS NULL
  AND c.email IS NOT NULL;
--Conclusion: 520 non-buying customer accounts have valid email addresses, making them reachable for a re-engagement email campaign.

--Question 3: How many footwear (jalanõusid) sales were made to customers in Pärnu?
SELECT COUNT(*) AS rows
FROM sales s
INNER JOIN customers c ON s.customer_id = c.customer_id
INNER JOIN products p ON s.product_id = p.product_id
WHERE c.city = 'Pärnu'
  AND p.category = 'jalanõusid';
--Conclusion: Pärnu customers made 243 footwear purchases, demonstrating how multi-table joins reveal category demand by city.
