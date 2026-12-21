
--BÀI TẬP 2: LỆNH SELECT – TRUY VẤN CÓ KẾT NỐI
use Northwind
--1.  Hiển  thị  thông  tin  về  hóa  đơn  có  mã  ‘10248’,  bao  gồm:  OrderID, 
--OrderDate,  CustomerID,  EmployeeID,  ProductID,  Quantity,  Unitprice, 
--Discount.
select O.[OrderID],[OrderDate],[CustomerID],[EmployeeID],[ProductID],[Quantity],[UnitPrice],[Discount]
from [dbo].[Orders] O join [dbo].[Order Details] OD on O.OrderID = OD.OrderID
where O.[OrderID] = '10248'

--2.  Liệt  kê  các  khách  hàng  có  lập  hóa  đơn  trong  tháng  7/1997  và  9/1997. 
--Thông  tin  gồm  CustomerID,  CompanyName,  Address,  OrderID, 
--Orderdate. Được sắp xếp theo CustomerID, cùng CustomerID thì sắp xếp 
--theo OrderDate giảm dần.
select C.[CustomerID],[CompanyName],[Address],[OrderID],[OrderDate]
from [dbo].[Customers] C join [dbo].[Orders] O on C.CustomerID = O.CustomerID
where YEAR([OrderDate]) = '1997' and MONTH([OrderDate]) in (7,9)
order by [CustomerID], [OrderDate] desc

--3.  Liệt kê danh sách các  mặt hàng  xuất bán vào ngày 19/7/1996. Thông tin 
--gồm : ProductID, ProductName, OrderID, OrderDate, Quantity.
select P.[ProductID],[ProductName],OD.[OrderID],[OrderDate],[Quantity]
from [dbo].[Products] P join [dbo].[Order Details] OD on P.ProductID = OD.ProductID join [dbo].[Orders] O on OD.OrderID=O.OrderID
where [OrderDate] = '1996-07-19'

--4.  Liệt kê danh sách các mặt hàng từ nhà cung cấp (supplier) có mã 1,3,6 và
--đã  xuất  bán  trong  quý  2  năm  1997.  Thông  tin  gồm  :  ProductID, 
--ProductName,  SupplierID,  OrderID,  Quantity.  Được  sắp  xếp  theo  mã 
--nhà  cung  cấp  (SupplierID),  cùng  mã  nhà  cung  cấp  thì  sắp  xếp  theo 
--ProductID.
select PRODUCTS.ProductID, ProductName,  SupplierID,  ORDERS.OrderID,  Quantity
FROM PRODUCTS JOIN [dbo].[Order Details] ON PRODUCTS.PRODUCTID =[ORDER DETAILS].PRODUCTID JOIN ORDERS ON ORDERS.OrderID =[Order Details].OrderID
WHERE [SupplierID] IN(1,3,6) AND DATEPART(QQ,[ShippedDate]) = 2 AND YEAR([ShippedDate])=1997
ORDER BY [SupplierID],[ProductID]
----
select P.ProductID, ProductName,  SupplierID,  O.OrderID,  Quantity
FROM PRODUCTS P JOIN [dbo].[Order Details] OD ON P.PRODUCTID =OD.PRODUCTID JOIN ORDERS O ON O.OrderID =OD.OrderID
WHERE [SupplierID] IN(1,3,6) AND DATEPART(QQ,[ShippedDate]) = 2 AND YEAR([ShippedDate])=1997
ORDER BY [SupplierID],[ProductID]

---

--5.  Liệt kê danh sách các mặt hàng có đơn giá bán bằng đơn giá mua.
select P.[ProductID],[ProductName],P.[UnitPrice],[Discount],[SellingPrice]=P.[UnitPrice]*(1-[Discount])
from [dbo].[Products] P join [dbo].[Order Details] OD on P.ProductID = OD.ProductID
where P.[UnitPrice] = P.[UnitPrice]*(1-[Discount])

--6.  Danh sách các mặt hàng  bán trong ngày thứ 7 và chủ nhật của tháng 12 
--năm 1996, thông tin gồm ProductID, ProductName, OrderID, OrderDate, 
--CustomerID, Unitprice, Quantity, ToTal= Quantity*UnitPrice. Được sắp 
--xếp theo ProductID, cùng ProductID thì sắp xếp theo Quantity giảm dần.
select P.[ProductID],[ProductName],OD.[OrderID],[OrderDate],O.[CustomerID],P.[UnitPrice],
	   [Quantity], ToTal = [Quantity]*OD.[UnitPrice]
from [dbo].[Products] P
join [dbo].[Order Details] OD on P.ProductID = OD.ProductID
join [dbo].[Orders] O on OD.OrderID = O.OrderID
where MONTH([OrderDate]) = 12 and YEAR([OrderDate]) = 1996 and DATEPART(DW,[OrderDate]) in (1,7)
order by [ProductID],[Quantity] desc

--7.  Liệt kê danh sách các nhân viên  đã lập hóa đơn trong tháng 7 của năm 
--1996.  Thông  tin  gồm  :  EmployeeID,  EmployeeName,  OrderID, 
--Orderdate.
select E.[EmployeeID], [EmployeeName]=[LastName]+' '+[FirstName], [OrderID],[OrderDate]
from [dbo].[Employees] E join [dbo].[Orders] O on E.EmployeeID = O.EmployeeID
where MONTH([OrderDate]) = 7 AND YEAR([OrderDate]) = 1996

--8.  Liệt kê danh sách các hóa đơn do nhân viên có Lastname là  ‘Fuller’  lập.
--Thông tin gồm : OrderID, Orderdate, ProductID, Quantity, Unitprice. 
select O.[OrderID],[OrderDate],OD.[ProductID],OD.[UnitPrice],[Quantity]
from [dbo].[Orders] O 

--9.  Liệt kê chi tiết bán hàng của mỗi nhân viên theo từng hóa đơn trong năm 
--1996. Thông tin  gồm:  EmployeeID, EmployName, OrderID, Orderdate, 
--ProductID, quantity, unitprice, ToTalLine=quantity*unitprice. 
--10.  Danh sách các đơn hàng sẽ được giao trong các thứ 7 của tháng 12 năm 1996. 
SELECT O.[OrderID],C.[CustomerID],[CompanyName],[OrderDate],[RequiredDate],[ShippedDate],[Phone],[Address],P.[ProductID],[ProductName],[Quantity],OD.[UnitPrice], TOTAL =[Quantity]*OD.[UnitPrice]
FROM [dbo].[Orders] O JOIN Customers C ON O.CUSTOMERID = C.CustomerID JOIN [dbo].[Order Details] OD ON O.OrderID =OD.OrderID JOIN Products P ON P.ProductID=OD.ProductID
WHERE DATEPART(DW,[RequiredDate])=7 AND YEAR([RequiredDate])=1996 AND MONTH([RequiredDate])=7

--11.  Liệt  kê  danh  sách  các  nhân  viên  chưa  lập  hóa  đơn  (dùng  LEFT 
--JOIN/RIGHT JOIN).
SELECT E.[EmployeeID],FULLNAME = [LastName]+' '+[FirstName],[Address],[HomePhone]
FROM [dbo].[Employees] E LEFT JOIN [dbo].[Orders] O ON E.EmployeeID=O.EmployeeID
WHERE O.EmployeeID IS NULL
--12.  Liệt  kê  danh  sách  các  sản  phẩm  chưa  bán  được  (dùng  LEFT 
--JOIN/RIGHT JOIN).
select P.[ProductID],[ProductName],[UnitsInStock],[UnitsOnOrder]
from [dbo].[Products] P left join [dbo].[Order Details] OD on P.ProductID=OD.ProductID
where OD.ProductID is null

--13.  Liệt kê danh sách các khách hàng chưa mua hàng lần nào (dùng LEFT 
--JOIN/RIGHT JOIN).
select C.[CustomerID],[CompanyName],[ContactName],[ContactTitle],[Country],[Phone]
from [dbo].[Customers] C left join [dbo].[Orders] O on C.CustomerID=O.CustomerID
where O.CustomerID is null