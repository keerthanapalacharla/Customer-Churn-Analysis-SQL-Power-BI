SELECT COUNT(*) AS churned_customers
	FROM customers_clean
	WHERE Churn = 'Yes';

SELECT 
    ROUND(
        SUM(CASE WHEN Churn = 'Yes' THEN 1 ELSE 0 END) 
        / COUNT(*) * 100, 
    2) AS churn_rate_percent
FROM customers_clean;
/* “I started by calculating the baseline churn rate using clean data. 
The overall churn was ~26%, confirming churn as a significant business issue before deeper analysis.” /*

