select * from telco_churn limit 20

-- 1. How many total customers are present in the dataset?
SELECT COUNT(*) AS Total_Customers
FROM telco_churn;

-- 2. How many customers have left the company (Churn)?
SELECT COUNT(*) AS Churned_Customers
FROM telco_churn
WHERE "Churn" = 'Yes';

-- 3. What is the overall customer churn rate?
SELECT 
    COUNT(CASE WHEN "Churn" = 'Yes' THEN 1 END) * 100.0 
    / COUNT(*) AS Churn_Rate
FROM telco_churn;

-- 4. How many male and female customers are present?
SELECT 
    gender,
    COUNT(*) AS Total_Customers
FROM telco_churn
GROUP BY gender;

-- 5. Which contract type has the highest number of customers?
SELECT 
    "Contract",
    COUNT(*) AS Total_Customers
FROM telco_churn
GROUP BY "Contract"
ORDER BY Total_Customers DESC;

--6. Which contract type has the highest customer churn?
SELECT 
    "Contract",
    COUNT(*) AS Churned_Customers
FROM telco_churn
WHERE "Churn" = 'Yes'
GROUP BY "Contract"
ORDER BY Churned_Customers DESC;

-- 7. Which internet service has the highest number of customers?
SELECT 
    "InternetService",
    COUNT(*) AS Total_Customers
FROM telco_churn
GROUP BY "InternetService"
ORDER BY Total_Customers DESC;

-- 8. Which payment method is most commonly used by customers?
SELECT 
    "PaymentMethod",
    COUNT(*) AS Total_Customers
FROM telco_churn
GROUP BY "PaymentMethod"
ORDER BY Total_Customers DESC;

-- 9. What is the average monthly charge of customers who stayed and customers who left?
SELECT 
    "Churn",
    ROUND(AVG("MonthlyCharges")::numeric, 2)
FROM telco_churn
GROUP BY "Churn";

-- 10. How does customer tenure affect customer churn?
SELECT
    CASE
        WHEN tenure <= 12 THEN '0-12 Months'
        WHEN tenure <= 24 THEN '13-24 Months'
        WHEN tenure <= 48 THEN '25-48 Months'
        ELSE 'Above 48 Months'
    END AS Tenure_Group,

    COUNT(*) AS Total_Customers,

    SUM(CASE WHEN "Churn" = 'Yes' THEN 1 ELSE 0 END) 
    AS Churned_Customers

FROM telco_churn
GROUP BY Tenure_Group
ORDER BY Churned_Customers DESC;

