# Sales Analysis

## 01. Sales Performance Overview

### Objective

Evaluate the overall sales performance of TheLook E-commerce using completed transactions.

### Business Questions

1. What is the total revenue generated from completed transactions?
2. How many transactions were successfully completed?
3. How many items were sold?
4. What is the average order value (AOV)?

### Data Source

- `bigquery-public-data.thelook_ecommerce.order_items`

### Key Findings

| Metric | Result |
|---|---:|
| Total Revenue | 2,717,020.12 |
| Total Transactions | 31,546 |
| Total Items Sold | 45,774 |
| Average Order Value (AOV) | 86.13 |

Only records with `status = 'Complete'` were included in this analysis.

### Business Insights

- Completed transactions generated total revenue of 2,717,020.12.
- A total of 31,546 transactions were successfully completed.
- The total number of items sold reached 45,774.
- The average order value was 86.13.
- The average number of items per transaction was approximately 1.45, indicating that some transactions contained multiple items.

### Business Recommendations

- Monitor AOV to evaluate changes in average customer spending per transaction.
- Explore opportunities to increase items per transaction through product bundling and cross-selling.
- Use this overview as a baseline for further analysis of sales trends, categories, products, and brands.

### Conclusion

TheLook E-commerce recorded 31,546 completed transactions, generating total revenue of 2,717,020.12 from 45,774 items sold. The average order value was 86.13. These metrics provide a baseline for evaluating sales performance in the following analyses.

---

## 02. Sales Trend Analysis

### Objective

Analyze monthly sales performance to understand revenue and transaction trends over time.

### Business Questions

1. How does monthly revenue change over time?
2. How does the number of transactions change each month?
3. Which month generates the highest revenue?
4. How much does revenue increase or decrease compared to the previous month?

### Data Source

- `bigquery-public-data.thelook_ecommerce.order_items`
- `bigquery-public-data.thelook_ecommerce.orders`

Only completed order items (`status = 'Complete'`) were included. The transaction date was taken from `orders.created_at`.

### Key Findings

- The analysis covers monthly sales data from January 2019 through December 2026.
- November 2026 recorded the highest monthly revenue at **159,858.35**, with **1,862 transactions**.
- November 2026 also recorded the largest month-over-month revenue increase, amounting to **44,859.08** or **39.01%**.
- February 2019 recorded the highest percentage increase at **303.18%**, although the previous month's revenue was very small.
- December 2026 recorded a revenue decrease of **60.75%** compared with November 2026.

### Business Insights

- Monthly revenue and transaction volume show a general upward trend over the analyzed period.
- The increase in transaction volume appears to accompany the growth in revenue.
- Monthly sales performance fluctuates, with several periods experiencing revenue declines.
- December 2026 should be treated cautiously because the month is still in progress, so its revenue is not directly comparable with completed months.
- Large percentage changes in early 2019 should be interpreted in the context of the relatively small initial revenue base.

### Business Recommendations

- Compare the same months across different years to identify seasonal sales patterns.
- Investigate the factors contributing to the significant revenue increase in November 2026.
- Use complete monthly periods when evaluating month-over-month performance.
- Conduct category and product-level analysis to identify the sources of revenue growth.
- # 03. Sales Performance by Category

## Objective

Analyze sales performance across product categories to identify which categories generate the highest revenue, sell the most items, and contribute most significantly to overall revenue.

## Business Questions

1. Which product categories generate the highest revenue?
2. Which categories have the highest number of items sold?
3. How much does each category contribute to total revenue?
4. Does the category with the highest sales volume also generate the highest revenue?

## Methodology

- Joined `order_items` and `products` using `product_id` and `id`.
- Filtered transactions with `Complete` status.
- Calculated total revenue using `SUM(sale_price)`.
- Counted items sold using `COUNT(id)`.
- Counted unique transactions using `COUNT(DISTINCT order_id)`.
- Calculated revenue contribution as the percentage of category revenue against total revenue.

## Key Findings

- **Outerwear & Coats** generated the highest revenue at 343,314.53, contributing 12.72% of total revenue.
- **Jeans** ranked second with revenue of 318,366.80, contributing 11.79%.
- **Sweaters** generated 208,216.46 in revenue, contributing 7.71%.
- **Jeans** recorded the highest sales volume with 3,254 items sold.
- **Clothing Sets** generated the lowest revenue at 5,356.53, contributing only 0.20%.

## Business Insights

- Outerwear & Coats is the leading category in revenue, making it an important category to monitor when evaluating sales performance.
- Jeans demonstrates strong sales volume and revenue, indicating substantial customer demand.
- The category with the highest number of items sold is not necessarily the category generating the highest revenue. This suggests differences in average selling prices across categories.
- Clothing Sets has a relatively small contribution to total revenue and may require further investigation into product demand and assortment.

## Business Recommendations

- Maintain product availability in high-revenue categories, particularly Outerwear & Coats and Jeans.
- Evaluate pricing and promotional strategies across categories to understand differences between sales volume and revenue.
- Investigate low-revenue categories to determine whether the issue is low demand, limited product assortment, or pricing.

## Conclusion

Sales performance varies considerably across product categories. Outerwear & Coats contributes the largest share of revenue, while Jeans leads in the number of items sold. These findings can help management prioritize inventory planning, product assortment, and category-specific sales strategies.

**Note:** Revenue values are reported in the dataset's original currency unit. This analysis uses completed item sales and does not represent net profit.

### Conclusion

The monthly sales trend indicates substantial long-term growth in revenue and transaction volume between 2019 and 2026, despite monthly fluctuations. November 2026 recorded the highest revenue in the analyzed results. Further analysis is needed to understand which product categories and products contribute most to this growth.
# 04. Sales Performance by Department

## Objective

Compare sales performance between Men and Women departments to identify differences in revenue, sales volume, transaction count, and average selling price.

## Business Questions

1. Which department generates the highest revenue?
2. Which department has the highest number of items sold?
3. What is each department's contribution to total revenue?
4. Does the department with more transactions also generate higher revenue?

## Methodology

- Joined `order_items` and `products` using `product_id` and `id`.
- Filtered transactions with `Complete` status.
- Calculated total revenue using `SUM(sale_price)`.
- Counted items sold using `COUNT(id)`.
- Counted unique transactions using `COUNT(DISTINCT order_id)`.
- Calculated average selling price using `AVG(sale_price)`.
- Calculated revenue contribution as a percentage of total revenue.

## Key Findings

- **Men** generated the highest revenue at 1,446,328.60, contributing 53.58% of total revenue.
- **Women** generated 1,253,084.93, contributing 46.42%.
- Men recorded 22,763 items sold, while Women recorded 22,652.
- Women had slightly more transactions (15,776) than Men (15,722).
- Men had a higher average selling price per item (63.54) compared to Women (55.32).

## Business Insights

- Men contributes a larger share of total revenue despite having almost the same sales volume as Women.
- Women records slightly more transactions, but its total revenue remains lower.
- The difference in average selling price may help explain why Men generates more revenue despite having fewer transactions.
- Sales volume and transaction count alone do not determine total revenue; average selling price also plays an important role.

## Business Recommendations

- Maintain product availability in the Men department due to its higher revenue contribution.
- Evaluate pricing and product assortment in the Women department to identify opportunities to improve average selling price.
- Investigate category-level performance within each department to identify products that contribute most to revenue.

## Conclusion

Men generates a larger share of total revenue than Women, although both departments have nearly equal sales volume. Women records slightly more transactions, while Men has a higher average selling price per item. These findings can support department-level pricing, inventory, and marketing strategies.

**Note:** Revenue values are reported in the dataset's original currency unit. This analysis uses completed item sales and does not represent net profit.
# 05. Top Selling Products

## Objective

Identify the top 10 best-selling products based on the number of items sold to understand which products have the highest sales volume.

## Business Questions

1. Which products have the highest number of items sold?
2. How many items were sold for each product?
3. How much revenue did each product generate?
4. Do the best-selling products also generate the highest revenue?

## Methodology

- Joined `order_items` and `products` using `product_id` and `id`.
- Filtered transactions with `Complete` status.
- Counted sold items using `COUNT(oi.id)`.
- Calculated product revenue using `SUM(oi.sale_price)`.
- Grouped results by product ID, name, category, and brand.
- Sorted by the number of items sold in descending order.
- Limited the results to the top 10 products.

## Key Findings

- Two products recorded the highest sales volume, with 9 items sold each:
  - Men's Polo by Ralph Lauren Hooded Sweat Jacket Hoodie Light Blue Heather.
  - New Lady's Faux Leather Leggings L0613.
- The other eight products each recorded 8 items sold.
- **Hanro Men's Plaza Robe** generated the highest revenue among the top 10 products, reaching 2,240.00 despite selling 8 items.
- New Lady's Faux Leather Leggings generated 170.73 in revenue from 9 items sold.

## Business Insights

- Products with the highest sales volume do not necessarily generate the highest revenue.
- Differences in selling prices contribute to differences in product revenue.
- Hanro Men's Plaza Robe demonstrates that a product with fewer units sold can still generate higher revenue.
- Sales volume and revenue should be evaluated together when identifying important products.

## Business Recommendations

- Monitor stock availability for products with consistently high sales volume.
- Evaluate product pricing and revenue contribution alongside sales quantity.
- Use both sales volume and revenue to determine product priorities rather than relying on sales quantity alone.

## Conclusion

The top-selling product analysis identifies products with the highest sales volume. However, the results show that sales quantity alone does not determine revenue performance. Combining sales volume and revenue provides a more complete basis for inventory and merchandising decisions.

**Note:** Revenue values are reported in the dataset's original currency unit. This analysis uses completed item sales and does not represent net profit. Products with tied sales quantities may have different positions depending on the sorting criteria.
# 06. Revenue Contribution by Product

## Objective

Identify products that generate the highest revenue and measure their contribution to overall sales revenue.

## Business Questions

1. Which products generate the highest revenue?
2. How much revenue does each product generate?
3. What percentage does each product contribute to total revenue?
4. Do products with the highest revenue also have the highest sales volume?

## Methodology

- Joined `order_items` and `products` using `product_id` and `id`.
- Filtered transactions with `Complete` status.
- Calculated total product revenue using `SUM(sale_price)`.
- Counted sold items using `COUNT(oi.id)`.
- Calculated revenue contribution using the product's revenue divided by total revenue across all products.
- Sorted products by total revenue in descending order.
- Limited the results to the top 10 products.

## Key Findings

- **Canada Goose Men's The Chateau Jacket** ranked first, generating 5,705.00 in revenue from 7 items sold, contributing 0.21% of total revenue.
- **The North Face Women's S-XL Oso Jacket** ranked second, generating 3,612.00 from 4 items sold, contributing 0.13%.
- Two The North Face Nuptse 2 Jacket products each generated 2,709.00 in revenue.
- **Hanro Men's Plaza Robe** generated 2,240.00 from 8 items sold, contributing 0.08%.

## Business Insights

- Products with the highest revenue are not necessarily those with the highest sales volume.
- Canada Goose Men's The Chateau Jacket generated the highest revenue despite selling fewer items than some products in the Top Selling Products analysis.
- Higher-priced products can contribute significantly to revenue even with relatively low sales volume.
- The top 10 products individually contribute relatively small percentages of overall revenue, indicating that revenue is distributed across a broader product assortment.

## Business Recommendations

- Monitor inventory availability for high-revenue products to avoid losing potential sales.
- Evaluate premium products as potential priorities for targeted marketing strategies.
- Assess product performance using both revenue contribution and sales volume.
- Avoid relying solely on sales quantity when determining product priorities.

## Conclusion

The analysis identifies Canada Goose Men's The Chateau Jacket as the highest-revenue product among the top 10. The findings demonstrate that revenue performance depends not only on sales volume but also on product selling prices. Combining revenue contribution and sales volume provides a more comprehensive basis for product management and merchandising decisions.

**Note:** Revenue values are reported in the dataset's original currency unit. Contribution percentages are calculated against total revenue from all completed product sales, not just the top 10 products. This analysis does not represent net profit.
# 07. Sales Performance by Brand

## Objective

Analyze sales performance across product brands to identify which brands generate the highest revenue, sales volume, and contribution to overall revenue.

## Business Questions

1. Which brands generate the highest revenue?
2. Which brands have the highest number of items sold?
3. What percentage does each brand contribute to total revenue?
4. Do brands with the highest sales volume also generate the highest revenue?

## Methodology

- Joined `order_items` and `products` using `product_id` and `id`.
- Filtered transactions with `Complete` status.
- Calculated total revenue using `SUM(sale_price)`.
- Counted items sold using `COUNT(oi.id)`.
- Counted unique transactions using `COUNT(DISTINCT oi.order_id)`.
- Calculated revenue contribution against total revenue across all brands.
- Sorted brands by total revenue in descending order.
- Limited the results to the top 10 brands.

## Key Findings

- **Diesel** ranked first, generating 53,452.06 in revenue and contributing 1.98% of total revenue.
- **Calvin Klein** ranked second, generating 48,735.96 and recording the highest sales volume among the top 10 brands, with 780 items sold.
- **Carhartt** ranked third, generating 45,861.50 from 670 items sold.
- **7 For All Mankind** and **True Religion** generated similar revenue, at 42,253.83 and 42,151.14 respectively.
- The top 10 brands collectively contributed approximately 15.76% of total revenue.

## Business Insights

- Diesel generates the highest revenue despite having fewer items sold than Calvin Klein and Carhartt.
- Calvin Klein leads in sales volume among the top 10 brands, but does not generate the highest revenue.
- Differences in average selling prices help explain the variation between sales volume and revenue.
- The relatively small combined contribution of the top 10 brands indicates that revenue is spread across a broader range of brands.

## Business Recommendations

- Maintain product availability for brands with strong revenue performance, particularly Diesel, Calvin Klein, and Carhartt.
- Evaluate both sales volume and revenue when prioritizing brands.
- Investigate brands with high sales volume but relatively lower revenue to identify pricing or product assortment opportunities.
- Review brand performance periodically to support purchasing and merchandising decisions.

## Conclusion

Diesel generates the highest revenue among the top 10 brands, while Calvin Klein records the highest number of items sold. This demonstrates that sales volume and revenue are different performance indicators. Evaluating both metrics provides a stronger basis for brand management and merchandising strategies.

**Note:** Revenue values are reported in the dataset's original currency unit. Revenue contribution is calculated against total completed sales across all brands, including products with NULL brand values. This analysis does not represent net profit.
