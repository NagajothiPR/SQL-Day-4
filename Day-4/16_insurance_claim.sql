-- Average claim per insurance type
SELECT insurance_type, AVG(amount) AS avg_claim
FROM claims
GROUP BY insurance_type;

-- Show claim status using CASE
SELECT claim_id, amount,
  CASE status
    WHEN 'A' THEN 'Approved'
    WHEN 'P' THEN 'Pending'
    WHEN 'R' THEN 'Rejected'
    ELSE 'Unknown'
  END AS status_label
FROM claims;

-- Combine old and new policy claims
SELECT * FROM old_policy_claims
UNION ALL
SELECT * FROM new_policy_claims;

-- Highest claim per client
SELECT c.client_id, c.name, 
       (SELECT MAX(amount) FROM claims cl WHERE cl.client_id = c.client_id) AS highest_claim
FROM clients c;

-- Average claims per agent
SELECT a.agent_id, a.name, AVG(c.amount) AS avg_claim
FROM agents a
JOIN claims c ON a.agent_id = c.agent_id
GROUP BY a.agent_id, a.name;

-- Claims filed this quarter
SELECT * FROM claims
WHERE claim_date BETWEEN DATE_FORMAT(NOW(), '%Y-%m-01') - INTERVAL 2 MONTH AND NOW();

-- Renewal reminders within next 7 days
SELECT * FROM policies
WHERE renewal_date BETWEEN CURDATE() AND DATE_ADD(CURDATE(), INTERVAL 7 DAY);
