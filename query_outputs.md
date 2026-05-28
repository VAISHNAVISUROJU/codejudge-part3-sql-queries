# Query Outputs

## Query 1
Purpose:
List active students.

Sample Result:
Shows student_id, name, email, batch, and admission date.

Validation:
Only students with status = 'active' are displayed.

---

## Query 8
Purpose:
Count enrolled students per course.

Sample Result:
Course A → 120 students

Validation:
COUNT() and GROUP BY correctly calculate enrollments.

---

## Query 15
Purpose:
Find top attempted problems.

Sample Result:
Problem ID 101 → 250 attempts

Validation:
ORDER BY DESC ensures highest attempted problems appear first.
