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
- # 02. Customer Geographic Analysis

## Objective

Analyze customer distribution and purchasing performance across countries to identify the largest markets and their contribution to total revenue.

## Business Questions

1. Which countries have the highest number of customers?
2. Which countries generate the highest revenue?
3. What is the average spending per customer in each country?
4. How much does each country contribute to total revenue?

## Tables Used

- `users`: `id`, `country`
- `order_items`: `user_id`, `order_id`, `sale_price`, `status`

## Data Rules

- Only transactions with `Complete` status are included.
- Customers are counted using distinct `user_id`.
- Transactions are counted using distinct `order_id`.
- Revenue is calculated using `SUM(sale_price)`.
- Average spending per customer = total revenue / total customers.
- Revenue contribution = country revenue / total revenue × 100%.

## Key Findings

- China has the largest customer base with **9,435 customers** and generates **928,894.18** in revenue, contributing **33.66%**.
- United States ranks second with **6,224 customers**, generating **620,873.88** in revenue or **22.50%**.
- Brasil ranks third with **3,942 customers** and contributes **13.82%** of total revenue.
- The top three countries contribute approximately **69.98%** of total revenue.
- Average spending per customer is relatively close among the countries with larger customer bases. South Korea has the highest average among these markets at **103.50**, while Brasil has **96.74**.
- Poland and Colombia have relatively small customer bases, so their average spending figures should be interpreted cautiously.

## Business Insights

Revenue is concentrated in three major markets: China, United States, and Brasil. These countries represent the primary customer markets and should receive attention in customer retention and marketing strategies.

Other countries may offer opportunities for expansion. However, decisions should consider customer volume and purchasing behavior rather than average spending alone.

## Conclusion

China is the largest market by both customer count and revenue contribution. The top three countries account for nearly 70% of total revenue, indicating that geographic market performance is concentrated in a small number of countries. # 03. Customer Demographic Analysis

## Objective

Analyze customer purchasing performance by age group to identify the largest customer segments and their revenue contribution.

## Business Questions

1. Which age group has the most customers?
2. Which age group generates the highest revenue?
3. What is the average spending per customer in each age group?
4. How much does each age group contribute to total revenue?

## Tables Used

- `users`: `id`, `age`
- `order_items`: `user_id`, `order_id`, `sale_price`, `status`

## Age Group Classification

- 18–24
- 25–34
- 35–44
- 45–54
- 55+
- Other / Unknown

## Data Rules

- Only transactions with `Complete` status are included.
- Customers are counted using distinct `user_id`.
- Transactions are counted using distinct `order_id`.
- Revenue is calculated using `SUM(sale_price)`.
- Average spending per customer = total revenue / total customers.
- Revenue contribution = age group revenue / total revenue × 100%.

## Key Findings

- The 55+ age group has the largest customer base with **7,549 customers** and generates **753,800.70** in revenue, contributing **27.32%**.
- # 04. Customer Purchase Behavior Analysis

## Objective

Analyze customer purchase frequency to identify one-time and repeat customers and understand customer purchasing behavior.

## Business Questions

1. How many customers make only one purchase?
2. How many customers make repeat purchases?
3. What is the average number of transactions per customer in each group?
4. What percentage of customers belong to each group?

## Tables Used

- `order_items`: `user_id`, `order_id`, `status`

## Customer Classification

- **One-Time:** Customers with exactly one completed transaction.
- **Repeat:** Customers with more than one completed transaction.

## Data Rules

- Only transactions with `Complete` status are included.
- Transactions are counted using distinct `order_id`.
- Each customer is counted once.
- Average transactions per customer = total transactions / total customers.
- Customer contribution = customers in each category / total customers × 100%.

## Key Findings

- One-Time customers account for **24,385 customers (87.81%)**.
- Repeat customers account for **3,386 customers (12.19%)**.
- One-Time customers generate **24,385 transactions**.
- Repeat customers generate **7,144 transactions**, with an average of **2.11 transactions per customer**.
- Repeat customers represent approximately **22.66% of all completed transactions**, despite accounting for only 12.19% of customers.

## Business Insights

The high proportion of One-Time customers indicates an opportunity to improve customer retention and encourage repeat purchases.

Potential strategies include loyalty programs, post-purchase promotions, personalized product recommendations, and reactivation campaigns.

## Conclusion

Most customers make only one completed purchase. Increasing the proportion of repeat customers could help improve transaction frequency and strengthen long-term customer relationships.
- The 35–44 age group generates **468,624.27** in revenue, contributing **16.98%**.
- The 25–34 age group contributes **16.85%**, slightly below the 35–44 group.
- The 18–24 age group has the smallest customer base among the defined age groups, with **3,305 customers**.
- Average spending per customer is relatively similar across age groups, ranging from **97.58 to 100.87**.
- The Other / Unknown group contributes
