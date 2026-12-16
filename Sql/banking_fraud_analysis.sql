CREATE DATABASE BankingFraudDB;
GO

USE BankingFraudDB;
GO

-- Overall transaction summary
SELECT
    COUNT(*) AS TotalTransactions,
    SUM(CASE WHEN isFraud = 1 THEN 1 ELSE 0 END) AS FraudTransactions,
    SUM(CASE WHEN isFraud = 0 THEN 1 ELSE 0 END) AS LegitimateTransactions,
    ROUND(
        100.0 * SUM(CASE WHEN isFraud = 1 THEN 1 ELSE 0 END)
        / COUNT(*), 4
    ) AS FraudPercentage,
    ROUND(AVG(amount), 2) AS AverageTransactionAmount,
    ROUND(SUM(amount), 2) AS TotalTransactionAmount
FROM dbo.banking_fraud_cleaned;


-- Fraud by Transaction Type

SELECT
    type,
    COUNT(*) AS TotalTransactions,
    SUM(CASE WHEN isFraud = 1 THEN 1 ELSE 0 END) AS FraudCount,
    ROUND(
        100.0 * SUM(CASE WHEN isFraud = 1 THEN 1 ELSE 0 END)
        / COUNT(*), 4
    ) AS FraudPercentage
FROM dbo.banking_fraud_cleaned
GROUP BY type
ORDER BY FraudPercentage DESC;

/*
Findings:
1. TRANSFER has the highest fraud rate (0.7688%).
2. CASH_OUT has a fraud rate of 0.1840%.
3. CASH_OUT has the highest fraud count (4,116).
4. CASH_IN, DEBIT and PAYMENT have zero recorded fraud cases.
5. TRANSFER has approximately 4.18 times the fraud rate of CASH_OUT.
*/



-- Monthly/Simulation Step Transaction Trends

SELECT
    step,
    COUNT(*) AS TotalTransactions,
    ROUND(SUM(amount), 2) AS TotalTransactionAmount,
    ROUND(AVG(amount), 2) AS AverageTransactionAmount
FROM dbo.banking_fraud_cleaned
GROUP BY step
ORDER BY step;

/*
Findings:
1. Step 19 recorded the highest transaction volume.
2. Step 304 recorded the highest total transaction amount.
3. Step 440 recorded the highest average transaction amount.
4. Transaction activity varies across simulation steps.
5. Step represents simulated time, not actual clock time.
*/

-- Fraud Detection Performance

SELECT
    SUM(CASE WHEN isFraud = 1 AND isFlaggedFraud = 1 THEN 1 ELSE 0 END) AS TruePositives,
    SUM(CASE WHEN isFraud = 0 AND isFlaggedFraud = 1 THEN 1 ELSE 0 END) AS FalsePositives,
    SUM(CASE WHEN isFraud = 1 AND isFlaggedFraud = 0 THEN 1 ELSE 0 END) AS FalseNegatives,
    SUM(CASE WHEN isFraud = 0 AND isFlaggedFraud = 0 THEN 1 ELSE 0 END) AS TrueNegatives
FROM dbo.banking_fraud_cleaned;

-- Calculate performance metrics in SQL

SELECT
    ROUND(
        100.0 * 16 / (16 + 0), 2
    ) AS Precision,

    ROUND(
        100.0 * 16 / (16 + 8197), 2
    ) AS Recall,

    ROUND(
        100.0 * (2.0 * 16) / (2 * 16 + 0 + 8197), 2
    ) AS F1Score;


/* The existing fraud detection system has:
- Precision: 100% – every flagged transaction was genuinely fraudulent.
- Recall: 0.19% – it detected only a tiny fraction of actual fraud.
- F1 Score: 0.39% – overall detection performance is very poor. */ 

SELECT
    type,
    COUNT(*) AS FraudTransactions,
    ROUND(SUM(amount), 2) AS TotalFraudAmount,
    ROUND(AVG(amount), 2) AS AverageFraudAmount,
    ROUND(MAX(amount), 2) AS MaximumFraudAmount
FROM dbo.banking_fraud_cleaned
WHERE isFraud = 1
GROUP BY type
ORDER BY TotalFraudAmount DESC;

/* Business insights:
1. TRANSFER has the highest total fraudulent transaction amount.
2. CASH_OUT has 19 more fraud transactions.
3. TRANSFER has a slightly higher average fraud amount.
4. Both types have the same maximum fraudulent transaction amount. */

-- High-Value Transactions

SELECT
    COUNT(*) AS HighValueTransactions,
    SUM(CASE WHEN isFraud = 1 THEN 1 ELSE 0 END) AS FraudTransactions,
    SUM(CASE WHEN isFraud = 0 THEN 1 ELSE 0 END) AS LegitimateTransactions,
    ROUND(
        100.0 * SUM(CASE WHEN isFraud = 1 THEN 1 ELSE 0 END)
        / COUNT(*), 4
    ) AS FraudPercentage
FROM dbo.banking_fraud_cleaned
WHERE amount > 501719.34;

/* Business insight:

High-value transactions have a fraud rate of approximately 1.14%, compared with the overall dataset fraud rate of 0.1291%. */ 


-- Fraud Detection System Performance 

SELECT
    SUM(CASE WHEN isFraud = 1 AND isFlaggedFraud = 1 THEN 1 ELSE 0 END) AS TruePositives,
    SUM(CASE WHEN isFraud = 0 AND isFlaggedFraud = 1 THEN 1 ELSE 0 END) AS FalsePositives,
    SUM(CASE WHEN isFraud = 1 AND isFlaggedFraud = 0 THEN 1 ELSE 0 END) AS FalseNegatives,
    SUM(CASE WHEN isFraud = 0 AND isFlaggedFraud = 0 THEN 1 ELSE 0 END) AS TrueNegatives
FROM dbo.banking_fraud_cleaned;

/* Performance metrics:
- Precision: 100%
- Recall: 0.1948%
- F1-score: 0.3889%
- Missed fraud rate: 99.8052%

Business insight: The system flags very few fraudulent transactions. 
Although every flagged transaction is genuinely fraudulent in this dataset, it detects only 16 of 8,213 fraud cases. */ 

-- Fraud by Transaction Amount Category 

SELECT
    amount_category,
    COUNT(*) AS TotalTransactions,
    SUM(CASE WHEN isFraud = 1 THEN 1 ELSE 0 END) AS FraudTransactions,
    ROUND(
        100.0 * SUM(CASE WHEN isFraud = 1 THEN 1 ELSE 0 END)
        / COUNT(*), 4
    ) AS FraudPercentage
FROM dbo.banking_fraud_cleaned
GROUP BY amount_category
ORDER BY FraudPercentage DESC;

/* Business insights:
- Very High transactions have the highest fraud rate.
- Fraud rate generally increases with transaction amount.
- Very High transactions have approximately 52.5 times the fraud rate of Very Low transactions. */

-- Transaction Volume and Amount by Type 

SELECT
    type,
    COUNT(*) AS TotalTransactions,
    ROUND(SUM(amount), 2) AS TotalTransactionAmount,
    ROUND(AVG(amount), 2) AS AverageTransactionAmount
FROM dbo.banking_fraud_cleaned
GROUP BY type
ORDER BY TotalTransactionAmount DESC;

/* Business insights:
- CASH_OUT has the highest transaction volume.
- TRANSFER has the highest total transaction value.
- TRANSFER also has the highest average transaction amount.
- DEBIT has the lowest transaction volume and average amount. */

-- Fraud Trends Over Time 

SELECT
    step,
    COUNT(*) AS TotalTransactions,
    SUM(CASE WHEN isFraud = 1 THEN 1 ELSE 0 END) AS FraudTransactions,
    ROUND(
        SUM(CASE WHEN isFraud = 1 THEN amount ELSE 0 END), 2
    ) AS TotalFraudAmount
FROM dbo.banking_fraud_cleaned
GROUP BY step
HAVING SUM(CASE WHEN isFraud = 1 THEN 1 ELSE 0 END) > 0
ORDER BY step;

/* Key findings
1. Highest fraud count: Step 212 — 40 fraudulent transactions. 
2. Highest fraud amount: Step 387 — 147,237,647.42 in dataset units, across 28 fraudulent transactions. 
3. Step 19 had 51,352 total transactions, the highest transaction volume in the dataset. */ 


