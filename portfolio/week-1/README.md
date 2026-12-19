## Week 1: SQL basics


#### What I did
- Investigated the customers table (3,105 rows, 9 columns) with SQL queries
- Found 380 missing emails, 130 duplicate emails, and 12 Estonian cities split into 54 messy casing/spacing variations
- Took part in building the team's data landscape and led the presentation.

#### What AI did:
- AI helped me check my SQL syntax (COUNT, DISTINCT, IS NULL) and fix small errors. 

#### Key takeaways
- SQL treats text as case-sensitive and counts extra spaces as separate characters, which can quietly split an entry into multiple separate records
- Data cleaning (removing duplicates, standardising text, and handling missing values) must happen before building business dashboards or setting goals.
- The sales table has 15,234 rows, 5,116 duplicates, 1,487 no customer IDs, and 305 refunds (0 or less). 

#### Final presentation pick (week 10)
I choose **duplicates** - because finding 5,116 duplicate rows shows that this many are counted twice, and this is why we need to clean the data before calculating real sales totals.

## Group work-Task card B: Customer data - Summary & recommendations
We have a solid customer base of 3,105 customer rows, across 9 columns. Earliest registration is from Jan 2, 2020, latest Feb 27, 2025. But, The main issues were 380 missing emails and 130 duplicate emails.  
Also, 12 actual cities appeared as 54 distinct ones because SQL counts extra spaces and text variations as separate records. So, customer counts per city are scattered—making it hard to see where most of our customers actually come from. I recommend to hold off on setting budgets or salesgoals until we clean the data; remove duplicate emails, file/flag the missing emails and standardise text formatting for cities to ensure consistent future inputs, e.g. drop down selection.


Team's shared data landscape slide: https://docs.google.com/presentation/d/10CKXywuXI2M7SzYjDbUw6Oo9ajuZGbvEAq9xdQsC_q4/edit?usp=sharing

