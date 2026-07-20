--Connection 1: Category → Product (Product.CategoryID)

SELECT p.ProductID, p.ProductName, p.UnitPrice, c.CategoryName
FROM Product p
JOIN Category c ON p.CategoryID = c.CategoryID;  
--Purpose: Displays each product with its category name.


SELECT p.*
FROM Product p
WHERE p.CategoryID = (SELECT CategoryID FROM Category WHERE CategoryName = 'drinks');  
--Purpose: Lists all products that belong to a specific category.


UPDATE Product 
SET IsAvailable = 0
WHERE ProductName = 'cola';
--Purpose: Updates product availability (e.g., mark an item as not available).

--Connection 2: Product → Inventory (Inventory.ProductID)

SELECT p.ProductName, i.QuantityInStock, i.ReorderLevel
FROM Inventory i
JOIN Product p ON i.ProductID = p.ProductID;
--Purpose: Shows current stock levels for each product.



SELECT p.ProductName, i.QuantityInStock
FROM Inventory i
JOIN Product p ON i.ProductID = p.ProductID
WHERE i.QuantityInStock <= i.ReorderLevel;
--Purpose: Finds products that need restocking.


UPDATE Inventory
SET QuantityInStock = QuantityInStock - 1,
    UpdatedAt = GETDATE()
WHERE ProductID = 1;
--Purpose: Reduces stock after selling an item.

--Connection 3: Customer → OrderHeader (OrderHeader.CustomerID)

SELECT o.OrderID, o.OrderDateTime, o.OrderType, c.FullName, c.Phone
FROM OrderHeader o
JOIN Customer c ON o.CustomerID = c.CustomerID;  
--Purpose: Displays delivery orders with customer information.

SELECT c.FullName, COUNT(*) AS TotalOrders
FROM Customer c
JOIN OrderHeader o ON c.CustomerID = o.CustomerID
GROUP BY c.FullName;
--Purpose: Counts orders per customer.


SELECT *
FROM OrderHeader
WHERE CustomerID = (SELECT CustomerID FROM Customer WHERE Phone = '+90 555 111 2233');  
--Purpose: Retrieves all orders for a specific customer.


--Connection 4: Employee → OrderHeader (OrderHeader.EmployeeID)

SELECT o.OrderID, o.OrderType, o.OrderDateTime, e.FullName AS EmployeeName
FROM OrderHeader o
JOIN Employee e ON o.EmployeeID = e.EmployeeID; 
--Purpose: Shows which employee recorded each order.

SELECT e.FullName, COUNT(*) AS OrdersHandled
FROM Employee e
JOIN OrderHeader o ON e.EmployeeID = o.EmployeeID
GROUP BY e.FullName;
--Purpose: Counts how many orders each employee handled.

UPDATE OrderHeader
SET Status = 'Completed'
WHERE OrderID = 1;
--Purpose: Updates an order status.

--Connection 5: DiningTable → OrderHeader (OrderHeader.TableID)

SELECT o.OrderID, t.TableNumber, o.OrderDateTime
FROM OrderHeader o
JOIN DiningTable t ON o.TableID = t.TableID
WHERE o.OrderType = 'Dine-in';
--Purpose: Displays dine-in orders with table numbers.

SELECT t.TableNumber, COUNT(*) AS TotalOrdersOnTable
FROM OrderHeader o
JOIN DiningTable t ON o.TableID = t.TableID
GROUP BY t.TableNumber;
--Purpose: Counts orders per table.


UPDATE DiningTable
SET IsActive = 0
WHERE TableNumber = 8;
--Purpose: Disables a table (e.g., maintenance).

--Connection 6: OrderHeader → OrderItem (OrderItem.OrderID)

SELECT oi.OrderID, SUM(oi.Quantity * oi.UnitPrice) AS OrderTotal
FROM OrderItem oi
GROUP BY oi.OrderID;
--Purpose: Calculates total amount for each order.

SELECT o.OrderID, o.OrderType, p.ProductName, oi.Quantity, oi.UnitPrice
FROM OrderHeader o
JOIN OrderItem oi ON o.OrderID = oi.OrderID
JOIN Product p ON oi.ProductID = p.ProductID;
--Purpose: Shows full order details (items and quantities).

DELETE FROM OrderItem
WHERE OrderID = 3;
--Purpose: Removes all items from a specific order.

--Connection 7: Product → OrderItem (OrderItem.ProductID)

SELECT p.ProductName, SUM(oi.Quantity) AS TotalQtySold
FROM OrderItem oi
JOIN Product p ON oi.ProductID = p.ProductID
GROUP BY p.ProductName
ORDER BY TotalQtySold DESC;
--Purpose: Identifies best-selling products.

SELECT p.ProductName, SUM(oi.Quantity * oi.UnitPrice) AS TotalSales
FROM OrderItem oi
JOIN Product p ON oi.ProductID = p.ProductID
GROUP BY p.ProductName
ORDER BY TotalSales DESC;
--Purpose: Calculates total sales per product.

UPDATE OrderItem
SET Quantity = Quantity + 1
WHERE OrderID = 1 AND ProductID = 1;
--Purpose: Updates quantity for an item in an order.


--Connection 8: OrderHeader → Payment (Payment.OrderID)

SELECT o.OrderID, p.PaymentMethod, p.PaidAmount, p.PaidAt
FROM OrderHeader o
JOIN Payment p ON o.OrderID = p.OrderID;
--Purpose: Displays payment details for each order.

SELECT PaymentMethod, SUM(PaidAmount) AS TotalSales
FROM Payment
GROUP BY PaymentMethod;
--Purpose: Summarizes sales by payment method.

UPDATE Payment
SET PaymentMethod = 'Cash'
WHERE OrderID = 3;
--Purpose: Changes the payment method for a specific order.


--Connection 9: Supplier → PurchaseOrder (PurchaseOrder.SupplierID)

SELECT po.PurchaseOrderID, s.SupplierName, po.OrderDate, po.Status
FROM PurchaseOrder po
JOIN Supplier s ON po.SupplierID = s.SupplierID;
--Purpose: Shows purchase orders with supplier names.

SELECT s.SupplierName, COUNT(*) AS TotalPurchaseOrders
FROM Supplier s
JOIN PurchaseOrder po ON s.SupplierID = po.SupplierID
GROUP BY s.SupplierName;
--Purpose: Counts purchase orders per supplier.

UPDATE PurchaseOrder
SET Status = 'Received'
WHERE PurchaseOrderID = 1;
--Purpose: Updates purchase order status.

--Connection 10: PurchaseOrder → PurchaseOrderItem (PurchaseOrderItem.PurchaseOrderID)

SELECT poi.PurchaseOrderID, pr.ProductName, poi.Quantity, poi.UnitCost
FROM PurchaseOrderItem poi
JOIN Product pr ON poi.ProductID = pr.ProductID
WHERE poi.PurchaseOrderID = 1;
--Purpose: Displays items inside a specific purchase order.

SELECT PurchaseOrderID, SUM(Quantity * UnitCost) AS TotalCost
FROM PurchaseOrderItem
GROUP BY PurchaseOrderID;
--Purpose: Calculates total cost for each purchase order.

DELETE FROM PurchaseOrderItem
WHERE PurchaseOrderID = 2;
--Purpose: Removes all items from a purchase order.


--Connection 11: Product → PurchaseOrderItem (PurchaseOrderItem.ProductID)

SELECT pr.ProductName, SUM(poi.Quantity) AS TotalPurchasedQty
FROM PurchaseOrderItem poi
JOIN Product pr ON poi.ProductID = pr.ProductID
GROUP BY pr.ProductName
ORDER BY TotalPurchasedQty DESC;
--Purpose: Shows which products are purchased most.

SELECT pr.ProductName, CAST(AVG(poi.UnitCost )AS DECIMAL(5,2)) AS AvgUnitCost
FROM PurchaseOrderItem poi
JOIN Product pr ON poi.ProductID = pr.ProductID
GROUP BY pr.ProductName;
--Purpose: Calculates average purchase cost per product.

SELECT *
FROM PurchaseOrderItem
WHERE ProductID = 1;
--Purpose: Retrieves all purchase records for a specific product.
 