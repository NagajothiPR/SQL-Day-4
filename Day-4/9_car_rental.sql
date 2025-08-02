-- 1. Total Revenue per Branch
SELECT b.branch_name, SUM(p.amount) AS total_revenue
FROM payments p
JOIN rentals r ON p.rental_id = r.rental_id
JOIN branches b ON r.branch_id = b.branch_id
GROUP BY b.branch_name;

-- 2. Cars Not Rented in Last 30 Days
SELECT c.car_id, c.model
FROM cars c
WHERE NOT EXISTS (
  SELECT 1 FROM rentals r
  WHERE r.car_id = c.car_id AND r.rental_date >= CURDATE() - INTERVAL 30 DAY
);

-- 3. Late Returns and Penalty (CASE + Aggregation)
SELECT r.rental_id, 
       CASE 
         WHEN r.return_date > r.due_date THEN 'Late'
         ELSE 'On Time'
       END AS return_status,
       DATEDIFF(r.return_date, r.due_date) * 100 AS penalty_amount
FROM rentals r;

-- 4. Combine current and historical
