
CREATE DATABASE demo_rank_db;
USE demo_rank_db;


CREATE TABLE customers (
    customer_id INT PRIMARY KEY AUTO_INCREMENT,
    customer_name VARCHAR(100),
    total_orders INT
);


INSERT INTO customers (customer_name, total_orders) VALUES
('An', 50),
('Bình', 120),
('Chi', 600),
('Dũng', NULL),
('Em', 300),
('Phúc', 10);


SELECT 
    customer_id,
    customer_name,
    total_orders,
    CASE 
        WHEN total_orders IS NULL THEN 'Khách mới'
        WHEN total_orders > 500 THEN 'Kim Cương'
        WHEN total_orders BETWEEN 100 AND 500 THEN 'Vàng'
        ELSE 'Bạc'
    END AS Xep_Hang
FROM customers;