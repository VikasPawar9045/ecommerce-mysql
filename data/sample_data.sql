-- =====================================================
-- Online Shopping System - Sample Data
-- =====================================================

USE ecommerce_db;

-- -----------------------------------------------------
-- CATEGORIES
-- -----------------------------------------------------
INSERT INTO categories (category_name) VALUES
('Electronics'),
('Clothing'),
('Books'),
('Home & Kitchen'),
('Sports & Fitness');

-- -----------------------------------------------------
-- PRODUCTS
-- -----------------------------------------------------
INSERT INTO products (product_name, category_id, price, stock_qty, brand) VALUES
('Samsung Galaxy M34',       1, 18999.00, 50,  'Samsung'),
('boAt Rockerz 450 Headphones', 1, 1499.00, 120, 'boAt'),
('HP Wired USB Mouse',       1, 399.00,  200, 'HP'),
('Men\'s Cotton T-Shirt',    2, 349.00,  300, 'Roadster'),
('Women\'s Kurti',           2, 699.00,  150, 'Biba'),
('Denim Jeans',              2, 1299.00, 100, 'Levi\'s'),
('Wings of Fire (Book)',     3, 199.00,  80,  'APJ Abdul Kalam'),
('Atomic Habits (Book)',     3, 399.00,  60,  'James Clear'),
('Rich Dad Poor Dad (Book)', 3, 299.00,  90,  'Robert Kiyosaki'),
('Prestige Pressure Cooker', 4, 2499.00, 40,  'Prestige'),
('Milton Water Bottle',      4, 349.00,  200, 'Milton'),
('Non-Stick Tawa',           4, 599.00,  75,  'Hawkins'),
('Yoga Mat',                 5, 799.00,  90,  'Boldfit'),
('Dumbbell Set 5kg',         5, 1199.00, 45,  'Kore'),
('Skipping Rope',            5, 249.00,  160, 'Strauss');

-- -----------------------------------------------------
-- CUSTOMERS
-- -----------------------------------------------------
INSERT INTO customers (full_name, email, phone, city, state) VALUES
('Rahul Sharma',    'rahul.sharma@gmail.com',   '9811001111', 'Delhi',     'Delhi'),
('Priya Singh',     'priya.singh@gmail.com',    '9822002222', 'Noida',     'Uttar Pradesh'),
('Ankit Verma',     'ankit.verma@gmail.com',    '9833003333', 'Mumbai',    'Maharashtra'),
('Neha Gupta',      'neha.gupta@gmail.com',     '9844004444', 'Bangalore', 'Karnataka'),
('Mohit Yadav',     'mohit.yadav@gmail.com',    '9855005555', 'Lucknow',   'Uttar Pradesh'),
('Pooja Agarwal',   'pooja.agarwal@gmail.com',  '9866006666', 'Jaipur',    'Rajasthan'),
('Arjun Mehta',     'arjun.mehta@gmail.com',    '9877007777', 'Pune',      'Maharashtra'),
('Sneha Reddy',     'sneha.reddy@gmail.com',    '9888008888', 'Hyderabad', 'Telangana'),
('Vikas Tiwari',    'vikas.tiwari@gmail.com',   '9899009999', 'Kanpur',    'Uttar Pradesh'),
('Kavita Bose',     'kavita.bose@gmail.com',    '9810010000', 'Kolkata',   'West Bengal');

-- -----------------------------------------------------
-- ORDERS
-- -----------------------------------------------------
INSERT INTO orders (customer_id, order_date, status) VALUES
(1,  '2026-05-01', 'Delivered'),
(2,  '2026-05-05', 'Delivered'),
(3,  '2026-05-10', 'Shipped'),
(4,  '2026-05-15', 'Delivered'),
(5,  '2026-05-20', 'Pending'),
(6,  '2026-06-01', 'Delivered'),
(7,  '2026-06-05', 'Cancelled'),
(8,  '2026-06-10', 'Shipped'),
(9,  '2026-06-15', 'Pending'),
(10, '2026-06-20', 'Delivered'),
(1,  '2026-06-25', 'Shipped'),
(3,  '2026-06-28', 'Pending');

-- -----------------------------------------------------
-- ORDER ITEMS
-- -----------------------------------------------------
INSERT INTO order_items (order_id, product_id, quantity, unit_price) VALUES
-- Order 1: Rahul bought phone + headphones
(1, 1, 1, 18999.00),
(1, 2, 1, 1499.00),
-- Order 2: Priya bought kurti + yoga mat
(2, 5, 2, 699.00),
(2, 13,1, 799.00),
-- Order 3: Ankit bought books
(3, 7, 1, 199.00),
(3, 8, 1, 399.00),
(3, 9, 1, 299.00),
-- Order 4: Neha bought kitchen items
(4, 10,1, 2499.00),
(4, 11,2, 349.00),
-- Order 5: Mohit bought dumbbells + skipping rope
(5, 14,1, 1199.00),
(5, 15,2, 249.00),
-- Order 6: Pooja bought t-shirt + jeans
(6, 4, 3, 349.00),
(6, 6, 1, 1299.00),
-- Order 7: Arjun (cancelled)
(7, 1, 1, 18999.00),
-- Order 8: Sneha bought mouse + water bottle
(8, 3, 1, 399.00),
(8, 11,1, 349.00),
-- Order 9: Vikas bought book + tawa
(9, 8, 1, 399.00),
(9, 12,1, 599.00),
-- Order 10: Kavita bought headphones + yoga mat
(10,2, 1, 1499.00),
(10,13,1, 799.00),
-- Order 11: Rahul again - books
(11,7, 2, 199.00),
(11,9, 1, 299.00),
-- Order 12: Ankit - fitness
(12,14,2, 1199.00),
(12,15,1, 249.00);

-- -----------------------------------------------------
-- PAYMENTS
-- -----------------------------------------------------
INSERT INTO payments (order_id, payment_date, amount, payment_method, status) VALUES
(1,  '2026-05-01', 20498.00, 'Credit Card', 'Paid'),
(2,  '2026-05-05', 2197.00,  'UPI',         'Paid'),
(3,  '2026-05-10', 897.00,   'Net Banking', 'Paid'),
(4,  '2026-05-15', 3197.00,  'Debit Card',  'Paid'),
(5,  '2026-05-20', 1697.00,  'COD',         'Pending'),
(6,  '2026-06-01', 2346.00,  'UPI',         'Paid'),
(7,  '2026-06-05', 18999.00, 'Credit Card', 'Failed'),
(8,  '2026-06-10', 748.00,   'UPI',         'Paid'),
(9,  '2026-06-15', 998.00,   'COD',         'Pending'),
(10, '2026-06-20', 2298.00,  'Debit Card',  'Paid'),
(11, '2026-06-25', 697.00,   'UPI',         'Paid'),
(12, '2026-06-28', 2647.00,  'Net Banking', 'Pending');
