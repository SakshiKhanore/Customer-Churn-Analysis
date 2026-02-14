select * from customers;

select count(*) as total_customers
from customers;

select Churn, count(*) as total_customers
from customers
group by Churn;

SELECT 
    ROUND(100 * SUM(CASE 
                    WHEN Churn = 'Yes' THEN 1 ELSE 0 END) / COUNT(*), 2) 
					AS churn_rate_percentage
FROM customers;

SELECT 
    MIN(tenure) AS min_tenure,
    MAX(tenure) AS max_tenure,
    ROUND(AVG(tenure),2) AS avg_tenure
FROM customers;

SELECT COUNT(*) AS empty_totalcharges
FROM customers
WHERE TotalCharges = '' OR TotalCharges IS NULL;


/* Key Insight 1 :
Customers on month-to-month contracts 
are nearly 15× more likely to churn compared 
to two-year contract customers. */

SELECT 
    Contract,
    COUNT(*) AS total_customers,
    SUM(CASE WHEN Churn = 'Yes' THEN 1 ELSE 0 END) AS churned_customers,
    ROUND(100 * SUM(CASE WHEN Churn = 'Yes' THEN 1 ELSE 0 END) / COUNT(*), 2) AS churn_rate_percentage
FROM customers
GROUP BY Contract
ORDER BY churn_rate_percentage DESC;


/*Key Insight 2 :
55% of total customers are month-to-month (3875 / 7032)
And almost 88% of total churned customers come from this segment*/

SELECT 
    ROUND(100 * SUM(CASE WHEN Contract = 'Month-to-month' AND Churn = 'Yes' THEN 1 ELSE 0 END)
    / SUM(CASE WHEN Churn = 'Yes' THEN 1 ELSE 0 END), 2) AS percent_of_total_churn_from_monthly
FROM customers;


/*Key Insight 3 :
Nearly half (47.68%) of customers churn within the first 12 months.*/

SELECT 
    CASE 
        WHEN tenure <= 12 THEN '0-12 Months'
        WHEN tenure <= 24 THEN '13-24 Months'
        WHEN tenure <= 48 THEN '25-48 Months'
        ELSE '49-72 Months'
    END AS tenure_group,
    COUNT(*) AS total_customers,
    SUM(CASE WHEN Churn = 'Yes' THEN 1 ELSE 0 END) AS churned_customers,
    ROUND(100 * SUM(CASE WHEN Churn = 'Yes' THEN 1 ELSE 0 END) / COUNT(*), 2) AS churn_rate
FROM customers
GROUP BY tenure_group
ORDER BY churn_rate DESC;


/* Key Insight 4 :
Customers who churn pay significantly higher 
monthly charges (₹74.44) compared to retained customers (₹61.31).*/

SELECT 
    Churn,
    ROUND(AVG(MonthlyCharges),2) AS avg_monthly_charges,
    ROUND(AVG(TotalCharges),2) AS avg_total_charges
FROM customers
GROUP BY Churn;


SELECT 
    InternetService,
    COUNT(*) AS total_customers,
    SUM(CASE WHEN Churn = 'Yes' THEN 1 ELSE 0 END) AS churned_customers,
    ROUND(100 * SUM(CASE WHEN Churn = 'Yes' THEN 1 ELSE 0 END) / COUNT(*), 2) AS churn_rate
FROM customers
GROUP BY InternetService
ORDER BY churn_rate DESC;


/*Key Insight 5 :
Customers without Online Security churn at 41.78%, nearly 3× higher 
than customers who have it (14.64%).*/

SELECT 
    OnlineSecurity,
    COUNT(*) AS total_customers,
    SUM(CASE WHEN Churn = 'Yes' THEN 1 ELSE 0 END) AS churned_customers,
    ROUND(100 * SUM(CASE WHEN Churn = 'Yes' THEN 1 ELSE 0 END) / COUNT(*), 2) AS churn_rate
FROM customers
GROUP BY OnlineSecurity
ORDER BY churn_rate DESC;


/*Key Insight 6 :
The high-risk segment defined by short tenure, month-to-month contracts, fiber optic usage, 
and no online security shows a 71.9% churn rate — nearly 3× the overall churn rate (26.6%).*/

SELECT 
    COUNT(*) AS high_risk_customers
FROM customers
WHERE 
    Contract = 'Month-to-month'
    AND tenure <= 12
    AND InternetService = 'Fiber optic'
    AND OnlineSecurity = 'No'
    AND Churn = 'Yes';
    
SELECT 
    COUNT(*) AS total_high_risk_segment
FROM customers
WHERE 
    Contract = 'Month-to-month'
    AND tenure <= 12
    AND InternetService = 'Fiber optic'
    AND OnlineSecurity = 'No';
    

/*Key Insight 7 :
A single high-risk segment (new fiber customers on month-to-month contracts 
without online security) accounts for 32% of total churn, despite representing only 832 customers.*/

SELECT 
    ROUND(100 * 598 / 1869, 2) AS percent_of_total_churn;
    
    
    

/*Insight Summary : 
1️. Month-to-month contracts drive churn (42.7%)
2️. First-year customers churn most (47.7%)
3️. Fiber optic users churn heavily (41.9%)
4️. No Online Security increases churn (41.8%)
5️. A combined segment shows 71.9% churn
6️. That segment drives 32% of total churn
*/    
