-- ==========================================
-- Activity 1: Basic SQL Queries
-- ==========================================

-- 1. Consultar detalles del producto
SELECT ProductName, Category, Price, StockLevel 
FROM Products;

-- 2. Filtrar productos por una categoría específica
SELECT ProductName, Category, Price, StockLevel 
FROM Products 
WHERE Category = 'Electronics';

-- 3. Filtrar productos con nivel bajo de existencias
SELECT ProductName, Category, Price, StockLevel 
FROM Products 
WHERE StockLevel < 20;

-- 4. Ordenar productos por precio en orden ascendente
SELECT ProductName, Category, Price, StockLevel 
FROM Products 
ORDER BY Price ASC;


-- ==========================================
-- Activity 2: Complex SQL Queries
-- ==========================================

-- 1. Unir las tablas Products, Sales y Suppliers
SELECT p.ProductName, sa.SaleDate, sa.StoreLocation, sa.UnitsSold
FROM Products p
JOIN Sales sa ON p.ProductID = sa.ProductID
JOIN Suppliers su ON p.SupplierID = su.SupplierID;

-- 2. Subconsulta para calcular las ventas totales de cada producto
SELECT p.ProductName, 
       (SELECT SUM(UnitsSold) FROM Sales WHERE ProductID = p.ProductID) AS TotalUnitsSold
FROM Products p;

-- 3. Identificar a los proveedores con más entregas retrasadas (incluye tabla Deliveries conceptualmente)
SELECT su.SupplierName, COUNT(d.DeliveryID) AS DelayedDeliveries
FROM Suppliers su
JOIN Deliveries d ON su.SupplierID = d.SupplierID
WHERE d.DeliveryStatus = 'Delayed'
GROUP BY su.SupplierName
ORDER BY DelayedDeliveries DESC;

-- 4. Uso de funciones de agregación para resumir datos
SELECT p.Category, 
       SUM(sa.UnitsSold) AS CategoryTotalSales, 
       AVG(p.Price) AS AveragePrice, 
       MAX(p.StockLevel) AS MaxStockLevel
FROM Products p
JOIN Sales sa ON p.ProductID = sa.ProductID
GROUP BY p.Category;


-- ==========================================
-- Activity 3: Debugging and Optimization
-- ==========================================

-- Optimización 1: Reemplazar la subconsulta anidada anterior con un JOIN directo (Reduce tiempo de ejecución)
SELECT p.ProductName, SUM(sa.UnitsSold) AS TotalUnitsSold
FROM Products p
LEFT JOIN Sales sa ON p.ProductID = sa.ProductID
GROUP BY p.ProductName;

-- Optimización 2: Agregar índices a columnas consultadas con frecuencia (Mejora drásticamente el rendimiento de búsqueda y los joins)
CREATE INDEX idx_products_category ON Products(Category);
CREATE INDEX idx_sales_productid ON Sales(ProductID);
CREATE INDEX idx_deliveries_status ON Deliveries(DeliveryStatus);

-- Consulta final optimizada (Alto rendimiento) para generar un reporte consolidado
SELECT 
    p.ProductName, 
    p.Category, 
    SUM(sa.UnitsSold) AS TotalSold, 
    p.StockLevel,
    su.SupplierName
FROM Products p
INNER JOIN Sales sa ON p.ProductID = sa.ProductID
INNER JOIN Suppliers su ON p.SupplierID = su.SupplierID
WHERE p.StockLevel < 50
GROUP BY p.ProductName, p.Category, p.StockLevel, su.SupplierName
ORDER BY TotalSold DESC;
