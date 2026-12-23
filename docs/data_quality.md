# Data quality log

Scope: 36-month loans issued in 2015, Fully Paid or Charged Off (283,026 loans).
147 unfinished loans excluded. No duplicate IDs found.

| Issue | Count | Decision |
|---|---|---|
| Missing employment length | 18,960 | Labelled "Unknown" |
| Missing DTI | 2 | Left blank |
| DTI above 100 | 5 | DTI blanked, loan kept |
| Income above 1 million | 66 | Kept, use median or bands |
| Zero income | 2 | Kept |