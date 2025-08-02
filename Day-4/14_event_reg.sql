-- Feedback rating per event
SELECT event_id,
  (SELECT AVG(rating) FROM feedback f WHERE f.event_id = e.event_id) AS avg_rating
FROM events e;

-- CASE: turnout classification
SELECT event_id, total_invites, attendees,
  CASE
    WHEN attendees >= total_invites * 0.8 THEN 'Excellent'
    WHEN attendees >= total_invites * 0.5 THEN 'Average'
    ELSE 'Low'
  END AS turnout_status
FROM events;

-- UNION ALL: online + offline
SELECT * FROM events WHERE mode = 'Online'
UNION ALL
SELECT * FROM events WHERE mode = 'Offline';

-- Top participant per event
SELECT r.event_id, r.attendee_id
FROM registrations r
WHERE (r.event_id, r.attendee_id) IN (
  SELECT event_id, attendee_id FROM (
    SELECT event_id, attendee_id, COUNT(*) AS cnt
    FROM registrations
    GROUP BY event_id, attendee_id
  ) ranked
  WHERE cnt = (
    SELECT MAX(cnt2) FROM (
      SELECT event_id AS e_id, COUNT(*) AS cnt2
      FROM registrations
      WHERE event_id = ranked.event_id
      GROUP BY attendee_id
    ) AS inner_ranked
  )
);

-- Event-wise engagement
SELECT e.event_id, e.name, COUNT(r.attendee_id) AS total_attendees
FROM events e
JOIN registrations r ON e.event_id = r.event_id
GROUP BY e.event_id;

-- Upcoming events
SELECT * FROM events WHERE event_date > CURDATE();
