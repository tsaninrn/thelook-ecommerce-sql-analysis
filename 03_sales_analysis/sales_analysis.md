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

### Conclusion

The monthly sales trend indicates substantial long-term growth in revenue and transaction volume between 2019 and 2026, despite monthly fluctuations. November 2026 recorded the highest revenue in the analyzed results. Further analysis is needed to understand which product categories and products contribute most to this growth.
