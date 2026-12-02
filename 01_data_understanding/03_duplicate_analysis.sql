
-- =====================================================
-- PROJECT : TheLook E-commerce Business Analysis
-- PHASE   : Data Understanding
-- QUERY   : Duplicate Data Analysis
-- PURPOSE : Identify duplicate primary IDs
-- =====================================================

SELECT
    'order_items' AS nama_tabel,
    COUNT(*) AS total_duplikat
FROM (
    SELECT id
    FROM `bigquery-public-data.thelook_ecommerce.order_items`
    GROUP BY id
    HAVING COUNT(*) > 1
)

UNION ALL

SELECT
    'orders' AS nama_tabel,
    COUNT(*) AS total_duplikat
FROM (
    SELECT order_id
    FROM `bigquery-public-data.thelook_ecommerce.orders`
    GROUP BY order_id
    HAVING COUNT(*) > 1
)

UNION ALL

SELECT
    'products' AS nama_tabel,
    COUNT(*) AS total_duplikat
FROM (
    SELECT id
    FROM `bigquery-public-data.thelook_ecommerce.products`
    GROUP BY id
    HAVING COUNT(*) > 1
)

UNION ALL

SELECT
    'users' AS nama_tabel,
    COUNT(*) AS total_duplikat
FROM (
    SELECT id
    FROM `bigquery-public-data.thelook_ecommerce.users`
    GROUP BY id
    HAVING COUNT(*) > 1
);
