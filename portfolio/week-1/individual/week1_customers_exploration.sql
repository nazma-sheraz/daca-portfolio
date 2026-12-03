--How many customers are there?
SELECT COUNT(*) AS customer_count FROM customers;
--3105

--Which columns and data are in the table?
SELECT * FROM customers LIMIT 10;
--9 columns: customer_id, first_name, last_name, email, phone, city, registration_date, loyalty_tier, birth_year

--Which cities are represented?
SELECT DISTINCT TRIM(LOWER(city)) AS clean_city
FROM customers
ORDER BY clean_city;
--Haapsalu, Jõhvi, Kuressaare, Narva, Paide, Pärnu, Rakvere, Tallinn, Tartu, Valga, Viljandi, Võru

-- Tallinn customers, sorted by name
SELECT * FROM customers
WHERE city = 'Tallinn'
ORDER BY last_name ASC
LIMIT 15;
--

-- Earliest and most recent registration
SELECT MIN(registration_date) AS earliest,
       MAX(registration_date) AS latest
FROM customers;
--earliest: 2020-01-02, latest: 2025-02-27

-- How many customers are missing a first name?
SELECT COUNT(*) - COUNT(first_name) AS missing_first_names
FROM customers;
--0

-- How many customers are missing an email?
SELECT COUNT(*) - COUNT(email) AS missing_emails
FROM customers;
--380

--Are there any duplicate emails?
SELECT COUNT(email) AS non_null_emails,
       COUNT(DISTINCT email) AS unique_emails
FROM customers;
--non_null_emails: 2770, unique_emails: 2640 = 130 duplicate emails

SELECT city, COUNT(*) AS customer_count
FROM customers
GROUP BY city
ORDER BY customer_count DESC;
--

