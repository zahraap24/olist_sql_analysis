# Olist E-commerce Sales Analysis (SQL, BigQuery)
I used SQL in BigQuery to explore order data from Olist, a Brazilian marketplace (2016-2018, from Kaggle). I wanted to practice joining tables and answer a few questions a business might ask.

## Dashboard
Dashboard built from the same data: [olist_sales_dashboard](https://github.com/zahraap24/olist_sales_dashboard)
![Olist dashboard](dashboard.png)

## Process
1. Uploaded 7 CSV files to BigQuery
2. Wrote queries using JOINs, CTEs, and window functions
3. Summarized the results

## Key Insights
1. **Categories:** health_beauty generated the highest revenue (R$1.23M), followed by watches_gifts (R$1.17M) and bed_bath_table (R$1.02M).
2. **Trend:** Revenue for Jan-Aug 2018 was about 141% higher than Jan-Aug 2017. The peak month was November 2017 (R$988K).
3. **Delivery:** Orders delivered within 0-7 days had an average rating of 4.41, compared with 3.06 for orders taking more than 21 days.
4. **Repeat customers:** Only 3% of customers (2,801 of 93,358) ordered more than once.
5. **Sellers:** The top seller by revenue is based in São Paulo (SP), with R$227K.

## Notes
I only counted delivered orders, and revenue doesn't include shipping. The delivery and rating result shows a pattern, but it doesn't prove one causes the other.

## Queries
All SQL files are in the `queries` folder.
