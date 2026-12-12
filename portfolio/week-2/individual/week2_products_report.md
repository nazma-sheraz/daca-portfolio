## Week 2 individual cleaning report - Role C: Products

### Summary
Audited the `products` table (`products_test` working copy) for duplicates, missing values, invalid prices, and category consistency. Overall, the table is in good condition with **12 duplicate product names** identified for removal in Week 3 Step 0 and **5 category names** standardised from Estonian into English.

### Before & after audit table

| Quality check | Before audit | After test standardisation | Status / Next step |
| :--- | :--- | :--- | :--- |
| **Total rows** | 362 | 362 | 12 extra copies identified (350 unique products after Week 3 Step 0) |
| **Duplicate product names** | 12 duplicates (copy count = 2) | 12 identified | Flagged for `DELETE` cleanup in Week 3 Step 0 before table joins |
| **NULL / Missing values** | 0 (`name`, `category`, `retail_price`, `cost_price`) | 0 | Clean - profit & category totals will not break on NULLs |
| **Negative / Extreme prices** | 0 negative, 0 extreme | 0 | Clean - all retail and cost prices within valid range |
| **Category formatting** | 5 Estonian labels (`meeste_riided`, `naiste_riided`, `laste_riided`, `jalanõusid`, `aksessuaarid`) | 5 English labels (`Menswear`, `Womenswear`, `Kidswear`, `Footwear`, `Accessories`) | Standardised & translated via `CASE WHEN` on `products_test` |
