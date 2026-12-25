-- Churn overview: customers, leavers, churn rate and revenue lost
-- Tables used: customers

SELECT
    COUNT(*) AS customers,
    SUM(ChurnFlag) AS customers_left,
    ROUND(100.0 * SUM(ChurnFlag) / COUNT(*), 2) AS churn_rate_pct
FROM customers;

SELECT
    ROUND(SUM(MonthlyCharges), 2) AS total_monthly,
    ROUND((SELECT SUM(MonthlyCharges) FROM customers WHERE ChurnFlag = 1), 2) AS lost_monthly,
    ROUND(100.0 * (SELECT SUM(MonthlyCharges) FROM customers WHERE ChurnFlag = 1) / SUM(MonthlyCharges), 2) AS lost_pct
FROM customers;
