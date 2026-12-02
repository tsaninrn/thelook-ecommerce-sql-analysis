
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

-- =====================================================
-- 02. Product Distribution by Department
-- =====================================================

WITH data_department AS (
  SELECT
    department,
    COUNT(id) AS jumlah_produk
  FROM `bigquery-public-data.thelook_ecommerce.products`
  GROUP BY department
),

total_produk AS (
  SELECT
    *,
    SUM(jumlah_produk) OVER() AS jumlah_seluruh_produk
  FROM data_department
)

SELECT
  department,
  jumlah_produk,
  SAFE_DIVIDE(jumlah_produk, jumlah_seluruh_produk) * 100
    AS persentase_produk
FROM total_produk
ORDER BY jumlah_produk DESC;

-- =====================================================
-- 03. Category Distribution by Department
-- =====================================================

SELECT
  department,
  category,
  COUNT(id) AS total_produk
FROM `bigquery-public-data.thelook_ecommerce.products`
GROUP BY
  department,
  category
ORDER BY
  department ASC,
  total_produk DESC;

-- =====================================================
-- 04. Product Pricing Analysis
-- =====================================================

SELECT
    category,
    ROUND(AVG(retail_price), 2) AS rata_rata_harga_jual,
    ROUND(AVG(cost), 2) AS rata_rata_biaya
FROM `bigquery-public-data.thelook_ecommerce.products`
GROUP BY category
ORDER BY rata_rata_harga_jual DESC;

-- =====================================================
-- 05. Product Price Difference
-- =====================================================

SELECT
    category,
    ROUND(AVG(retail_price), 2) AS rata_rata_harga_jual,
    ROUND(AVG(cost), 2) AS rata_rata_biaya,
    ROUND(AVG(retail_price - cost), 2) AS rata_rata_selisih
FROM `bigquery-public-data.thelook_ecommerce.products`
GROUP BY category
ORDER BY rata_rata_selisih DESC;
-- =====================================================
-- 06. Brand Distribution Analysis
-- =====================================================

WITH brand AS (
    SELECT
        brand,
        COUNT(id) AS jumlah_produk
    FROM `bigquery-public-data.thelook_ecommerce.products`
    GROUP BY brand
),

total AS (
    SELECT
        brand,
        jumlah_produk,
        SUM(jumlah_produk) OVER() AS jumlah_seluruh_produk
    FROM brand
)

SELECT
    brand,
    jumlah_produk,
    jumlah_seluruh_produk,
    ROUND(
        SAFE_DIVIDE(jumlah_produk, jumlah_seluruh_produk) * 100,
        2
    ) AS persentase_produk
FROM total
ORDER BY jumlah_produk DESC;
-- =====================================================
-- 07. Product Pricing & Margin Risk Analysis
-- =====================================================

SELECT
    category,
    COUNT(id) AS total_produk,
    COUNTIF(retail_price < cost) AS produk_di_bawah_biaya,
    ROUND(
        SAFE_DIVIDE(
            COUNTIF(retail_price < cost),
            COUNT(id)
        ) * 100,
        2
    ) AS persentase_produk_berisiko
FROM `bigquery-public-data.thelook_ecommerce.products`
GROUP BY category
ORDER BY produk_di_bawah_biaya DESC;



