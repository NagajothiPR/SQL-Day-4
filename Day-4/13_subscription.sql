-- Plan-wise average revenue
SELECT plan_id, AVG(amount) AS avg_revenue
FROM payments
GROUP BY plan_id;

-- CASE: user activity
SELECT user_id, last_login,
  CASE 
    WHEN DATEDIFF(CURDATE(), last_login) <= 7 THEN 'Active'
    WHEN DATEDIFF(CURDATE(), last_login) <= 30 THEN 'Inactive'
    ELSE 'Trial'
  END AS activity_status
FROM users;

-- UNION: paid and free-tier users
SELECT user_id, 'Paid' AS tier FROM subscriptions WHERE plan_id != 'free'
UNION
SELECT user_id, 'Free' FROM subscriptions WHERE plan_id = 'free';

-- Monthly revenue
SELECT DATE_FORMAT(payment_date, '%Y-%m') AS month, SUM(amount) AS revenue
FROM payments
GROUP BY month;

-- Longest-subscribed users
SELECT user_id, DATEDIFF(CURDATE(), MIN(start_date)) AS days_subscribed
FROM subscriptions
GROUP BY user_id
ORDER BY days_subscribed DESC
LIMIT 1;

-- Renewal reminders
SELECT * FROM subscriptions
WHERE renewal_date BETWEEN CURDATE() AND CURDATE() + INTERVAL 7 DAY;
