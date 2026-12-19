## Week 3: SQL JOINs & campaign analysis

#### Key findings for Anna
1. Top customers generate substantial repeat revenue in targeted categories, led by Tiina Pärn spending €10,940.40 in footwear (`jalanõusid`), and Tallinn (231) and Tartu (133) hold the largest pools of inactive users for a first-purchase welcome discount.
2. Out of 599 registered accounts with zero orders (520 reachable by email), 449 real customers after accounting for 150 duplicate profiles.
3. All 12 unsold products in the catalogue are duplicate product entries rather than unsold products, and can be safely removed (362 total rows vs. 350 unique products)- all 350 real products have sales.

#### What AI did vs. What I did
AI helped explain `INNER JOIN`, `LEFT JOIN`, and `GROUP BY` rules and check query syntax, while I ran the Step 0 cleaning script and all diagnostic, "Try it yourself," and campaign queries in Supabase, verified every result against the expected counts, and structured the portfolio files.

#### Final presentation pick (week 10)
I choose **Query 2 (customers who never bought, by City)** because using a `LEFT JOIN` makes it easy to spot registered users with zero orders, showing Anna that Tallinn (231) and Tartu (133) hold the largest pools of registered non-buyers, giving Anna clear geographic priorities for a first-purchase welcome email campaign.

## Group work-Role C: Products & Inventory - Summary & recommendations
- Across 362 rows, all **350 real products** have recorded sales and tracked stock (`1,400` rows), whereas **12 rows (`product_id 1351–1362`)** have zero sales and `NULL` inventory-confirming they're duplicate entries.
- Revenue is heavily concentrated in our top 3 categories-**Footwear (`26.6%`)**, **Men's (`25.8%`)**, and **Women's (`23.6%`)**, generating **`76.0%` of total product revenue**.
- Combining `products`, `sales`, and `inventory` confirmed **`€0` is tied up in unsold dead stock**.
- However, multiple active items have dropped into low or negative stock (`REORDER` status), risking stockouts on high-demand items. 
- Recommendations:  delete **12 duplicate product rows** and restock flagged **`REORDER`** items, prioritising top 3 **Footwear, Men's, and Women's**  in physical stores, whilst testing campaigns online to boost nationwide orders.


**Screenshot** (individual/week3_role_c_products_inventory.png): Shows the inventory join result table displaying stock levels across locations (quantity_available vs. reorder_point) and flagging low or out-of-stock items as REORDER.

Team's shared output: https://docs.google.com/presentation/d/1sSRWffqWnTC1wo932a9ECXT5MVsCIzG0WYMVsLj1UQ0/edit?usp=sharing
