-- 1) Customer
CREATE TABLE Customer (
    CustomerID INT IDENTITY(1,1) PRIMARY KEY,
    FullName NVARCHAR(100) NOT NULL,
    Phone VARCHAR(20) NOT NULL UNIQUE,
    Address NVARCHAR(200) NULL,
    CreatedAt DATETIME NOT NULL DEFAULT GETDATE()
);

-- 2) Employee
CREATE TABLE Employee (
    EmployeeID INT IDENTITY(1,1) PRIMARY KEY,
    FullName NVARCHAR(100) NOT NULL,
    Role NVARCHAR(50) NOT NULL,       -- Chef, Cashier, Owner
    Phone VARCHAR(20) NULL,
    HireDate DATE NOT NULL,
    Salary DECIMAL(10,2) NOT NULL
);

-- 3) DiningTable
CREATE TABLE DiningTable (
    TableID INT IDENTITY(1,1) PRIMARY KEY,
    TableNumber INT NOT NULL UNIQUE,
    Seats INT NOT NULL,
    IsActive BIT NOT NULL DEFAULT 1
);

-- 4) Category
CREATE TABLE Category (
    CategoryID INT IDENTITY(1,1) PRIMARY KEY,
    CategoryName NVARCHAR(50) NOT NULL UNIQUE
);

-- 5) Product
CREATE TABLE Product (
    ProductID INT IDENTITY(1,1) PRIMARY KEY,
    ProductName NVARCHAR(120) NOT NULL UNIQUE,
    UnitPrice DECIMAL(10,2) NOT NULL,
    CategoryID INT NOT NULL,
    IsAvailable BIT NOT NULL DEFAULT 1,
    CONSTRAINT FK_Product_Category
        FOREIGN KEY (CategoryID) REFERENCES Category(CategoryID)
);

-- 6) OrderHeader
CREATE TABLE OrderHeader (
    OrderID INT IDENTITY(1,1) PRIMARY KEY,
    OrderDateTime DATETIME NOT NULL DEFAULT GETDATE(),
    OrderType NVARCHAR(20) NOT NULL,          -- Dine-in, Delivery, Takeaway
    TableID INT NULL,                          -- NULL for delivery
    CustomerID INT NULL,                       -- NULL for dine-in (if no customer info)
    EmployeeID INT NOT NULL,                   -- cashier who recorded it
    Status NVARCHAR(20) NOT NULL DEFAULT 'Completed',
    Notes NVARCHAR(200) NULL,
    CONSTRAINT FK_Order_Table
        FOREIGN KEY (TableID) REFERENCES DiningTable(TableID),
    CONSTRAINT FK_Order_Customer
        FOREIGN KEY (CustomerID) REFERENCES Customer(CustomerID),
    CONSTRAINT FK_Order_Employee
        FOREIGN KEY (EmployeeID) REFERENCES Employee(EmployeeID)
);

-- 7) OrderItem
CREATE TABLE OrderItem (
    OrderItemID INT IDENTITY(1,1) PRIMARY KEY,
    OrderID INT NOT NULL,
    ProductID INT NOT NULL,
    Quantity INT NOT NULL CHECK (Quantity > 0),
    UnitPrice DECIMAL(10,2) NOT NULL,
    CONSTRAINT FK_OrderItem_Order
        FOREIGN KEY (OrderID) REFERENCES OrderHeader(OrderID),
    CONSTRAINT FK_OrderItem_Product
        FOREIGN KEY (ProductID) REFERENCES Product(ProductID)
);

-- 8) Payment
CREATE TABLE Payment (
    PaymentID INT IDENTITY(1,1) PRIMARY KEY,
    OrderID INT NOT NULL UNIQUE,                 -- one payment per order
    PaymentMethod NVARCHAR(20) NOT NULL,         -- Cash, Card, IBAN
    PaidAmount DECIMAL(10,2) NOT NULL,
    PaidAt DATETIME NOT NULL DEFAULT GETDATE(),
    CONSTRAINT FK_Payment_Order
        FOREIGN KEY (OrderID) REFERENCES OrderHeader(OrderID)
);

-- 9) Supplier
CREATE TABLE Supplier (
    SupplierID INT IDENTITY(1,1) PRIMARY KEY,
    SupplierName NVARCHAR(120) NOT NULL UNIQUE,
    Phone VARCHAR(20) NULL,
    Address NVARCHAR(200) NULL
);

-- 10) Inventory
CREATE TABLE Inventory (
    InventoryID INT IDENTITY(1,1) PRIMARY KEY,
    ProductID INT NOT NULL UNIQUE,
    QuantityInStock INT NOT NULL DEFAULT 0 CHECK (QuantityInStock >= 0),
    ReorderLevel INT NOT NULL DEFAULT 5 CHECK (ReorderLevel >= 0),
    UpdatedAt DATETIME NOT NULL DEFAULT GETDATE(),
    CONSTRAINT FK_Inventory_Product
        FOREIGN KEY (ProductID) REFERENCES Product(ProductID)
);

-- 11) PurchaseOrder
CREATE TABLE PurchaseOrder (
    PurchaseOrderID INT IDENTITY(1,1) PRIMARY KEY,
    SupplierID INT NOT NULL,
    OrderDate DATE NOT NULL DEFAULT CAST(GETDATE() AS DATE),
    Status NVARCHAR(20) NOT NULL DEFAULT 'Received', -- Pending/Received
    CONSTRAINT FK_PurchaseOrder_Supplier
        FOREIGN KEY (SupplierID) REFERENCES Supplier(SupplierID)
);

-- 12) PurchaseOrderItem
CREATE TABLE PurchaseOrderItem (
    PurchaseOrderItemID INT IDENTITY(1,1) PRIMARY KEY,
    PurchaseOrderID INT NOT NULL,
    ProductID INT NOT NULL,
    Quantity INT NOT NULL CHECK (Quantity > 0),
    UnitCost DECIMAL(10,2) NOT NULL,
    CONSTRAINT FK_POItem_PO
        FOREIGN KEY (PurchaseOrderID) REFERENCES PurchaseOrder(PurchaseOrderID),
    CONSTRAINT FK_POItem_Product
        FOREIGN KEY (ProductID) REFERENCES Product(ProductID)
);

