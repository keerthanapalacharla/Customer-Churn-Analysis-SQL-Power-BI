SELECT
    customerID,
    tenure,
    MonthlyCharges,
    Contract
FROM customers_clean
WHERE tenure < 3
  AND MonthlyCharges < 50
  AND Churn = 'No';

-- Count High-Risk Customers	
SELECT COUNT(*) AS high_risk_customers
FROM customers_clean
WHERE tenure < 3
  AND MonthlyCharges < 50
  AND Churn = 'No';
