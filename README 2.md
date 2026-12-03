# Coffee Shop SQL Project

A small beginner SQL project with three tables: `customers`, `menu_items` and `orders`.

## Files
- `schema.sql` - creates the tables and adds sample data
- `queries.sql` - basic SQL queries (SELECT, WHERE, ORDER BY, LIMIT, LIKE, COUNT, AVG, GROUP BY, JOIN, UPDATE, DELETE)

## Tables
| Table | Columns |
|-------|---------|
| customers | customer_id, name, city |
| menu_items | item_id, item_name, category, price |
| orders | order_id, customer_id, item_id, quantity, order_date |

## How to run
1. Open any online SQL tool (for example SQLite Online) or MySQL / SQLite on your computer.
2. Run `schema.sql` first.
3. Run the queries from `queries.sql` one by one.
