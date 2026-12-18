--How many customers are there?
SELECT COUNT(*) AS customer_count FROM customers;
--3150

--Which columns and data are in the table?
SELECT * FROM customers LIMIT 10;
--9 columns: customer_id, first_name, last_name, email, phone, city, registration_date, loyalty_tier, birth_year

--Which cities are represented?
SELECT DISTINCT TRIM(LOWER(city)) AS clean_city
FROM customers
ORDER BY clean_city;
--Haapsalu, Jõhvi, Kuressaare, Narva, Paide, Pärnu, Rakvere, Tallinn, Tartu, Valga, Viljandi, Võru

--Tallinn customers, sorted by name
SELECT * FROM customers
WHERE city = 'Tallinn'
ORDER BY last_name ASC
LIMIT 15;
--1st customer Annika Aas, 15th customer Maris Aas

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

--------------------------------------------
    ADVANCED EXTENSION Task card B
--------------------------------------------
--Are there any duplicate emails?
SELECT COUNT(email) AS non_null_emails,
       COUNT(DISTINCT email) AS unique_emails
FROM customers;
--non_null_emails: 2770, unique_emails: 2640 = 130 duplicate emails

--Count Customers by city...
SELECT city, COUNT(*) AS customer_count
FROM customers
GROUP BY city
ORDER BY customer_count DESC;
--Tallinn 1135, Tartu 607, Pärnu 310, Narva 168, Viljandi 103

--Find more recent customers (registered in the last 6 months):
SELECT * FROM customers
WHERE registration_date >= '2024-07-01'
ORDER BY registration_date DESC;
-More recent customers
SELECT COUNT(*) AS recent_customers
FROM customers
WHERE registration_date >= '2024-07-01';
--425 recent customers since 2024-07-01

