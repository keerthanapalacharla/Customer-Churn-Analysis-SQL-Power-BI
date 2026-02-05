CREATE TABLE customers_clean AS
SELECT
    customerID,
    gender,
    SeniorCitizen,
    Partner,
    Dependents,
    tenure,
    PhoneService,
    MultipleLines,
    InternetService,
    OnlineSecurity,
    OnlineBackup,
    DeviceProtection,
    TechSupport,
    StreamingTV,
    StreamingMovies,
    Contract,
    PaperlessBilling,
    PaymentMethod,
    MonthlyCharges,
    CASE
        WHEN TRIM(TotalCharges) = '' THEN NULL
        ELSE CAST(TRIM(TotalCharges) AS DECIMAL(10,2))
    END AS TotalCharges,
    Churn
FROM customers_raw;

DESCRIBE customers_clean;

SELECT COUNT(*) AS total_customers
	FROM customers_clean;



