-- 1. Most Booked Movies
SELECT m.movie_id, m.title, COUNT(b.booking_id) AS total_bookings
FROM bookings b
JOIN movies m ON b.movie_id = m.movie_id
GROUP BY m.movie_id, m.title
ORDER BY total_bookings DESC;

-- 2. Customers who booked more than once
SELECT customer_id, COUNT(*) AS num_bookings
FROM bookings
GROUP BY customer_id
HAVING COUNT(*) > 1;

-- 3. Bookings above movie average (Correlated Subquery)
SELECT * FROM bookings b1
WHERE seats_booked > (
  SELECT AVG(seats_booked) 
  FROM bookings b2
  WHERE b2.movie_id = b1.movie_id
);

-- 4. Combine bookings from online and counter
SELECT * FROM online_bookings
UNION
SELECT * FROM counter_bookings;

-- 5. Time-based discount suggestion (CASE)
SELECT booking_id, show_time,
  CASE 
    WHEN HOUR(show_time) BETWEEN 9 AND 12 THEN 'Morning Discount'
    WHEN HOUR(show_time) BETWEEN 18 AND 21 THEN 'Prime Time'
    ELSE 'Normal'
  END AS slot_category
FROM bookings;

-- 6. Weekend Bookings
SELECT * FROM bookings
WHERE DAYOFWEEK(show_time) IN (1, 7);  -- Sunday or Saturday
