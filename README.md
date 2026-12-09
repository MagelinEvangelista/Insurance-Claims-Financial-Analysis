# Insurance Claims Financial Analytics

## Project Overview

This project analyzes insurance claims and payment transactions using MySQL to identify financial discrepancies, payment anomalies, potential duplicate payments, and operational risks.

The objective is to demonstrate how data analytics can support financial accuracy, risk mitigation, and business decision-making within the insurance industry.

## Excel Financial Dashboard

This dashboard visualizes key financial metrics, monthly payment trends, payment distribution by claim type and state, and potential duplicate payment exposure.

![Insurance Claims Financial Dashboard](dashboard_preview.png)

[Download the Excel Financial Dashboard](04_financial_dashboard.xlsx)

## Dataset

- 240 insurance claims
- 247 payment transactions
- Reporting period: January–June 2026
- States: Florida, Texas, and Ohio
- Claim types: Bodily Injury, Collision, and Comprehensive

This project uses simulated data. No confidential customer or employer information was used.

## Tools and Technical Skills

- MySQL
- MySQL Workbench
- SQL
- Data validation
- Financial reconciliation
- Data quality analysis
- Risk identification
- Common Table Expressions (CTEs)
- Window functions
- INNER JOIN and LEFT JOIN
- Subqueries
- Aggregate functions
- Month-over-month analysis

## Key Performance Indicators

| Metric | Result |
|---|---:|
| Total Claims | 240 |
| Payment Transactions | 247 |
| Total Recorded Payments | $679,450 |
| Potential Duplicate Payments | $9,200 |
| Duplicate Payment Impact | 1.35% |
| Potential Adjusted Payments | $670,250 |
| Unmatched Payments | $750 |
| Claims Exceeding Recorded Reserves | 6 |
| Total Positive Reserve Variance | $9,500 |

## Key Findings

### Duplicate Payment Analysis

Identified three potential duplicate payments totaling $9,200, representing 1.35% of total recorded payments.

### Payment Reconciliation

Identified one payment of $750 without a corresponding claim record, indicating a potential data integrity or reconciliation issue.

### Payment Anomalies

Identified two zero-dollar payments and one negative payment of $100 requiring further investigation.

### Monthly Payment Trends

January recorded the highest total payments at $122,800. February experienced the largest month-over-month decline of 16.45%.

### Claim Type Analysis

Bodily Injury generated the highest total matched payments at $272,000, followed by Collision and Comprehensive claims.

### Geographic Analysis

Florida recorded the highest total matched payments at $234,500, followed by Texas and Ohio.

### Reserve Variance Analysis

Identified six claims where recorded payments exceeded reserve amounts, resulting in a combined positive variance of $9,500.

Two claims accounted for approximately 91.58% of the positive variance and also contained potential duplicate payments.

## Business Recommendations

1. Implement automated duplicate payment detection.
2. Strengthen payment validation and reconciliation controls.
3. Investigate unmatched payment transactions.
4. Validate negative and zero-dollar payments.
5. Monitor reserve discrepancies and claim severity.
6. Develop recurring financial performance reports.
7. Establish key performance indicators to monitor payment accuracy.

## Business Impact

The analysis identified $9,200 in potential duplicate payments. If confirmed and removed, total recorded payments would decrease from $679,450 to $670,250.

These findings demonstrate how SQL and financial analytics can support operational efficiency, financial accuracy, and risk management.

The identified discrepancies require validation and do not represent confirmed financial losses. Some findings overlap and should not be added together.

## Project Files

- 01_database_setup.sql
- 02_load_data.sql
- 03_financial_analysis.sql

## Author

Magelin Evangelista

Information Technology | Cybersecurity | Data Analytics | Insurance and Financial Risk
