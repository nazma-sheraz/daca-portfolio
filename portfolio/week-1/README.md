## Week 1: SQL basics</ins>


**What I found:**
The sales table has 15,234 rows, 5,116 duplicates, 1,487 no customer IDs, and 305 refunds (0 or less). 


**What AI did and what I did:**
I ran the SQL queries in Supabase, checked table columns, and verified numbers, while AI helped me check my SQL syntax (COUNT, DISTINCT, IS NULL) and fix small errors. 

**Week 10 presentation query: 1 (Duplicates)** — because finding 5,116 duplicate rows shows that this many are counted twice, and this is why we need to clean the data before calculating real sales totals.

## Group work: exploring UbranStyle's 'customers' table

#### What I did
- Investigated the customers table (3,105 rows, 9 columns) with SQL queries
- Found 380 missing emails, 130 duplicate emails, and 12 Estonian cities split into 54 messy casing/spacing variations
- Took part in building the team's data landscape and led the presentation.

#### Key takeaways
- SQL treats text as case-sensitive and counts extra spaces as separate characters, which can quietly split an entry into multiple separate records
- Data cleaning (removing duplicates, standardising text, and handling missing values) must happen before building business dashboards or setting goals.

#### Files
- `individual/week1_customers_exploration.sql` — my SQL queries
- `individual/week1_results_screenshot.png` — screenshot of results

#### Team's work
- https://docs.google.com/presentation/d/1UPVE9UQ09-504vUnowH7sNcpPAPf3SKJEsUzIjcdiGI/edit?usp=sharing
