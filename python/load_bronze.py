import pandas as pd
from sqlalchemy import create_engine

engine = create_engine(
    "mysql+pymysql://root:root123@localhost:3306/loan_pipeline"
)

df = pd.read_csv("data/raw/loan.csv")

df = df[[
    "id",
    "member_id",
    "loan_amnt",
    "funded_amnt",
    "funded_amnt_inv",
    "term",
    "int_rate",
    "installment",
    "grade",
    "sub_grade",
    "emp_title",
    "emp_length",
    "home_ownership",
    "annual_inc",
    "verification_status",
    "issue_d",
    "loan_status",
    "purpose",
    "title",
    "zip_code",
    "addr_state",
    "dti",
    "revol_util",
    "total_acc"
]]

df.to_sql(
    "bronze_loans",
    engine,
    if_exists="append",
    index=False
)

print("Bronze layer loaded successfully!")