-- Tạo database
CREATE DATABASE ecommerce_db;
USE ecommerce_db;

-- Bảng customers
CREATE TABLE customers (
    id INT PRIMARY KEY AUTO_INCREMENT,
    name VARCHAR(100) NOT NULL,
    email VARCHAR(100) UNIQUE NOT NULL
);

-- Bảng orders
CREATE TABLE orders (
    id INT PRIMARY KEY AUTO_INCREMENT,
    customer_id INT NOT NULL,
    order_date DATE,
    total_amount DECIMAL(10,2),
    FOREIGN KEY (customer_id) REFERENCES customers(id)
);

INSERT INTO customers (name, email) VALUES
('Nguyễn Văn A', 'a@gmail.com'),
('Trần Thị B', 'b@gmail.com'),
('Lê Văn C', 'c@gmail.com'),
('Phạm Thị D', 'd@gmail.com'),
('Hoàng Văn E', 'e@gmail.com'),
('Đỗ Thị F', 'f@gmail.com'),
('Vũ Văn G', 'g@gmail.com');

INSERT INTO orders (customer_id, order_date, total_amount) VALUES
(1, '2025-01-05', 1500000),
(2, '2025-01-06', 2300000),
(1, '2025-01-10', 800000),
(3, '2025-01-12', 1200000),
(4, '2025-01-15', 500000),
(2, '2025-01-18', 900000),
(5, '2025-01-20', 3000000);

SELECT *
FROM customers
WHERE id IN (
    SELECT customer_id
    FROM orders
);
