-- 1. Total balance per user (GROUP BY)
SELECT u.user_id, u.name, SUM(w.balance) AS total_balance
FROM users u
JOIN wallets w ON u.user_id = w.user_id
GROUP BY u.user_id, u.name;

-- 2. Monthly spending per user (DATE function + aggregation)
SELECT u.name, MONTH(t.date) AS month, SUM(t.amount) AS monthly_spend
FROM transactions t
JOIN users u ON t.user_id = u.user_id
WHERE t.transaction_type = 'debit'
GROUP BY u.name, MONTH(t.date);

-- 3. High-value transactions (WHERE + subquery)
SELECT t.*
FROM transactions t
WHERE t.amount > (
  SELECT AVG(amount) FROM transactions WHERE transaction_type = 'debit'
);

-- 4. Users who never spent at Merchant "Amazon" (NOT IN + subquery)
SELECT user_id, name
FROM users
WHERE user_id NOT IN (
  SELECT DISTINCT user_id
  FROM transactions t
  JOIN merchants m ON t.merchant_id = m.merchant_id
  WHERE m.name = 'Amazon'
);

-- 5. UNION: All debit and failed transactions
SELECT transaction_id, user_id, amount, 'Success-Debit' AS status
FROM transactions
WHERE transaction_type = 'debit' AND status = 'success'
UNION
SELECT transaction_id, user_id, amount, 'Failed' AS status
FROM transactions
WHERE status = 'failed';
