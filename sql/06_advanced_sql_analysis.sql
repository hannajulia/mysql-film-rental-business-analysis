USE sakila;

-- Question 13: Calculate month-over-month revenue growth

WITH monthly_revenue AS (
    SELECT
        CAST(DATE_FORMAT(payment_date, '%Y-%m-01')
            AS DATE) AS revenue_month,
        SUM(amount) AS total_revenue
    FROM payment
    GROUP BY
        CAST(DATE_FORMAT(payment_date, '%Y-%m-01')
            AS DATE)
),

revenue_comparison AS (
    SELECT
        revenue_month,
        total_revenue,
        LAG(revenue_month) OVER (
            ORDER BY revenue_month
        ) AS previous_period,

        LAG(total_revenue) OVER (
            ORDER BY revenue_month
        ) AS previous_revenue

    FROM monthly_revenue
)

SELECT
    DATE_FORMAT(revenue_month, '%Y-%m') AS revenue_month,
    ROUND(total_revenue, 2) AS total_revenue,

    CASE
        WHEN TIMESTAMPDIFF(
            MONTH, previous_period, revenue_month
        ) = 1
        THEN ROUND(previous_revenue, 2)
    END AS previous_month_revenue,

    CASE
        WHEN TIMESTAMPDIFF(
            MONTH, previous_period, revenue_month
        ) = 1
        THEN ROUND(total_revenue - previous_revenue, 2)
    END AS revenue_change,

    CASE
        WHEN TIMESTAMPDIFF(
            MONTH, previous_period, revenue_month
        ) = 1
        THEN ROUND(
            (total_revenue - previous_revenue) * 100.0
            / NULLIF(previous_revenue, 0), 2
        )
    END AS mom_growth_percentage

FROM revenue_comparison
ORDER BY revenue_month;

-- Question 14: Calculate cumulative revenue over time

WITH monthly_revenue AS (
    SELECT
        DATE_FORMAT(payment_date, '%Y-%m') AS revenue_month,
        SUM(amount) AS total_revenue
    FROM payment
    GROUP BY DATE_FORMAT(payment_date, '%Y-%m')
)

SELECT
    revenue_month,
    ROUND(total_revenue, 2) AS monthly_revenue,

    ROUND(
        SUM(total_revenue) OVER (
            ORDER BY revenue_month
            ROWS BETWEEN UNBOUNDED PRECEDING
            AND CURRENT ROW
        ), 2
    ) AS cumulative_revenue

FROM monthly_revenue
ORDER BY revenue_month;

-- Question 15: Find the top 3 films by revenue
-- within each category

WITH film_revenue AS (
    SELECT
        ca.category_id,
        ca.name AS category_name,
        f.film_id,
        f.title AS film_title,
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
    INNER JOIN payment p
        ON r.rental_id = p.rental_id
    GROUP BY
        ca.category_id,
        ca.name,
        f.film_id,
        f.title
),

ranked_films AS (
    SELECT
        category_name,
        film_id,
        film_title,
        total_revenue,
        DENSE_RANK() OVER (
            PARTITION BY category_id
            ORDER BY total_revenue DESC
        ) AS revenue_rank
    FROM film_revenue
)

SELECT
    category_name,
    film_title,
    total_revenue,
    revenue_rank
FROM ranked_films
WHERE revenue_rank <= 3
ORDER BY
    category_name,
    revenue_rank,
    film_title;
    
-- Question 16: Segment customers based on total spending

WITH customer_spending AS (
    SELECT
        c.customer_id,
        COALESCE(SUM(p.amount), 0) AS total_spending
    FROM customer c
    LEFT JOIN payment p
        ON c.customer_id = p.customer_id
    GROUP BY c.customer_id
),

ranked_customers AS (
    SELECT
        customer_id,
        total_spending,
        NTILE(4) OVER (
            ORDER BY total_spending DESC, customer_id
        ) AS spending_group
    FROM customer_spending
),

customer_segments AS (
    SELECT
        customer_id,
        total_spending,
        spending_group,
        CASE
            WHEN spending_group = 1 THEN 'High Value'
            WHEN spending_group = 2 THEN 'Upper-Mid Value'
            WHEN spending_group = 3 THEN 'Lower-Mid Value'
            ELSE 'Low Value'
        END AS customer_segment
    FROM ranked_customers
)

SELECT
    customer_segment,
    COUNT(*) AS total_customers,
    ROUND(SUM(total_spending), 2) AS total_revenue,
    ROUND(AVG(total_spending), 2) AS average_spending,
    ROUND(MIN(total_spending), 2) AS minimum_spending,
    ROUND(MAX(total_spending), 2) AS maximum_spending
FROM customer_segments
GROUP BY
    spending_group,
    customer_segment
ORDER BY spending_group;