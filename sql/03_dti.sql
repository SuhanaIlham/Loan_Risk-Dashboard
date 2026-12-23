-- Q: Does debt-to-income relate to default?

SELECT CASE
WHEN dti < 10 THEN 'Under 10'
WHEN dti < 20 THEN '10 to under 20'
WHEN dti < 30 THEN '20 to under 30'
ELSE '30 and above'
END as dti_band,
count(*) as loans,
round (100*avg (is_default),1) as default_rate
from loans
where dti is NOT NULL
GROUP by dti_band
ORDER by min(dti);

-- Finding: Default rate rises from 11.4% (under 10) to 21.0% (30 and above).
-- Recommendation: Add an affordability check for DTI of 30 or above.
-- Note: 7 loans with blank DTI are excluded.