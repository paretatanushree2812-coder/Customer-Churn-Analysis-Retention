CREATE DATABASE customer_churn_db;

USE customer_churn_db;

USE customer_churn_db;

RENAME TABLE telecom_customer_churn_5000_trimmed
TO churn_customers;


SELECT COUNT(*) AS total_customers
FROM churn_customers;

SELECT *
FROM churn_customers
LIMIT 10;


SELECT
    COUNT(*) AS Total_Customers,
    SUM(Churn = 'Yes') AS Churned_Customers,
    SUM(Churn = 'No') AS Retained_Customers,
    ROUND(
        SUM(Churn = 'Yes') * 100.0 / COUNT(*), 2
    ) AS Churn_Rate
FROM churn_customers;


SELECT
    CASE
        WHEN TenureMonths <= 12 THEN '0-12 Months'
        WHEN TenureMonths <= 24 THEN '13-24 Months'
        WHEN TenureMonths <= 48 THEN '25-48 Months'
        ELSE '49-72 Months'
    END AS Tenure_Group,
    COUNT(*) AS Total_Customers,
    SUM(Churn = 'Yes') AS Churned_Customers
FROM churn_customers
GROUP BY Tenure_Group
ORDER BY MIN(TenureMonths);


SELECT
    ContractType,
    COUNT(*) AS Total_Customers,
    SUM(Churn = 'Yes') AS Churned_Customers,
    ROUND(
        SUM(Churn = 'Yes') * 100.0 / COUNT(*), 2
    ) AS Churn_Rate
FROM churn_customers
GROUP BY ContractType;


SELECT
    ChurnReason,
    COUNT(*) AS Customer_Count
FROM churn_customers
WHERE Churn = 'Yes'
GROUP BY ChurnReason
ORDER BY Customer_Count DESC;


SELECT
    FeedbackCategory,
    COUNT(*) AS Total_Feedback,
    ROUND(AVG(SatisfactionScore1to5), 2)
        AS Average_Satisfaction
FROM churn_customers
WHERE SurveyResponseStatus = 'Responded'
GROUP BY FeedbackCategory
ORDER BY Total_Feedback DESC;


SELECT
    Churn,
    COUNT(*) AS Total_Customers,
    ROUND(SUM(MonthlyChargesAfterDiscount), 2)
        AS Monthly_Revenue,
    ROUND(AVG(MonthlyChargesAfterDiscount), 2)
        AS Average_Revenue
FROM churn_customers
GROUP BY Churn;


SELECT
    RetentionOffer,
    RetentionOfferAccepted,
    COUNT(*) AS Customer_Count
FROM churn_customers
WHERE Churn = 'Yes'
GROUP BY RetentionOffer, RetentionOfferAccepted
ORDER BY Customer_Count DESC;
