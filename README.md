# Olist Sales Analysis (SQL, BigQuery)

I used SQL in BigQuery to explore order data from Olist, a Brazilian marketplace (2016-2018). The data comes from [this Kaggle dataset](https://www.kaggle.com/datasets/olistbr/brazilian-ecommerce) and isn't included in this repo. I wanted to practice joining tables and answer a few questions a business might ask.

## Dashboard

![Olist dashboard](dashboard.png)

I also built a one-page Power BI dashboard from the same data, with revenue, orders, customers, and repeat rate at the top, then the monthly trend, top categories, rating by delivery time, and top sellers by state. The Power BI project is in [olist_sales_dashboard](https://github.com/zahraap24/olist_sales_dashboard).

## How I did it

1. Uploaded 7 of the 9 CSV files to BigQuery. I skipped geolocation and payments because my questions didn't need them.
2. Wrote one query per question, using JOINs, CTEs, and window functions.
3. Kept only delivered orders, so cancelled orders wouldn't inflate the numbers.
4. Checked the dashboard figures against my SQL results.

The trickiest part was repeat customers. `customer_id` changes with every order, so I used `customer_unique_id` to recognize the same person.

## Key insights

1. **Categories:** health_beauty generated the highest revenue (R$1.23M), followed by watches_gifts (R$1.17M) and bed_bath_table (R$1.02M).
2. **Trend:** Revenue for Jan-Aug 2018 was about 141% higher than Jan-Aug 2017. The peak month was November 2017 (R$988K).
3. **Delivery:** Orders delivered within 0-7 days had an average rating of 4.41, compared with 3.06 for orders taking more than 21 days.
4. **Repeat customers:** Only 3% of customers (2,801 of 93,358) ordered more than once.
5. **Sellers:** The top seller by revenue is based in São Paulo (SP), with R$227K.

## Notes

I only counted delivered orders, and revenue doesn't include shipping. The delivery and rating result shows a pattern, but it doesn't prove one causes the other.

Data: Olist, via Kaggle (CC BY-NC-SA 4.0). This project is for learning and portfolio purposes only.

## Queries

| File | Question |
|---|---|
| [01_revenue_kategori.sql](queries/01_revenue_kategori.sql) | Which categories earn the most? |
| [02_tren_bulanan.sql](queries/02_tren_bulanan.sql) | Are monthly sales going up or down? |
| [03_pengiriman_rating.sql](queries/03_pengiriman_rating.sql) | Does slow delivery lead to lower ratings? |
| [04_repeat_customer.sql](queries/04_repeat_customer.sql) | What share of customers order again? |
| [05_penjual_terbaik.sql](queries/05_penjual_terbaik.sql) | Who are the top sellers in each state? |
