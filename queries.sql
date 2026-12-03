-- Coffee Shop Database
-- Step 2: basic queries (run schema.sql first)

-- 1. See all rows of a table
SELECT * FROM customers;

-- 2. Choose only some columns
SELECT item_name, price FROM menu_items;

-- 3. Filter rows with WHERE
SELECT * FROM menu_items WHERE category = 'Hot';

-- 4. Sort results with ORDER BY (highest price first)
SELECT item_name, price FROM menu_items ORDER BY price DESC;

-- 5. Get only the first rows with LIMIT
SELECT item_name, price FROM menu_items ORDER BY price DESC LIMIT 3;

-- 6. Search text with LIKE (names starting with M)
SELECT * FROM customers WHERE name LIKE 'M%';

-- 7. Count rows
SELECT COUNT(*) AS total_orders FROM orders;

-- 8. Average price of menu items
SELECT AVG(price) AS average_price FROM menu_items;

-- 9. Group rows: number of items in each category
SELECT category, COUNT(*) AS items FROM menu_items GROUP BY category;

-- 10. JOIN: show customer name with the item they ordered
SELECT customers.name, menu_items.item_name, orders.quantity
FROM orders
JOIN customers ON orders.customer_id = customers.customer_id
JOIN menu_items ON orders.item_id = menu_items.item_id;

-- 11. JOIN + SUM: total money spent by each customer
SELECT customers.name, SUM(menu_items.price * orders.quantity) AS total_spent
FROM orders
JOIN customers ON orders.customer_id = customers.customer_id
JOIN menu_items ON orders.item_id = menu_items.item_id
GROUP BY customers.name
ORDER BY total_spent DESC;

-- 12. Change data with UPDATE (increase Espresso price)
UPDATE menu_items SET price = 160 WHERE item_name = 'Espresso';

-- 13. Remove data with DELETE (remove one order)
DELETE FROM orders WHERE order_id = 6;
