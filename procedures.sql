--1
CREATE PROCEDURE sp_AddCustomer
    @FullName NVARCHAR(100),
    @Phone VARCHAR(20),
    @Address NVARCHAR(200)
AS
BEGIN
    INSERT INTO Customer (FullName, Phone, Address)
    VALUES (@FullName, @Phone, @Address);
END;
--Example Execution
EXEC sp_AddCustomer 
    @FullName = 'Hassan Ali',
    @Phone = '+90 555 777 8888',
    @Address = 'Istanbul';
--Purpose: Adds a new customer record to the Customer table.

--2
CREATE PROCEDURE sp_CreateOrder
    @OrderType NVARCHAR(20),
    @CustomerID INT,
    @EmployeeID INT
AS
BEGIN
    INSERT INTO OrderHeader (OrderType, CustomerID, EmployeeID)
    VALUES (@OrderType, @CustomerID, @EmployeeID);
END;
--Execution
EXEC sp_CreateOrder 
    @OrderType = 'Delivery',
    @CustomerID = 1,
    @EmployeeID = 2;

--Purpose: Creates a new order and stores its main information.

--3
CREATE PROCEDURE sp_AddOrderItem
    @OrderID INT,
    @ProductID INT,
    @Quantity INT
AS
BEGIN
    DECLARE @Price DECIMAL(10,2);

    SELECT @Price = UnitPrice
    FROM Product
    WHERE ProductID = @ProductID;

    INSERT INTO OrderItem (OrderID, ProductID, Quantity, UnitPrice)
    VALUES (@OrderID, @ProductID, @Quantity, @Price);
END;

--Execution
EXEC sp_AddOrderItem 
    @OrderID = 1,
    @ProductID = 2,
    @Quantity = 2;
--Purpose: Adds products and quantities to an existing order.

--4
CREATE PROCEDURE sp_GetOrderDetails
    @OrderID INT
AS
BEGIN
    SELECT 
        o.OrderID,
        p.ProductName,
        oi.Quantity,
        oi.UnitPrice,
        (oi.Quantity * oi.UnitPrice) AS TotalPrice
    FROM OrderHeader o
    JOIN OrderItem oi ON o.OrderID = oi.OrderID
    JOIN Product p ON oi.ProductID = p.ProductID
    WHERE o.OrderID = @OrderID;
END;
--Execution
EXEC sp_GetOrderDetails @OrderID = 1;
--Purpose: Displays detailed information for a specific order.





--5
CREATE PROCEDURE sp_DailySales
    @Date DATE
AS
BEGIN
    SELECT 
        @Date AS SalesDate,
        SUM(PaidAmount) AS TotalSales
    FROM Payment
    WHERE CAST(PaidAt AS DATE) = @Date;
END;
--Execution
EXEC sp_DailySales '2026-01-04';
--Purpose: Calculates total sales for a specific day.
