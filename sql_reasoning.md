# SQL Reasoning

## 1. LEFT JOIN vs INNER JOIN

LEFT JOIN was used in Query 7 because some students may not have enrollments yet.
Using INNER JOIN would exclude those students.

---

## 2. HAVING vs WHERE

HAVING was used in Query 13 because filtering depends on aggregated COUNT values.

WHERE cannot filter aggregate results.

---

## 3. Subquery Usage

Query 16 uses a subquery to calculate the overall average score.
Then students scoring above that average are selected.

---

## 4. Duplicate Record Issue

Duplicate enrollments may increase student counts incorrectly.
Using DISTINCT can help avoid misleading output.

---

## 5. Edge Case Considered

NULL email values were handled while checking invalid emails.
Otherwise some invalid records may be skipped.# SQL Reasoning

## 1. LEFT JOIN vs INNER JOIN

LEFT JOIN was used in Query 7 because some students may not have enrollments yet.
Using INNER JOIN would exclude those students.

---

## 2. HAVING vs WHERE

HAVING was used in Query 13 because filtering depends on aggregated COUNT values.

WHERE cannot filter aggregate results.

---

## 3. Subquery Usage

Query 16 uses a subquery to calculate the overall average score.
Then students scoring above that average are selected.

---

## 4. Duplicate Record Issue

Duplicate enrollments may increase student counts incorrectly.
Using DISTINCT can help avoid misleading output.

---

## 5. Edge Case Considered

NULL email values were handled while checking invalid emails.
Otherwise some invalid records may be skipped.
