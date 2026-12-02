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

## 04. Product Pricing Analysis

### Objective
Analyze the average retail price and product cost across different product categories.

### Key Findings

**Highest Average Retail Price**

| Category | Average Retail Price | Average Cost |
|---|---:|---:|
| Outerwear & Coats | 146.02 | 64.98 |
| Suits & Sport Coats | 126.56 | 50.80 |
| Suits | 116.16 | 70.18 |
| Jeans | 97.85 | 52.41 |
| Blazers & Jackets | 92.60 | 35.11 |

**Lowest Average Retail Price**

| Category | Average Retail Price | Average Cost |
|---|---:|---:|
| Socks & Hosiery | 16.76 | 6.74 |
| Socks | 20.42 | 12.32 |
| Leggings | 27.15 | 16.28 |
| Underwear | 27.16 | 12.77 |
| Intimates | 33.71 | 17.92 |

### Business Insights
- Outerwear & Coats has the highest average retail price at 146.02.
- Socks & Hosiery has the lowest average retail price at 16.76.
- Suits has the highest average product cost at 70.18.
- Categories with higher retail prices do not necessarily generate higher revenue or profit.
- The difference between retail price and cost provides an initial view of potential product margin, but actual profitability requires sales and transaction analysis.

### Analysis Limitation
This analysis uses average product-level retail prices and costs. It does not account for sales volume, discounts, returns, or actual transaction revenue.

## 05. Product Price Difference

### Objective
Calculate the average difference between retail price and product cost for each category.

### Key Findings

**Highest Average Price Difference**

| Category | Average Retail Price | Average Cost | Average Difference |
|---|---:|---:|---:|
| Outerwear & Coats | 146.02 | 64.98 | 81.04 |
| Suits & Sport Coats | 126.56 | 50.80 | 75.76 |
| Blazers & Jackets | 92.60 | 35.11 | 57.48 |
| Dresses | 84.20 | 37.93 | 46.27 |
| Suits | 116.16 | 70.18 | 45.98 |

**Lowest Average Price Difference**

| Category | Average Retail Price | Average Cost | Average Difference |
|---|---:|---:|---:|
| Socks | 20.42 | 12.32 | 8.10 |
| Socks & Hosiery | 16.76 | 6.74 | 10.02 |
| Leggings | 27.15 | 16.28 | 10.87 |
| Underwear | 27.16 | 12.77 | 14.38 |
| Intimates | 33.71 | 17.92 | 15.78 |

### Business Insights
- Outerwear & Coats has the largest average price difference at 81.04.
- Suits & Sport Coats ranks second with an average difference of 75.76.
- Socks has the smallest average price difference at 8.10.
- A high retail price does not always result in the largest price difference.
- Categories with larger price differences may deserve further analysis to understand their contribution to overall profitability.

### Analysis Limitation
The price difference is calculated as retail price minus product cost. It represents a product-level price spread, not actual realized profit. It does not account for discounts, sales volume, returns, or operational expenses.

## 06. Brand Distribution Analysis

### Objective

Analyze the distribution of products across different brands to understand how the product catalog is distributed by brand.

### Business Questions

1. How many products are available for each brand?
2. Which brands have the largest and smallest product counts?
3. What percentage of the total product catalog does each brand represent?

### Key Findings

- The dataset contains **29,120 products**.
- There are **2,757 brand entries** in the analysis.
- The five brands with the largest product counts are:

| Brand | Number of Products | Percentage |
|---|---:|---:|
| Allegra K | 1,034 | 3.55% |
| Calvin Klein | 497 | 1.71% |
| Carhartt | 388 | 1.33% |
| Hanes | 308 | 1.06% |
| Volcom | 292 | 1.00% |

### Business Insights

- Allegra K has the largest product catalog, with 1,034 products.
- Its product count is more than twice that of Calvin Klein, which has 497 products.
- Despite ranking first, Allegra K represents only 3.55% of the total product catalog.
- Product distribution is spread across many brands rather than being dominated by a single brand.

### Business Recommendations

- Review product performance by brand to identify which brands contribute most to sales and revenue.
- Evaluate whether brands with large product catalogs also generate strong sales.
- Use brand-level performance to support future merchandising and inventory decisions.

### Conclusion

The product catalog contains a wide variety of brands, with no single brand dominating the overall product distribution. However, product quantity alone does not indicate brand performance. Further sales and revenue analysis is needed to identify the most valuable brands.

## 07. Product Pricing & Margin Risk Analysis

### Objective

Identify products with retail prices lower than their product costs to detect potential pricing risks across product categories.

### Business Questions

1. How many products have retail prices lower than their costs?
2. Which categories have the highest number of potentially risky products?
3. What percentage of products in each category have retail prices below costs?

### Key Findings

- The analysis covers **29,120 products** across **26 categories**.
- No products were found with retail prices lower than their product costs.
- All 26 categories recorded zero products below cost.
- The percentage of potentially risky products is **0% across all categories**.

### Business Insights

- Based on the catalog pricing data, all products have retail prices equal to or higher than their recorded costs.
- No potential below-cost pricing cases were identified in any product category.
- The findings indicate no apparent pricing risk under the specific condition examined.

### Business Recommendations

- Continue monitoring retail prices and product costs to identify potential pricing discrepancies.
- Evaluate actual sales transactions, discounts, shipping expenses, and operational costs to obtain a more complete profitability assessment.
- Conduct further margin analysis to identify categories and products with stronger financial contributions.

### Conclusion

The analysis found no products with retail prices lower than their recorded costs across all 26 categories. Although this indicates no apparent below-cost pricing risk in the product catalog, further analysis is required to evaluate actual profitability.
