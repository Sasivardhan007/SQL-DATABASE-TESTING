INSERT INTO Products
(product_id, product_name, price, stock_quantity, category)
VALUES
(101, 'Laptop', 55000.00, 10, 'Electronics'),
(102, 'Smartphone', 25000.00, 15, 'Electronics'),
(103, 'Headphones', 1500.00, 30, 'Accessories'),
(104, 'Keyboard', 800.00, 20, 'Accessories'),
(105, 'Monitor', 12000.00, 8, 'Electronics');
SELECT * FROM Products;
SELECT COUNT(*) AS total_products FROM Products;