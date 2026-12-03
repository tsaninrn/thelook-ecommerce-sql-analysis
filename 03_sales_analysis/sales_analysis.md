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
