-- Churn by tenure band, by monthly charge band and by tenure band with contract type
-- Tables used: customers

SELECT
    CASE
        WHEN tenure <= 12 THEN '0-12 months'
        WHEN tenure <= 24 THEN '13-24 months'
        WHEN tenure <= 48 THEN '25-48 months'
        ELSE '49-72 months'
    END AS tenure_band,
    COUNT(*) AS customers,
    SUM(ChurnFlag) AS customers_left,
    ROUND(100.0 * SUM(ChurnFlag) / COUNT(*), 2) AS churn_rate_pct
FROM customers
GROUP BY tenure_band
ORDER BY MIN(tenure);

SELECT
    CASE
        WHEN MonthlyCharges <= 35 THEN 'Up to 35'
        WHEN MonthlyCharges <= 70 THEN '35-70'
        WHEN MonthlyCharges <= 90 THEN '70-90'
        ELSE 'Above 90'
    END AS charge_band,
    COUNT(*) AS customers,
    SUM(ChurnFlag) AS customers_left,
    ROUND(100.0 * SUM(ChurnFlag) / COUNT(*), 2) AS churn_rate_pct
FROM customers
GROUP BY charge_band
ORDER BY MIN(MonthlyCharges);

SELECT
    CASE
        WHEN tenure <= 12 THEN '0-12 months'
        WHEN tenure <= 24 THEN '13-24 months'
        WHEN tenure <= 48 THEN '25-48 months'
        ELSE '49-72 months'
    END AS tenure_band,
    ROUND(100.0 * SUM(CASE WHEN Contract = 'Month-to-month' THEN ChurnFlag ELSE 0 END)
        / SUM(CASE WHEN Contract = 'Month-to-month' THEN 1 ELSE 0 END), 1) AS month_to_month,
    ROUND(100.0 * SUM(CASE WHEN Contract = 'One year' THEN ChurnFlag ELSE 0 END)
        / SUM(CASE WHEN Contract = 'One year' THEN 1 ELSE 0 END), 1) AS one_year,
    ROUND(100.0 * SUM(CASE WHEN Contract = 'Two year' THEN ChurnFlag ELSE 0 END)
        / SUM(CASE WHEN Contract = 'Two year' THEN 1 ELSE 0 END), 1) AS two_year
FROM customers
GROUP BY tenure_band
ORDER BY MIN(tenure);
