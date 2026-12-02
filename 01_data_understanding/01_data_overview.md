# 01. Data Overview

## Objective
Identify the total number of records available in the four main tables used for TheLook E-commerce analysis.

## Query Results

| Table Name | Total Records |
|---|---:|
| order_items | 181,850 |
| orders | 125,626 |
| products | 29,120 |
| users | 100,000 |
| **Total** | **436,596** |

## Business Insights

1. The `order_items` table contains the highest number of records, with 181,850 rows.
2. The `orders` table contains 125,626 records, while the `users` table contains 100,000 records.
3. The `products` table contains 29,120 product records.
4. The number of `order_items` records exceeds the number of orders, indicating that an order may contain multiple items.

## Conclusion

The initial data overview identifies 436,596 records across the four tables.

These tables provide the foundation for further data quality checks and business performance analysis.

## Next Step
Perform data quality checks by identifying missing values (NULL) in the four tables.
