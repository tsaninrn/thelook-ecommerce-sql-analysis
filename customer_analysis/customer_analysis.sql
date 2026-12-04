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
-- =====================================================
-- 03. CUSTOMER DEMOGRAPHIC ANALYSIS
-- Objective:
-- Analyze customer purchasing performance by age group
-- =====================================================

SELECT
    CASE
        WHEN u.age BETWEEN 18 AND 24 THEN '18-24'
        WHEN u.age BETWEEN 25 AND 34 THEN '25-34'
        WHEN u.age BETWEEN 35 AND 44 THEN '35-44'
        WHEN u.age BETWEEN 45 AND 54 THEN '45-54'
        WHEN u.age >= 55 THEN '55+'
        ELSE 'Other / Unknown'
    END AS kelompok_usia,

    COUNT(DISTINCT oi.user_id) AS total_pelanggan,
    COUNT(DISTINCT oi.order_id) AS total_transaksi,
    SUM(oi.sale_price) AS total_pendapatan,

    ROUND(
        SAFE_DIVIDE(
            SUM(oi.sale_price),
            COUNT(DISTINCT oi.user_id)
        ), 2
    ) AS avg_belanja_per_pelanggan,

    ROUND(
        SAFE_DIVIDE(
            SUM(oi.sale_price),
            SUM(SUM(oi.sale_price)) OVER ()
        ) * 100, 2
    ) AS kontribusi_pendapatan

FROM `bigquery-public-data.thelook_ecommerce.users` u
JOIN `bigquery-public-data.thelook_ecommerce.order_items` oi
    ON u.id = oi.user_id

WHERE oi.status = 'Complete'

GROUP BY kelompok_usia
ORDER BY total_pendapatan DESC;

ringkasan AS (
    SELECT
        kategori_pelanggan,
        COUNT(user_id) AS total_pelanggan,
        SUM(total_transaksi) AS total_transaksi
    FROM klasifikasi_pelanggan
    GROUP BY kategori_pelanggan
)

SELECT
    kategori_pelanggan,
    total_pelanggan,
    total_transaksi,

    ROUND(
        SAFE_DIVIDE(total_transaksi, total_pelanggan), 2
    ) AS avg_transaksi_per_pelanggan,

    ROUND(
        SAFE_DIVIDE(
            total_pelanggan,
            SUM(total_pelanggan) OVER ()
        ) * 100, 2
    ) AS kontribusi_pelanggan

FROM ringkasan
ORDER BY total_pelanggan DESC;
