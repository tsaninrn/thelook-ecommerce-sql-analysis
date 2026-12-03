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
-- =====================================================
-- 02. Sales Trend Analysis
-- =====================================================

WITH transaksi AS (
    SELECT
        DATE_TRUNC(DATE(o.created_at), MONTH) AS bulan,
        SUM(oi.sale_price) AS total_pendapatan,
        COUNT(DISTINCT oi.order_id) AS total_transaksi
    FROM `bigquery-public-data.thelook_ecommerce.order_items` oi
    JOIN `bigquery-public-data.thelook_ecommerce.orders` o
        ON oi.order_id = o.order_id
    WHERE oi.status = 'Complete'
    GROUP BY bulan
),

perubahan AS (
    SELECT
        *,
        LAG(total_pendapatan) OVER (
            ORDER BY bulan
        ) AS pendapatan_bulan_sebelumnya
    FROM transaksi
)

SELECT
    bulan,
    ROUND(total_pendapatan, 2) AS total_pendapatan,
    total_transaksi,
    ROUND(
        total_pendapatan - pendapatan_bulan_sebelumnya,
        2
    ) AS perubahan_pendapatan,
    ROUND(
        SAFE_DIVIDE(
            total_pendapatan - pendapatan_bulan_sebelumnya,
            pendapatan_bulan_sebelumnya
        ) * 100,
        2
    ) AS persentase_perubahan
FROM perubahan
ORDER BY bulan;
-- =====================================================
-- 03. Sales Performance by Category
-- =====================================================
SELECT p.category, 
  SUM(oi.sale_price) AS total_pendapatan,
  COUNT(oi.id) AS total_item_terjual,
  COUNT(DISTINCT oi.order_id) AS total_transaksi,
  ROUND(
  SAFE_DIVIDE(SUM(oi.sale_price),SUM(SUM(oi.sale_price)) OVER())* 100
  ,2) AS kontribusi_pendapatan
  
FROM bigquery-public-data.thelook_ecommerce.order_items oi
JOIN bigquery-public-data.thelook_ecommerce.products p
  ON oi.product_id = p.id
WHERE oi.status = "Complete"
GROUP BY p.category
-- =====================================================
-- 04. Sales Performance by Department
-- =====================================================
SELECT p.department, 
  SUM(oi.sale_price) AS total_pendapatan,
  COUNT(oi.id) as jumlah_item_terjual,
  COUNT(DISTINCT oi.order_id) AS jumlah_transaksi,
  AVG(oi.sale_price) AS rata_rata_harga_item,
  ROUND(
    SAFE_DIVIDE(SUM(oi.sale_price),SUM(SUM(oi.sale_price)) OVER())*100 ,2
  ) as kontribusi_pendapatan
FROM bigquery-public-data.thelook_ecommerce.order_items oi
JOIN bigquery-public-data.thelook_ecommerce.products p
  ON oi.product_id = p.id
WHERE oi.status = "Complete"
GROUP BY p.department
ORDER BY total_pendapatan DESC;
-- =====================================================
-- 05. Top Selling Products
-- =====================================================
SELECT p.id, p.name, p.category, p.brand,
  COUNT(oi.id) AS jumlah_item_terjual,
  SUM(oi.sale_price) AS total_pendapatan
FROM bigquery-public-data.thelook_ecommerce.order_items oi
JOIN bigquery-public-data.thelook_ecommerce.products p
  ON oi.product_id = p.id
WHERE oi.status = "Complete"
GROUP BY p.id, p.name, p.category, p.brand
ORDER BY jumlah_item_terjual DESC
LIMIT 10;
-- =====================================================
-- 06. Revenue Contribution by Product
-- =====================================================
SELECT p.id, p.name, p.category, p.brand, 
  SUM(oi.sale_price) AS jumlah_pendapatan,
  COUNT(oi.id) AS jumlah_item_terjual,
  ROUND(
  SAFE_DIVIDE(SUM(oi.sale_price),SUM(SUM(oi.sale_price)) OVER())*100,2
  )AS kontribusi_pendapatan
FROM bigquery-public-data.thelook_ecommerce.order_items oi
JOIN bigquery-public-data.thelook_ecommerce.products p
  ON oi.product_id = p.id
WHERE oi.status = "Complete"
GROUP BY p.id, p.name, p.category, p.brand
ORDER BY jumlah_pendapatan DESC
LIMIT 10;
-- =====================================================
-- 07. Sales Performance by Brand
-- =====================================================
SELECT p.brand,
  SUM(oi.sale_price) AS total_pendapatan,
  COUNT(oi.id) AS total_item_terjual,
  COUNT(DISTINCT oi.order_id) AS total_transaksi,
  ROUND(
    SAFE_DIVIDE(SUM(oi.sale_price),SUM(SUM(oi.sale_price)) OVER())*100,2
  ) AS kontribusi_pendapatan
FROM bigquery-public-data.thelook_ecommerce.order_items oi
JOIN bigquery-public-data.thelook_ecommerce.products p
  ON oi.product_id = p.id
WHERE oi.status = "Complete"
GROUP BY p.brand
ORDER BY total_pendapatan DESC
LIMIT 10;
