USE sakila;

-- Database Exploration: Record Counts

SELECT 'Customers' AS table_name, COUNT(*) AS total_records
FROM customer

UNION ALL

SELECT 'Films', COUNT(*)
FROM film

UNION ALL

SELECT 'Rentals', COUNT(*)
FROM rental

UNION ALL

SELECT 'Payments', COUNT(*)
FROM payment

UNION ALL

SELECT 'Inventory', COUNT(*)
FROM inventory

UNION ALL

SELECT 'Categories', COUNT(*)
FROM category

UNION ALL

SELECT 'Stores', COUNT(*)
FROM store

UNION ALL

SELECT 'Staff', COUNT(*)
FROM staff;

-- Check rental date coverage

SELECT
    MIN(rental_date) AS first_rental_date,
    MAX(rental_date) AS last_rental_date
FROM rental;

-- Check rental return status

SELECT
    COUNT(*) AS total_rentals,
    COUNT(return_date) AS returned_rentals,
    COUNT(*) - COUNT(return_date) AS unreturned_rentals
FROM rental;

-- Check payment data quality

SELECT
    COUNT(*) AS total_payments,
    SUM(CASE WHEN amount IS NULL THEN 1 ELSE 0 END) AS null_amounts,
    SUM(CASE WHEN amount = 0 THEN 1 ELSE 0 END) AS zero_amounts,
    SUM(CASE WHEN amount < 0 THEN 1 ELSE 0 END) AS negative_amounts
FROM payment;