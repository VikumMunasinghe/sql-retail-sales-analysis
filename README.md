# SQL Retail Sales Analysis

A beginner-friendly SQL data analysis project exploring retail customer orders, category revenue, and order cancellations using relational database design and analytical queries.

## Database Schema
- **`customers`**: Stores customer details (`customer_id`, `full_name`, `city`).
- **`orders`**: Stores transaction records (`order_id`, `customer_id`, `order_date`, `category`, `amount`, `status`).

## Key SQL Skills Demonstrated
- Database schema creation & foreign key relationships (`CREATE TABLE`, `PRIMARY KEY`, `FOREIGN KEY`)
- Data insertion (`INSERT INTO`)
- Joins & filtering (`JOIN`, `WHERE`, `HAVING`)
- Aggregations & conditional logic (`COUNT`, `SUM`, `GROUP BY`, `CASE WHEN`)
- Sorting results (`ORDER BY`)

## Files in This Repository
- `schema_and_data.sql` — Creates the tables and inserts sample retail sales records.
- `analysis_queries.sql` — Contains analytical queries answering key business questions:
  1. Total completed revenue by product category
  2. Top customers by total spend (≥ 20,000)
  3. Order volume and cancellation count by category

## How to Run
Copy the contents of `schema_and_data.sql` followed by `analysis_queries.sql` into any SQL environment (such as SQLite Online, DB Fiddle, MySQL Workbench, or PostgreSQL) and execute the queries.
