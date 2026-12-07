-- One query that shows three numbers in one row: copies, customers without an email, and wrong dates.
SELECT
  (SELECT COUNT(*) - COUNT(DISTINCT invoice_id) FROM sales) AS copies,
  (SELECT COUNT(*) FROM customers WHERE email IS NULL) AS customers_without_email,
  (SELECT COUNT(*) FROM sales WHERE sale_date > '2025-02-28') AS wrong_dates;
-- copies: 5116
-- customers_without_email: 380
-- wrong_dates: 50
