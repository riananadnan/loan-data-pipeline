DROP TABLE IF EXISTS silver_loans;
CREATE TABLE silver_loans AS
SELECT id,
    member_id,
    loan_amnt,
    funded_amnt,
    funded_amnt_inv,
    -- Remove spaces and convert "36 months" -> 36
    CAST(TRIM(REPLACE(term, 'months', '')) AS UNSIGNED) AS loan_term,
    -- Convert "10.65%" -> 10.65
    CAST(REPLACE(int_rate, '%', '') AS DECIMAL(5, 2)) AS interest_rate,
    installment,
    grade,
    sub_grade,
    emp_title,
    -- Replace NULL employment length
    COALESCE(emp_length, 'Unknown') AS emp_length,
    home_ownership,
    annual_inc,
    verification_status,
    issue_d,
    loan_status,
    purpose,
    title,
    zip_code,
    addr_state,
    dti,
    -- Convert "83.70%" -> 83.70
    CAST(REPLACE(revol_util, '%', '') AS DECIMAL(5, 2)) AS revol_util,
    total_acc
FROM bronze_loans;