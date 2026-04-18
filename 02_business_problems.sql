-- Q1: Top 5 most ordered dishes
SELECT order_item, COUNT(*) AS order_count
FROM orders GROUP BY order_item
ORDER BY order_count DESC LIMIT 5;
