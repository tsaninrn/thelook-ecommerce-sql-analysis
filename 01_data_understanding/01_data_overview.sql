
-- =====================================================
-- PROJECT: TheLook E-commerce Business Analysis
-- PHASE  : Data Understanding
-- QUERY  : Total Records Per Table
-- PURPOSE: Identify the number of records in each table
-- =====================================================

SELECT
    "order_items" AS nama_tabel,
    COUNT(*) AS jumlah_data
FROM `bigquery-public-data.thelook_ecommerce.order_items`

UNION ALL

SELECT
    "orders" AS nama_tabel,
    COUNT(*) AS jumlah_data
FROM `bigquery-public-data.thelook_ecommerce.orders`

UNION ALL

SELECT
    "products" AS nama_tabel,
    COUNT(*) AS jumlah_data
FROM `bigquery-public-data.thelook_ecommerce.products`

UNION ALL

SELECT
    "users" AS nama_tabel,
    COUNT(*) AS jumlah_data
FROM `bigquery-public-data.thelook_ecommerce.users`;

