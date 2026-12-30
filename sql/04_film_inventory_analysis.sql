USE sakila;

-- Question 5: What are the top 10 most rented films?

SELECT
    f.film_id,
    f.title AS film_title,
    COUNT(r.rental_id) AS total_rentals
FROM film f
INNER JOIN inventory i
    ON f.film_id = i.film_id
INNER JOIN rental r
    ON i.inventory_id = r.inventory_id
GROUP BY
    f.film_id,
    f.title
ORDER BY total_rentals DESC, f.film_id
LIMIT 10;

-- Question 6: Which film categories perform best?

SELECT
    ca.name AS category_name,
    COUNT(DISTINCT f.film_id) AS total_films,
    COUNT(DISTINCT r.rental_id) AS total_rentals,
    ROUND(SUM(p.amount), 2) AS total_revenue
FROM category ca
INNER JOIN film_category fc
    ON ca.category_id = fc.category_id
INNER JOIN film f
    ON fc.film_id = f.film_id
INNER JOIN inventory i
    ON f.film_id = i.film_id
INNER JOIN rental r
    ON i.inventory_id = r.inventory_id
LEFT JOIN payment p
    ON r.rental_id = p.rental_id
GROUP BY
    ca.category_id,
    ca.name
ORDER BY total_revenue DESC, ca.name;

-- Question 7: Which films have never been rented?

SELECT
    f.film_id,
    f.title AS film_title,
    COUNT(DISTINCT i.inventory_id) AS inventory_copies,
    COUNT(r.rental_id) AS total_rentals,
    CASE
        WHEN COUNT(DISTINCT i.inventory_id) = 0
            THEN 'Not in Inventory'
        ELSE 'Never Rented'
    END AS film_status
FROM film f
LEFT JOIN inventory i
    ON f.film_id = i.film_id
LEFT JOIN rental r
    ON i.inventory_id = r.inventory_id
GROUP BY
    f.film_id,
    f.title
HAVING COUNT(r.rental_id) = 0
ORDER BY film_title;

-- Question 8: Which stocked films have the highest
-- rental frequency per inventory copy?

SELECT
    f.film_id,
    f.title AS film_title,
    COUNT(DISTINCT i.inventory_id) AS inventory_copies,
    COUNT(r.rental_id) AS total_rentals,

    ROUND(
        COUNT(r.rental_id) * 1.0
        / COUNT(DISTINCT i.inventory_id), 2
    ) AS rentals_per_copy

FROM film f
INNER JOIN inventory i
    ON f.film_id = i.film_id
LEFT JOIN rental r
    ON i.inventory_id = r.inventory_id

GROUP BY
    f.film_id,
    f.title

ORDER BY
    rentals_per_copy DESC,
    total_rentals DESC,
    f.film_id

LIMIT 10;