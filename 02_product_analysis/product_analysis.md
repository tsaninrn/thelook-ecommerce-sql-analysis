# Product Analysis

# 01. Product Distribution by Category

## Objective

Analyze the distribution of products across different categories in the TheLook E-commerce product catalog.

## Dataset

Table: `bigquery-public-data.thelook_ecommerce.products`

Columns:
- `id`
- `category`

## Analysis Method

- `COUNT(DISTINCT id)` to calculate unique products in each category.
- `SUM() OVER()` to calculate the total number of products.
- `SAFE_DIVIDE()` to calculate percentage contribution.

## Key Findings

- Total products: 29,120.
- Total categories: 26.
- Intimates has the largest catalog, with 2,363 products (8.11%).
- Clothing Sets has the smallest catalog, with 37 products (0.13%).

## Business Insights

Intimates represents the largest product category, while Clothing Sets has the smallest assortment.

Product distribution is spread across multiple categories, with no single category dominating the entire catalog.

However, a large product assortment does not necessarily indicate strong customer demand or sales performance.

## Conclusion

The product catalog contains 29,120 products across 26 categories. Further transaction analysis is needed to evaluate actual category performance.

---

# 02. Product Distribution by Department

## Objective

Analyze the distribution of products between the Men and Women departments.

## Dataset

Table: `bigquery-public-data.thelook_ecommerce.products`

Columns:
- `id`
- `department`

## Query Results

| Department | Total Products | Percentage |
|---|---:|---:|
| Women | 15,989 | 54.91% |
| Men | 13,131 | 45.09% |
| **Total** | **29,120** | **100%** |

## Key Findings

- Women contains 15,989 products (54.91%).
- Men contains 13,131 products (45.09%).
- Women has 2,858 more products than Men.

## Business Insights

Women has a larger product assortment than Men. However, both departments represent substantial portions of the catalog.

The difference in product quantity does not necessarily mean Women generates higher sales or revenue.

## Business Recommendations

Compare product assortment with sales volume and revenue to determine whether the current catalog distribution reflects actual customer demand.

## Conclusion

Women represents 54.91% of the catalog, while Men represents 45.09%. Further sales analysis is required to evaluate commercial performance.

---

# 03. Category Distribution by Department

## Objective

Analyze product distribution based on the combination of department and category to understand the differences in product assortment between Men and Women.

## Dataset

Table: `bigquery-public-data.thelook_ecommerce.products`

Columns:
- `id`
- `department`
- `category`

## Analysis Method

- `COUNT(id)` to calculate the number of products.
- `GROUP BY department, category` to group products by department and category.
- `ORDER BY` to sort departments and product counts.

## Query Results

| Department | Category | Total Products |
|---|---|---:|
| Men | Jeans | 1,117 |
| Men | Underwear | 1,088 |
| Men | Tops & Tees | 1,084 |
| Men | Pants | 1,041 |
| Men | Sweaters | 999 |
| Men | Fashion Hoodies & Sweatshirts | 971 |
| Men | Sleep & Lounge | 941 |
| Men | Shorts | 939 |
| Men | Swim | 906 |
| Men | Socks | 905 |
| Men | Outerwear & Coats | 828 |
| Men | Accessories | 820 |
| Men | Active | 753 |
| Men | Suits & Sport Coats | 739 |
| Women | Intimates | 2,363 |
| Women | Dresses | 955 |
| Women | Maternity | 898 |
| Women | Fashion Hoodies & Sweatshirts | 895 |
| Women | Swim | 892 |
| Women | Jeans | 882 |
| Women | Sleep & Lounge | 830 |
| Women | Shorts | 826 |
| Women | Tops & Tees | 784 |
| Women | Plus | 758 |
| Women | Accessories | 739 |
| Women | Sweaters | 738 |
| Women | Active | 679 |
| Women | Socks & Hosiery | 666 |
| Women | Pants & Capris | 613 |
| Women | Outerwear & Coats | 592 |
| Women | Leggings | 564 |
| Women | Blazers & Jackets | 561 |
| Women | Skirts | 367 |
| Women | Suits | 188 |
| Women | Jumpsuits & Rompers | 162 |
| Women | Clothing Sets | 37 |

## Key Findings

- The Men department contains 14 category combinations.
- The Women department contains 22 category combinations.
- Jeans is the largest category in Men, with 1,117 products.
- Intimates is the largest category in Women, with 2,363 products.
- Underwear and Tops & Tees are also among the largest Men categories.
- Dresses and Maternity are among the largest Women categories.

## Business Insights

1. **Men category distribution:** Jeans, Underwear, and Tops & Tees have relatively similar product counts, suggesting a more evenly distributed assortment among the leading categories.

2. **Women category concentration:** Intimates has a significantly larger assortment than other Women categories, with 2,363 products compared with 955 Dresses products.

3. **Department assortment differences:** The two departments have different category compositions. Some category names appear in only one department, such as Intimates in Women and Suits & Sport Coats in Men.

4. **Assortment evaluation:** These differences provide a starting point for investigating whether each department's product assortment is aligned with customer demand.

## Business Recommendations

- Evaluate the sales performance of leading categories in each department.
- Investigate why Intimates has a substantially larger assortment than other Women categories.
- Compare product availability with transaction volume before changing the assortment.
- Consider analyzing category-level revenue and profit to identify commercially important categories.

## Conclusion

The analysis shows that Men and Women have different product category compositions.

Jeans is the largest category in Men, while Intimates is the largest category in Women.

These findings describe the structure of the product catalog but do not yet measure actual sales performance.

## Next Analysis

Analyze product retail prices and costs to understand the pricing structure and potential profitability across product categories.
