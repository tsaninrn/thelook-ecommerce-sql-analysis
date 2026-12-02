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

# 02. Product Distribution by Department

## Objective

Analyze the distribution of products across the two departments, Men and Women, to understand the composition of the product catalog.

## Dataset

Table: `bigquery-public-data.thelook_ecommerce.products`

Columns:
- `id`
- `department`

## Analysis Method

- `COUNT(id)` to calculate the number of products in each department.
- `SUM() OVER()` to calculate the total number of products.
- `SAFE_DIVIDE()` to calculate the percentage contribution of each department.

## Query Results

| Department | Total Products | Percentage |
|---|---:|---:|
| Women | 15,989 | 54.91% |
| Men | 13,131 | 45.09% |
| **Total** | **29,120** | **100%** |

## Key Findings

- Women contains 15,989 products, representing 54.91% of the catalog.
- Men contains 13,131 products, representing 45.09% of the catalog.
- Women has 2,858 more products than Men.
- The product catalog is relatively balanced between the two departments, although Women has a larger assortment.

## Business Insights

1. **Women department dominance:** Women represents the larger share of the product catalog, accounting for approximately 54.91% of all products.

2. **Men department representation:** Men accounts for 45.09% of the catalog, showing that it also has a substantial product assortment.

3. **Catalog balance:** The difference of 2,858 products indicates a moderate assortment gap between the two departments.

4. **Business opportunity:** Management can compare department-level product counts with sales volume and revenue to determine whether the current assortment reflects actual customer demand.

## Business Recommendations

- Evaluate sales performance in both departments before making assortment expansion decisions.
- Identify categories with high demand but relatively limited product availability.
- Monitor inventory and product performance to optimize the product assortment.

## Conclusion

The analysis shows that Women has a larger product assortment than Men, with 54.91% compared to 45.09%.

However, product quantity alone cannot determine which department performs better commercially. Further sales and revenue analysis is required.

## Next Analysis

Analyze product category distribution within each department to identify which categories contribute most to the Men and Women product catalogs.
