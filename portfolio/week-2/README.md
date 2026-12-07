## Week 2: Data quality audit

<ins>What I did:</ins> I audited the UrbanStyle database and found 5,116 duplicate rows in `sales`, 380 customers missing an email address, 54 inconsistent city spellings across 12 real cities, and 50 impossible future dates after February 28, 2025. 

<ins>What AI did:</ins> AI helped explain SQL functions like `COALESCE`, `INITCAP(TRIM())`, and `TO_DATE` vs. `TO_CHAR` and format the board summary, while I ran the diagnostic queries in Supabase, verified all counts against the dataset rules, and structured the portfolio files.

<ins>Final presentation pick (Week 10):</ins> I chose the **5,116 duplicate invoice rows** in the `sales` table because removing over one-third of false duplicate records has the biggest immediate impact on preventing inflated revenue figures in board reports.
