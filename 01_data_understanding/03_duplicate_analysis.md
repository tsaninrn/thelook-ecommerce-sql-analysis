# 03. Duplicate Data Analysis

## Objective

Identify duplicate records based on the primary ID columns in the four main tables of TheLook E-commerce dataset.

## Tables Analyzed

| Table | ID Column |
|---|---|
| order_items | id |
| orders | order_id |
| products | id |
| users | id |

## Query Results

| Table Name | Total Duplicate IDs |
|---|---:|
| order_items | 0 |
| orders | 0 |
| products | 0 |
| users | 0 |
| **Total** | **0** |

## Key Findings

- No duplicate IDs were identified in the `order_items` table.
- No duplicate IDs were identified in the `orders` table.
- No duplicate IDs were identified in the `products` table.
- No duplicate IDs were identified in the `users` table.

## Business Insights

1. All four tables have unique ID values based on the duplicate checks performed.
2. No duplicate primary IDs were found that could cause multiple records with the same identifier.
3. The results provide initial confidence in using these ID columns to identify individual records.

## Recommendations

- Maintain unique ID values when processing and integrating data.
- Use the identified ID columns as key references when joining tables.
- Continue checking relationships between tables to identify unmatched records.
- Perform additional validation beyond ID uniqueness to ensure overall data quality.

## Conclusion

The duplicate analysis found zero duplicate IDs across all four tables.

This indicates that the examined ID columns are unique within their respective tables.

However, uniqueness alone does not guarantee complete data integrity. Further referential integrity checks are required to validate relationships between tables.

## Next Step

Perform referential integrity analysis to identify unmatched foreign keys between `order_items`, `orders`, `products`, and `users`.
