-- Q: Does default rate differ by loan grade?

SELECT grade,
count(*) as loans,
sum(is_default) as defaults,
round(100.0 * avg (is_default),1) as default_rate,
round(avg(int_rate),1) as avg_interest
FROM loans
GROUP by grade
ORDER by grade;

-- Finding: It rises from 5.4% (A) to 46.1% (G).
-- Grades D to G are about 15% of loans but 29% of defaults.
-- Recommendation: Add extra checks for grades D to G.
-- Limitation: Grade G is a small group (245 loans).

