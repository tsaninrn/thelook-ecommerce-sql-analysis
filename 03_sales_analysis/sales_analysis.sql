-- =====================================================
-- 01. Sales Performance Overview
-- =====================================================
SELECT
    SUM(sale_price) AS total_pendapatan,
    COUNT(DISTINCT order_id) AS total_transaksi,
    COUNT(id) AS total_item_terjual,
    ROUND(
        SAFE_DIVIDE(
            SUM(sale_price),
            COUNT(DISTINCT order_id)
        ), 2
    ) AS rata_rata_nilai_transaksi
FROM `bigquery-public-data.thelook_ecommerce.order_items`
WHERE status = 'Complete';
