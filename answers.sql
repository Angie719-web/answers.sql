-- 1. Create a new database called salesDB
CREATE DATABASE IF NOT EXISTS salesDB;

-- Use the salesDB database
USE salesDB;

-- 2. Create a table called Customers
CREATE TABLE Customers (
    CustomerID INT AUTO_INCREMENT PRIMARY KEY,
    Name VARCHAR(100),
    Email VARCHAR(100),
    Phone VARCHAR(20)
);

-- 3. Create a table called Products
CREATE TABLE Products (
    ProductID INT AUTO_INCREMENT PRIMARY KEY,
    ProductName VARCHAR(100),
    Price DECIMAL(10, 2)
);

-- 4. Create a table called Orders
CREATE TABLE Orders (
    OrderID INT AUTO_INCREMENT PRIMARY KEY,
    CustomerID INT,
    OrderDate DATE,
    FOREIGN KEY (CustomerID) REFERENCES Customers(CustomerID)
);

-- 5. Create a table called OrderDetails (Many-to-Many between Orders and Products)
CREATE TABLE OrderDetails (
    OrderDetailID INT AUTO_INCREMENT PRIMARY KEY,
    OrderID INT,
    ProductID INT,
    Quantity INT,
    FOREIGN KEY (OrderID) REFERENCES Orders(OrderID),
    FOREIGN KEY (ProductID) REFERENCES Products(ProductID)
);

-- 6. Insert sample data into Customers
INSERT INTO Customers (Name, Email, Phone) VALUES
('Alice Johnson', 'alice@example.com', '123-456-7890'),
('Bob Smith', 'bob@example.com', '987-654-3210');

-- 7. Insert sample data into Products
INSERT INTO Products (ProductName, Price) VALUES
('Laptop', 1200.00),
('Smartphone', 800.00),
('Headphones', 150.00);

-- 8. Insert sample data into Orders
INSERT INTO Orders (CustomerID, OrderDate) VALUES
(1, '2025-08-01'),
(2, '2025-08-02');

-- 9. Insert sample data into OrderDetails
INSERT INTO OrderDetails (OrderID, ProductID, Quantity) VALUES
(1, 1, 1), -- Alice bought 1 Laptop
(1, 3, 2), -- Alice bought 2 Headphones
(2, 2, 1); -- Bob bought 1 Smartphone

-- 10. Drop (delete) the database called demo if exists
DROP DATABASE IF EXISTS demo;


