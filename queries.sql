-- 1. List all active students
SELECT student_id, name, email, batch_id, admission_date
FROM students
WHERE status = 'active';

-- 2. Find students with missing or invalid email
SELECT *
FROM students
WHERE email IS NULL
   OR email NOT LIKE '%@%.%';

-- 3. Problems with Easy or Medium difficulty
SELECT *
FROM problems
WHERE difficulty IN ('Easy', 'Medium');

-- 4. Latest 20 submissions
SELECT *
FROM submissions
ORDER BY submission_time DESC
LIMIT 20;

-- 5. Failed submissions
SELECT *
FROM submissions
WHERE status != 'successful';

-- 6. Submission details with joins
SELECT s.submission_id,
       st.name AS student_name,
       p.title AS problem_title,
       s.language,
       s.status,
       s.score,
       s.submission_time
FROM submissions s
JOIN students st ON s.student_id = st.student_id
JOIN problems p ON s.problem_id = p.problem_id;

-- 7. Students and enrollments
SELECT st.student_id,
       st.name,
       e.course_id
FROM students st
LEFT JOIN enrollments e
ON st.student_id = e.student_id;

-- 8. Courses with enrolled student count
SELECT c.course_id,
       c.course_name,
       COUNT(e.student_id) AS total_students
FROM courses c
LEFT JOIN enrollments e
ON c.course_id = e.course_id
GROUP BY c.course_id, c.course_name;

-- 9. Test case results with student and problem
SELECT tr.result_id,
       st.name,
       p.title,
       tr.status
FROM test_results tr
JOIN submissions s ON tr.submission_id = s.submission_id
JOIN students st ON s.student_id = st.student_id
JOIN problems p ON s.problem_id = p.problem_id;

-- 10. Students enrolled but no submission
SELECT DISTINCT st.student_id, st.name
FROM students st
JOIN enrollments e ON st.student_id = e.student_id
LEFT JOIN submissions s ON st.student_id = s.student_id
WHERE s.submission_id IS NULL;

-- 11. Count submissions by status
SELECT status, COUNT(*) AS total
FROM submissions
GROUP BY status;

-- 12. Average score per problem
SELECT problem_id,
       AVG(score) AS avg_score
FROM submissions
GROUP BY problem_id;

-- 13. Students with more than 5 submissions
SELECT student_id,
       COUNT(*) AS total_submissions
FROM submissions
GROUP BY student_id
HAVING COUNT(*) > 5;

-- 14. Problems with success rate below 40%
SELECT problem_id,
       AVG(CASE WHEN status='successful' THEN 1 ELSE 0 END)*100 AS success_rate
FROM submissions
GROUP BY problem_id
HAVING AVG(CASE WHEN status='successful' THEN 1 ELSE 0 END)*100 < 40;

-- 15. Top 10 most attempted problems
SELECT problem_id,
       COUNT(*) AS attempts
FROM submissions
GROUP BY problem_id
ORDER BY attempts DESC
LIMIT 10;

-- 16. Students scoring above overall average
SELECT DISTINCT student_id
FROM submissions
WHERE score >
(
SELECT AVG(score)
FROM submissions
);

-- 17. Problems never attempted
SELECT p.problem_id, p.title
FROM problems p
LEFT JOIN submissions s
ON p.problem_id = s.problem_id
WHERE s.problem_id IS NULL;

-- 18. Students enrolled but never submitted
SELECT st.student_id, st.name
FROM students st
JOIN enrollments e
ON st.student_id = e.student_id
LEFT JOIN submissions s
ON st.student_id = s.student_id
WHERE s.student_id IS NULL;

-- 19. Students who submitted in both Python and Java
SELECT student_id
FROM submissions
WHERE language IN ('Python', 'Java')
GROUP BY student_id
HAVING COUNT(DISTINCT language) = 2;

-- 20. Second highest score
SELECT MAX(score) AS second_highest
FROM submissions
WHERE score <
(
SELECT MAX(score)
FROM submissions
);
