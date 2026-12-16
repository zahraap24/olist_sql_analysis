WITH per_pelanggan AS (
  SELECT c.customer_unique_id,
        COUNT(DISTINCT o.order_id) AS jumlah_order
  FROM olist-project-517905.olist.olist_orders_dataset AS o
  JOIN olist-project-517905.olist.olist_customers_dataset AS c
  ON o.customer_id = c.customer_id
  WHERE o.order_status = 'delivered'
  GROUP BY c.customer_unique_id
)
SELECT COUNT(*) AS jumlah_pelanggan,
       COUNTIF(jumlah_order > 1) AS repeat_pelanggan,
       ROUND (100 * COUNTIF(jumlah_order > 1) / COUNT(*),2) AS persen_repeat
FROM per_pelanggan;
