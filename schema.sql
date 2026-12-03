-- Coffee Shop Database
-- Step 1: create tables and add sample data

-- Remove old tables if they exist (so you can run this file again)
DROP TABLE IF EXISTS orders;
DROP TABLE IF EXISTS menu_items;
DROP TABLE IF EXISTS customers;

-- Table 1: customers
CREATE TABLE customers (
    customer_id INT PRIMARY KEY,
    name        VARCHAR(50) NOT NULL,
    city        VARCHAR(50)
);

-- Table 2: menu_items
CREATE TABLE menu_items (
    item_id   INT PRIMARY KEY,
    item_name VARCHAR(50) NOT NULL,
    category  VARCHAR(20),
    price     DECIMAL(6,2) NOT NULL
);

-- Table 3: orders (links a customer to a menu item)
CREATE TABLE orders (
    order_id    INT PRIMARY KEY,
    customer_id INT,
    item_id     INT,
    quantity    INT,
    order_date  DATE,
    FOREIGN KEY (customer_id) REFERENCES customers(customer_id),
    FOREIGN KEY (item_id) REFERENCES menu_items(item_id)
);

-- Sample data
INSERT INTO customers VALUES (1, 'Aarav', 'Delhi');
INSERT INTO customers VALUES (2, 'Meera', 'Mumbai');
INSERT INTO customers VALUES (3, 'Rohan', 'Delhi');
INSERT INTO customers VALUES (4, 'Sneha', 'Pune');

INSERT INTO menu_items VALUES (1, 'Espresso', 'Hot', 150);
INSERT INTO menu_items VALUES (2, 'Caramel Latte', 'Hot', 220);
INSERT INTO menu_items VALUES (3, 'Cold Brew', 'Cold', 240);
INSERT INTO menu_items VALUES (4, 'Vanilla Frappe', 'Cold', 280);
INSERT INTO menu_items VALUES (5, 'Hazelnut Mocha', 'Hot', 260);

INSERT INTO orders VALUES (1, 1, 2, 2, '2026-11-01');
INSERT INTO orders VALUES (2, 2, 3, 1, '2026-11-02');
INSERT INTO orders VALUES (3, 3, 1, 3, '2026-11-02');
INSERT INTO orders VALUES (4, 1, 4, 1, '2026-11-03');
INSERT INTO orders VALUES (5, 4, 5, 2, '2026-11-04');
INSERT INTO orders VALUES (6, 2, 2, 1, '2026-11-05');
