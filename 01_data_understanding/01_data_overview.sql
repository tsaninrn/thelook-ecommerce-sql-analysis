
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


-- =====================================================
-- PROJECT : TheLook E-commerce Business Analysis
-- PHASE   : Data Understanding
-- QUERY   : Missing Values Analysis
-- PURPOSE : Identify NULL values in all table columns
-- =====================================================

WITH

-- 1. CHECK ORDER_ITEMS
order_items_check AS (
    SELECT
        COUNTIF(id IS NULL) AS id_null,
        COUNTIF(order_id IS NULL) AS order_id_null,
        COUNTIF(user_id IS NULL) AS user_id_null,
        COUNTIF(product_id IS NULL) AS product_id_null,
        COUNTIF(inventory_item_id IS NULL) AS inventory_item_id_null,
        COUNTIF(status IS NULL) AS status_null,
        COUNTIF(created_at IS NULL) AS created_at_null,
        COUNTIF(shipped_at IS NULL) AS shipped_at_null,
        COUNTIF(delivered_at IS NULL) AS delivered_at_null,
        COUNTIF(returned_at IS NULL) AS returned_at_null,
        COUNTIF(sale_price IS NULL) AS sale_price_null
    FROM `bigquery-public-data.thelook_ecommerce.order_items`
),

-- 2. CHECK ORDERS
orders_check AS (
    SELECT
        COUNTIF(order_id IS NULL) AS order_id_null,
        COUNTIF(user_id IS NULL) AS user_id_null,
        COUNTIF(status IS NULL) AS status_null,
        COUNTIF(gender IS NULL) AS gender_null,
        COUNTIF(created_at IS NULL) AS created_at_null,
        COUNTIF(returned_at IS NULL) AS returned_at_null,
        COUNTIF(shipped_at IS NULL) AS shipped_at_null,
        COUNTIF(delivered_at IS NULL) AS delivered_at_null,
        COUNTIF(num_of_item IS NULL) AS num_of_item_null
    FROM `bigquery-public-data.thelook_ecommerce.orders`
),

-- 3. CHECK PRODUCTS
products_check AS (
    SELECT
        COUNTIF(id IS NULL) AS id_null,
        COUNTIF(cost IS NULL) AS cost_null,
        COUNTIF(category IS NULL) AS category_null,
        COUNTIF(name IS NULL) AS name_null,
        COUNTIF(brand IS NULL) AS brand_null,
        COUNTIF(retail_price IS NULL) AS retail_price_null,
        COUNTIF(department IS NULL) AS department_null,
        COUNTIF(sku IS NULL) AS sku_null,
        COUNTIF(distribution_center_id IS NULL) AS distribution_center_id_null
    FROM `bigquery-public-data.thelook_ecommerce.products`
),

-- 4. CHECK USERS
users_check AS (
    SELECT
        COUNTIF(id IS NULL) AS id_null,
        COUNTIF(first_name IS NULL) AS first_name_null,
        COUNTIF(last_name IS NULL) AS last_name_null,
        COUNTIF(email IS NULL) AS email_null,
        COUNTIF(age IS NULL) AS age_null,
        COUNTIF(gender IS NULL) AS gender_null,
        COUNTIF(state IS NULL) AS state_null,
        COUNTIF(street_address IS NULL) AS street_address_null,
        COUNTIF(postal_code IS NULL) AS postal_code_null,
        COUNTIF(city IS NULL) AS city_null,
        COUNTIF(country IS NULL) AS country_null,
        COUNTIF(latitude IS NULL) AS latitude_null,
        COUNTIF(longitude IS NULL) AS longitude_null,
        COUNTIF(traffic_source IS NULL) AS traffic_source_null,
        COUNTIF(created_at IS NULL) AS created_at_null,
        COUNTIF(user_geom IS NULL) AS user_geom_null
    FROM `bigquery-public-data.thelook_ecommerce.users`
)

-- 5. COMBINE ALL RESULTS

SELECT
    'order_items' AS nama_tabel,
    kolom.nama_kolom,
    kolom.total_null
FROM order_items_check
CROSS JOIN UNNEST([
    STRUCT('id' AS nama_kolom, id_null AS total_null),
    STRUCT('order_id', order_id_null),
    STRUCT('user_id', user_id_null),
    STRUCT('product_id', product_id_null),
    STRUCT('inventory_item_id', inventory_item_id_null),
    STRUCT('status', status_null),
    STRUCT('created_at', created_at_null),
    STRUCT('shipped_at', shipped_at_null),
    STRUCT('delivered_at', delivered_at_null),
    STRUCT('returned_at', returned_at_null),
    STRUCT('sale_price', sale_price_null)
]) AS kolom

UNION ALL

SELECT
    'orders',
    kolom.nama_kolom,
    kolom.total_null
FROM orders_check
CROSS JOIN UNNEST([
    STRUCT('order_id' AS nama_kolom, order_id_null AS total_null),
    STRUCT('user_id', user_id_null),
    STRUCT('status', status_null),
    STRUCT('gender', gender_null),
    STRUCT('created_at', created_at_null),
    STRUCT('returned_at', returned_at_null),
    STRUCT('shipped_at', shipped_at_null),
    STRUCT('delivered_at', delivered_at_null),
    STRUCT('num_of_item', num_of_item_null)
]) AS kolom

UNION ALL

SELECT
    'products',
    kolom.nama_kolom,
    kolom.total_null
FROM products_check
CROSS JOIN UNNEST([
    STRUCT('id' AS nama_kolom, id_null AS total_null),
    STRUCT('cost', cost_null),
    STRUCT('category', category_null),
    STRUCT('name', name_null),
    STRUCT('brand', brand_null),
    STRUCT('retail_price', retail_price_null),
    STRUCT('department', department_null),
    STRUCT('sku', sku_null),
    STRUCT('distribution_center_id', distribution_center_id_null)
]) AS kolom

UNION ALL

SELECT
    'users',
    kolom.nama_kolom,
    kolom.total_null
FROM users_check
CROSS JOIN UNNEST([
    STRUCT('id' AS nama_kolom, id_null AS total_null),
    STRUCT('first_name', first_name_null),
    STRUCT('last_name', last_name_null),
    STRUCT('email', email_null),
    STRUCT('age', age_null),
    STRUCT('gender', gender_null),
    STRUCT('state', state_null),
    STRUCT('street_address', street_address_null),
    STRUCT('postal_code', postal_code_null),
    STRUCT('city', city_null),
    STRUCT('country', country_null),
    STRUCT('latitude', latitude_null),
    STRUCT('longitude', longitude_null),
    STRUCT('traffic_source', traffic_source_null),
    STRUCT('created_at', created_at_null),
    STRUCT('user_geom', user_geom_null)
]) AS kolom

ORDER BY nama_tabel, nama_kolom;

