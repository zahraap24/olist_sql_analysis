WITH review AS (
  SELECT order_id, AVG(review_score) AS skor
  FROM olist-project-517905.olist.olist_order_reviews_dataset
  GROUP BY order_id
),

kirim AS (
  SELECT order_id,
    DATE_DIFF(DATE(order_delivered_customer_date),
              DATE(order_purchase_timestamp), DAY) AS hari
  FROM olist-project-517905.olist.olist_orders_dataset
  WHERE order_status = 'delivered'
    AND order_delivered_customer_date IS NOT NULL
)

SELECT CASE WHEN hari <= 7 THEN '1. 0 - 7 hari'
            WHEN hari <= 14 THEN '2. 8 - 14 hari'
            WHEN hari <= 21 THEN '3. 15 - 21 hari'
            ELSE '4. > 21 hari' END AS kelompok,
       COUNT (*) AS jumlah_order,
       ROUND(AVG(skor), 2) AS rata_rating
FROM kirim
JOIN review USING (order_id)
GROUP BY kelompok
ORDER BY kelompok;
