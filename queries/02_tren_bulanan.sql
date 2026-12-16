WITH bulanan AS(
  SELECT FORMAT_TIMESTAMP('%Y-%m', o.order_purchase_timestamp) AS bulan,
         SUM(oi.price) AS revenue
  FROM olist-project-517905.olist.olist_orders_dataset AS o
  JOIN olist-project-517905.olist.olist_order_items_dataset AS oi
  ON o.order_id = oi.order_id
  WHERE o.order_status = 'delivered'
  GROUP BY bulan
)

SELECT bulan,
  ROUND(revenue, 2) AS revenue,
  ROUND(100 * SAFE_DIVIDE(revenue - LAG(revenue) OVER (ORDER BY bulan),
  LAG(revenue) OVER (ORDER BY bulan)), 1) AS growth_pct
FROM bulanan
ORDER BY bulan;
