
-- =====================================================
-- PRODUCT ANALYSIS
-- 01. Product Distribution by Category
-- =====================================================

WITH produk AS (
    SELECT
        category,
        COUNT(DISTINCT id) AS total_produk
    FROM `bigquery-public-data.thelook_ecommerce.products`
    GROUP BY category
),

total AS (
    SELECT
        category,
        total_produk,
        SUM(total_produk) OVER() AS total_seluruh_produk
    FROM produk
)

SELECT
    category,
    total_produk,
    SAFE_DIVIDE(total_produk, total_seluruh_produk) * 100
        AS persentase_produk
FROM total
ORDER BY total_produk DESC;
