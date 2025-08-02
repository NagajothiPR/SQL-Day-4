-- 1. Average Order Value per Customer (Subquery in SELECT)
SELECT c.customer_id, c.name,
  (SELECT AVG(total_amount) 
   FROM orders o 
   WHERE o.customer_id = c.customer_id) AS avg_order_value
FROM customers c;

-- 2. Total Revenue per Product (Subquery in FROM)
SELECT p.product_id, p.name, revenue.total_revenue
FROM products p
JOIN (
  SELECT oi.product_id, SUM(oi.quantity * oi.price) AS total_revenue
  FROM order_items oi
  GROUP BY oi.product_id
) revenue ON p.product_id = revenue.product_id;

-- 3. Customers whose orders are above their own average (Correlated Subquery)
SELECT o.customer_id, o.order_id, o.total_amount
FROM orders o
WHERE o.total_amount > (
  SELECT AVG(o2.total_amount)
  FROM orders o2
  WHERE o2.customer_id = o.customer_id
);

-- 4. Combine old and new customers (UNION)
SELECT customer_id, name FROM old_customers
UNION
SELECT customer_id, name FROM new_customers;

-- 5. Customers who placed orders AND submitted reviews (INTERSECT)
SELECT customer_id FROM orders
INTERSECT
SELECT customer_id FROM reviews;

-- 6. Categorize customers based on spending (CASE)
SELECT customer_id, 
  CASE 
    WHEN total_spent > 50000 THEN 'High Spender'
    WHEN total_spent > 20000 THEN 'Medium'
    ELSE 'Low'
  END AS spender_category
FROM (
  SELECT customer_id, SUM(total_amount) AS total_spent
  FROM orders
  GROUP BY customer_id
) t;

-- 7. Orders placed in current year
SELECT * FROM orders
WHERE YEAR(order_date) = YEAR(CURRENT_DATE);
