-- Products below reorder level
SELECT * FROM inventory
WHERE quantity < (SELECT reorder_level FROM products WHERE products.product_id = inventory.product_id);

-- Product movement category
SELECT product_id, name, 
  CASE 
    WHEN monthly_sales > 500 THEN 'Fast Moving'
    WHEN monthly_sales BETWEEN 100 AND 500 THEN 'Medium Moving'
    ELSE 'Slow Moving'
  END AS movement_category
FROM products;

-- Supplier with least delayed deliveries
SELECT s1.supplier_id, s1.name
FROM suppliers s1
WHERE s1.supplier_id = (
  SELECT s2.supplier_id
  FROM suppliers s2
  JOIN orders o ON s2.supplier_id = o.supplier_id
  GROUP BY s2.supplier_id
  ORDER BY SUM(o.delay_days) ASC
  LIMIT 1
);

-- Fulfillment rate by supplier
SELECT s.supplier_id, s.name,
       (SUM(o.items_fulfilled) / SUM(o.items_ordered)) * 100 AS fulfillment_rate
FROM suppliers s
JOIN orders o ON s.supplier_id = o.supplier_id
GROUP BY s.supplier_id, s.name;

-- Online and offline stock
SELECT * FROM online_inventory
UNION ALL
SELECT * FROM offline_inventory;

-- Products expiring within 30 days
SELECT * FROM inventory
WHERE expiry_date BETWEEN CURDATE() AND DATE_ADD(CURDATE(), INTERVAL 30 DAY);
