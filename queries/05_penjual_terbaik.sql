WITH penjual AS (
  SELECT s.seller_state,
         s.seller_id,
         ROUND(SUM(oi.price), 2) AS revenue,
         COUNT(DISTINCT oi.order_id) AS jumlah_order
  FROM olist.olist_order_items_dataset AS oi
  JOIN olist.olist_orders_dataset AS o ON oi.order_id = o.order_id
  JOIN olist.olist_sellers_dataset AS s ON oi.seller_id = s.seller_id
  WHERE o.order_status = 'delivered'
  GROUP BY s.seller_state, s.seller_id
)
SELECT *,
       RANK() OVER (PARTITION BY seller_state ORDER BY revenue DESC) AS peringkat
FROM penjual
QUALIFY peringkat <= 3
ORDER BY seller_state, peringkat;
