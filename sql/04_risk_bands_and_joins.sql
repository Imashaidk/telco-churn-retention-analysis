-- Risk bands, a fairness check by joining two tables, and segments by risk band
-- Tables used: customers, risk_scores

SELECT
    risk_band,
    COUNT(*) AS customers,
    SUM(ChurnFlag) AS customers_left,
    ROUND(100.0 * SUM(ChurnFlag) / COUNT(*), 1) AS churn_rate_pct
FROM risk_scores
GROUP BY risk_band
ORDER BY MIN(risk_score);

SELECT
    c.SeniorCitizen,
    COUNT(*) AS customers,
    SUM(r.flagged) AS flagged,
    ROUND(100.0 * SUM(r.flagged) / COUNT(*), 1) AS flagged_pct,
    ROUND(100.0 * SUM(c.ChurnFlag) / COUNT(*), 1) AS real_churn_pct
FROM customers AS c
INNER JOIN risk_scores AS r
    ON c.customerID = r.customerID
WHERE r.data_set = 'test'
GROUP BY c.SeniorCitizen;

SELECT
    SegmentName,
    SUM(CASE WHEN risk_band = 'Low' THEN 1 ELSE 0 END) AS low,
    SUM(CASE WHEN risk_band = 'Medium' THEN 1 ELSE 0 END) AS medium,
    SUM(CASE WHEN risk_band = 'High' THEN 1 ELSE 0 END) AS high
FROM risk_scores
GROUP BY SegmentName
ORDER BY high DESC;
