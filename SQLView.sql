use AdventureWorks2019;




CREATE VIEW [dbo].[vw_DIM_Product]
AS
SELECT
    P.[ProductID],
    P.[Name] AS [ProductName],
    P.[ProductNumber],
    P.[Color],
    P.[ReorderPoint],
    P.[StandardCost],
    P.[ListPrice],
    P.[Weight],
    P.[ProductLine],
    P.[Class],
    P.[Style],
    P.[ProductSubcategoryID],
    PSC.[ProductCategoryID],
    PSC.[Name] AS [SubCategoryName],
    PC.[Name] AS [CategoryName]
FROM [Production].[Product] P WITH (NOLOCK)
LEFT JOIN [Production].[ProductSubcategory] PSC WITH (NOLOCK)
    ON P.ProductSubcategoryID = PSC.ProductSubcategoryID
LEFT JOIN [Production].[ProductCategory] PC WITH (NOLOCK)
    ON PSC.ProductCategoryID = PC.ProductCategoryID;
GO

-----------------------------------------------------------------------------------------------

CREATE VIEW [dbo].[vw_DIM_ShipMethod]
AS
SELECT 
    [ShipMethodID],
    [Name] AS [ShipMethod]
FROM [Purchasing].[ShipMethod] WITH (NOLOCK);
GO

---------------------------------------------------------------------------------------------------

CREATE VIEW [dbo].[vw_DIM_Territory]
AS
SELECT 
    [TerritoryID],
    [Name] AS [TerritoryName],
    [CountryRegionCode],
    [Group]
FROM [Sales].[SalesTerritory] WITH (NOLOCK);
GO


----------------------------------------------------------------------------------------------

CREATE VIEW [dbo].[vw_DIM_SalesPerson]
AS
SELECT
    [BusinessEntityID] AS [SalesPersonId],
    [Title],
    [FirstName],
    [MiddleName],
    [LastName],
    [JobTitle],
    [City],
    [CountryRegionName],
    [TerritoryName],
    [TerritoryGroup]
FROM [Sales].[vSalesPerson];
GO

------------------------------------------------------------------------------------------

CREATE VIEW [dbo].[vw_Fact_OrderDetails]
AS
SELECT 
    SOD.[SalesOrderID],
    SOD.[SalesOrderDetailID],
    SOD.[OrderQty],
    SOD.[ProductID],
    SOD.[UnitPrice],
    SOD.[LineTotal],
    SOH.[OrderDate],
    SOH.[DueDate],
    SOH.[ShipDate],
    SOH.[Status] AS [StatusId],
    SOH.[OnlineOrderFlag],
    SOH.[SalesPersonID],
    SOH.[TerritoryID],
    SOH.[ShipMethodID],
    (SOD.[LineTotal] / SOH.[SubTotal]) * SOH.[TaxAmt] AS [TaxAmt],
    (SOD.[LineTotal] / SOH.[SubTotal]) * SOH.[Freight] AS [Freight],
    (SOD.[LineTotal] / SOH.[SubTotal]) * SOH.[TotalDue] AS [TotalDue]
FROM [Sales].[SalesOrderDetail] SOD WITH (NOLOCK)
LEFT JOIN [Sales].[SalesOrderHeader] SOH WITH (NOLOCK)
    ON SOD.SalesOrderID = SOH.SalesOrderID;
GO

-------------------------------------------------------------------------------------


CREATE VIEW [dbo].[vw_DIM_Status] 
AS
WITH CTE AS
(
    SELECT 1 [StatusId] , [dbo].[ufnGetSalesOrderStatusText](1)[StatusName]
    UNION ALL
    SELECT [StatusId] + 1, [dbo].[ufnGetSalesOrderStatusText]([StatusId] + 1) [StatusName]
    FROM CTE
    WHERE [StatusId] <= 6
)
SELECT [StatusId], [StatusName]
FROM CTE;
GO



----------------------------------------------------------------------------------------