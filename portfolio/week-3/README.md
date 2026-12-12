## Week 3: SQL JOINs & campaign analysis

#### Key findings for Anna
1. Our top VIP customers generate substantial repeat revenue in targeted categories, led by Tiina Pärn spending €10,940.40 in footwear (`jalanõusid`), making Tallinn and high-performing categories prime targets for loyalty campaigns.
2. Out of 599 registered accounts with zero orders (449 real customers after accounting for 150 duplicate profiles, with 520 reachable by email), Tallinn (231) and Tartu (133) hold the largest pools of inactive users for a first-purchase welcome discount.
3. All 12 unsold products in the catalogue (led by 5 in `aksessuaarid`) are duplicate product entries rather than unwanted stock, meaning Anna can safely remove them without discounting genuine inventory.

#### What AI did vs. What I did
AI helped explain `INNER JOIN`, `LEFT JOIN`, and `GROUP BY` rules and check query syntax, while I ran the Step 0 cleaning script and all diagnostic, "Try it yourself," and campaign queries in Supabase, verified every result against the expected counts, and structured the portfolio files.

#### Final presentation pick (week 10)
I choose **Query 2 (customers who never bought, by City)** because using a `LEFT JOIN` makes it easy to spot registered users with zero orders, showing Anna that Tallinn (231) and Tartu (133) hold the largest pools of registered non-buyers, giving Anna clear geographic priorities for a first-purchase welcome email campaign.
