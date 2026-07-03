# Online Shopping System — MySQL Database Project

A beginner-friendly relational database for managing an online shopping
platform. Covers customers, products, categories, orders, order items,
and payments — everything needed for a working e-commerce backend.

Built to demonstrate core MySQL skills: **table design, foreign keys,
JOINs, GROUP BY, aggregations, and filtering** — clean and
interview-ready.

## ER Diagram

```mermaid
erDiagram
    CUSTOMERS ||--o{ ORDERS : places
    ORDERS ||--|{ ORDER_ITEMS : contains
    PRODUCTS ||--o{ ORDER_ITEMS : included_in
    CATEGORIES ||--o{ PRODUCTS : has
    ORDERS ||--o| PAYMENTS : paid_via
```

## Tables

| Table | Description |
|-------|-------------|
| customers | Customer profiles (name, email, city, state) |
| categories | Product categories (Electronics, Clothing, Books, etc.) |
| products | Product catalogue with price and stock |
| orders | Customer orders with status tracking |
| order_items | Individual items inside each order |
| payments | Payment details and method for each order |

## Features

**Table design** — 6 normalized tables with proper primary keys, foreign
keys, and constraints.

**Realistic data** — 10 customers, 15 products across 5 categories, 12
orders, and 24 order line items with real Indian brands and cities.

**15 SQL queries** covering everyday business needs: product listing,
customer lookup, order summary, revenue reports, best-selling products,
low stock alerts, cancelled orders, payment method analysis, monthly
order trends, and more.

## Project Structure

```
ecommerce-mysql/
├── schema/
│   ├── 01_create_database.sql
│   └── 02_create_tables.sql
├── data/
│   └── sample_data.sql
├── queries/
│   └── basic_queries.sql
└── README.md
```

## Setup

Requires MySQL 8.0+.

```bash
git clone https://github.com/<your-username>/ecommerce-mysql.git
cd ecommerce-mysql

mysql -u root -p < schema/01_create_database.sql
mysql -u root -p < schema/02_create_tables.sql
mysql -u root -p < data/sample_data.sql
```

Run all queries:

```bash
mysql -u root -p ecommerce_db < queries/basic_queries.sql
```

## Sample Queries

```sql
-- Best-selling products
SELECT p.product_name, SUM(oi.quantity) AS total_qty_sold
FROM order_items oi
JOIN products p ON oi.product_id = p.product_id
GROUP BY p.product_name
ORDER BY total_qty_sold DESC
LIMIT 5;

-- Total revenue collected
SELECT SUM(amount) AS total_revenue
FROM payments
WHERE status = 'Paid';

-- Customers who never placed an order
SELECT c.full_name, c.email
FROM customers c
LEFT JOIN orders o ON c.customer_id = o.customer_id
WHERE o.order_id IS NULL;
```

## Tech

MySQL 8.0 · DDL · DML · JOINS · GROUP BY · Aggregate Functions

## Author

Built by Vikas as a portfolio project for Data Analyst roles.

## License

MIT — free to use and modify.
