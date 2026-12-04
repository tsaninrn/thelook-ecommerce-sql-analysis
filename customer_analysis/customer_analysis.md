# 01. Customer Overview

## Objective

Understand the overall customer base and purchasing activity of customers who have completed transactions.

## Business Questions

1. How many unique customers have completed purchases?
2. How many completed transactions were recorded?
3. How many items were sold?
4. What was the total revenue generated?
5. What are the average transactions and spending per customer?

## Data Sources

- `order_items`
- `users`

## Methodology

- Only include transactions with `status = 'Complete'`.
- Count unique customers using `COUNT(DISTINCT user_id)`.
- Count unique transactions using `COUNT(DISTINCT order_id)`.
- Calculate total items using `COUNT(id)`.
- Calculate revenue using `SUM(sale_price)`.
- Calculate average transactions and spending per customer using `SAFE_DIVIDE()`.

## Key Findings

| Metric | Result |
|---|---:|
| Total Customers | 27,771 |
| Total Transactions | 31,529 |
| Total Items Sold | 45,813 |
| Total Revenue | 2,759,640.60 |
| Average Transactions per Customer | 1.14 |
| Average Spending per Customer | 99.37 |

## Business Insights

1. **Customer Base:** A total of 27,771 unique customers made purchases with Complete status.
2. **Transaction Activity:** These customers generated 31,529 completed transactions, averaging approximately 1.14 transactions per customer.
3. **Sales Contribution:** A total of 45,813 items were sold, generating 2,759,640.60 in revenue.
4. **Customer Spending:** Average spending per customer was 99.37.

## Conclusion

The business recorded 27,771 purchasing customers with an average of 1.14 transactions per customer. This indicates that transaction volume is only slightly higher than the customer count.

Further analysis is needed to identify the proportion of repeat customers, understand purchasing frequency, and determine which customers contribute the most revenue.

## Business Recommendations

- Analyze one-time and repeat customers to understand customer retention.
- Identify high-value customers based on their purchasing activity.
- Develop customer retention strategies to encourage repeat purchases.
