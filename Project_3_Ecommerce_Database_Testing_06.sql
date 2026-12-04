INSERT INTO Orders
(order_id, customer_id, product_id, order_date, quantity, total_amount)
VALUES
(1001, 1, 101, '2026-12-01', 1, 55000.00),
(1002, 2, 103, '2026-12-01', 2, 3000.00),
(1003, 3, 102, '2026-12-02', 1, 25000.00),
(1004, 4, 104, '2026-12-02', 2, 1600.00),
(1005, 5, 105, '2026-12-03', 1, 12000.00);
SELECT * FROM Orders;
SELECT COUNT(*) AS total_orders FROM Orders;