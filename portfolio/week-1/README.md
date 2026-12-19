## Week 1: SQL basics


#### What I did
- Investigated the customers table (3,105 rows, across 9 columns) to see what data we actually have and whether we can trust it.
- Took part in building the team's data landscape and led the presentation.

#### What AI did:
- AI helped me check my SQL syntax (COUNT, DISTINCT, IS NULL) and fix small errors. 

#### Group work-Task card B: Customer data, Key takeaways:
- The sales table has 15,234 rows, 5,116 duplicates, 1,487 no customer IDs, and 305 refunds (0 or less).
- 380 missing emails and 130 duplicate emails. 
- Earliest registration is from Jan 2, 2020, latest Feb 27, 2025.
- 12 actual cities appeared as 54 distinct ones-SQL treats text as case-sensitive and counts extra spaces as separate characters, which can quietly split an entry into multiple separate records.
- Recommendations: hold off on setting budgets or salesgoals until we clean the data; remove duplicate emails, file/flag the missing emails and standardise text formatting for cities to ensure consistency, e.g. drop down selection.

#### Final presentation pick (week 10)
I choose **duplicates** - because finding 5,116 duplicate rows shows that this many are counted twice, and this is why we need to clean the data before calculating real sales totals.


Team's shared data landscape slide: https://docs.google.com/presentation/d/10CKXywuXI2M7SzYjDbUw6Oo9ajuZGbvEAq9xdQsC_q4/edit?usp=sharing

