# Retail Sales Data Engineering Project Dataset

This is a **synthetic, fictional** retail dataset for SQL, Python/Pandas, ETL, data warehousing and Power BI practice. It is not real customer or business data.

## Files and row counts
- `customers.csv`: 500 rows
- `categories.csv`: 8 rows
- `products.csv`: 96 rows
- `stores.csv`: 8 rows
- `orders.csv`: 5,000 rows
- `order_items.csv`: 12,414 rows
- `payments.csv`: 5,000 rows
- `returns.csv`: 152 rows

## Tables and relationships
- `customers` (1) → (many) `orders`
- `stores` (1) → (many) `orders`
- `categories` (1) → (many) `products`
- `orders` (1) → (many) `order_items`
- `products` (1) → (many) `order_items`
- `orders` (1) → (one) `payments` in this sample
- `orders` (1) → (zero/one) `returns`

## Suggested workflow
1. Inspect and clean the CSV files with Python/Pandas.
2. Create tables using `schema.sql` in MySQL 8.0.
3. Load dimensions first (`customers`, `categories`, `stores`, `products`), then `orders`, `order_items`, `payments`, `returns`.
4. Run `analysis_queries.sql`.
5. Build a Power BI dashboard for revenue, orders, average order value, product performance, city/store performance, payment mix and returns.

## Important metric note
For sales KPIs, use `Delivered` orders unless your project defines a different rule. `Cancelled` and `Returned` orders are excluded from delivered-sales revenue. The `orders.order_amount` field is an order-level total; `order_items.line_total` is item-level revenue. Avoid summing `orders.order_amount` after joining to multiple order-item rows, as that duplicates order totals.
