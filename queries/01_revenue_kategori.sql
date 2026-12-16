SELECT t.product_category_name_english AS kategori,
       ROUND(SUM(oi.price), 2) AS revenue,
       COUNT(DISTINCT oi.order_id) AS jumlah_order
FROM olist-project-517905.olist.olist_order_items_dataset AS oi
JOIN olist-project-517905.olist.olist_orders_dataset AS o ON oi.order_id = o.order_id
JOIN olist-project-517905.olist.olist_products_dataset AS p ON oi.product_id = p.product_id
JOIN olist-project-517905.olist.product_category_name_translation AS t
ON p.product_category_name = t.product_category_name
WHERE o.order_status = 'delivered'
GROUP BY kategori
ORDER BY revenue DESC
LIMIT 10;
