-- Churn by contract, internet service, payment method and contract with internet service
-- Tables used: customers

SELECT
    Contract,
    COUNT(*) AS customers,
    SUM(ChurnFlag) AS customers_left,
    ROUND(100.0 * SUM(ChurnFlag) / COUNT(*), 2) AS churn_rate_pct
FROM customers
GROUP BY Contract
ORDER BY churn_rate_pct DESC;

SELECT
    InternetService,
    COUNT(*) AS customers,
    SUM(ChurnFlag) AS customers_left,
    ROUND(100.0 * SUM(ChurnFlag) / COUNT(*), 2) AS churn_rate_pct
FROM customers
GROUP BY InternetService
ORDER BY churn_rate_pct DESC;

SELECT
    PaymentMethod,
    COUNT(*) AS customers,
    SUM(ChurnFlag) AS customers_left,
    ROUND(100.0 * SUM(ChurnFlag) / COUNT(*), 2) AS churn_rate_pct
FROM customers
GROUP BY PaymentMethod
ORDER BY churn_rate_pct DESC;

SELECT
    Contract,
    InternetService,
    COUNT(*) AS customers,
    SUM(ChurnFlag) AS customers_left,
    ROUND(100.0 * SUM(ChurnFlag) / COUNT(*), 2) AS churn_rate_pct
FROM customers
GROUP BY Contract, InternetService
ORDER BY churn_rate_pct DESC;
