--------------------------------------------------
TASK CARD C — Products + Inventory (LEFT JOIN)
--------------------------------------------------

--LEFT JOIN: all products, including those never sold
SELECT
    p.product_name,
    p.category,
    p.subcategory,
    p.retail_price,
    s.sale_id
FROM products p
LEFT JOIN sales s ON p.product_id = s.product_id
WHERE s.sale_id IS NULL;
-- If sale_id is NULL, the product has never sold!
--product_name: Vintage nahkne tossud, category: jalanõusid, subcategory: tossud, retail_price: 179.95, sale_id: null
--product_name: Luksuslik keraamiline elastne vöö, category: aksessuaarid, subcategory: vööd, retail_price: 149.55, sale_id: null
--product_name: Moodne keraamiline sall, category: aksessuaarid, subcategory: sallid, retail_price: 147.16, sale_id: null
--product_name: Stiilne puust müts, category: aksessuaarid, subcategory: mütsid, retail_price: 205.89, sale_id: null
--product_name: Kerge siidine nahkkindad, category: aksessuaarid, subcategory: kindad, retail_price: 219.83, sale_id: null
--product_name: Klassikaline kashmiir pusa, category: naiste_riided,subcategory: pusad, retail_price: 225.81, sale_id: null
--product_name: Luksuslik teksane polo särk, category: meeste_riided, subcategory: särgid, retail_price: 347.84, sale_id: null
--product_name: Minimalistlik kashmiir bleiser, category: naiste_riided, subcategory: jakid, retail_price: 185.46, sale_id: null
--product_name: Praktiline trikoo sukkpüksid, category: laste_riided, subcategory: trikotaaž, retail_price: 24.54, sale_id: null
--product_name: Elegantne keraamiline rahakott, category: aksessuaarid, subcategory: kotid, retail_price: 155.84, sale_id: null
--product_name: Moodne villane nahk sandaalid, category: jalanõusid, subcategory: sandaalid, retail_price: 368.67, sale_id: null
--product_name: Stiilne orgaaniline pidžaama, category: laste_riided, subcategory: komplektid, retail_price: 106.82, sale_id: null

--count the unsold products
SELECT COUNT(*) AS unsold_products
FROM products p
LEFT JOIN sales s ON p.product_id = s.product_id
WHERE s.sale_id IS NULL;
--12 unsold products-aligns with week 2's duplicates

--Find the best-selling products:
SELECT
    p.product_name,
    p.category,
    p.subcategory,
    COUNT(s.sale_id) AS times_sold,
    SUM(s.total_price) AS total_revenue
FROM products p
INNER JOIN sales s ON p.product_id = s.product_id
GROUP BY p.product_id, p.product_name, p.category, p.subcategory
ORDER BY total_revenue DESC
LIMIT 10;
--product_name: Õhuline sünteetiline sporditossud, category: jalanõusid, times_sold: 35, total_revenue: 27347.04
--product_name: Trendikas goretex oxfordid, category: jalanõusid, times_sold: 32, total_revenue: 23376.15
--product_name: Praktiline viskoosne jakk, category: naiste_riided, times_sold: 35, total_revenue: 22188.80
--product_name: Praktiline džersii seelik, category: naiste_riided, times_sold: 37, total_revenue: 22039.98
--product_name: Boheemlaslik puuvillane tuulejope, category: naiste_riided, times_sold: 30, total_revenue: 21309.96
--product_name: Õhuline sünteetiline kõrge kontsaga kingad, category: jalanõusid, times_sold: 38, total_revenue: 21295.56
--product_name: Praktiline kangast kõrge kontsaga kingad, category: jalanõusid, times_sold: 37, total_revenue: 21118.68
--product_name: Luksuslik villane pahkluu saapad, category: jalanõusid, times_sold: 28, total_revenue: 19704.87
--product_name: Praktiline merino villane parka, category: meeste_riided, times_sold: 30, total_revenue: 19620.45
--product_name: Õhuline linane jakk, category: naiste_riided, times_sold: 41, total_revenue: 19393.29
--9 out of 10 are either footwear or women's 

--Analyse by category:
SELECT
    p.category,
    COUNT(DISTINCT p.product_id) AS products,
    COUNT(s.sale_id) AS sales_count,
    SUM(s.total_price) AS total_revenue
FROM products p
LEFT JOIN sales s ON p.product_id = s.product_id
GROUP BY p.category
ORDER BY total_revenue DESC;
--category: jalanõusid, products: 73, sales_count: 2031, total_revenue: 774034.75
--category: meeste_riided, products: 82, sales_count: 2266, total_revenue: 749798.72
--category: naiste_riided, products: 70, sales_count: 2022, total_revenue: 686464.24
--category: aksessuaarid, products: 67, sales_count: 1772, total_revenue: 393035.82
--category: laste_riided, products: 70, sales_count: 2027, total_revenue: 305844.45
--footwear leads total revenue at €774,034.75 across 2,031 sales, closely followed by men's clothing

--Combine with inventory — which products are in stock?
SELECT
    p.product_name,
    p.category,
    i.location,
    i.quantity_available,
    i.reorder_point,
    CASE
        WHEN i.quantity_available <= i.reorder_point THEN 'REORDER'
        ELSE 'OK'
    END AS status
FROM products p
LEFT JOIN inventory i ON p.product_id = i.product_id
ORDER BY i.quantity_available ASC;
---- Result & Conclusion:
-- All 350 real products  have tracked stock, while only the 12 duplicate products return NULL.
-- Several items show negative or low stock flagged 'REORDER' (at or below reorder_point), alongside healthy 'OK' stock.
-- Action: Delete the 12 duplicate products and restock flagged 'REORDER' items (prioritising top-selling categories).

-----------------------------------
Advanced extension (Role C)
-----------------------------------
---Combine three tables: find products that are in stock but have never sold — a double loss (stock tied up + unsold):
SELECT
    p.product_name,
    p.category,
    p.retail_price,
    i.quantity_available,
    (p.retail_price * i.quantity_available) AS tied_up_value
FROM products p
LEFT JOIN sales s ON p.product_id = s.product_id
LEFT JOIN inventory i ON p.product_id = i.product_id
WHERE s.sale_id IS NULL
  AND i.quantity_available > 0
ORDER BY tied_up_value DESC;
---Result: Success no rows returned.
---Conclusion: none of the 12 unsold duplicate products have stock in inventory (all are NULL).
-- All 350 real products with positive inventory have sold at least once, meaning €0 is tied up in dead, unsold stock.
