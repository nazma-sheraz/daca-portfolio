--Create test table for Task Card C-Products
CREATE TABLE products_test AS SELECT * FROM products;
SELECT COUNT(*) AS row_count FROM products_test;
--362 rows

--Find duplicates — are there repeated product names?
SELECT product_name, COUNT(*) AS copy_count
FROM products_test
GROUP BY product_name
HAVING COUNT(*) > 1
ORDER BY copy_count DESC;
--12 categories have copy count of 2.

--Find NULL values in critical fields
SELECT
    COUNT(*) FILTER (WHERE product_name IS NULL OR product_name = '') AS null_name,
    COUNT(*) FILTER (WHERE category IS NULL OR category = '') AS null_category,
    COUNT(*) FILTER (WHERE retail_price IS NULL) AS null_retail_price,
    COUNT(*) FILTER (WHERE cost_price IS NULL) AS null_cost_price
FROM products_test;
---"null_name": 0,
---"null_category": 0,
---"null_retail_price": 0,
---"null_cost_price": 0
	
-----Step 4. Check for logical errors — are there unrealistic prices?
-- Are there negative prices?
SELECT COUNT(*) AS negative_price
FROM products_test
WHERE retail_price < 0;
---0

-- Are there extreme prices (> €1,000)?
SELECT product_name, retail_price
FROM products_test
WHERE retail_price > 1000
ORDER BY retail_price DESC;
---0

--Check category consistency:
SELECT category, COUNT(*) AS count
FROM products_test
GROUP BY category
ORDER BY category;
--  5 clean categories: aksessuaarid, jalanõusid, laste_riided, meeste_riided, naiste_riided,

------------------------------------------
      ADVANCED EXTENSION Task C:
------------------------------------------
--If the base level is done and you still have time, run the cleaning:
-- Standardise category names
UPDATE products_test
SET category = INITCAP(TRIM(category))
WHERE category != INITCAP(TRIM(category));
--spaces removed, inconsistent capitalisation fixed. 
--Preventative data-cleaning best practices for future data imports.

---- Check the result
SELECT category, COUNT(*) AS count
FROM products_test
GROUP BY category ORDER BY category;
---5 consistent categories standardised: Accessories, Footwear, Kidswear, Menswear, Womenswear
  

--Standardise categories
UPDATE products_test
SET category = CASE
    WHEN LOWER(TRIM(category)) IN ('meeste_riided') THEN 'Menswear'
    WHEN LOWER(TRIM(category)) IN ('naiste_riided') THEN 'Womenswear'
    WHEN LOWER(TRIM(category)) IN ('laste_riided') THEN 'Kidswear'
    WHEN LOWER(TRIM(category)) IN ('jalanõusid') THEN 'Footwear'
    WHEN LOWER(TRIM(category)) IN ('aksessuaarid') THEN 'Accessories'
    ELSE INITCAP(TRIM(category))
END;
---translates categories from estonian to english for readability
