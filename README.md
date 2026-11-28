# Indian Credit Card Spending Analysis

## Project Overview

This project analyses Indian credit card transaction data to understand spending patterns across expenditure categories, card types, cities, gender and time.

The analysis was performed using **MySQL and Excel**. SQL was used for analysing transaction-level data, while Excel was used for monthly trend analysis and visualisation.

## Tools Used

- MySQL
- Microsoft Excel

## Dataset

The dataset contains **26,052 credit card transactions** with the following columns:

- City
- Date
- Card Type
- Expenditure Type
- Gender
- Amount

The dataset covers transactions from October 2013 to May 2015.

## Analysis Performed

### SQL Analysis

The SQL analysis includes:

- Overall transaction summary
- Spending by expenditure category
- Comparison of expenditure categories based on total spending and average transaction value
- Spending analysis by card type
- Comparison of card types based on total spending and average transaction value
- Spending analysis by gender
- City-wise spending analysis
- Ranking cities by total spending and average transaction value
- Top 10 cities by total spending
- Top 10 cities by average transaction value, considering cities with at least 100 transactions
- Expenditure category and card type comparison
- City and expenditure category analysis
- Spending share by expenditure category
- Day-of-week analysis

### Excel Analysis

Excel was used for monthly trend analysis, including:

- Monthly transaction count
- Monthly total spending
- Average transaction value
- Month-on-month spending change and growth
- Month-on-month transaction growth
- Month-on-month average transaction value growth
- Three-month moving average
- Charts to visualise monthly trends

## Key Findings

- The dataset contains **26,052 transactions** with total spending of approximately **₹4.07 billion**.
- The average transaction value is approximately **₹156,412**.
- Bills account for the largest share of spending among expenditure categories.
- Greater Mumbai has the highest total spending among cities.
- Comparing cities based on total spending and average transaction value gives different rankings, highlighting the difference between transaction volume and transaction size.
- Women account for a higher total spending amount than men in this dataset.
- Rankings based on average transaction value can be misleading when cities have very few transactions. A minimum transaction threshold was therefore used for the city-wise average transaction comparison.

## Limitations

- The dataset does not contain customer-level identifiers.
- Credit limits, repayments, outstanding balances and default information are not available.
- The analysis focuses on transaction spending and cannot be used to assess credit risk or customer profitability.
- The dataset covers a limited time period.
- May 2015 may represent an incomplete month, so the decline in spending during that month should be interpreted cautiously.
- The analysis identifies patterns in the available data but does not establish causal relationships.

## Project Files

- `Indian_Credit_Card_Spending_Analysis_SQL.sql` – SQL queries used for the analysis
- `Indian_Credit_Card_Spending_Analysis.xlsx` – Monthly trend analysis and charts
- `Indian_Credit_Card_SQL_Table_Analysis.docx` – SQL result tables and observations

## Conclusion

This project helped me practise SQL queries involving aggregation, grouping, ranking, common table expressions and window functions. It also helped me use Excel for monthly trend analysis and understand how different metrics can lead to different interpretations of spending patterns.

The main takeaway was that total spending and average transaction value provide different perspectives on the data, and both are useful when analysing transaction behaviour.
