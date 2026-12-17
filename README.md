
# Banking Fraud Analysis & Data Quality Control System

An end-to-end data analytics project focused on analysing banking transactions, identifying fraud patterns, evaluating existing fraud detection performance, and investigating transaction data quality using Python, SQL Server, and Power BI.

## 1. Business Problem

Financial institutions process millions of transactions, making it difficult to identify suspicious activities and maintain reliable transaction records.

This project investigates three key business challenges:

- **Fraud Detection:** How effectively does the existing fraud flag identify fraudulent transactions?
- **Transaction Monitoring:** Which transaction types, amounts, and patterns are most associated with fraud?
- **Data Quality:** Do sender and receiver account balances reconcile correctly after transactions?

The goal was to turn a large transaction dataset into actionable business insights that could support fraud monitoring and operational decision-making.

## 2. What We Solved

Using 6.36 million synthetic transactions, the project addressed these challenges:

- Identified 8,213 transactions labelled as fraudulent.
- Evaluated the existing fraud flag and discovered that it detected only 16 fraud cases.
- Identified 8,197 labelled fraud cases missed by the existing flag (99.81%).
- Found that TRANSFER transactions had the highest fraud rate (0.7688%).
- Analysed transaction volumes, values, and fraud patterns across five transaction types.
- Investigated sender and receiver balance reconciliation issues.
- Identified potential high-value transactions and unusual transaction patterns for further review.

## 3. Tools & Technologies

- **Python:** Pandas, NumPy, Matplotlib, Seaborn
- **SQL Server:** Data analysis, aggregations, business queries
- **Power BI:** Interactive dashboards and DAX measures
- **Jupyter Notebook:** Data cleaning and exploratory data analysis

## 4. Project Workflow

1. Data loading and initial inspection
2. Data quality assessment and validation
3. Data cleaning and feature engineering
4. Exploratory data analysis
5. Fraud pattern and transaction analysis
6. SQL-based business analysis
7. Power BI dashboard development
8. Business insights and recommendations

## 5. Power BI Dashboard

[View / Download Power BI Dashboard](https://1drv.ms/f/c/a2b296ea1fd0281b/IgAfrdQRHxMEQqY-zY_BpXl-AZ5xgi3O6ZlVl96lUNbKl2Y?e=WE0k8u)

The interactive dashboard contains three pages:

- Fraud Overview
- Transaction Analysis
- Fraud Detection & Data Quality

## 6. Key Business Findings

- 8,213 labelled fraudulent transactions out of 6.36 million records.
- Overall fraud rate: 0.1291%.
- Existing fraud flag recall: approximately 0.19%.
- 99.81% of labelled fraud transactions were missed by the existing flag.
- Very High amount transactions showed a fraud rate of 1.1355%, compared with 0.0216% for Very Low transactions.
- 79.81% of transactions showed sender balance mismatches under the reconciliation formula used.

## 7. Dataset

PaySim Synthetic Mobile Money Transaction Dataset.

The dataset contains simulated mobile money transactions and is used for analytical and educational purposes.

**Important:** Fraud labels are used for retrospective evaluation, not as predictive inputs. Findings are specific to this synthetic dataset and should not be treated as actual banking losses or universal banking rules.

## 8. Project Structure

- `Python/` – Data cleaning and exploratory analysis notebooks
- `Sql/` – SQL queries and business insights
- `Powetr Bi/` – Power BI dashboard documentation and access link
- `README.md` – Project documentation
