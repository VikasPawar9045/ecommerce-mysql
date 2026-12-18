# E-commerce sales and payment analysis

**[Vikas Pawar](https://github.com/VikasPawar9045) · MySQL 8 · 17 queries · May–June 2026**

The store received more orders in June. Why did paid sales fall?

I traced 12 simulated orders from the basket to the payment record. May included one ₹20,498 purchase. In June, a customer cancelled a ₹18,999 order and two payments were still pending. Counting every line as a sale would hide the difference.

| Order month | Orders placed | Paid orders | Paid sales |
|---|---:|---:|---:|
| May | 5 | 4 | ₹26,789 |
| June | 7 | 4 | ₹6,089 |
| **Total** | **12** | **8** | **₹32,878** |

[Browse the SQL](queries/basic_queries.sql) · [View the schema](schema/02_create_tables.sql) · [Sample records](data/sample_data.sql)

## How I checked the numbers

- **Order value** · I summed the lines within each order before averaging. The eight paid orders averaged **₹4,109.75**. For customer 1, the ₹20,498 and ₹697 baskets averaged ₹10,597.50.
- **Payment status** · Query 16 splits ₹57,219 into ₹32,878 paid, ₹5,342 pending and ₹18,999 cancelled. I excluded cancelled and unpaid orders from product sales.
- **Category sales** · Electronics accounted for ₹22,396, or 68.12% of the paid total. In a sample this small a single large order can change the category mix considerably.
- **Reconciliation** · Query 17 checks for missing baskets, missing payments, amount discrepancies and paid cancellations. It returns zero rows for this sample.

## Data model

```mermaid
erDiagram
    CUSTOMERS ||--o{ ORDERS : places
    ORDERS ||--o{ ORDER_ITEMS : contains
    PRODUCTS ||--o{ ORDER_ITEMS : appears_in
    CATEGORIES o|--o{ PRODUCTS : groups
    ORDERS ||--o| PAYMENTS : has
```

Each line stores the selling price at purchase. The model allows at most one payment per order. The sample contains 10 customers, 15 products, 5 categories, 12 orders, 24 lines and 12 payments. It excludes refunds and split payments.

## Run in MySQL Workbench

Use MySQL 8.0.16 or later. If `ecommerce_db` already exists, choose a fresh name in every script before proceeding. Execute each file once, in order.

1. [Create the database](schema/01_create_database.sql)
2. [Create the six tables](schema/02_create_tables.sql)
3. [Load the sample](data/sample_data.sql)
4. [Run the analysis](queries/basic_queries.sql)

For a quick review, start with queries 6, 9, 13 and 15–17. I checked the results on MySQL 8.0.46. Query 14 returns no rows because every sample customer placed an order.

[MIT licence](LICENSE)
