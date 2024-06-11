USE Northwind;
GO

SELECT 
    CategoryName, 
    CASE 
        WHEN CategoryID <= 5 THEN 'Low'
        WHEN CategoryID <= 8 THEN 'Medium'
        ELSE 'High'
    END AS CategoryLevel
FROM Categories;
GO
