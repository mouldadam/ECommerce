CREATE TABLE [dbo].[CartItems]
(
    [Id] INT IDENTITY(1,1) NOT NULL PRIMARY KEY,
    [CartId] NVARCHAR(100) NOT NULL,
    [ProductId] INT NOT NULL,
    [Quantity] INT NOT NULL,
    CONSTRAINT FK_CartItems_Carts FOREIGN KEY (CartId) REFERENCES dbo.Carts(Id),
    CONSTRAINT FK_CartItems_Products FOREIGN KEY (ProductId) REFERENCES dbo.Products(Id)
);

GO
