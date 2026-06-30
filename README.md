# 📊 Loan Data Pipeline (Bronze → Silver → Gold)

An end-to-end Data Engineering project built using Python, SQL, MariaDB, Docker, and the Medallion Architecture.

---

# Project Overview

This project processes Lending Club loan data through a modern Medallion Architecture consisting of Bronze, Silver, and Gold layers.

The pipeline:

Raw CSV
↓

Bronze Layer
↓

Silver Layer
↓

Gold Layer

The final Gold layer provides business-ready metrics such as state-wise default rates, average income, and average loan amount.

---

# Tech Stack

- Python
- Pandas
- SQL
- MariaDB
- Docker
- SQLAlchemy
- Git
- VS Code

---

# Dataset

Lending Club Loan Dataset

Records:
39,717+

---

# Project Structure

```
loan-data-pipeline/

data/
    raw/
        loan.csv

python/
    load_bronze.py

sql/
    01_create_database.sql
    02_create_bronze.sql
    03_bronze_quality_checks.sql
    04_create_silver.sql
    05_create_gold.sql

README.md
requirements.txt
```

---

# Pipeline

loan.csv

↓

Python

↓

Bronze Layer

↓

Silver Layer

↓

Gold Layer

---

# Bronze Layer

Stores raw loan data exactly as received from the CSV without transformations.

---

# Silver Layer

Performs data cleaning and transformations.

Examples:

- Removes '%' from interest rates
- Converts loan term into numeric values
- Trims whitespace
- Handles NULL values
- Converts text columns into numeric types

---

# Gold Layer

Generates business-ready reports.

Example metrics:

- State-wise default rate
- Average annual income
- Average loan amount
- Total loans per state

---

# Sample Output

| State | Default Rate |
| ----- | -----------: |
| NV    |       21.73% |
| FL    |       17.59% |
| CA    |       15.85% |

---

# Skills Demonstrated

- ETL Pipeline
- Data Engineering
- SQL Transformations
- Medallion Architecture
- Python Automation
- Data Cleaning
- Docker
- MariaDB

---

# Future Improvements

- Airflow Scheduling
- Snowflake Migration
- Power BI Dashboard
- Data Validation Framework
- Automated Tests
