USE ecommerce_db;

INSERT INTO orders (customer_id, order_date, total_amount) VALUES
(1, '2025-01-05', 1500000),
(2, '2025-01-06', 2300000),
(3, '2025-01-07', 800000),
(4, '2025-01-08', 3200000),
(5, '2025-01-09', 1200000);

SELECT *
FROM orders
WHERE total_amount > (
    SELECT AVG(total_amount)
    FROM orders
);
