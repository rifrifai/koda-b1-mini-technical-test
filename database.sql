-- CREATE DATABASE technical;

-- -- ===== Question 5 =====
-- CREATE TABLE Customers (
--     id      BIGINT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
--     name    VARCHAR(100) NOT NULL
-- );

-- INSERT INTO Customers(name) VALUES('Ana');
-- INSERT INTO Customers(name) VALUES('Budi');
-- INSERT INTO Customers(name) VALUES('Citra');
-- INSERT INTO Customers(name) VALUES('Dimas');
-- INSERT INTO Customers(name) VALUES('Eka');
-- INSERT INTO Customers(name) VALUES('Fajar');
-- SELECT * FROM Customers;

-- CREATE TABLE Products (
--     id          BIGINT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
--     name        VARCHAR(100) NOT NULL,
--     category    VARCHAR(100) NOT NULL,
--     price       BIGINT NOT NULL CHECK(price >= 0)
-- );
-- INSERT INTO Products(name, category, price) VALUES('Keyboard', 'Accessories', 300000);
-- INSERT INTO Products(name, category, price) VALUES('Mouse', 'Accessories', 150000);
-- INSERT INTO Products(name, category, price) VALUES('Headset', 'Accessories', 450000);
-- INSERT INTO Products(name, category, price) VALUES('Monitor', 'Electronics', 1500000);
-- INSERT INTO Products(name, category, price) VALUES('Webcam', 'Electronics', 500000);
-- INSERT INTO Products(name, category, price) VALUES('Laptop', 'Electronics', 7000000);
-- INSERT INTO Products(name, category, price) VALUES('USB Cable', 'Accessories', 50000);

-- CREATE TABLE Orders(
--     id          BIGINT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
--     customer_id BIGINT REFERENCES Customers(id),
--     status      VARCHAR(20) NOT NULL CHECK(status IN('COMPLETED', 'CANCELLED', 'PENDING'))
-- )
-- INSERT INTO Orders(customer_id, status) VALUES(3, 'COMPLETED');
-- INSERT INTO Orders(customer_id, status) VALUES(3, 'COMPLETED');
-- INSERT INTO Orders(customer_id, status) VALUES(4, 'COMPLETED');
-- INSERT INTO Orders(customer_id, status) VALUES(5, 'CANCELLED');
-- INSERT INTO Orders(customer_id, status) VALUES(4, 'COMPLETED');
-- INSERT INTO Orders(customer_id, status) VALUES(7, 'PENDING');
-- INSERT INTO Orders(customer_id, status) VALUES(8, 'COMPLETED');

-- CREATE TABLE Order_Items(
--     order_id    BIGINT REFERENCES Orders(id),
--     product_id  BIGINT REFERENCES Products(id),
--     quantity    INT NOT NULL CHECK(quantity > 0),
--     unit_price  BIGINT NOT NULL CHECK(unit_price >= 0),

--     PRIMARY KEY(order_id, product_id)
-- );
-- INSERT INTO Order_Items(order_id, product_id, quantity, unit_price) VALUES(2, 1, 1, 300000);
-- INSERT INTO Order_Items(order_id, product_id, quantity, unit_price) VALUES(2, 2, 2, 150000);
-- INSERT INTO Order_Items(order_id, product_id, quantity, unit_price) VALUES(3, 4, 1, 1500000);
-- INSERT INTO Order_Items(order_id, product_id, quantity, unit_price) VALUES(4, 3, 2, 450000);
-- INSERT INTO Order_Items(order_id, product_id, quantity, unit_price) VALUES(4, 5, 1, 500000);
-- INSERT INTO Order_Items(order_id, product_id, quantity, unit_price) VALUES(5, 4, 2, 1500000);
-- INSERT INTO Order_Items(order_id, product_id, quantity, unit_price) VALUES(6, 2, 2, 150000);
-- INSERT INTO Order_Items(order_id, product_id, quantity, unit_price) VALUES(7, 6, 1, 7000000);
-- INSERT INTO Order_Items(order_id, product_id, quantity, unit_price) VALUES(8, 7, 2, 50000);

-- -- ===== Question 6 =====
-- WITH TransactionPerOrder AS(
--     SELECT o.id, SUM(oi.quantity * oi.unit_price) AS total_amount
--     FROM Orders o
--     INNER JOIN Order_Items oi ON o.id = oi.order_id
--     WHERE o.status = 'COMPLETED'
--     GROUP BY o.id
-- ) SELECT t.id, c.name, t.total_amount
-- FROM TransactionPerOrder t 
-- INNER JOIN Customers c ON t.id = c.id 
-- ORDER BY t.id;

-- SELECT o.id, c.name, SUM(oi.quantity * oi.unit_price) AS total_amount
-- FROM Orders o
-- INNER JOIN Order_Items oi ON o.id = oi.order_id
-- INNER JOIN Customers c ON o.customer_id = c.id
-- WHERE o.status = 'COMPLETED'
-- GROUP BY o.id, c.name

-- -- ===== Question 7 =====
-- SELECT o.customer_id, c.name, SUM(oi.quantity * oi.unit_price) AS total_spending
-- FROM Orders o
-- INNER JOIN Customers c ON o.customer_id = c.id
-- INNER JOIN Order_Items oi ON oi.order_id = o.id 
-- WHERE o.status = 'COMPLETED'
-- GROUP BY o.customer_id, c.name
-- HAVING SUM(oi.quantity * oi.unit_price) >= 1000000
-- ORDER BY total_spending DESC, o.customer_id;

-- -- ===== Question 8 =====
-- SELECT id, name, price
-- FROM Products
-- WHERE price > (
--     SELECT AVG(price)
--     FROM Products
-- )
-- ORDER BY price DESC;

-- -- ===== Question 9 =====
-- SELECT c.id, c.name
-- FROM Customers c
-- WHERE NOT EXISTS (
--     SELECT status FROM Orders o
--     WHERE c.id = o.customer_id AND status = 'COMPLETED'
-- )
-- ORDER BY c.id;

-- SELECT c.id, c.name
-- FROM Customers c
-- INNER JOIN Orders o ON c.id = o.customer_id
-- WHERE o.status IN ('PENDING', 'CANCELLED')
-- ORDER BY c.id;

-- -- ==== Question 10 ====
-- hard to learn
WITH BestSellingProduct AS (
    SELECT p.id, p.category, p.name, SUM(oi.quantity) AS total_sold
    FROM Products p
    INNER JOIN Order_Items oi ON oi.product_id = p.id
    INNER JOIN Orders o ON o.id = oi.order_id
    WHERE o.status = 'COMPLETED'
    GROUP BY p.id, p.category, p.name
)
SELECT b1.category, b1.name, b1.total_sold
FROM BestSellingProduct b1
WHERE b1.total_sold = (
    SELECT MAX(b2.total_sold)
    FROM BestSellingProduct b2
    WHERE b2.category = b1.category
)
ORDER BY b1.category, b1.id
-- menggunakan cte ketika membutuhkan aggregation yang bertingkat, 
