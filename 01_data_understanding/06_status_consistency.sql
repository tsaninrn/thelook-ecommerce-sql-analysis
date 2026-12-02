
-- 06. Order Status Consistency Analysis
-- Objective:
-- Identify orders whose item statuses differ
-- from their corresponding order status.

SELECT
  COUNT(DISTINCT oi.order_id) AS total_pesanan_tidak_konsisten
FROM `bigquery-public-data.thelook_ecommerce.order_items` oi
JOIN `bigquery-public-data.thelook_ecommerce.orders` o
  ON oi.order_id = o.order_id
WHERE o.status != oi.status;
