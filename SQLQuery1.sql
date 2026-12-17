SELECT * FROM AdventureWorksDW2014.dbo.FactInternetSales; 

-- Relacionamos la tabla de ventas con la tabla de productos(identificar los productos con mayores ventas)

SELECT 
    p.EnglishProductName,
    SUM(f.SalesAmount) AS TotalVentas
FROM AdventureWorksDW2014.dbo.FactInternetSales f
INNER JOIN AdventureWorksDW2014.dbo.DimProduct p
ON f.ProductKey = p.ProductKey
GROUP BY p.EnglishProductName
ORDER BY TotalVentas DESC;

-- Relacionamos la tabla de ventas con la dimensión fecha (analizar el comportamiento de las ventas por año)

SELECT 
    d.CalendarYear,
    SUM(f.SalesAmount) AS TotalVentas
FROM AdventureWorksDW2014.dbo.FactInternetSales f
INNER JOIN AdventureWorksDW2014.dbo.DimDate d
ON f.OrderDateKey = d.DateKey
GROUP BY d.CalendarYear
ORDER BY d.CalendarYear;