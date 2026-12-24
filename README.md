# Loan Risk Dashboard (SQL and Power BI)

Default rate rises from 5.4% (grade A) to 46.1% (grade G).
Overall, 14.9% of finished loans defaulted.

![Overview](images/overview.png)

## Business question
Which loan applications should get extra checks?

## Key findings
- Grades D to G are about 15% of loans but 29% of defaults.
- Small business loans default most (23.0%).
- Default rate rises with debt-to-income: 11.4% (under 10) to 21.0% (30 and above).
- NY has the highest default rate (16.4%) among states with at least 5,000 loans.

## Recommendations
- Add checks for grades D to G and small business loans.
- Add an affordability check for debt-to-income of 30 or above.

## Data
Lending Club accepted loans (Kaggle). 36-month loans issued in 2015,
Fully Paid or Charged Off: 283,026 loans. The raw file is not included,
but the .pbix file holds the cleaned subset.
Lending Club accepted loans, from Kaggle (listed as CC0: Public Domain).

## Method
Python (filtering and cleaning), SQL (analysis), Power BI (DAX, slicers,
drill-through). Dashboard totals were checked against the cleaned data and SQL.
See `docs/` for requirements and data quality decisions.

![Risk segments](images/risk_segments.png)
![Loan detail](images/loan_detail.png)

## How to run
Put the Kaggle file in `data/`, run `python src/prepare_data.py`,
then `python src/build_db.py`, and open the .pbix file.
You may need to update the data source path in Power BI.

## Limitations
Historical US data. Results show links, not causes.

## AI use
I used Claude to guide my learning and draft code and text.
I ran the work and checked the results myself.