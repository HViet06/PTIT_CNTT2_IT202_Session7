USE ecommerce_db;

-- Bảng products
CREATE TABLE products (
    id INT PRIMARY KEY AUTO_INCREMENT,
    name VARCHAR(100) NOT NULL,
    price DECIMAL(10,2) NOT NULL
);

-- Bảng order_items
CREATE TABLE order_items (
    order_id INT NOT NULL,
    product_id INT NOT NULL,
    quantity INT NOT NULL
);
INSERT INTO products (name, price) VALUES
('iPhone 14', 22000000),
('iPhone 15 Pro', 28000000),
('MacBook Air M2', 29000000),
('iPad Pro', 25000000),
('Apple Watch', 12000000),
('AirPods Pro', 6000000),
('Magic Mouse', 3000000);

INSERT INTO order_items (order_id, product_id, quantity) VALUES
(1, 1, 2),
(1, 3, 1),
(2, 2, 1),
(3, 4, 2),
(4, 1, 1),
(5, 6, 3),
(6, 5, 1);
SELECT *
FROM products
WHERE id IN (
    SELECT product_id
    FROM order_items
);
