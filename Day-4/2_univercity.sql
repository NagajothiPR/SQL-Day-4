-- 1. Students who scored above class average
SELECT student_id, subject_id, marks
FROM results r1
WHERE marks > (
  SELECT AVG(marks) FROM results r2
  WHERE r2.subject_id = r1.subject_id
);

-- 2. Average marks per subject
SELECT s.subject_id, s.name, avg_marks.avg_score
FROM subjects s
JOIN (
  SELECT subject_id, AVG(marks) AS avg_score
  FROM results
  GROUP BY subject_id
) avg_marks ON s.subject_id = avg_marks.subject_id;

-- 3. Combine midterm and final exam results
SELECT * FROM midterm_results
UNION ALL
SELECT * FROM final_results;

-- 4. Grade with CASE
SELECT student_id, subject_id, marks,
  CASE 
    WHEN marks >= 90 THEN 'A'
    WHEN marks >= 75 THEN 'B'
    WHEN marks >= 60 THEN 'C'
    ELSE 'F'
  END AS grade
FROM results;

-- 5. JOIN + GROUP BY on course level
SELECT c.course_name, AVG(r.marks) AS avg_marks
FROM students s
JOIN results r ON s.student_id = r.student_id
JOIN subjects sub ON r.subject_id = sub.subject_id
JOIN courses c ON sub.course_id = c.course_id
GROUP BY c.course_name;

-- 6. Students enrolled in last year
SELECT * FROM students
WHERE enrollment_date >= DATE_SUB(CURDATE(), INTERVAL 1 YEAR);
