-- 1. Course Completion Rate per Course
SELECT c.course_name, 
       COUNT(CASE WHEN p.completed = 1 THEN 1 END) * 100.0 / COUNT(*) AS completion_rate
FROM progress p
JOIN courses c ON p.course_id = c.course_id
GROUP BY c.course_name;

-- 2. Students who completed all their enrolled courses (Correlated Subquery)
SELECT student_id 
FROM enrollments e
WHERE NOT EXISTS (
  SELECT 1 
  FROM progress p
  WHERE p.student_id = e.student_id AND p.completed = 0
)
GROUP BY student_id;

-- 3. Instructor-wise average course rating
SELECT i.instructor_id, i.name, AVG(c.rating) AS avg_rating
FROM courses c
JOIN instructors i ON c.instructor_id = i.instructor_id
GROUP BY i.instructor_id, i.name;

-- 4. Combine active and archived enrollments (UNION)
SELECT * FROM enrollments_current
UNION
SELECT * FROM enrollments_archived;

-- 5. Categorize student engagement
SELECT student_id, 
       CASE 
         WHEN COUNT(course_id) > 5 THEN 'Highly Active'
         WHEN COUNT(course_id) > 2 THEN 'Moderately Active'
         ELSE 'Low Active'
       END AS activity_level
FROM enrollments
GROUP BY student_id;
