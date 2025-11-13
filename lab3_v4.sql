CREATE DATABASE order_management;

CREATE TABLE products (
    id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    price DECIMAL(10, 2) NOT NULL
);

CREATE TABLE orders (
    order_id SERIAL PRIMARY KEY,
    order_date DATE NOT NULL
);

CREATE TABLE order_items (
    order_item_id SERIAL PRIMARY KEY,
    order_id INT NOT NULL,
    product_id INT NOT NULL,
    quantity INT NOT NULL,
    total_price DECIMAL(10, 2) NOT NULL,
    FOREIGN KEY (order_id) REFERENCES orders(order_id),
    FOREIGN KEY (product_id) REFERENCES products(id)
);

INSERT INTO products (name, price) VALUES
('Ноутбук', 75000.00),
('Мышь', 1500.00),
('Клавиатура', 3000.00);

INSERT INTO orders (order_date) VALUES
('2024-01-15'),
('2024-01-16'),
('2024-01-17');

INSERT INTO order_items (order_id, product_id, quantity, total_price) VALUES
(1, 1, 1, 75000.00),
(1, 2, 1, 1500.00),
(2, 3, 2, 6000.00),
(3, 1, 1, 75000.00);

SELECT name, price FROM products;

SELECT oi.order_item_id, p.name, oi.quantity, oi.total_price
FROM order_items oi
JOIN products p ON oi.product_id = p.id
WHERE oi.order_id = 1;

SELECT SUM(total_price) AS total_order_price
FROM order_items
WHERE order_id = 1;

SELECT o.order_id, o.order_date, SUM(oi.total_price) AS total_amount
FROM orders o
JOIN order_items oi ON o.order_id = oi.order_id
WHERE o.order_date BETWEEN '2024-01-15' AND '2024-01-16'
GROUP BY o.order_id, o.order_date;

SELECT p.name, SUM(oi.quantity) as total_ordered
FROM order_items oi
JOIN products p ON oi.product_id = p.id
JOIN orders o ON oi.order_id = o.order_id
WHERE o.order_date BETWEEN '2024-01-15' AND '2024-01-17'
GROUP BY p.id, p.name
ORDER BY total_ordered DESC;

UPDATE products 
SET price = 80000.00 
WHERE id = 1;

DELETE FROM order_items 
WHERE order_item_id = 1;



