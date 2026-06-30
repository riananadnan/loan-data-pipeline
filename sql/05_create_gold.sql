DROP TABLE IF EXISTS gold_risk_summary;
CREATE TABLE gold_risk_summary AS
SELECT addr_state,
    COUNT(*) AS total_loans,
    ROUND(AVG(loan_amnt), 2) AS avg_loan_amount,
    ROUND(AVG(annual_inc), 2) AS avg_income,
    ROUND(
        SUM(
            CASE
                WHEN loan_status = 'Charged Off' THEN 1
                ELSE 0
            END
        ) * 100.0 / COUNT(*),
        2
    ) AS default_rate
FROM silver_loans
GROUP BY addr_state;