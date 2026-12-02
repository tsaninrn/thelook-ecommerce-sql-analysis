# 06. Order & Order Items Status Consistency Analysis

## Objective

Verify the consistency of transaction statuses between the `orders` and `order_items` tables.

The analysis identifies orders that contain at least one item with a status different from the corresponding order-level status.

## Tables Analyzed

- `orders`
- `order_items`

Columns analyzed:

- `orders.order_id`
- `orders.status`
- `order_items.order_id`
- `order_items.status`

## Analysis Method

The analysis uses:

- `JOIN` to connect orders with their corresponding order items.
- `!=` to identify differences between order-level and item-level statuses.
- `COUNT(DISTINCT order_id)` to count unique orders with inconsistent statuses.

## Query Results

| Metric | Result |
|---|---:|
| Total inconsistent orders | 0 |

## Key Findings

- No orders with inconsistent statuses were identified.
- All joined order-item records have the same status as their corresponding order records.
- No status differences were found in the tested relationship.

## Business Insights

Consistent statuses between the order and order-item levels are important for reliable transaction reporting.

The findings indicate that:

1. Order-level and item-level status information is aligned in the records examined.
2. Completed, cancelled, returned, processing, and shipped transactions can be analyzed using the status fields without encountering mismatches in this particular check.
3. The risk of inconsistent status classification between these two tables is reduced.

## Data Quality Considerations

This analysis checks status consistency only for records successfully matched through `order_id`.

It does not establish that every other aspect of transaction data is correct. Additional checks may still be needed for invalid values, missing timestamps, and other business rules.

## Conclusion

The status consistency analysis identified zero orders with differences between order-level and item-level statuses.

Therefore, the tested status relationships between `orders` and `order_items` are consistent.

This result supports the reliability of the status fields for subsequent transaction analysis.

## Next Step

Proceed to Product Analysis to investigate product distribution, product categories, pricing, and sales performance.
