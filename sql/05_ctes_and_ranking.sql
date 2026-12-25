-- Groups above the company average, ranking, share of all leavers and the riskiest customers of each segment
-- Tables used: customers, risk_scores

WITH combo AS (
    SELECT
        Contract,
        InternetService,
        COUNT(*) AS customers,
        SUM(ChurnFlag) AS customers_left,
        100.0 * SUM(ChurnFlag) / COUNT(*) AS churn_rate_pct
    FROM customers
    GROUP BY Contract, InternetService
)
SELECT
    Contract,
    InternetService,
    customers,
    customers_left,
    ROUND(churn_rate_pct, 2) AS churn_rate_pct,
    ROUND(churn_rate_pct / (SELECT 100.0 * AVG(ChurnFlag) FROM customers), 2) AS times_average
FROM combo
WHERE churn_rate_pct > (SELECT 100.0 * AVG(ChurnFlag) FROM customers)
ORDER BY churn_rate_pct DESC;

WITH combo AS (
    SELECT
        Contract,
        InternetService,
        COUNT(*) AS customers,
        SUM(ChurnFlag) AS customers_left,
        100.0 * SUM(ChurnFlag) / COUNT(*) AS churn_rate_pct
    FROM customers
    GROUP BY Contract, InternetService
)
SELECT
    RANK() OVER (ORDER BY churn_rate_pct DESC) AS rank_no,
    Contract,
    InternetService,
    customers,
    customers_left,
    ROUND(churn_rate_pct, 2) AS churn_rate_pct
FROM combo
ORDER BY rank_no;

WITH combo AS (
    SELECT
        Contract,
        InternetService,
        SUM(ChurnFlag) AS customers_left
    FROM customers
    GROUP BY Contract, InternetService
)
SELECT
    Contract,
    InternetService,
    customers_left,
    ROUND(100.0 * customers_left / SUM(customers_left) OVER (), 1) AS pct_of_all_leavers,
    ROUND(100.0 * SUM(customers_left) OVER (ORDER BY customers_left DESC, Contract, InternetService)
        / SUM(customers_left) OVER (), 1) AS cumulative_pct
FROM combo
ORDER BY customers_left DESC, Contract, InternetService;

WITH ranked AS (
    SELECT
        SegmentName,
        customerID,
        risk_score,
        MonthlyCharges,
        ROW_NUMBER() OVER (PARTITION BY SegmentName ORDER BY risk_score DESC, customerID) AS position
    FROM risk_scores
)
SELECT SegmentName, position, customerID, risk_score, MonthlyCharges
FROM ranked
WHERE position <= 2
ORDER BY SegmentName, position;
