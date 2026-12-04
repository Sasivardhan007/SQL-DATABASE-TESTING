SELECT
    Orders.order_id,
    Customers.customer_name,
    Products.product_name,
    Orders.quantity,
    Orders.total_amount
FROM Orders
JOIN Customers
    ON Orders.customer_id = Customers.customer_id
JOIN Products
    ON Orders.product_id = Products.product_id;