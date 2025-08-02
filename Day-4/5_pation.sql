-- 1. Average Heart Rate per Patient
SELECT patient_id, AVG(heart_rate) AS avg_hr
FROM vitals
GROUP BY patient_id;

-- 2. Patients with critical readings (Correlated)
SELECT * FROM vitals v1
WHERE v1.temperature > (
  SELECT AVG(v2.temperature)
  FROM vitals v2
  WHERE v2.patient_id = v1.patient_id
) + 2;

-- 3. Combine old and recent vitals (UNION)
SELECT * FROM vitals_old
UNION ALL
SELECT * FROM vitals_new;

-- 4. Flagging Risk Levels (CASE)
SELECT patient_id, heart_rate, 
  CASE 
    WHEN heart_rate > 100 THEN 'High'
    WHEN heart_rate < 60 THEN 'Low'
    ELSE 'Normal'
  END AS hr_status
FROM vitals;

-- 5. Vital Checks in Last 3 Days
SELECT * FROM vitals
WHERE reading_time >= DATE_SUB(CURDATE(), INTERVAL 3 DAY);
