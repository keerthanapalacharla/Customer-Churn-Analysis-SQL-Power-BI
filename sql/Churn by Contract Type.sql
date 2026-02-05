SELECT
    Contract,
    COUNT(*) AS total_customers,
    SUM(CASE WHEN Churn = 'Yes' THEN 1 ELSE 0 END) AS churned_customers,
    ROUND(
        SUM(CASE WHEN Churn = 'Yes' THEN 1 ELSE 0 END) / COUNT(*) * 100,
        2
    ) AS churn_rate_percent
FROM customers_clean
GROUP BY Contract
ORDER BY churn_rate_percent DESC;

-- Churn by Internet Service
SELECT
    InternetService,
    COUNT(*) AS total_customers,
    ROUND(
        SUM(CASE WHEN Churn = 'Yes' THEN 1 ELSE 0 END) / COUNT(*) * 100,
        2
    ) AS churn_rate_percent
FROM customers_clean
GROUP BY InternetService
ORDER BY churn_rate_percent DESC;

-- Churn by Payment Method
SELECT
    PaymentMethod,
    COUNT(*) AS total_customers,
    ROUND(
        SUM(CASE WHEN Churn = 'Yes' THEN 1 ELSE 0 END) / COUNT(*) * 100,
        2
    ) AS churn_rate_percent
FROM customers_clean
GROUP BY PaymentMethod
ORDER BY churn_rate_percent DESC;

/* “I identified churn drivers by comparing churn rates across customer attributes. 
Month-to-month contracts, low tenure, electronic check payments, 
and fiber-optic users showed the highest churn rates.” /*
