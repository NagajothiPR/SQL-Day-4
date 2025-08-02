-- Average ride duration per driver
SELECT driver_id, 
  (SELECT AVG(TIMESTAMPDIFF(MINUTE, start_time, end_time)) 
   FROM rides r2 WHERE r1.driver_id = r2.driver_id) AS avg_duration
FROM rides r1
GROUP BY driver_id;

-- Rider with most rides per city
SELECT r1.city, r1.rider_id
FROM rides r1
WHERE r1.rider_id = (
  SELECT r2.rider_id
  FROM rides r2
  WHERE r2.city = r1.city
  GROUP BY r2.rider_id
  ORDER BY COUNT(*) DESC
  LIMIT 1
);

-- Ride type classification
SELECT ride_id, 
  CASE ride_type
    WHEN 'S' THEN 'Shared'
    WHEN 'P' THEN 'Premium'
    WHEN 'E' THEN 'Economy'
  END AS ride_category
FROM rides;

-- Completed and cancelled rides
SELECT * FROM rides WHERE status = 'Completed'
UNION
SELECT * FROM rides WHERE status = 'Cancelled';

-- City-wise earnings
SELECT r.city, SUM(p.amount) AS total_earnings
FROM rides r
JOIN payments p ON r.ride_id = p.ride_id
GROUP BY r.city;

-- Peak hour rides (e.g., 5 PM to 9 PM)
SELECT * FROM rides
WHERE TIME(start_time) BETWEEN '17:00:00' AND '21:00:00';
