# 05. Order Status Analysis

## Objective

Identify the different order statuses available in the TheLook E-commerce dataset and calculate the number of records for each status in the `order_items` and `orders` tables.

This analysis helps understand the transaction lifecycle and provides a foundation for subsequent sales, cancellation, and return analysis.

## Tables Analyzed

- `order_items`
- `orders`

Column analyzed: `status`

## Analysis Method

The analysis uses:

- `GROUP BY` to group records by status.
- `COUNT()` to calculate the number of records for each status.
- `UNION ALL` to combine results from both tables.
- `ORDER BY` to sort the results alphabetically by status.

## Query Results

| Table | Status | Total Records |
|---|---|---:|
| order_items | Cancelled | 27,113 |
| order_items | Complete | 45,774 |
| order_items | Processing | 36,322 |
| order_items | Returned | 18,091 |
| order_items | Shipped | 54,550 |
| orders | Cancelled | 18,641 |
| orders | Complete | 31,546 |
| orders | Processing | 25,154 |
| orders | Returned | 12,517 |
| orders | Shipped | 37,768 |

## Key Findings

- Five distinct statuses were identified in both tables:
  - Cancelled
  - Complete
  - Processing
  - Returned
  - Shipped
- No additional status values appeared in the query results.
- `Shipped` is the most frequent status in both tables.
- `Returned` is the least frequent status in both tables.

## Business Insights

1. **Shipped transactions:** The `Shipped` status has the highest record count in both tables. This indicates that shipped orders represent the largest status group in the dataset.

2. **Completed transactions:** The `Complete` status represents transactions recorded as completed. These records can be used as the basis for subsequent completed-sales analysis.

3. **Cancelled transactions:** Cancelled records need to be separated from completed transactions to avoid mixing unsuccessful orders into sales performance calculations.

4. **Returned transactions:** Returned records should be analyzed separately to understand product returns and their potential impact on business performance.

5. **Transaction lifecycle:** The presence of multiple statuses shows that transactions have different stages and outcomes. Analysis should account for these differences rather than treating all records as completed sales.

## Data Quality Considerations

The five status values appear consistently in both tables.

However, the number of records differs between `order_items` and `orders` because the two tables represent different levels of data:

- `orders` represents order-level records.
- `order_items` represents individual items within orders.

Therefore, their record counts should not be expected to be identical.

Also, the status counts alone do not establish whether every order-level status matches all of its item-level statuses. That relationship would require a separate consistency check.

## Conclusion

The status analysis identified five distinct transaction statuses in both `order_items` and `orders`: Cancelled, Complete, Processing, Returned, and Shipped.

`Shipped` is the most frequent status, while `Returned` is the least frequent in both tables.

These findings provide an initial understanding of transaction status distribution and establish a foundation for more detailed sales, cancellation, and return analysis.

## Next Step

Proceed to further data quality checks before starting the main business analysis, including checking consistency between order-level and item-level statuses.
