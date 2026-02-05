SELECT
    CASE
        WHEN tenure < 3 THEN '0–3 months'
        WHEN tenure < 6 THEN '3–6 months'
        WHEN tenure < 12 THEN '6–12 months'
        WHEN tenure < 24 THEN '1–2 years'
        ELSE '2+ years'
    END AS tenure_segment,
    
    COUNT(*) AS total_customers,
    
    SUM(CASE WHEN Churn = 'Yes' THEN 1 ELSE 0 END) AS churned_customers,
    
    ROUND(
        SUM(CASE WHEN Churn = 'Yes' THEN 1 ELSE 0 END) 
        / COUNT(*) * 100,
        2
    ) AS churn_rate_percent
FROM customers_clean
GROUP BY tenure_segment
ORDER BY churn_rate_percent DESC;

/* “I segmented customers by tenure and found that customers with less than 3 months tenure had the highest churn rate, 
making early-life engagement the most impactful retention opportunity.” /*
