-- Q: Which loan purposes default most?

SELECT purpose,
count(*) as loans,
round(100 * avg (is_default),1) as default_rate
FROM loans
GROUP by purpose
HAVING count(*) >= 500
ORDER by default_rate DESC;

-- Finding: small_business has the highest rate (23.0%, 2,425 loans).
-- debt_consolidation has about 60% of all defaults (15.7% rate).
-- Recommendation: Extra checks for small business loans;
-- monitor debt consolidation because of its size.