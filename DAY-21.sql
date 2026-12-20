use da9;
CREATE DATABASE jeevan_raksha_pharmacy;
USE jeevan_raksha_pharmacy;

-- ---------- Strong Entity: CUSTOMERS ----------
CREATE TABLE customers (
    customer_id INT AUTO_INCREMENT PRIMARY KEY,
    name        VARCHAR(100),
    phone       VARCHAR(15),
    city        VARCHAR(50)
);

-- ---------- Strong Entity: SUPPLIERS ----------
CREATE TABLE suppliers (
    supplier_id    INT AUTO_INCREMENT PRIMARY KEY,
    supplier_name  VARCHAR(100),
    contact_person VARCHAR(100),
    phone          VARCHAR(15)
);

-- ---------- Strong Entity: MEDICINES ----------
CREATE TABLE medicines (
    medicine_id    INT AUTO_INCREMENT PRIMARY KEY,
    name           VARCHAR(100),
    category       VARCHAR(50),
    price          DECIMAL(10,2),
    stock_quantity INT,
    expiry_date    DATE,
    supplier_id    INT,
    FOREIGN KEY (supplier_id) REFERENCES suppliers(supplier_id)
);

-- ---------- Strong Entity: ORDERS (Bills) ----------
CREATE TABLE orders (
    order_id     INT AUTO_INCREMENT PRIMARY KEY,
    customer_id  INT,
    order_date   DATE,
    total_amount DECIMAL(10,2),
    payment_mode ENUM('UPI', 'Cash', 'Card'),
    FOREIGN KEY (customer_id) REFERENCES customers(customer_id)
);

-- ---------- Weak Entity: ORDER_ITEMS ----------
-- Cannot exist without a parent ORDER (identifying relationship).
-- True identity of a row = order_id (owner key) + item_id (partial key).
CREATE TABLE order_items (
    item_id     INT AUTO_INCREMENT PRIMARY KEY,
    order_id    INT,
    medicine_id INT,
    quantity    INT,
    subtotal    DECIMAL(10,2),
    FOREIGN KEY (order_id) REFERENCES orders(order_id),
    FOREIGN KEY (medicine_id) REFERENCES medicines(medicine_id)
);


-- =====================================================================
-- PART 2: SAMPLE DATA
-- =====================================================================

-- Customers
INSERT INTO customers (name, phone, city) VALUES
('Rahul Sharma', '9876543210', 'Mumbai'),
('Priya Verma',  '9123456789', 'Delhi'),
('Amit Patel',   '9988776655', 'Ahmedabad'),
('Sneha Reddy',  '8877665544', 'Hyderabad'),
('Vikram Singh', '7766554433', 'Mumbai');

-- Suppliers
INSERT INTO suppliers (supplier_name, contact_person, phone) VALUES
('Apollo Distributors',   'Rajesh Gupta', '022-123456'),
('MedPlus Supply Chain',  'Suresh Nair',  '040-987654'),
('Himalaya Wellness',     'Anjali Mehta', '011-456789');

-- Medicines
INSERT INTO medicines (name, category, price, stock_quantity, expiry_date, supplier_id) VALUES
('Dolo 650',     'Tablet',    30.00,  500, '2025-12-31', 1),
('Azithral 500', 'Tablet',   120.00,   50, '2024-05-20', 1),
('Benadryl',     'Syrup',    110.00,   20, '2024-11-15', 2),
('Combiflam',    'Tablet',    45.00,  200, '2026-01-01', 3),
('Insulin Pen',  'Injection',800.00,    5, '2024-03-10', 2);

-- Orders (Bills)
INSERT INTO orders (customer_id, order_date, total_amount, payment_mode) VALUES
(1, '2023-10-01', 150.00,  'UPI'),
(2, '2023-10-02', 240.00,  'Card'),
(3, '2023-10-05',  45.00,  'Cash'),
(1, '2023-10-10', 800.00,  'UPI'),
(4, '2023-10-12',1200.00,  'Card');

-- Order Items
INSERT INTO order_items (order_id, medicine_id, quantity, subtotal) VALUES
(1, 1, 5, 150.00),  -- Rahul bought 5 Dolo 650
(2, 2, 2, 240.00),  -- Priya bought 2 Azithral 500
(3, 4, 1,  45.00),  -- Amit  bought 1 Combiflam
(4, 5, 1, 800.00),  -- Rahul bought 1 Insulin Pen
(5, 5, 1, 800.00),  -- Sneha bought 1 Insulin Pen
(5, 2, 2, 240.00),  -- Sneha bought 2 Azithral 500
(5, 1, 5, 150.00);  -- Sneha bought 5 Dolo 650


-- =====================================================================
-- PART 3: INDEXES
-- =====================================================================
-- Foreign-key / frequently-filtered columns get explicit indexes to
-- speed up the JOINs and WHERE clauses used throughout this project.

CREATE INDEX idx_medicines_supplier   ON medicines(supplier_id);
CREATE INDEX idx_orders_customer      ON orders(customer_id);
CREATE INDEX idx_orderitems_order     ON order_items(order_id);
CREATE INDEX idx_orderitems_medicine  ON order_items(medicine_id);
CREATE INDEX idx_medicines_category   ON mediines(category);
CREATE INDEX idx_medicines_expiry     ON medicines(expiry_date);
CREATE INDEX idx_customers_city       ON customers(city);
CREATE INDEX idx_orders_paymentmode   ON orders(payment_mode);
CREATE INDEX idx_orders_date          ON orders(order_date);

-- Verify indexes:
-- SHOW INDEX FROM medicines;
-- SHOW INDEX FROM orders;
-- SHOW INDEX FROM order_items



SELECT NAME,CITY FROM CUSTOMERS;
SELECT NAME FROM MEDICINES WHERE CATEGORY IN ('SYRUP','INJECTION');

#LIST ALL OLRDERS WHEE TOTAL AMPOUNT GREATER 500 OF ALL ORDERS??
SELECT*FROM ORDERS WHERE TOTAL_AMOUNT>500;
#FIND THE PHONE NUMBERS OF ALL CUSTOIMERS LIVING IN MUMBAI ???

SELECT phone FROM customers WHERE city = 'Mumbai';

SELECT COUNT(*) AS total_upi_orders FROM orders WHERE payment_mode = 'UPI';

SELECT COUNT(*) AS Total_Medicines FROM Medicines m join suppliers s on m.supplier_id=s.supplier_id WHERE supplier_name = 'Apollo Distributors';
SELECT 
    c.customer_name, 
    o.order_date, 
	total_amount
FROM Customers c
JOIN Orders o ON c.customer_id = o.customer_id;


#TOTAL MONEY EARNED THROUGH EACH PAYMENT MODE 
SELECT 
    payment_mode, 
	SUM(TOTAL_AMOUNT)AS  
     total_money
FROM 
    ORDERS
GROUP BY 
    payment_mode
    ORDER BY 
     TOTAL_MONEY;
     
     
-- BEST SELLING MEDICINE ---
SELECT M.NAME,SUM(QI.QUANTITY)AS TOTAL_QTY
FROM ORDER_ITEMS OI
JOIN MEDICINES M ON OI.MEDICINE_ID=M.MEDICINE_ID
GROUP BY M.NAME ORDER BY TOTAL_QTY DESC LIMIT 1;


SELECT 
    COUNT(*) OVER() AS total_low_stock_medicines,
    name,
    stock_quantity,
    supplier_name
FROM 
    medicines
WHERE 
    stock_quantity < 50;

SELECT customer_id, SUM(total_amount) AS total_spent
FROM orders
GROUP BY customer_id
HAVING SUM(total_amount) > 1000;






