SELECT 
    Contract,
    ROUND(
        AVG(CASE WHEN Churn = 'Yes' THEN 1 ELSE 0 END) * 100,
        2
    ) AS churn_rate_percent
FROM customers_clean
GROUP BY Contract
ORDER BY churn_rate_percent DESC;

-- high-risk customers using Telco features
SELECT customerID
FROM customers_clean
WHERE tenure < 3
  AND MonthlyCharges < 50
  AND Churn = 'No';
