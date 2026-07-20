-- Customer
INSERT INTO Customer (FullName, Phone, Address)
VALUES
('Ahmed Ali', '+90 555 111 2233', 'Eyüpsultan, Istanbul'),
('Sara Mohamed', '+90 555 222 3344', 'Fatih, Istanbul'),
('Mariam Youssef', '+90 555 444 5566', 'Üsküdar, Istanbul');

-- Employee
INSERT INTO Employee (FullName, Role, Phone, HireDate, Salary)
VALUES
('Maher Ibrahim', 'Chef', '+90 555 000 1111', '2022-01-15', 18000),
('Mohamed Hassan', 'Cashier', '+90 555 000 2222', '2023-03-01', 14000);

-- DiningTable (8 tables)
INSERT INTO DiningTable (TableNumber, Seats)
VALUES (1,4),(2,4),(3,4),(4,4),(5,6),(6,6),(7,2),(8,2);

-- Category
INSERT INTO Category (CategoryName) VALUES ('pie'),('dessert'),('drinks');

-- Product 
INSERT INTO Product (ProductName, UnitPrice, CategoryID)
VALUES
('meshaltet',240,1),
('alex hawawshi',220,1),
('basbosa',180,2),
('sutlac',120,2),
('water',20,3),
('cola',60,3);

-- Inventory
INSERT INTO Inventory (ProductID, QuantityInStock, ReorderLevel)
SELECT ProductID, 20, 5 FROM Product;

-- Supplier
INSERT INTO Supplier (SupplierName, Phone, Address)
VALUES
('Istanbul Foods Supplier', '+90 555 900 0001', 'Istanbul'),
('Drinks Wholesale', '+90 555 900 0002', 'Istanbul');

-- PurchaseOrder
INSERT INTO PurchaseOrder (SupplierID, Status)
VALUES (1,'Received'),(2,'Received');

-- PurchaseOrderItem
INSERT INTO PurchaseOrderItem (PurchaseOrderID, ProductID, Quantity, UnitCost)
VALUES
(1, (SELECT ProductID FROM Product WHERE ProductName='meshaltet'), 30, 150),
(1, (SELECT ProductID FROM Product WHERE ProductName='basbosa'),   20, 90),
(2, (SELECT ProductID FROM Product WHERE ProductName='cola'),      50, 35),
(2, (SELECT ProductID FROM Product WHERE ProductName='water'),     100, 5);

-- OrderHeader (mixed)
INSERT INTO OrderHeader (OrderType, TableID, CustomerID, EmployeeID, Notes)
VALUES
('Delivery', NULL, 1, 2, 'WhatsApp order'),
('Dine-in',  (SELECT TableID FROM DiningTable WHERE TableNumber=3), NULL, 2, NULL),
('Delivery', NULL, 2, 2, 'Paid via IBAN');

-- OrderItem
INSERT INTO OrderItem (OrderID, ProductID, Quantity, UnitPrice)
VALUES
(1, (SELECT ProductID FROM Product WHERE ProductName='meshaltet'), 2, 240),
(1, (SELECT ProductID FROM Product WHERE ProductName='water'),     2, 20),
(2, (SELECT ProductID FROM Product WHERE ProductName='alex hawawshi'), 1, 220),
(2, (SELECT ProductID FROM Product WHERE ProductName='cola'),      1, 60),
(3, (SELECT ProductID FROM Product WHERE ProductName='basbosa'),   2, 180);

-- Payment (one per order)
INSERT INTO Payment (OrderID, PaymentMethod, PaidAmount)
VALUES
(1,'Cash',  (SELECT SUM(Quantity*UnitPrice) FROM OrderItem WHERE OrderID=1)),
(2,'Card',  (SELECT SUM(Quantity*UnitPrice) FROM OrderItem WHERE OrderID=2)),
(3,'IBAN',  (SELECT SUM(Quantity*UnitPrice) FROM OrderItem WHERE OrderID=3));
