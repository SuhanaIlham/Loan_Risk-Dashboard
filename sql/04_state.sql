-- Q: Which states have many loans and an above-average default rate?

SELECT addr_state as state,
count(*) as loans,
sum(is_default) as defaults,
round(100 * avg (is_default),1) as default_rate
FROM loans
GROUP by state
HAVING count(*) >= 5000 AND round(100 * avg (is_default),1) > 14.9
ORDER by defaults DESC;

-- Finding: CA has the most defaults (6,314); NY has the highest rate (16.4%).
-- Recommendation: Review NY first; state differences are small,
-- so prioritise checks by grade.
-- Note: Only states with 5,000+ loans and a default rate above 14.9% are shown.