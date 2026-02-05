SELECT
    COUNT(*) AS total_customers,
    SUM(CASE WHEN Churn = 'Yes' THEN 1 ELSE 0 END) AS churned_customers
FROM customers_clean
WHERE tenure < 3;

/* “I measured success by comparing post-intervention churn against the baseline for targeted segments.” /*

/* “I analyzed customer churn using SQL, identified high-risk segments based on tenure, contract, and payment behavior, 
and proposed targeted retention strategies with measurable business impact./*