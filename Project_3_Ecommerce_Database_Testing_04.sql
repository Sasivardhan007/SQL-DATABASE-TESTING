INSERT INTO Customers
(customer_id, customer_name, email, city, age)
VALUES
(1, 'Rahul', 'rahul@gmail.com', 'Hyderabad', 24),
(2, 'Priya', 'priya@gmail.com', 'Vijayawada', 22),
(3, 'Arjun', 'arjun@gmail.com', 'Vizag', 26),
(4, 'Sneha', 'sneha@gmail.com', 'Hyderabad', 23),
(5, 'Kiran', 'kiran@gmail.com', 'Eluru', 25);
SELECT * FROM Customers;
SELECT COUNT(*) AS total_products FROM Products;