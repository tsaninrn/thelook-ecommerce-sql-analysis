-- ==========================================
-- 01. CUSTOMER OVERVIEW
-- Objective:
-- Analyze overall customer purchasing activity
-- using completed transactions.
-- ==========================================

WITH transaksi AS (
    SELECT
        COUNT(DISTINCT oi.user_id) AS total_pelanggan,
        COUNT(DISTINCT oi.order_id) AS total_transaksi,
        COUNT(oi.id) AS total_item_terjual,
        SUM(oi.sale_price) AS total_pendapatan
    FROM `bigquery-public-data.thelook_ecommerce.order_items` oi
    JOIN `bigquery-public-data.thelook_ecommerce.users` u
        ON oi.user_id = u.id
    WHERE oi.status = 'Complete'
),

rata_rata AS (
    SELECT
        *,
        SAFE_DIVIDE(
            total_transaksi,
            total_pelanggan
        ) AS avg_transaksi_per_pelanggan,

        SAFE_DIVIDE(
            total_pendapatan,
            total_pelanggan
        ) AS avg_belanja_per_pelanggan
    FROM transaksi
)

SELECT *
FROM rata_rata;
