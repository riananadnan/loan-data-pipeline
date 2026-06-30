-- Total Records
SELECT COUNT(*) AS total_records
FROM bronze_loans;
-- Duplicate Loan IDs
SELECT id,
    COUNT(*)
FROM bronze_loans
GROUP BY id
HAVING COUNT(*) > 1;
-- Missing Annual Income
SELECT COUNT(*) AS missing_annual_income
FROM bronze_loans
WHERE annual_inc IS NULL;
-- Missing Employment Length
SELECT COUNT(*) AS missing_emp_length
FROM bronze_loans
WHERE emp_length IS NULL;
-- Loan Status Distribution
SELECT loan_status,
    COUNT(*) AS total
FROM bronze_loans
GROUP BY loan_status;
-- Grade Distribution
SELECT grade,
    COUNT(*) AS total
FROM bronze_loans
GROUP BY grade
ORDER BY grade;
-- State-wise Loans
SELECT addr_state,
    COUNT(*) AS total
FROM bronze_loans
GROUP BY addr_state
ORDER BY total DESC;