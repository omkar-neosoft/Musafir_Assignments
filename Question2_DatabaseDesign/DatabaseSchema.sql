-- =====================================================
-- Database Creation
-- =====================================================
IF NOT EXISTS (SELECT 1 FROM sys.databases WHERE name = 'MirrorManagementDB')
BEGIN
    CREATE DATABASE MirrorManagementDB;
END
GO

USE MirrorManagementDB;
GO

-- =====================================================
-- Tables
-- =====================================================

-- Sales Representatives
CREATE TABLE SalesRepresentatives (
    SalesRepId INT IDENTITY PRIMARY KEY,
    Name NVARCHAR(100) NOT NULL,
    Email NVARCHAR(100) NOT NULL,

    CreatedAt DATETIME2 NOT NULL DEFAULT SYSUTCDATETIME(),
    CreatedBy NVARCHAR(100),
    UpdatedAt DATETIME2,
    UpdatedBy NVARCHAR(100),
    IsDeleted BIT NOT NULL DEFAULT 0
);


-- Products
CREATE TABLE Products (
    ProductId INT IDENTITY PRIMARY KEY,
    ProductName NVARCHAR(50) NOT NULL,
    Size NVARCHAR(20) NOT NULL, -- Small, Medium, Large

    CreatedAt DATETIME2 NOT NULL DEFAULT SYSUTCDATETIME(),
    CreatedBy NVARCHAR(100),
    UpdatedAt DATETIME2,
    UpdatedBy NVARCHAR(100),
    IsDeleted BIT NOT NULL DEFAULT 0
);


-- Orders
CREATE TABLE Orders (
    OrderId INT IDENTITY PRIMARY KEY,
    SalesRepId INT NOT NULL,
    OrderDate DATETIME2 NOT NULL,
    Status NVARCHAR(50) NOT NULL, -- New, InProduction, Packed, Delivered

    CreatedAt DATETIME2 NOT NULL DEFAULT SYSUTCDATETIME(),
    CreatedBy NVARCHAR(100),
    UpdatedAt DATETIME2,
    UpdatedBy NVARCHAR(100),
    IsDeleted BIT NOT NULL DEFAULT 0,

    CONSTRAINT FK_Orders_SalesRepresentatives
        FOREIGN KEY (SalesRepId) REFERENCES SalesRepresentatives(SalesRepId)
);


-- Order Items
CREATE TABLE OrderItems (
    OrderItemId INT IDENTITY PRIMARY KEY,
    OrderId INT NOT NULL,
    ProductId INT NOT NULL,
    Quantity INT NOT NULL,

    CreatedAt DATETIME2 NOT NULL DEFAULT SYSUTCDATETIME(),
    CreatedBy NVARCHAR(100),
    UpdatedAt DATETIME2,
    UpdatedBy NVARCHAR(100),
    IsDeleted BIT NOT NULL DEFAULT 0,

    CONSTRAINT FK_OrderItems_Orders
        FOREIGN KEY (OrderId) REFERENCES Orders(OrderId),

    CONSTRAINT FK_OrderItems_Products
        FOREIGN KEY (ProductId) REFERENCES Products(ProductId)
);


-- Production Tracking
CREATE TABLE ProductionStatus (
    ProductionId INT IDENTITY PRIMARY KEY,
    OrderItemId INT NOT NULL,
    Status NVARCHAR(50) NOT NULL, -- Pending, InProgress, Completed
    UpdatedAt DATETIME2 NOT NULL DEFAULT SYSUTCDATETIME(),

    CreatedAt DATETIME2 NOT NULL DEFAULT SYSUTCDATETIME(),
    CreatedBy NVARCHAR(100),
    UpdatedBy NVARCHAR(100),
    IsDeleted BIT NOT NULL DEFAULT 0,

    CONSTRAINT FK_ProductionStatus_OrderItems
        FOREIGN KEY (OrderItemId) REFERENCES OrderItems(OrderItemId)
);


-- Delivery Tracking
CREATE TABLE Delivery (
    DeliveryId INT IDENTITY PRIMARY KEY,
    OrderId INT NOT NULL,
    DeliveryStatus NVARCHAR(50) NOT NULL, -- Dispatched, InTransit, Delivered
    DeliveredAt DATETIME2 NULL,

    CreatedAt DATETIME2 NOT NULL DEFAULT SYSUTCDATETIME(),
    CreatedBy NVARCHAR(100),
    UpdatedAt DATETIME2,
    UpdatedBy NVARCHAR(100),
    IsDeleted BIT NOT NULL DEFAULT 0,

    CONSTRAINT FK_Delivery_Orders
        FOREIGN KEY (OrderId) REFERENCES Orders(OrderId)
);


