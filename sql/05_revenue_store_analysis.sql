USE sakila;

-- Question 9: How does monthly revenue change over time?

SELECT
    DATE_FORMAT(payment_date, '%Y-%m') AS revenue_month,
    COUNT(payment_id) AS total_payments,
    COUNT(DISTINCT customer_id) AS paying_customers,
    ROUND(SUM(amount), 2) AS total_revenue,
    ROUND(AVG(amount), 2) AS average_payment
FROM payment
GROUP BY DATE_FORMAT(payment_date, '%Y-%m')
ORDER BY revenue_month;

-- Question 10: Which store generates the highest revenue?

SELECT
    s.store_id,
    ci.city,
    co.country,
    COUNT(DISTINCT p.customer_id) AS paying_customers,
    COUNT(p.payment_id) AS total_payments,
    ROUND(SUM(p.amount), 2) AS total_revenue,
    ROUND(AVG(p.amount), 2) AS average_payment,
    ROUND(
        SUM(p.amount) * 100.0 /
        (SELECT SUM(amount) FROM payment),
        2
    ) AS revenue_percentage
FROM payment p
INNER JOIN staff st
    ON p.staff_id = st.staff_id
INNER JOIN store s
    ON st.store_id = s.store_id
INNER JOIN address a
    ON s.address_id = a.address_id
INNER JOIN city ci
    ON a.city_id = ci.city_id
INNER JOIN country co
    ON ci.country_id = co.country_id
GROUP BY
    s.store_id,
    ci.city,
    co.country
ORDER BY total_revenue DESC;

-- Question 11: How does staff performance compare?

WITH staff_rentals AS (
    SELECT
        staff_id,
        COUNT(rental_id) AS total_rentals
    FROM rental
    GROUP BY staff_id
),

staff_payments AS (
    SELECT
        staff_id,
        COUNT(payment_id) AS total_payments,
        SUM(amount) AS total_revenue
    FROM payment
    GROUP BY staff_id
)

SELECT
    s.staff_id,
    CONCAT(s.first_name, ' ', s.last_name) AS staff_name,
    s.store_id,
    COALESCE(sr.total_rentals, 0) AS total_rentals,
    COALESCE(sp.total_payments, 0) AS total_payments,
    ROUND(COALESCE(sp.total_revenue, 0), 2) AS total_revenue
FROM staff s
LEFT JOIN staff_rentals sr
    ON s.staff_id = sr.staff_id
LEFT JOIN staff_payments sp
    ON s.staff_id = sp.staff_id
ORDER BY total_revenue DESC;

-- Question 12: What are the peak rental hours?

SELECT
    HOUR(rental_date) AS rental_hour,
    COUNT(rental_id) AS total_rentals,
    COUNT(DISTINCT customer_id) AS unique_customers
FROM rental
GROUP BY HOUR(rental_date)
ORDER BY total_rentals DESC, rental_hour;