-- =====================================================
-- Online Shopping System - Basic Queries
-- =====================================================

USE ecommerce_db;

-- ---------------------------------------------------------------
-- 1. List all products with their category name
-- ---------------------------------------------------------------
SELECT
    p.product_id,
    p.product_name,
    c.category_name,
    p.brand,
    p.price,
    p.stock_qty
FROM products p
JOIN categories c ON p.category_id = c.category_id
ORDER BY c.category_name, p.price;

-- ---------------------------------------------------------------
-- 2. List all customers from Uttar Pradesh
-- ---------------------------------------------------------------
SELECT full_name, email, city
FROM customers
WHERE state = 'Uttar Pradesh'
ORDER BY city;

-- ---------------------------------------------------------------
-- 3. All orders with customer name and order status
-- ---------------------------------------------------------------
SELECT
    o.order_id,
    c.full_name AS customer_name,
    o.order_date,
    o.status
FROM orders o
JOIN customers c ON o.customer_id = c.customer_id
ORDER BY o.order_date DESC;

-- ---------------------------------------------------------------
-- 4. Order details - which products were in each order
-- ---------------------------------------------------------------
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
ORDER BY o.order_id;

-- ---------------------------------------------------------------
-- 5. Total revenue per order (with payment status)
-- ---------------------------------------------------------------
SELECT
    o.order_id,
    c.full_name AS customer_name,
    SUM(oi.quantity * oi.unit_price) AS order_total,
    pay.payment_method,
    pay.status AS payment_status
FROM orders o
JOIN customers c  ON o.customer_id = c.customer_id
JOIN order_items oi ON o.order_id  = oi.order_id
LEFT JOIN payments pay ON o.order_id = pay.order_id
GROUP BY o.order_id, c.full_name, pay.payment_method, pay.status
ORDER BY order_total DESC;

-- ---------------------------------------------------------------
-- 6. Total revenue collected (only Paid orders)
-- ---------------------------------------------------------------
SELECT
    SUM(amount) AS total_revenue_collected
FROM payments
WHERE status = 'Paid';

-- ---------------------------------------------------------------
-- 7. Number of orders per customer
-- ---------------------------------------------------------------
SELECT
    c.full_name,
    COUNT(o.order_id) AS total_orders
FROM customers c
LEFT JOIN orders o ON c.customer_id = o.customer_id
GROUP BY c.customer_id, c.full_name
ORDER BY total_orders DESC;

-- ---------------------------------------------------------------
-- 8. Best-selling products (by total quantity sold)
-- ---------------------------------------------------------------
SELECT
    p.product_name,
    c.category_name,
    SUM(oi.quantity) AS total_qty_sold
FROM order_items oi
JOIN products p   ON oi.product_id  = p.product_id
JOIN categories c ON p.category_id  = c.category_id
GROUP BY p.product_id, p.product_name, c.category_name
ORDER BY total_qty_sold DESC
LIMIT 5;

-- ---------------------------------------------------------------
-- 9. Revenue generated per product category
-- ---------------------------------------------------------------
SELECT
    c.category_name,
    SUM(oi.quantity * oi.unit_price) AS category_revenue
FROM order_items oi
JOIN products p   ON oi.product_id = p.product_id
JOIN categories c ON p.category_id = c.category_id
GROUP BY c.category_name
ORDER BY category_revenue DESC;

-- ---------------------------------------------------------------
-- 10. Products with low stock (less than 50 units left)
-- ---------------------------------------------------------------
SELECT
    product_name,
    brand,
    stock_qty
FROM products
WHERE stock_qty < 50
ORDER BY stock_qty ASC;

-- ---------------------------------------------------------------
-- 11. Cancelled orders
-- ---------------------------------------------------------------
SELECT
    o.order_id,
    c.full_name  AS customer_name,
    o.order_date,
    p.amount     AS order_amount
FROM orders o
JOIN customers c ON o.customer_id = c.customer_id
LEFT JOIN payments p ON o.order_id = p.order_id
WHERE o.status = 'Cancelled';

-- ---------------------------------------------------------------
-- 12. Most popular payment method
-- ---------------------------------------------------------------
SELECT
    payment_method,
    COUNT(*) AS times_used
FROM payments
GROUP BY payment_method
ORDER BY times_used DESC;

-- ---------------------------------------------------------------
-- 13. Average order value per customer
-- ---------------------------------------------------------------
SELECT
    c.full_name,
    ROUND(AVG(oi.quantity * oi.unit_price), 2) AS avg_item_value,
    COUNT(DISTINCT o.order_id) AS total_orders
FROM customers c
JOIN orders o       ON c.customer_id = o.customer_id
JOIN order_items oi ON o.order_id    = oi.order_id
GROUP BY c.customer_id, c.full_name
ORDER BY avg_item_value DESC;

-- ---------------------------------------------------------------
-- 14. Customers who have never placed an order
-- ---------------------------------------------------------------
SELECT
    c.full_name,
    c.email,
    c.city
FROM customers c
LEFT JOIN orders o ON c.customer_id = o.customer_id
WHERE o.order_id IS NULL;

-- ---------------------------------------------------------------
-- 15. Monthly order count
-- ---------------------------------------------------------------
SELECT
    DATE_FORMAT(order_date, '%Y-%m') AS month,
    COUNT(*)                          AS total_orders,
    SUM(CASE WHEN status = 'Delivered' THEN 1 ELSE 0 END) AS delivered,
    SUM(CASE WHEN status = 'Cancelled' THEN 1 ELSE 0 END) AS cancelled
FROM orders
GROUP BY month
ORDER BY month;
