import sqlite3
import pandas as pd

df = pd.read_csv("data/loans_2015.csv")

# keep finished loans only
df = df[df["loan_status"].isin(["Fully Paid", "Charged Off"])].copy()
df["is_default"] = (df["loan_status"] == "Charged Off").astype(int)

# quality checks
print("Rows:", len(df))
print("Duplicate IDs:", df["id"].duplicated().sum())
print("\nMissing values:\n", df.isna().sum())
print("\nNumber ranges:")
print(df[["loan_amnt", "int_rate", "annual_inc", "dti"]].describe().round(1).T.to_string())

print("\nDTI above 100:", (df["dti"] > 100).sum())
print("Income above 1 million:", (df["annual_inc"] > 1_000_000).sum())

# cleaning decisions (see docs/data_quality.md)
df["emp_length"] = df["emp_length"].fillna("Unknown")
df.loc[df["dti"] > 100, "dti"] = float("nan")
print("Zero income:", (df["annual_inc"] == 0).sum())

df.to_csv("data/loans_clean.csv", index=False)

con = sqlite3.connect("loans.db")
df.to_sql("loans", con, if_exists="replace", index=False)
con.close()