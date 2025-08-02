-- Jobs applied by applicants with > 3 applications
SELECT job_id, applicant_id
FROM applications
WHERE applicant_id IN (
  SELECT applicant_id FROM applications GROUP BY applicant_id HAVING COUNT(*) > 3
);

-- Application status label
SELECT application_id, 
  CASE status
    WHEN 'S' THEN 'Shortlisted'
    WHEN 'R' THEN 'Rejected'
    WHEN 'P' THEN 'In Review'
  END AS status_label
FROM applications;

-- Applications per job
SELECT job_id, COUNT(*) AS total_applications
FROM applications
GROUP BY job_id;

-- Full-time and internship roles
SELECT * FROM jobs WHERE job_type = 'Full-Time'
UNION
SELECT * FROM jobs WHERE job_type = 'Internship';

-- Most applied job per applicant
SELECT a1.applicant_id, a1.job_id
FROM applications a1
WHERE a1.job_id = (
  SELECT a2.job_id FROM applications a2
  WHERE a2.applicant_id = a1.applicant_id
  GROUP BY a2.job_id
  ORDER BY COUNT(*) DESC
  LIMIT 1
);

-- Recent applications in past 15 days
SELECT * FROM applications
WHERE applied_date >= DATE_SUB(CURDATE(), INTERVAL 15 DAY);
