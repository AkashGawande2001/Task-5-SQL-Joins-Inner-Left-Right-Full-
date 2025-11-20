Create database Task_5

Use Task_5

CREATE TABLE Customers (
    CustomerID INT PRIMARY KEY,
    CustomerName VARCHAR(50)
);

CREATE TABLE Orders (
    OrderID INT PRIMARY KEY,
    CustomerID INT,
    Product VARCHAR(50)
);

INSERT INTO Customers VALUES
(1, 'Akash'),
(2, 'Vaibhav'),
(3, 'Pavan'),
(4, 'Ketan');

INSERT INTO Orders VALUES
(101, 1, 'Laptop'),
(102, 2, 'Mouse'),
(103, 2, 'Keyboard'),
(104, 5, 'Monitor');

--INNER JOIN

SELECT Customers.CustomerName, Orders.Product
FROM Customers
INNER JOIN Orders ON Customers.CustomerID = Orders.CustomerID;

-- LEFT JOIN

SELECT Customers.CustomerName, Orders.Product
FROM Customers
LEFT JOIN Orders ON Customers.CustomerID = Orders.CustomerID;

-- RIGHT JOIN

SELECT Customers.CustomerName, Orders.Product
FROM Customers
RIGHT JOIN Orders ON Customers.CustomerID = Orders.CustomerID;

-- CROSS JOIN

SELECT Customers.CustomerName, Orders.Product
FROM Customers
CROSS JOIN Orders;

-- FULL OUTER JOIN

SELECT Customers.CustomerName, Orders.Product
FROM Customers
FULL OUTER JOIN Orders ON Customers.CustomerID = Orders.CustomerID;

-- SELF OUTER JOIN

SELECT 
    A.CustomerName AS Customer1,
    B.CustomerName AS Customer2
FROM 
    Customers A
JOIN 
    Customers B ON A.CustomerID < B.CustomerID;
