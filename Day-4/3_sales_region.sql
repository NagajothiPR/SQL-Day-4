-- 1. Total Sales per Region
SELECT r.region_name, SUM(s.amount) AS total_sales
FROM sales s
JOIN regions r ON s.region_id = r.region_id
GROUP BY r.region_name;

-- 2. Top Performer in Each Region (Correlated Subquery)
SELECT region_id, sales_rep_id, amount
FROM sales s1
WHERE amount = (
  SELECT MAX(s2.amount)
  FROM sales s2
  WHERE s2.region_id = s1.region_id
);

-- 3. Reps who sold both Product A and Product B (INTERSECT)
SELECT sales_rep_id FROM sales WHERE product_id = 1
INTERSECT
SELECT sales_rep_id FROM sales WHERE product_id = 2;

-- 4. Combine data from previous and current year (UNION)
SELECT * FROM sales_2024
UNION ALL
SELECT * FROM sales_2025;

-- 5. Category based on performance (CASE)
SELECT sales_rep_id, SUM(amount) AS total_sales,
  CASE 
    WHEN SUM(amount) > 100000 THEN 'Excellent'
    WHEN SUM(amount) > 50000 THEN 'Good'
    ELSE 'Average'
  END AS performance
FROM sales
GROUP BY sales_rep_id;

-- 6. Sales This Quarter
SELECT * FROM sales
WHERE QUARTER(sale_date) = QUARTER(CURRENT_DATE)
  AND YEAR(sale_date) = YEAR(CURRENT_DATE);
