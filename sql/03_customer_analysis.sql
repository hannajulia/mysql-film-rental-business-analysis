USE sakila;

-- Question 1: Who are the top 10 highest-spending customers?

SELECT
    c.customer_id,
    CONCAT(c.first_name, ' ', c.last_name) AS customer_name,
    COUNT(p.payment_id) AS total_payments,
    ROUND(SUM(p.amount), 2) AS total_spending
FROM customer c
INNER JOIN payment p
    ON c.customer_id = p.customer_id
GROUP BY
    c.customer_id,
    c.first_name,
    c.last_name
ORDER BY total_spending DESC, c.customer_id
LIMIT 10;

-- Question 2: Who are the top 10 most active customers?

SELECT
    c.customer_id,
    CONCAT(c.first_name, ' ', c.last_name) AS customer_name,
    COUNT(r.rental_id) AS total_rentals
FROM customer c
INNER JOIN rental r
    ON c.customer_id = r.customer_id
GROUP BY
    c.customer_id,
    c.first_name,
    c.last_name
ORDER BY total_rentals DESC, c.customer_id
LIMIT 10;

-- Question 3: What is the customer repeat rental rate?

WITH customer_rentals AS (
    SELECT
        c.customer_id,
        COUNT(r.rental_id) AS total_rentals
    FROM customer c
    LEFT JOIN rental r
        ON c.customer_id = r.customer_id
    GROUP BY c.customer_id
)

SELECT
    COUNT(*) AS total_customers,

    SUM(CASE WHEN total_rentals > 1
        THEN 1 ELSE 0 END) AS repeat_customers,

    SUM(CASE WHEN total_rentals = 1
        THEN 1 ELSE 0 END) AS one_time_customers,

    SUM(CASE WHEN total_rentals = 0
        THEN 1 ELSE 0 END) AS no_rental_customers,

    ROUND(
        SUM(CASE WHEN total_rentals > 1
            THEN 1 ELSE 0 END) * 100.0
        / COUNT(*), 2
    ) AS repeat_customer_percentage

FROM customer_rentals;

-- Question 4: Which customer cities generate the most revenue?

SELECT
    co.country,
    ci.city,
    COUNT(DISTINCT c.customer_id) AS total_customers,
    COUNT(p.payment_id) AS total_payments,
    ROUND(SUM(p.amount), 2) AS total_revenue
FROM customer c
INNER JOIN address a
    ON c.address_id = a.address_id
INNER JOIN city ci
    ON a.city_id = ci.city_id
INNER JOIN country co
    ON ci.country_id = co.country_id
INNER JOIN payment p
    ON c.customer_id = p.customer_id
GROUP BY
    co.country_id,
    co.country,
    ci.city_id,
    ci.city
ORDER BY total_revenue DESC, co.country, ci.city
LIMIT 10;