## Week 2: Data quality audit

**What I did** 

As part of our 4-person data audit of the UrbanStyle database, I audited the **Products (`Card C`)** table-identifying **12 duplicate product names** (`362` rows → `350` unique products), verifying **0 NULLs** and **0 invalid prices**, and standardising/translating the **5 product categories** into English via `CASE WHEN` on `products_test`.

**What AI did** 

AI helped explain SQL functions like `COALESCE`, `INITCAP(TRIM())`, and `CASE WHEN` and format our reports, while I ran the diagnostic and standardisation queries in Supabase, verified all counts against the dataset rules, and structured the portfolio files.

**Final presentation pick (Week 10)** 

I choose the **`5,116` duplicate invoice rows in the `sales` table**  because removing over one-third of false duplicate records has the biggest immediate impact on preventing inflated revenue figures in board reports.

## Group work-Task card C: Products cleaning - Summary & recommendations

The only real issue was 12 duplicate product names. Once these are deleted so that it’s just 1 product per row, sales won't accidentally get split between duplicates when we link all the tables together.
Everything else came back at 0: 0 missing values, 0 negative/extreme prices, and all 5 categories are clean. That means every item has its name, category, selling and cost price filled in, so profit and category totals won't break on NULLs. But We should still have a standardisation rule in place for consistent future inputs e.g. drop down list.

**Team presentation slide:** https://docs.google.com/presentation/d/1m5M6Rkp-sO05Jfb_SESsaozxjx0ldzIcpJ0-J6d-3FM/edit?usp=sharing
