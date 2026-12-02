
-- 04. Referential Integrity Analysis
-- Objective:
-- Identify records in order_items that do not have
-- matching references in users, products, and orders.

-- 1. Check user_id
SELECT
  'order_items -> users' AS nama_relasi,
  COUNT(oi.user_id) AS total_data_tidak_cocok
FROM `bigquery-public-data.thelook_ecommerce.order_items` oi
LEFT JOIN `bigquery-public-data.thelook_ecommerce.users` u
  ON oi.user_id = u.id
WHERE u.id IS NULL

UNION ALL

-- 2. Check product_id
SELECT
  'order_items -> products',
  COUNT(oi.product_id)
FROM `bigquery-public-data.thelook_ecommerce.order_items` oi
LEFT JOIN `bigquery-public-data.thelook_ecommerce.products` p
  ON oi.product_id = p.id
WHERE p.id IS NULL

UNION ALL

-- 3. Check order_id
SELECT
  'order_items -> orders',
  COUNT(oi.order_id)
FROM `bigquery-public-data.thelook_ecommerce.order_items` oi
LEFT JOIN `bigquery-public-data.thelook_ecommerce.orders` o
  ON oi.order_id = o.order_id
WHERE o.order_id IS NULL;

