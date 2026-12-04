SELECT * FROM Orders
WHERE quantity <= 0;

ALTER TABLE Orders
ADD CONSTRAINT chk_quantity
CHECK (quantity > 0);

DELETE FROM Orders
WHERE order_id = 1006;
ALTER TABLE Orders
ADD CONSTRAINT chk_quantity
CHECK (quantity > 0);

INSERT INTO Orders
(order_id, customer_id, product_id, order_date, quantity, total_amount)
VALUES
(1006, 1, 101, '2026-12-03', -2, 5000.00);

INSERT INTO Orders
(order_id, customer_id, product_id, order_date, quantity, total_amount)
VALUES
(1007, 1, 101, '2026-12-03', 0, 0.00);

INSERT INTO Orders
(order_id, customer_id, product_id, order_date, quantity, total_amount)
VALUES
(1008, 1, 101, '2026-12-03', 2, 110000.00);

INSERT INTO Orders
(order_id, customer_id, product_id, order_date, quantity, total_amount)
VALUES
(1009, 2, 103, '2026-12-03', 2, -3000.00);

SELECT * FROM Orders
WHERE order_id = 1009;

DELETE FROM Orders
WHERE order_id = 1009;

ALTER TABLE Orders
ADD CONSTRAINT chk_total_amount
CHECK (total_amount > 0);

INSERT INTO Orders
(order_id, customer_id, product_id, order_date, quantity, total_amount)
VALUES
(1009, 2, 103, '2026-12-03', 2, -3000.00);