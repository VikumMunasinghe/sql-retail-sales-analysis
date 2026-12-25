-- 1. Total completed revenue by category
SELECT
    category,
    COUNT(*) AS completed_orders,
    SUM(amount) AS total_revenue
FROM orders
WHERE status = 'Completed'
GROUP BY category
ORDER BY total_revenue DESC;

-- 2. Top customers by spend (JOIN + GROUP BY + HAVING)
SELECT
    c.full_name,
    c.city,
    SUM(o.amount) AS total_spent
FROM customers c
JOIN orders o ON c.customer_id = o.customer_id
WHERE o.status = 'Completed'
GROUP BY c.customer_id, c.full_name, c.city
HAVING SUM(o.amount) >= 20000
ORDER BY total_spent DESC;

-- 3. Order summary and cancellation count by category
SELECT
    category,
    COUNT(*) AS total_orders,
    SUM(CASE WHEN status = 'Cancelled' THEN 1 ELSE 0 END) AS cancelled_orders
FROM orders
GROUP BY category
ORDER BY total_orders DESC;
