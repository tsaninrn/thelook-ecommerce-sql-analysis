# 04. Referential Integrity Analysis

## Objective

Check the consistency of relationships between the `order_items` table and its reference tables to identify records with missing references.

## Tables Analyzed

- order_items
- users
- products
- orders

## Relationships Checked

- `order_items.user_id` → `users.id`
- `order_items.product_id` → `products.id`
- `order_items.order_id` → `orders.order_id`

## Key Findings

All three relationships returned zero unmatched records.

| Relationship | Unmatched Records |
|---|---:|
| order_items → users | 0 |
| order_items → products | 0 |
| order_items → orders | 0 |

## Business Insights

- All user IDs in `order_items` have matching records in `users`.
- All product IDs in `order_items` have matching records in `products`.
- All order IDs in `order_items` have matching records in `orders`.

The results indicate that the three tested relationships have good referential integrity. No orphan records were identified.

## Recommendations

- Maintain consistency between transaction data and reference tables.
- Continue monitoring relationships when new records are added.
- Proceed with further analysis using the validated relationships.

## Conclusion

The referential integrity check found no unmatched records across the three tested relationships. The data relationships are consistent for the scope of this analysis.

## Next Step

Proceed to further data quality checks before starting detailed business analysis.
