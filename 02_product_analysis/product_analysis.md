# Product Analysis

# 01. Product Distribution by Category

## Objective

Analyze the distribution of products across different categories in the TheLook E-commerce product catalog.

The analysis aims to identify categories with the highest and lowest number of products and measure each category's contribution to the overall product catalog.

## Dataset

Table: `bigquery-public-data.thelook_ecommerce.products`

Columns:
- `id`
- `category`

## Analysis Method

- `COUNT(DISTINCT id)` to calculate the number of unique products in each category.
- `SUM() OVER()` to calculate the total number of products across all categories.
- `SAFE_DIVIDE()` to calculate each category's percentage contribution.

Formula:

Percentage Contribution = (Products in Category / Total Products) × 100

## Key Findings

- Total products analyzed: 29,120.
- Total categories identified: 26.
- Intimates has the largest product catalog, with 2,363 products (8.11%).
- Clothing Sets has the smallest product catalog, with 37 products (0.13%).
- Product distribution is spread across multiple categories.

## Business Insights

1. **Largest product category:** Intimates represents the largest category in the catalog, contributing approximately 8.11% of all products.

2. **Smallest product category:** Clothing Sets has only 37 products, representing approximately 0.13% of the catalog.

3. **Catalog distribution:** No single category accounts for a dominant share of the entire catalog. Products are distributed across 26 categories.

4. **Product assortment opportunity:** Categories with relatively small catalogs may warrant further investigation to understand whether their limited assortment is intentional or represents an opportunity for catalog expansion.

## Business Recommendations

- Evaluate sales performance in the Intimates category to determine whether its large assortment translates into strong sales.
- Investigate the Clothing Sets category to understand its limited product assortment.
- Compare product counts with transaction volume and revenue before making decisions about product expansion or reduction.

## Conclusion

The analysis identified 29,120 products across 26 categories.

Intimates has the largest product assortment, while Clothing Sets has the smallest.

However, product quantity alone does not indicate customer demand or business performance. Further analysis of sales, revenue, and product profitability is needed to evaluate category performance.

## Next Analysis

Analyze product distribution by department and compare the product assortment between Men and Women.
