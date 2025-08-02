-- Bill summary per guest
SELECT g.guest_id, g.name,
  (SELECT SUM(amount) FROM payments p WHERE p.guest_id = g.guest_id) AS total_bill
FROM guests g;

-- Room type labels
SELECT room_id, 
  CASE room_type
    WHEN 'E' THEN 'Economy'
    WHEN 'D' THEN 'Deluxe'
    WHEN 'S' THEN 'Suite'
  END AS type_label
FROM rooms;

-- Completed and upcoming bookings
SELECT * FROM bookings WHERE status = 'Completed'
UNION
SELECT * FROM bookings WHERE status = 'Upcoming';

-- Most frequent guest per room type
SELECT r.room_type, b.guest_id
FROM bookings b
JOIN rooms r ON b.room_id = r.room_id
WHERE b.guest_id = (
  SELECT guest_id FROM bookings b2
  JOIN rooms r2 ON b2.room_id = r2.room_id
  WHERE r2.room_type = r.room_type
  GROUP BY guest_id
  ORDER BY COUNT(*) DESC
  LIMIT 1
);

-- Revenue per room type
SELECT r.room_type, SUM(p.amount) AS revenue
FROM rooms r
JOIN bookings b ON r.room_id = b.room_id
JOIN payments p ON b.booking_id = p.booking_id
GROUP BY r.room_type;

-- Check-in/check-out in current month
SELECT * FROM bookings
WHERE MONTH(check_in_date) = MONTH(CURDATE())
  AND YEAR(check_in_date) = YEAR(CURDATE());
