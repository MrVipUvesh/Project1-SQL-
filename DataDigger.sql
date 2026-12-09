-- Creating a new DataBase
CREATE DATABASE Project1;

-- Using the new DataBase
USE Project1;

-- Creating Customers table
CREATE TABLE Customers(
  CustomerID INTEGER PRIMARY KEY,
  Name VARCHAR(20) NOT NULL,
  Email VARCHAR(50) UNIQUE,
  Address VARCHAR(100)
);

-- Inserting records into Customers table
INSERT INTO Customers (CustomerID, Name, Email, Address)
VALUES
(1, 'Rahul Sharma', 'rahul.sharma@gmail.com', 'Mumbai, Maharashtra'),
(2, 'Priya Patel', 'priya.patel@gmail.com', 'Surat, Gujarat'),
(3, 'Amit Verma', 'amit.verma@gmail.com', 'Delhi, India'),
(4, 'Sneha Gupta', 'sneha.gupta@gmail.com', 'Pune, Maharashtra'),
(5, 'Alice White', 'alice.white@gmail.com', 'Ahmedabad, Gujarat'),
(6, 'Neha Singh', 'neha.singh@gmail.com', 'Jaipur, Rajasthan'),
(7, 'Karan Shah', 'karan.shah@gmail.com', 'Vadodara, Gujarat'),
(8, 'Ananya Reddy', 'ananya.reddy@gmail.com', 'Hyderabad, Telangana'),
(9, 'Vikram Joshi', 'vikram.joshi@gmail.com', 'Bangalore, Karnataka'),
(10, 'Alice Johnson', 'alice.johnson@gmail.com', 'Rajkot, Gujarat'),
(11, 'Rohan Kumar', 'rohan.kumar@gmail.com', 'Chennai, Tamil Nadu'),
(12, 'Kavita Mishra', 'kavita.mishra@gmail.com', 'Lucknow, Uttar Pradesh'),
(13, 'Sahil Agarwal', 'sahil.agarwal@gmail.com', 'Kolkata, West Bengal'),
(14, 'Meera Nair', 'meera.nair@gmail.com', 'Kochi, Kerala'),
(15, 'Aditya Jain', 'aditya.jain@gmail.com', 'Indore, Madhya Pradesh'),
(16, 'Alice Brown', 'alice.brown@gmail.com', 'Chandigarh, India'),
(17, 'Dev Patel', 'dev.patel@gmail.com', 'Surat, Gujarat'),
(18, 'Riya Kapoor', 'riya.kapoor@gmail.com', 'Gurugram, Haryana'),
(19, 'Manish Tiwari', 'manish.tiwari@gmail.com', 'Bhopal, Madhya Pradesh'),
(20, 'Tanya Roy', 'tanya.roy@gmail.com', 'Patna, Bihar');

-- Retrieve all customers details
SELECT * FROM Customers;

-- Updating a customer's address
UPDATE Customers
SET Address = 'Rajkot, Gujarat'
WHERE Name = 'Rahul Sharma';

-- Deleting a customer using their CustomerID
DELETE FROM Customers
WHERE CustomerID = 8;

-- Displaying customers whose name is 'Alice'
SELECT * FROM Customers
WHERE Name LIKE 'Alice%';

-- ====================================================================================================================================================================================================================

-- Creating Orders table
CREATE TABLE Orders(
  OrderID INTEGER PRIMARY KEY,
  CustomerID INTEGER,
  OrderDate DATE,
  TotalAmount DECIMAL(10,2),
  FOREIGN KEY (CustomerID) REFERENCES Customers(CustomerID)
);

-- Inserting records into Orders table
INSERT INTO Orders (OrderID, CustomerID, OrderDate, TotalAmount)
VALUES
(1, 1, '2026-01-05', 2500.00),
(2, 2, '2026-01-07', 1500.50),
(3, 3, '2026-01-10', 3200.00),
(4, 4, '2026-01-12', 4500.75),
(5, 5, '2026-01-15', 1200.00),
(6, 6, '2026-01-18', 2750.25),
(7, 7, '2026-01-20', 1800.00),
-- There's no record 8 because we have removed CustomerID 8, so it may this error "Error: FOREIGN KEY constraint failed"
(9, 9, '2026-01-25', 2100.50),
(10, 10, '2026-01-28', 3500.00),
(11, 11, '2026-02-01', 4200.00),
(12, 12, '2026-02-03', 950.00),
(13, 13, '2026-02-05', 6800.75),
(14, 14, '2026-02-08', 2300.00),
(15, 15, '2026-02-10', 1750.50),
(16, 16, '2026-02-12', 3900.00),
(17, 17, '2026-02-15', 5100.25),
(18, 18, '2026-02-18', 1450.00),
(19, 19, '2026-02-20', 2950.00),
(20, 20, '2026-02-22', 6200.50);

-- Retrieving all orders made by a specific customer
SELECT * FROM Orders
WHERE CustomerID = 10;

-- Updating an order's total amount
UPDATE Orders
SET TotalAmount = 4500
WHERE CustomerID = 11;

-- Deleting an order using it's OrderID
DELETE FROM Orders
WHERE OrderID = 19;

-- Retrieving orders placed in last 30 days
SELECT * FROM Orders
WHERE OrderDate BETWEEN '2026-02-01' AND '2026-02-28';

-- Retrieving the highest, lowest and average order amount using aggregate functions
SELECT MAX(TotalAmount) AS 'Highest Amount', MIN(TotalAmount) AS 'Lowest Amount', AVG(TotalAmount) AS 'Average Amount'
FROM Orders;

-- ====================================================================================================================================================================================================================

-- Creating Products table
CREATE TABLE Products(
  ProductID INTEGER PRIMARY KEY,
  ProductName VARCHAR(20) NOT NULL,
  Price DECIMAL(10,2),
  Stock INT
);

-- Inserting records into Products table
INSERT INTO Products (ProductID, ProductName, Price, Stock)
VALUES
(1, 'Laptop', 55000.00, 12),
(2, 'Wireless Mouse', 799.00, 25),
(3, 'Keyboard', 1499.00, 0),
(4, 'Headphones', 1999.00, 15),
(5, 'USB Drive', 599.00, 0),
(6, 'Smart Watch', 1799.00, 0),
(7, 'Smartphone', 25000.00, 18),
(8, 'Tablet', 18500.00, 10),
(9, 'Monitor', 12500.00, 8),
(10, 'Printer', 8500.00, 6),
(11, 'Gaming Console', 35000.00, 5),
(12, 'Webcam', 3200.00, 20),
(13, 'Bluetooth Speaker', 2800.00, 14),
(14, 'Power Bank', 2400.00, 30),
(15, 'Router', 2200.00, 9),
(16, 'Microphone', 4500.00, 7),
(17, 'External HDD', 5200.00, 11),
(18, 'SSD Drive', 6500.00, 16),
(19, 'Projector', 42000.00, 3),
(20, 'Graphics Card', 48000.00, 4);

-- Retrieving all products sorted by price in descending order
SELECT * FROM Products
ORDER BY Price DESC;

-- Updating price of a specific product
UPDATE Products
SET Price = 7000
WHERE ProductID = 18; -- We have used ProductID to update. Because product's specification also matters in deciding price. If we have used ProductName, every product with that name would have been changed.ALTER

-- Deleting products with stock 0
DELETE FROM Products
WHERE Stock = 0;

-- Retrieving products whose price is between 500 and 2000
SELECT * FROM Products
WHERE Price BETWEEN 500 AND 2000;

-- Retrieving the most expensive and cheapest product using MAX() and MIN()
SELECT MAX(Price) AS 'Most Expensive', MIN(Price) AS 'Cheapest' FROM Products;

-- ====================================================================================================================================================================================================================

-- Creating OrderDetails table
CREATE TABLE OrderDetails(
  OrderDetailID INT PRIMARY KEY,
  OrderID INT,
  ProductID INT,
  Quantity INT,
  SubTotal DECIMAL(10,2),
  FOREIGN KEY (OrderID) REFERENCES Orders(OrderID),
  FOREIGN KEY (ProductID) REFERENCES Products(ProductID)
);

-- Inserting records into OrderDetails table
INSERT INTO OrderDetails
(OrderDetailID, OrderID, ProductID, Quantity, SubTotal)
VALUES
(1, 1, 1, 2, 110000.00),
(2, 2, 2, 3, 2397.00),
(3, 3, 4, 1, 1999.00),
(4, 4, 7, 1, 25000.00),
(5, 5, 8, 2, 37000.00),
(6, 6, 9, 1, 12500.00),
(7, 7, 10, 2, 17000.00),
-- There's no record 8 because we have removed OrderID 8, so it may cause this error "Error: FOREIGN KEY constraint failed"
(9, 9, 11, 1, 35000.00),
(10, 10, 12, 2, 6400.00),
(11, 11, 1, 1, 55000.00),
(12, 12, 2, 2, 1598.00),
-- There's no record 13 because we have removed ProductID 3, so it may cause this error "Error: FOREIGN KEY constraint failed"
(13, 13, 13, 1, 2800.00),
(14, 14, 14, 3, 7200.00),
(15, 15, 15, 2, 4400.00),
(16, 16, 16, 1, 4500.00),
(17, 17, 17, 2, 10400.00),
(18, 18, 18, 1, 7000.00),
-- There's no record 19 because we have removed OrderID 19, so it may cause this error "Error: FOREIGN KEY constraint failed"
(20, 20, 20, 1, 48000.00);

-- Retrieving all order details for a specific order
SELECT * FROM OrderDetails
WHERE OrderDetailID = 11;

-- Calculating the total revenue generated from all orders using SUM()
SELECT SUM(SubTotal) AS 'Revenue Generated' FROM OrderDetails;

-- Retrieving the top 3 most ordered products
SELECT ProductID, COUNT(ProductID) AS 'TotalOrders' FROM OrderDetails
GROUP BY ProductID
ORDER BY TotalOrders DESC
LIMIT 3;

-- Counting how many times a specific product has been sold using COUNT()
SELECT ProductID, COUNT(ProductID) AS 'TotalOrders' FROM OrderDetails
GROUP BY ProductID;