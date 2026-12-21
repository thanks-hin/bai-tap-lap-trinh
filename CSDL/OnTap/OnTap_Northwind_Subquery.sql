--Sử dụng CSDL NorthWind, thực hiện các truy vấn sau:
use Northwind

--Liệt kê danh sách các nhà cung cấp Suppliers không cung cấp Products có
--mã là 72. (dùng not in trong subQuery)
select *
from [dbo].[Suppliers]
where [SupplierID] not in (
	--Suppliers cung cấp Products có mã là 72
	select [SupplierID]
	from [dbo].[Products]
	where [ProductID] = 72 )

--Xuất danh sách 3 khách hàng (thông tin gồm CustomerID, CompanyName,
--NumberOfOrder (tổng đơn hàng), OrderYear (năm đặt hàng) có nhiều đơn hàng nhất của năm 1997.
select top 3 C.[CustomerID],[CompanyName],NumberOfOrder=COUNT(O.[CustomerID]),OrderYear=YEAR([OrderDate])
from [dbo].[Customers] C join [dbo].[Orders] O on C.CustomerID=O.CustomerID
where YEAR([OrderDate]) = 1997 and C.[CustomerID] in (
	--DS khách đặt hàng năm 1997
	select [CustomerID]
	from [dbo].[Orders]
	where YEAR([OrderDate]) = 1997
	)
group by C.[CustomerID],[CompanyName],[OrderDate]
order by NumberOfOrder desc

--Liệt kê danh sách các Customers ứng với tổng số hóa đơn, tổng tiền các hóađơn, mà các
--hóa đơn được lập trong năm 1997 và Quý 1/1998; có tổng tiền các hóa đơn >10000. Thông tin
--được sắp xếp theo CustomerID, cùng CustomerID thì sắp xếp theo tổng tiền giảm dần.
select C.[CustomerID],[CompanyName],NumberOfOrders = COUNT(O.[OrderID]), SumOfMoney = SUM([UnitPrice]*[Quantity])
from [dbo].[Customers] C
	join [dbo].[Orders] O on C.CustomerID=O.CustomerID
	join [dbo].[Order Details] OD on OD.OrderID = O.OrderID
where O.[OrderID] in (
	--hóa đơn được lập trong năm 1997 và Quý 1/1998
	select [OrderID]
	from [dbo].[Orders]
	where YEAR(OrderDate) = 1997 or (DATEPART(QQ,OrderDate) = 1 and YEAR(OrderDate) = 1998)
	)
group by C.[CustomerID],[CompanyName]
having SUM([UnitPrice]*[Quantity]) >10000

--

select C.[CustomerID],[CompanyName],NumberOfOrders = COUNT(O.[OrderID]), SumOfMoney = SUM([UnitPrice]*[Quantity])
from [dbo].[Customers] C
	join [dbo].[Orders] O on C.CustomerID=O.CustomerID
	join [dbo].[Order Details] OD on OD.OrderID = O.OrderID
where YEAR(OrderDate) = 1997 or (DATEPART(QQ,OrderDate) = 1 and YEAR(OrderDate) = 1998)
group by C.[CustomerID],[CompanyName]
having SUM([UnitPrice]*[Quantity]) >10000

--Liệt kê danh sách các khách hàng mua các hóa đơn mà các hóa đơn này chỉ mua những sản phẩm
--có mã là 2 hoặc 4 (dùng sub Query)
select O.[CustomerID],[CompanyName],[ContactName],[ContactTitle]
from [dbo].[Customers] C join [dbo].[Orders] O on C.CustomerID=O.CustomerID
where OrderID in (
	--các hóa đơn này chỉ mua những sản phẩm có mã là 2 hoặc 4
	select [OrderID]
	from [dbo].[Order Details] OD join [dbo].[Products] P on OD.ProductID=P.ProductID
	where OD.[ProductID] = 2 and OD.[ProductID] = 4
	)

select O.[CustomerID],[CompanyName],[ContactName],[ContactTitle]
from [dbo].[Customers] C
	join [dbo].[Orders] O on C.CustomerID=O.CustomerID
where not exists (
	--các hóa đơn này không mua những sản phẩm có mã là 2 hoặc 4
	select *
	from [dbo].[Order Details] OD join [dbo].[Products] P on OD.ProductID=P.ProductID
	where OD.[ProductID] not in (2,4)
	)

--Liệt kê các khách hàng không mua hàng trong năm 1998 dùng LEFT JOIN.
select O.[CustomerID],[CompanyName],[ContactName],[ContactTitle],[OrderDate]
from [dbo].[Customers] C
	left join [dbo].[Orders] O on C.CustomerID=O.CustomerID
where OrderID is null and YEAR(OrderDate) = 1998

select O.[CustomerID],[CompanyName],[ContactName],[ContactTitle],[OrderDate]
from [dbo].[Customers] C
	left join [dbo].[Orders] O on C.CustomerID=O.CustomerID and YEAR(OrderDate) = 1998
where OrderID is null

--Liệt kê danh sách các khách hàng có trên 5 hóa đơn đặt hàng từ năm 1997 đến 1998 ở thành
--phố Mexico, thông tin gồm mã khách (CustomerID), họ tên (CompanyName), City, Số hóa đơn
--(CountOfOrders).
select C.[CustomerID],[CompanyName],[City], CountOfOrders = COUNT([OrderID])
from [dbo].[Customers] C join [dbo].[Orders] O on C.CustomerID=O.CustomerID
where City like 'México D.F.' and YEAR(OrderDate) in (1997,1998)
group by C.[CustomerID],[CompanyName],[City]
having COUNT([OrderID]) > 5

--Cho biết nhân viên nào đã lập trên 20 hóa đơn. Thông tin bao gồm Mã nhân viên, tên nhân
--viên, số hóa đơn đã lập.
select E.[EmployeeID],[EmployeeName]=[LastName]+' '+[FirstName], COUNT([OrderID]) as [CountOfOrders]
from [dbo].[Employees] E join [dbo].[Orders] O on E.EmployeeID=O.EmployeeID
group by E.[EmployeeID],[LastName],[FirstName]
having COUNT([OrderID]) > 20

--Hãy cho biết tổng số tiền bán được từng năm. Thông tin bao gồm năm, tổng tiền

--Hãy cho biết danh sách các mặt hàng đã nhập về nhưng chưa bán được.
--Thông tin bao gồm ProductId, ProductName, Unitprice (giá mua) - Viết bằng not in.

--Cho biết Mã nhân viên, tên nhân viên có số tiền bán được bằng số tiền bán được lớn nhất trong năm 1997
--(làm bằng subquery).