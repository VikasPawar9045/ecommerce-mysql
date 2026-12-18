-- Vikas Pawar | Store orders and payments | MySQL 8 | INR
USE ecommerce_db;

-- 1. List all products with their category name
SELECT
    p.product_id,
    p.product_name,
    c.category_name,
    p.brand,
    p.price,
    p.stock_qty
FROM products p
LEFT JOIN categories c ON p.category_id = c.category_id
ORDER BY c.category_name, p.price;


-- 2. List all customers from Uttar Pradesh
SELECT full_name, email, city
FROM customers
WHERE state = 'Uttar Pradesh'
ORDER BY city;


-- 3. All orders with customer name and order status
SELECT
    o.order_id,
    c.full_name AS customer_name,
    o.order_date,
    o.status
FROM orders o
JOIN customers c ON o.customer_id = c.customer_id
ORDER BY o.order_date DESC;


-- 4. Order details - which products were in each order
SELECT
    o.order_id,
    c.full_name        AS customer_name,
    p.product_name,
    oi.quantity,
    oi.unit_price,
    (oi.quantity * oi.unit_price) AS item_total
FROM order_items oi
JOIN orders o    ON oi.order_id   = o.order_id
JOIN customers c ON o.customer_id = c.customer_id
JOIN products p  ON oi.product_id = p.product_id
ORDER BY o.order_id, oi.item_id;


-- 5. Compare each basket with the requested payment.
WITH baskets AS (
    SELECT order_id, SUM(quantity * unit_price) AS order_total
    FROM order_items GROUP BY order_id
)
SELECT o.order_id, c.full_name, o.status AS order_status, b.order_total,
       p.payment_method, p.status AS payment_status, p.amount,
       p.amount - b.order_total AS payment_minus_basket
FROM orders o
JOIN customers c ON c.customer_id = o.customer_id
LEFT JOIN baskets b ON b.order_id = o.order_id
LEFT JOIN payments p ON p.order_id = o.order_id
ORDER BY b.order_total DESC, o.order_id;

-- 6. Each order has at most one payment. Joining to lines would repeat receipts.
SELECT COUNT(*) AS paid_orders, SUM(p.amount) AS collected_inr,
       ROUND(AVG(p.amount), 2) AS avg_paid_order_inr
FROM payments p
JOIN orders o ON o.order_id = p.order_id
WHERE p.status = 'Paid' AND o.status <> 'Cancelled';

-- 7. Number of orders per customer
SELECT
    c.full_name,
    COUNT(o.order_id) AS total_orders
FROM customers c
LEFT JOIN orders o ON c.customer_id = o.customer_id
GROUP BY c.customer_id, c.full_name
ORDER BY total_orders DESC;


-- 8. Five best sellers by units on paid, non-cancelled orders.
SELECT p.product_id, p.product_name, SUM(oi.quantity) AS units_sold
FROM order_items oi
JOIN products p ON p.product_id = oi.product_id
JOIN orders o ON o.order_id = oi.order_id
JOIN payments pay ON pay.order_id = o.order_id
WHERE pay.status = 'Paid' AND o.status <> 'Cancelled'
GROUP BY p.product_id, p.product_name
ORDER BY units_sold DESC, p.product_id
LIMIT 5;

-- 9. Allocate paid baskets across categories using line totals.
SELECT COALESCE(c.category_name, 'Unassigned') AS category,
       SUM(oi.quantity * oi.unit_price) AS category_sales_inr
FROM order_items oi
JOIN orders o ON o.order_id = oi.order_id
JOIN payments pay ON pay.order_id = o.order_id
JOIN products p ON p.product_id = oi.product_id
LEFT JOIN categories c ON c.category_id = p.category_id
WHERE pay.status = 'Paid' AND o.status <> 'Cancelled'
GROUP BY c.category_id, c.category_name
ORDER BY category_sales_inr DESC, category;

-- 10. Products with low stock (less than 50 units left)
SELECT
    product_name,
    brand,
    stock_qty
FROM products
WHERE stock_qty < 50
ORDER BY stock_qty ASC;


-- 11. Cancelled orders
SELECT
    o.order_id,
    c.full_name  AS customer_name,
    o.order_date,
    p.amount     AS order_amount
FROM orders o
JOIN customers c ON o.customer_id = c.customer_id
LEFT JOIN payments p ON o.order_id = p.order_id
WHERE o.status = 'Cancelled';


-- 12. Which payment method was used most often on paid orders?
SELECT p.payment_method, COUNT(*) AS paid_orders, SUM(p.amount) AS collected_inr
FROM payments p JOIN orders o ON o.order_id = p.order_id
WHERE p.status = 'Paid' AND o.status <> 'Cancelled'
GROUP BY p.payment_method ORDER BY paid_orders DESC, p.payment_method;

-- 13. Customer AOV. Sum lines once per order, then average the complete baskets.
WITH paid_baskets AS (
    SELECT o.customer_id, o.order_id, SUM(oi.quantity * oi.unit_price) AS basket_inr
    FROM orders o
    JOIN payments p ON p.order_id = o.order_id
    JOIN order_items oi ON oi.order_id = o.order_id
    WHERE p.status = 'Paid' AND o.status <> 'Cancelled'
    GROUP BY o.customer_id, o.order_id
)
SELECT c.customer_id, c.full_name, COUNT(*) AS paid_orders,
       ROUND(AVG(b.basket_inr), 2) AS avg_order_value_inr
FROM paid_baskets b JOIN customers c ON c.customer_id = b.customer_id
GROUP BY c.customer_id, c.full_name
ORDER BY avg_order_value_inr DESC, c.customer_id;

-- 14. Customers who have never placed an order
SELECT
    c.full_name,
    c.email,
    c.city
FROM customers c
LEFT JOIN orders o ON c.customer_id = o.customer_id
WHERE o.order_id IS NULL;


-- 15. Compare orders placed with successful payments by order month.
SELECT DATE_FORMAT(o.order_date, '%Y-%m') AS order_month,
       COUNT(*) AS orders_placed,
       SUM(CASE WHEN o.status = 'Delivered' THEN 1 ELSE 0 END) AS delivered,
       SUM(CASE WHEN o.status = 'Cancelled' THEN 1 ELSE 0 END) AS cancelled,
       COUNT(CASE WHEN p.status = 'Paid' AND o.status <> 'Cancelled' THEN 1 END) AS paid_orders,
       SUM(CASE WHEN p.status = 'Paid' AND o.status <> 'Cancelled'
                THEN p.amount ELSE 0 END) AS paid_sales_inr
FROM orders o LEFT JOIN payments p ON p.order_id = o.order_id
GROUP BY order_month ORDER BY order_month;

-- 16. Explain the difference between attempted and collected payments.
SELECT CASE WHEN o.status = 'Cancelled' THEN 'Cancelled'
            ELSE COALESCE(p.status, 'No payment') END AS payment_group,
       COUNT(*) AS order_count, SUM(COALESCE(p.amount, 0)) AS amount_inr
FROM orders o LEFT JOIN payments p ON p.order_id = o.order_id
GROUP BY payment_group ORDER BY amount_inr DESC, payment_group;

-- 17. Reconciliation exceptions. Zero rows means the sample balances.
WITH baskets AS (
    SELECT order_id, SUM(quantity * unit_price) AS total_inr
    FROM order_items GROUP BY order_id
)
SELECT o.order_id, o.status AS order_status, p.status AS payment_status,
       b.total_inr, p.amount AS payment_inr
FROM orders o
LEFT JOIN baskets b ON b.order_id = o.order_id
LEFT JOIN payments p ON p.order_id = o.order_id
WHERE b.order_id IS NULL OR p.order_id IS NULL OR p.amount <> b.total_inr
   OR (p.status = 'Paid' AND o.status = 'Cancelled')
ORDER BY o.order_id;
