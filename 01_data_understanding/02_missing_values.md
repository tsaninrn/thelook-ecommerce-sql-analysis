# 02. Missing Values Analysis

## Objective
Identify missing values (NULL) across the four main tables in TheLook E-commerce dataset.

## Tables Analyzed
- order_items
- orders
- products
- users

A total of 45 columns were examined.

## Key Findings

- 37 out of 45 columns contain no NULL values.
- 8 columns contain NULL values.
- The `returned_at` columns have the highest NULL rates, approximately 90%.
- The `delivered_at` columns have NULL rates of approximately 65%.
- The `shipped_at` columns have NULL rates of approximately 35%.
- The `products.name` column contains 2 NULL values.
- The `products.brand` column contains 24 NULL values.
- No NULL values were found in the examined `users` columns.

## Business Insights

1. Shipping and delivery timestamps are incomplete in a substantial portion of records. This may affect shipping performance and delivery duration analysis.
2. The high percentage of NULL values in `returned_at` requires further investigation by comparing transaction statuses.
3. Product information is generally complete, although some product names and brand information are missing.
4. The examined customer table columns contain no missing values.

## Recommendations

- Investigate the relationship between NULL timestamps and transaction status.
- Preserve NULL values until their business meaning is understood.
- Consider excluding records with missing relevant timestamps from specific delivery-duration calculations.
- Review products with missing names and brands before conducting product-level analysis.

## Conclusion

The missing value analysis identified 8 columns with NULL values out of 45 examined columns.

The most significant findings involve shipping, delivery, and return timestamps.

Further data quality checks are required before conducting business performance analysis.

## Next Step
Perform duplicate data analysis to identify potential duplicate records in the four tables.
