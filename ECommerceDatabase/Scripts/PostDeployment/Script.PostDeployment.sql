-- Post-deployment script to create schema and seed data for ECommerceDb
--SET NOCOUNT ON;

---- Create tables (if using SQL project these would be part of the project already)
--IF NOT EXISTS (SELECT 1 FROM sys.tables WHERE name = 'Products' AND schema_id = SCHEMA_ID('dbo'))
--BEGIN
--    CREATE TABLE [dbo].[Products]
--    (
--        [Id] INT IDENTITY(1,1) NOT NULL PRIMARY KEY,
--        [Name] NVARCHAR(200) NOT NULL,
--        [Description] NVARCHAR(MAX) NULL,
--        [Price] DECIMAL(18,2) NOT NULL,
--        [ImageUrl] NVARCHAR(500) NULL,
--        [CreatedAt] DATETIME2 NOT NULL DEFAULT SYSUTCDATETIME(),
--        [UpdatedAt] DATETIME2 NULL
--    );
--END

--IF NOT EXISTS (SELECT 1 FROM sys.tables WHERE name = 'Orders' AND schema_id = SCHEMA_ID('dbo'))
--BEGIN
--    CREATE TABLE [dbo].[Orders]
--    (
--        [Id] INT IDENTITY(1,1) NOT NULL PRIMARY KEY,
--        [CustomerId] NVARCHAR(200) NOT NULL,
--        [CreatedAt] DATETIME2 NOT NULL,
--        [Total] DECIMAL(18,2) NOT NULL
--    );
--END

--IF NOT EXISTS (SELECT 1 FROM sys.tables WHERE name = 'OrderItems' AND schema_id = SCHEMA_ID('dbo'))
--BEGIN
--    CREATE TABLE [dbo].[OrderItems]
--    (
--        [Id] INT IDENTITY(1,1) NOT NULL PRIMARY KEY,
--        [OrderId] INT NOT NULL,
--        [ProductId] INT NOT NULL,
--        [Quantity] INT NOT NULL,
--        [UnitPrice] DECIMAL(18,2) NOT NULL
--    );
--END

--IF NOT EXISTS (SELECT 1 FROM sys.tables WHERE name = 'Carts' AND schema_id = SCHEMA_ID('dbo'))
--BEGIN
--    CREATE TABLE [dbo].[Carts]
--    (
--        [Id] NVARCHAR(100) NOT NULL PRIMARY KEY,
--        [CustomerId] NVARCHAR(200) NULL
--    );
--END

--IF NOT EXISTS (SELECT 1 FROM sys.tables WHERE name = 'CartItems' AND schema_id = SCHEMA_ID('dbo'))
--BEGIN
--    CREATE TABLE [dbo].[CartItems]
--    (
--        [Id] INT IDENTITY(1,1) NOT NULL PRIMARY KEY,
--        [CartId] NVARCHAR(100) NOT NULL,
--        [ProductId] INT NOT NULL,
--        [Quantity] INT NOT NULL
--    );
--END

-- Seed products if empty
IF NOT EXISTS (SELECT 1 FROM dbo.Products)
BEGIN
    INSERT INTO dbo.Products (Name, Description, Price) VALUES
    (N'Sample Product 1', N'A sample product', 9.99),
    (N'Sample Product 2', N'Another sample product', 19.99),
    (N'Coffee Mug', N'Ceramic mug', 7.50),
    (N'Notebook', N'A5 notebook', 4.25);
END

-- Sample order and cart seed can be added here if desired

PRINT 'Post-deployment script executed.';
