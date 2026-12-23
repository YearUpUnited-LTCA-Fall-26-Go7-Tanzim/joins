USE northwind;

-- Pg 83 Exercises

-- Q1
SELECT ProductID, ProductName, UnitPrice, CategoryName
FROM products
INNER JOIN categories
ON products.CategoryID = categories.CategoryID
ORDER BY CategoryName, ProductName ASC;

-- Q2
Select ProductID, ProductName, UnitPrice, CompanyName
From products
INNER JOIN suppliers
ON products.SupplierID = suppliers.SupplierID
Where UnitPrice > 75
Order By ProductName;

-- Q3
Select ProductID, ProductName, UnitPrice, CategoryName, CompanyName
From products
Inner Join categories
ON products.CategoryID = categories.CategoryID
Inner Join suppliers
ON products.SupplierID = suppliers.SupplierID
Order By ProductName;

-- Q4 
Select ProductName, CategoryName
From products
Inner Join categories
On products.CategoryID = categories.CategoryID
Where UnitPrice = (
	Select MAX(UnitPrice)
    From products
);

-- Q5
Select OrderID, ShipName, ShipAddress, CompanyName
from orders
Inner Join shippers
On orders.ShipVia = shippers.ShipperID   
Where ShipCountry = 'Germany'; 

-- Q6
Select orders.OrderID, OrderDate, ShipName, ShipAddress
From orders
Inner Join `order details`
On orders.OrderID = `order details`.OrderID
Inner Join products
On `order details`.ProductID = products.ProductID   
Where ProductName = 'Sasquatch Ale';