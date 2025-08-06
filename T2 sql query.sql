CREATE DATABASE ECommerceDB;
USE ECommerceDB;

CREATE TABLE Customer (
    CustomerID INT AUTO_INCREMENT PRIMARY KEY,
    Name VARCHAR(100) NOT NULL,
    Email VARCHAR(100) UNIQUE,
    Phone VARCHAR(15),
    Address VARCHAR(255)
);

CREATE TABLE Category (
    CategoryID INT AUTO_INCREMENT PRIMARY KEY,
    Name VARCHAR(50) NOT NULL
);

CREATE TABLE Product (
    ProductID INT AUTO_INCREMENT PRIMARY KEY,
    Name VARCHAR(100) NOT NULL,
    Price DECIMAL(10,2) NOT NULL,
    Stock INT DEFAULT 0,
    CategoryID INT,
    FOREIGN KEY (CategoryID) REFERENCES Category(CategoryID)
);

CREATE TABLE `Order` (
    OrderID INT AUTO_INCREMENT PRIMARY KEY,
    CustomerID INT,
    OrderDate DATE,
    TotalAmount DECIMAL(10,2),
    FOREIGN KEY (CustomerID) REFERENCES Customer(CustomerID)
);

CREATE TABLE OrderItem (
    OrderItemID INT AUTO_INCREMENT PRIMARY KEY,
    OrderID INT,
    ProductID INT,
    Quantity INT NOT NULL,
    Price DECIMAL(10,2) NOT NULL,
    FOREIGN KEY (OrderID) REFERENCES `Order`(OrderID),
    FOREIGN KEY (ProductID) REFERENCES Product(ProductID)
);

USE ECommerceDB;
INSERT INTO Category (Name) VALUES 
('Electronics'),
('Books'),
('Clothing');

INSERT INTO Product (Name, Price, Stock, CategoryID) VALUES 
('Smartphone', 14999.00, 50, 1),
('Laptop', 45999.00, 30, 1),
('T-Shirt', 499.00, 100, 3),
('Novel - The Alchemist', 299.00, 40, 2);

INSERT INTO Customer (Name, Email, Phone, Address) VALUES 
('Anisha S.', 'anisha@example.com', '9876543210', 'Tirupur, Tamil Nadu'),
('Rahul Sharma', 'rahul@example.com', '9123456789', 'Chennai, Tamil Nadu');

INSERT INTO `Order` (CustomerID, OrderDate, TotalAmount) VALUES 
(1, '2025-08-01', 15498.00),
(2, '2025-08-03', 52998.00);

INSERT INTO OrderItem (OrderID, ProductID, Quantity, Price) VALUES 
(1, 1, 1, 14999.00),  -- Smartphone
(1, 4, 1, 299.00),    -- Novel
(2, 2, 1, 45999.00),  -- Laptop
(2, 3, 2, 350.00);    -- T-Shirts

INSERT INTO Product (Name, Price, Stock, CategoryID)
VALUES ('Washing Machine', 18999.00, NULL, 1);  -- Stock unknown

INSERT INTO Product (Name, Price, CategoryID)
VALUES ('Gaming Mouse', 999.00, 1);  -- Stock will default to 0

UPDATE Customer
SET Phone = '9000011111'
WHERE CustomerID = 2;

DELETE FROM Product
WHERE ProductID = 6; 

