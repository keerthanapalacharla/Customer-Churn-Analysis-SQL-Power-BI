# Customer Churn Analysis using SQL & Power BI

## Project Overview
Customer churn is a major problem for subscription-based businesses.  
In this project, I analyzed customer churn data to understand **why customers leave**, **which segments churn more**, and **what business teams can act on**.

The project covers the full analytics workflow:
- Data cleaning using SQL  
- Exploratory analysis using SQL queries  
- Interactive dashboard creation using Power BI  

This project is designed as a **real-world data analyst case study**, not a machine learning project.

---

## Tools & Technologies Used
- SQL (MySQL)
- Power BI
- Excel (for initial data review)
- GitHub (project documentation)

---

## Dataset
- Total records: **7,043 customers**
- Data includes:
  - Customer demographics
  - Contract details
  - Tenure
  - Payment methods
  - Internet services
  - Churn status (Yes / No)

---

## What I Did (Step-by-Step)

### 1. Data Preparation (SQL)
- Imported raw customer data into MySQL
- Checked for missing values and data type issues
- Cleaned and standardized columns (tenure, charges, churn flag)
- Created a cleaned table for analysis

### 2. SQL Analysis
Using SQL, I analyzed churn across:
- Tenure segments
- Contract types
- Payment methods
- Internet services

Example analysis questions:
- Which customers churn the most?
- Does contract length affect churn?
- Which payment methods have higher churn?

---

## Power BI Dashboard
Built an interactive Power BI dashboard with:

<img width="1050" height="586" alt="image" src="https://github.com/user-attachments/assets/5628cef5-092d-41f5-9996-e129b108a283" />


### KPI Cards
- Total Customers
- Churned Customers
- Churn Rate %

### Visual Analysis
- Churn Rate by Tenure Segment
- Churn Rate by Contract Type
- Churn Rate by Payment Method
- Churn Rate by Internet Service

### Interactivity
- Added slicers for:
  - Contract
  - Tenure Segment
  - Internet Service
  - Payment Method
- Users can dynamically explore churn patterns

---

## Key Observations
- Customers with **0–6 months tenure churn the most**
- **Month-to-month contracts** have significantly higher churn than long-term contracts
- **Electronic check users churn more** compared to auto-payment users
- **Fiber optic customers show higher churn** than DSL users
- Churn decreases as customer tenure increases

---

## Business Insights
- Early-stage customers need better onboarding and engagement
- Promoting long-term contracts can help reduce churn
- Incentives for auto-pay can lower churn
- Fiber service quality and pricing may need attention

---

## Challenges Faced
- Importing large datasets into SQL was slow initially
- Handling data type mismatches (numeric stored as text)
- Formatting percentage values correctly in Power BI
- Dashboard alignment and layout issues
- Managing slicers without cluttering the report




- Extend analysis with predictive modeling (optional)

---

