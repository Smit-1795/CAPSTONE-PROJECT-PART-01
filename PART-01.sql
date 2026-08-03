PRAGMA foreign_keys = ON;
--TASK (2)--
--- (A)WHERE clause using IN----
select*
FROM Customers
WHERE Country IN ('USA','Germany');

---(B)WHERE clause using NOT IN----
select*
FROM Customers
WHERE Country NOT IN ('USA','Germany');

--- (C)A BETWEEN query filtering a DATE or numeric value---
select*
FROM Orders
WHERE OrderDate BETWEEN '2016-07-04' AND '2017-9-04';

--- (D) An ORDER BY query sorting by atleast two columns;
select*
FROM Orders
ORDER BY OrderDate ASC,
OrderID DESC;

--- (E) A subquery (nested SELECT)---
Select* 
FROM Customers
WHERE CustomerID NOT IN
(select CustomerID FROM Orders Where CustomerID is NOT NULL);

--- (F) Like Query ---
select*
FROM Customers
WHERE ContactName LIKE '%S%';

-- TASK (3)--
 -- GROUPBY + HAVING query --
 
 select ProductID,
 Count(OrderID) as Total_No_of_orders,
 Avg(Quantity) as Avg_no_of_Quantity_Purchased
FROM "Order Details"
GROUP BY ProductID
HAVING AVG(Quantity)>2
Order by OrderID ASC;

-- TASK (4) Write one INNER JOIN and one LEFT JOIN --
select 
c.customerID,
c.CompanyName as Customer_Name,
o.OrderID,
o.OrderDate
FROM Customers c
INNER JOIN Orders o
on c.CustomerID=o.CustomerID
Order by o.OrderDate ASC;

select
c.customerID,
c.CompanyName as Customer_Name,
o.OrderID,
o.OrderDate
FROM Customers c
LEFT JOIN Orders o
on c.CustomerID=o.CustomerID
Order by o.OrderDate ASC;

-- Task (5) Validate Referential Integrity before analysis --
-- A) COUNT DISTINCT CustomerID --
select 
COUNT (DISTINCT CustomerID)
From Orders;

-- B) a grouped child count query --
select 
CustomerID,
COUNT(*) AS Number_of_Orders_placed
FROM Orders
GROUP BY CustomerID
ORDER BY Number_of_Orders_placed DESC;

-- C)an explicit orphan Check
select *
FROM orders O
LEFT JOIN Customers c
on o.CustomerID=c.CustomerID
WHERE c.CustomerID is NULL;

select * FROM Invoices;