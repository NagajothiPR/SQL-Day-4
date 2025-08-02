-- Average sessions per member
SELECT AVG(session_count) FROM (
  SELECT member_id, COUNT(*) AS session_count
  FROM sessions GROUP BY member_id
) AS member_sessions;

-- CASE: goal completion bucket
SELECT member_id, goal_completion,
  CASE
    WHEN goal_completion >= 90 THEN 'Achiever'
    WHEN goal_completion BETWEEN 50 AND 89 THEN 'Progressing'
    ELSE 'Beginner'
  END AS status
FROM members;

-- Most active member per trainer
SELECT s.trainer_id, s.member_id, COUNT(*) AS sessions
FROM sessions s
WHERE (s.trainer_id, s.member_id) IN (
  SELECT trainer_id, member_id
  FROM sessions
  GROUP BY trainer_id, member_id
  HAVING COUNT(*) = (
    SELECT MAX(cnt) FROM (
      SELECT trainer_id, member_id, COUNT(*) AS cnt
      FROM sessions
      GROUP BY trainer_id, member_id
    ) AS trainer_counts
    WHERE trainer_counts.trainer_id = sessions.trainer_id
  )
)
GROUP BY s.trainer_id, s.member_id;

-- Sessions per trainer
SELECT trainer_id, COUNT(*) AS session_count
FROM sessions
GROUP BY trainer_id;

-- UNION ALL: expired and active
SELECT member_id, 'Active' AS status FROM payments WHERE expiry_date >= CURDATE()
UNION ALL
SELECT member_id, 'Expired' FROM payments WHERE expiry_date < CURDATE();

-- Expiring this month
SELECT * FROM payments
WHERE MONTH(expiry_date) = MONTH(CURDATE()) AND YEAR(expiry_date) = YEAR(CURDATE());
