-- Users who abandoned cart > 3 times
SELECT user_id, COUNT(*) AS abandonment_count
FROM carts
WHERE status = 'Abandoned'
GROUP BY user_id
HAVING COUNT(*) > 3;

-- CASE: cart status
SELECT cart_id,
  CASE
    WHEN status = 'Completed' THEN 'Completed'
    ELSE 'Abandoned'
  END AS cart_status
FROM carts;

-- UNION: cart items and purchases
SELECT product_id, 'In Cart' AS source FROM carts
UNION
SELECT product_id, 'Purchased' FROM orders;

-- Most abandoned product per user
SELECT c.user_id, c.product_id
FROM carts c
WHERE (c.user_id, c.product_id) IN (
  SELECT user_id, product_id
  FROM carts
  WHERE status = 'Abandoned'
  GROUP BY user_id, product_id
  HAVING COUNT(*) = (
    SELECT MAX(cnt) FROM (
      SELECT user_id, product_id, COUNT(*) AS cnt
      FROM carts
      WHERE status = 'Abandoned'
      GROUP BY user_id, product_id
    ) AS max_abandons
    WHERE max_abandons.user_id = carts.user_id
  )
);

-- Abandonments last week
SELECT * FROM carts
WHERE status = 'Abandoned' AND updated_at >= CURDATE() - INTERVAL 7 DAY;

-- Cart conversion rate
SELECT u.user_id, 
  COUNT(DISTINCT o.order_id) / COUNT(DISTINCT c.cart_id) AS conversion_rate
FROM users u
JOIN carts c ON u.user_id = c.user_id
LEFT JOIN orders o ON c.cart_id = o.cart_id
GROUP BY u.user_id;
