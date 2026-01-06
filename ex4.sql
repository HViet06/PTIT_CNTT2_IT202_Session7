USE ecommerce_db;

INSERT INTO customers (name, email) VALUES
('Nguyễn Văn A', 'a1@gmail.com'),
('Trần Thị B', 'b1@gmail.com'),
('Lê Văn C', 'c1@gmail.com'),
('Phạm Thị D', 'd1@gmail.com'),
('Hoàng Văn E', 'e1@gmail.com');

INSERT INTO orders (customer_id, order_date, total_amount) VALUES
(1, '2025-01-01', 1500000),
(1, '2025-01-03', 2000000),
(2, '2025-01-05', 1800000),
(3, '2025-01-07', 900000),
(3, '2025-01-10', 1200000),
(5, '2025-01-12', 2500000);

SELECT 
    name,
    (
        SELECT COUNT(*)
        FROM orders
        WHERE orders.customer_id = customers.id
    ) so_luong_don_hang
FROM customers;

