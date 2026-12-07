# UrbanStyle Data Quality Report for Toomas

## 1. Copies
The `sales` table contains **5,116** duplicate rows out of 15,234 total rows, leaving **10,118** real unique invoices. These duplicate rows are not always exact copies across every column, so the true original record is kept by selecting the row with the smallest `id`.

## 2. Missing values
There are **380** customers in the `customers` table with no email address recorded (`NULL`). Because these customers have no email on file, Anna cannot include them in her email marketing campaigns and must exclude `NULL` emails when calculating open or click rates.

## 3. Spelling and dates
City names in the `customers` table appear in **54** different spellings that actually represent just **12** real Estonian cities, while the `sales` table contains **50** impossible future dates after February 28, 2025. Without standardizing city names and filtering out those wrong dates, city-level customer counts and monthly revenue trends are split and distorted.

## 4. Recommendation
Duplicate invoices (**5,116** copy rows) should be removed first because leaving them in the `sales` table inflates revenue totals and double-counts transactions before any other analysis is run.
