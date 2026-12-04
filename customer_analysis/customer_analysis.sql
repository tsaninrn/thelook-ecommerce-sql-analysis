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
-- =====================================================
-- 02. CUSTOMER GEOGRAPHIC ANALYSIS
-- Objective:
-- Analyze customer distribution and revenue by country
-- =====================================================

WITH transaksi AS (
    SELECT
        u.country,
        COUNT(DISTINCT oi.user_id) AS total_pelanggan,
        COUNT(DISTINCT oi.order_id) AS total_transaksi,
        SUM(oi.sale_price) AS total_pendapatan
    FROM `bigquery-public-data.thelook_ecommerce.users` u
    JOIN `bigquery-public-data.thelook_ecommerce.order_items` oi
        ON u.id = oi.user_id
    WHERE oi.status = 'Complete'
    GROUP BY u.country
),

kontribusi AS (
    SELECT
        *,
        ROUND(
            SAFE_DIVIDE(total_pendapatan, total_pelanggan),
            2
        ) AS avg_belanja_per_pelanggan,

        ROUND(
            SAFE_DIVIDE(
                total_pendapatan,
                SUM(total_pendapatan) OVER ()
            ) * 100,
            2
        ) AS kontribusi_pendapatan
    FROM transaksi
)

SELECT *
FROM kontribusi
ORDER BY total_pendapatan DESC;
