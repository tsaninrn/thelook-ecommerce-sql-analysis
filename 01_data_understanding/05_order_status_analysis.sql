
-- 05. Order Status Analysis
-- Objective:
-- Identify status variations and count records
-- in order_items and orders tables.

SELECT
  'order_items' AS nama_tabel,
  status,
  COUNT(id) AS total_data
FROM `bigquery-public-data.thelook_ecommerce.order_items`
GROUP BY status

UNION ALL

SELECT
  'orders' AS nama_tabel,
  status,
  COUNT(order_id) AS total_data
FROM `bigquery-public-data.thelook_ecommerce.orders`
GROUP BY status

ORDER BY status ASC;
