import glob
import pandas as pd

path = glob.glob("data/accepted*.csv*")[0]

cols = ["id", "loan_amnt", "term", "int_rate", "grade", "emp_length",
        "home_ownership", "annual_inc", "issue_d", "loan_status",
        "purpose", "addr_state", "dti", "fico_range_low"]

parts = []
for chunk in pd.read_csv(path, usecols=cols, chunksize=100000, low_memory=False):
    keep = (chunk["issue_d"].str.endswith("2015", na=False)
            & (chunk["term"].str.strip() == "36 months"))
    parts.append(chunk[keep])

loans = pd.concat(parts)
print("2015, 36-month loans:", len(loans))
print(loans["loan_status"].value_counts())

loans.to_csv("data/loans_2015.csv", index=False)