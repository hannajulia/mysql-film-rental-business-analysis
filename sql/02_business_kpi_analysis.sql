USE sakila;

-- Overall Business Performance KPIs

SELECT
    (SELECT ROUND(SUM(amount), 2)
     FROM payment) AS total_revenue,

    (SELECT COUNT(*)
     FROM rental) AS total_rentals,

    (SELECT COUNT(*)
     FROM customer) AS total_customers,

    (SELECT COUNT(*)
     FROM film) AS total_films,

    (SELECT ROUND(AVG(amount), 2)
     FROM payment) AS average_payment,

    (SELECT ROUND(
        SUM(amount) / COUNT(DISTINCT customer_id), 2)
     FROM payment) AS avg_revenue_per_paying_customer;