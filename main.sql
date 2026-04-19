CREATE TABLE Customers (
  CustomerID int PRIMARY KEY,
  FirstName varchar(255),
  LastName varchar(255),
  Email varchar(255),
  Address varchar(255),
  City varchar(255),
  State varchar(255),
  ZipCode varchar(10)
);

CREATE TABLE Orders (
  OrderID int PRIMARY KEY,
  CustomerID int,
  OrderDate date,
  Total decimal(10, 2),
  FOREIGN KEY (CustomerID) REFERENCES Customers(CustomerID)
);

CREATE TABLE Products (
  ProductID int PRIMARY KEY,
  ProductName varchar(255),
  UnitPrice decimal(10, 2),
  QuantityInStock int
);

CREATE TABLE OrderDetails (
  OrderID int,
  ProductID int,
  Quantity int,
  UnitPrice decimal(10, 2),
  PRIMARY KEY (OrderID, ProductID),
  FOREIGN KEY (OrderID) REFERENCES Orders(OrderID),
  FOREIGN KEY (ProductID) REFERENCES Products(ProductID)
);

INSERT INTO Customers (CustomerID, FirstName, LastName, Email, Address, City, State, ZipCode)
VALUES
(1, 'John', 'Doe', 'john.doe@example.com', '123 Main St', 'Anytown', 'CA', '12345'),
(2, 'Jane', 'Doe', 'jane.doe@example.com', '456 Elm St', 'Othertown', 'NY', '67890');

INSERT INTO Orders (OrderID, CustomerID, OrderDate, Total)
VALUES
(1, 1, '2022-01-01', 100.00),
(2, 1, '2022-01-15', 200.00),
(3, 2, '2022-02-01', 50.00);

INSERT INTO Products (ProductID, ProductName, UnitPrice, QuantityInStock)
VALUES
(1, 'Product A', 10.00, 100),
(2, 'Product B', 20.00, 50),
(3, 'Product C', 30.00, 200);

INSERT INTO OrderDetails (OrderID, ProductID, Quantity, UnitPrice)
VALUES
(1, 1, 5, 10.00),
(1, 2, 3, 20.00),
(2, 3, 2, 30.00),
(3, 1, 1, 10.00);

SELECT c.CustomerID, c.FirstName, c.LastName, o.OrderID, o.OrderDate, o.Total
FROM Customers c
JOIN Orders o ON c.CustomerID = o.CustomerID;

SELECT o.OrderID, p.ProductID, p.ProductName, od.Quantity, od.UnitPrice
FROM Orders o
JOIN OrderDetails od ON o.OrderID = od.OrderID
JOIN Products p ON od.ProductID = p.ProductID;

SELECT c.CustomerID, c.FirstName, c.LastName, SUM(o.Total) AS TotalSpent
FROM Customers c
JOIN Orders o ON c.CustomerID = o.CustomerID
GROUP BY c.CustomerID, c.FirstName, c.LastName;

SELECT p.ProductID, p.ProductName, SUM(od.Quantity) AS TotalQuantitySold
FROM Products p
JOIN OrderDetails od ON p.ProductID = od.ProductID
GROUP BY p.ProductID, p.ProductName;