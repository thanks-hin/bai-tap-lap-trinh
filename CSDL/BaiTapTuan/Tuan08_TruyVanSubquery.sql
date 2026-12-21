--BÀI TẬP 4: LỆNH SELECT – TRUY VẤN LỒNG NHAU
--1.  Liệt kê  các product  có đơn giá  mua  lớn hơn đơn giá  mua  trung bình  của tất cả các product.

SELECT [ProductID],[ProductName],[SupplierID],[CategoryID],[UnitPrice]
FROM [dbo].[Products]
WHERE [UnitPrice]>(SELECT AVG([UnitPrice]) FROM Products)

--đơn giá  mua  trung bình  của tất cả các product
SELECT AVG([UnitPrice]) FROM Products

--1.1. LIET KE CAC SP CO TEN BAT DAU BANG CHU N MA CO DGB >DGB TRUNG CUA CAC SAN PHAM
SELECT DISTINCT P.[ProductID],[ProductName],[SupplierID],[CategoryID],DGB=OD.UnitPrice
FROM [dbo].[Products] P JOIN [Order Details] OD ON P.ProductID = OD.ProductID
WHERE PRODUCTNAME  LIKE 'N%' AND OD.UnitPrice >(SELECT AVG([UnitPrice]) FROM [dbo].[Order Details])
---
SELECT DISTINCT P.[ProductID],[ProductName],[SupplierID],[CategoryID],DGB=OD.UnitPrice
FROM [dbo].[Products] P JOIN [Order Details] OD ON P.ProductID = OD.ProductID
WHERE PRODUCTNAME  LIKE 'N%' AND OD.UnitPrice >(SELECT AVG(OD.[UnitPrice]) FROM [dbo].[Order Details] OD JOIN Products P ON P.ProductID = OD.ProductID
WHERE [ProductName] NOT LIKE 'N%')
--DGB TRUNG BINH CUA CAC SAN PHAM
SELECT AVG([UnitPrice]) FROM [dbo].[Order Details]

--2.  Liệt kê các product có đơn giá mua lớn hơn đơn giá mua nhỏ nhất của tất cả các product.
select [ProductID],[ProductName],DonGiaMua = [UnitPrice]
from [dbo].[Products]
where UnitPrice > (select min([UnitPrice]) from [dbo].[Products])

--đơn giá mua nhỏ nhất của tất cả các product.
select min([UnitPrice]) from [dbo].[Products]

--3.  Liệt kê các product có đơn giá  bán  lớn hơn đơn giá  bán  trung bình của 
--các  product.  Thông  tin  gồm  ProductID,  ProductName,  OrderID, 
--Orderdate,  Unitprice .
select OD.ProductID,  ProductName,  OD.OrderID, Orderdate,  OD.Unitprice
from [dbo].[Order Details] OD join [dbo].[Orders] O on OD.OrderID=O.OrderID
							  join [dbo].[Products] P on P.ProductID=OD.ProductID
where OD.Unitprice>(select AVG([UnitPrice]) from [dbo].[Order Details])


--đơn giá  bán  trung bình của các  product
select AVG([UnitPrice]) from [dbo].[Order Details]

--4.  Liệt kê các  product có đơn giá  bán  lớn hơn  đơn giá  bán  trung bình của các product có ProductName bắt đầu là ‘N’.
SELECT P.[ProductID],[ProductName],[SupplierID],[CategoryID],DGB=OD.UnitPrice
FROM [dbo].[Products] P JOIN [Order Details] OD ON P.ProductID = OD.ProductID
WHERE OD.UnitPrice>(SELECT AVG(OD.[UnitPrice]) FROM [dbo].[Order Details] OD JOIN Products P ON P.ProductID = OD.ProductID
WHERE [ProductName] LIKE 'N%')

--đơn giá  bán  trung bình của các product có ProductName bắt đầu là ‘N’.
SELECT AVG(OD.[UnitPrice]) FROM [dbo].[Order Details] OD JOIN Products P ON P.ProductID = OD.ProductID
WHERE [ProductName] LIKE 'N%'

--5.  Cho biết  những sản phẩm có tên  bắt đầu bằng  ‘T’  và  có  đơn giá bán  lớn 
--hơn  đơn giá bán của  (tất cả) những  sản phẩm có tên bắt đầu bằng chữ ‘V’.
select OD.[ProductID],P.[ProductName],OD.[UnitPrice]
from [dbo].[Order Details] OD join [dbo].[Products] P on OD.ProductID=P.ProductID
where[ProductName] like 'T%' and
OD.[UnitPrice] > all
					(select OD.[UnitPrice]
					from [dbo].[Order Details] OD join [dbo].[Products] P on OD.ProductID=P.ProductID
					where [ProductName] like 'V%')

--đơn giá bán của  (tất cả) những  sản phẩm có tên bắt đầu bằng chữ ‘V’.
select OD.[UnitPrice] from [dbo].[Order Details] OD join [dbo].[Products] P on OD.ProductID=P.ProductID
where [ProductName] like 'V%'

--6.  Cho biết sản phẩm nào có đơn giá bán cao nhất trong số những sản phẩm 
--có đơn vị tính có chứa chữ ‘box’ .
select [ProductID],[ProductName],[UnitPrice],[QuantityPerUnit]
from [dbo].[Products]
where [QuantityPerUnit] like '%box%' and [UnitPrice] = (
	select MAX([UnitPrice])
	from [dbo].[Products]
	where [QuantityPerUnit] like '%box%')

--- sản phẩm nào có đơn giá bán cao nhất
select MAX([UnitPrice])
from [dbo].[Products]
where [QuantityPerUnit] like '%box%'

--7.  Liệt kê các product  có tổng  số lượng bán  (Quantity)  trong năm 1998  lớn 
--hơn tổng số lượng bán trong năm 1998 của mặt hàng có mã 71 
select OD.[ProductID],[ProductName],[SumQuantity]=sum([Quantity])
from [dbo].[Products] P
	join [dbo].[Order Details] OD on P.ProductID=OD.ProductID
	join [dbo].[Orders] O on OD.OrderID=O.OrderID
where YEAR([OrderDate]) = 1998 
group by OD.[ProductID],[ProductName]
having sum([Quantity]) > (
	select sum(OD2.[Quantity])
	from [dbo].[Order Details] OD2 join [dbo].[Orders] O on OD2.OrderID=O.OrderID
	where [ProductID]=71 and year([ShippedDate]) = 1998 )

--- tổng số lượng bán trong năm 1998 của mặt hàng có mã 71
select sum([Quantity])
from [dbo].[Order Details] OD join [dbo].[Orders] O on OD.OrderID=O.OrderID
where [ProductID]=71 and year(O.[ShippedDate]) = 1998

--8.  Thực hiện :
---  Thống kê  tổng số lượng bán  ứng với  mỗi  mặt hàng thuộc nhóm 
--hàng  có  CategoryID  là  4.  Thông  tin  :  ProductID,  QuantityTotal 
--(tập A) 
with A as (
	select OD.[ProductID],[QuantityTotal]=sum([Quantity])
	from [dbo].[Order Details] OD join [dbo].[Products] P on OD.ProductID=P.ProductID
	where P.CategoryID = 4
	group by OD.[ProductID] ),

---  Thống kê tổng số lượng bán  ứng với  mỗi mặt hàng thuộc nhóm 
--hàng khác 4 . Thông tin : ProductID, QuantityTotal (tập B)
B as (
	select OD.[ProductID],[QuantityTotal]=sum([Quantity])
	from [dbo].[Order Details] OD join [dbo].[Products] P on OD.ProductID=P.ProductID
	where P.CategoryID != 4
	group by OD.[ProductID] )

---  Dựa vào 2 truy vấn trên : Liệt kê  danh sách các mặt hàng trong 
--tập A có QuantityTotal lớn hơn tất cả QuantityTotal của tập B
select P.[ProductID],[QuantityTotal]
from A join [dbo].[Products] P on A.ProductID=P.ProductID
where A.QuantityTotal > all (select B.QuantityTotal from B)

--9.  Danh sách các Product  có tổng số lượng  bán  được lớn nhất trong năm 1998
--Lưu ý : Có nhiều phương án thực hiện các truy vấn sau (dùng JOIN hoặc 
--subquery ). Hãy đưa ra phương án sử dụng subquery.
select P.[ProductID],[ProductName],[QuantityTotal]=SUM([Quantity])
from [dbo].[Products] P
	join [dbo].[Order Details] OD on P.ProductID=OD.ProductID
	join [dbo].[Orders] O on OD.OrderID=O.OrderID
where P.ProductID in (
	select top 1 [ProductID]
	from [dbo].[Order Details] OD join [dbo].[Orders] O on OD.OrderID=O.OrderID
	where YEAR([OrderDate]) = 1998
	group by [ProductID]
	order by SUM([Quantity]) desc )
	and YEAR([OrderDate]) = 1998
group by P.[ProductID],[ProductName]

---các mặt hàng có tổng số lượng  bán  được lớn nhất trong năm 1998
select top 1 [ProductID]
from [dbo].[Order Details] OD join [dbo].[Orders] O on OD.OrderID=O.OrderID
where YEAR([OrderDate]) = 1998
group by [ProductID]
order by SUM([Quantity]) desc

--10.  Danh sách các products đã có khách hàng mua hàng (tức là ProductID có 
--trong  [Order  Details]).  Thông  tin  bao  gồm  ProductID,  ProductName, Unitprice
select P.[ProductID],[ProductName],[UnitPrice]
from [dbo].[Products] P
where exists (
	select 1
	from [dbo].[Order Details] OD
	where OD.ProductID=P.ProductID )

---DS các products có trong OD
select 1
from [dbo].[Order Details] OD
where OD.ProductID=P.ProductID
--select ProductID
--from [dbo].[Order Details] OD
--group by ProductID

--11.  Danh sách các hóa đơn của những  khách hàng  ở thành phố LonDon và 
--Madrid.
select [OrderID],[OrderDate],O.[CustomerID],[CompanyName],[City]
from [dbo].[Customers] C join [dbo].[Orders] O on C.CustomerID=O.CustomerID
where City in ('London','Madrid')

--12.  Liệt kê các sản phẩm có trên 20 đơn hàng trong  quí 3  năm 1998, thông 
--tin gồm ProductID, ProductName.
select P.ProductID, ProductName
from
	[Order Details] OD
	join Products P on OD.ProductID=P.ProductID
	join Orders O on OD.OrderID=O.OrderID
where YEAR(OrderDate) = 1998
	and DATEPART(QQ,[OrderDate]) = 3	--Dữ liệu năm 1998 không có quý 3
group by P.ProductID, ProductName
having count(distinct OD.ProductID) > 20

--13.  Liệt kê danh sách các sản phẩm chưa bán được trong tháng 6 năm 1996
select [ProductID],[ProductName]
from Products
where not exists (
	---các sản phẩm bán được trong tháng 6 năm 1996
	select 1
	from [dbo].[Order Details] OD
		join Orders O on OD.OrderID=O.OrderID
		join Products P on OD.ProductID=P.ProductID
	where OD.ProductID=P.ProductID
		and YEAR(OrderDate) = 1996 and MONTH(OrderDate) = 6
)	--k có sản phẩm nào được bán trong tháng 6 năm 1996

--14.  Liệt kê danh sách các Employes không lập hóa đơn vào ngày hôm nay
select [EmployeeID],[FullName]=[LastName]+' '+[FirstName]
from Employees
where not exists (
	---các Employes lập hóa đơn vào ngày hôm nay
	select 1
	from [dbo].[Orders] O join Employees E on O.EmployeeID=E.EmployeeID
	where [OrderDate] = GETDATE()
	)
group by EmployeeID,LastName,FirstName

--15.  Liệt kê danh sách các Customers chưa mua hàng trong năm 1997
select [CustomerID],[CompanyName]
from Customers C
where not exists (
	--các Customers đã mua hàng trong năm 1997
	select 1
	from Orders O
	where C.CustomerID=O.CustomerID and YEAR(OrderDate) = 1997
	)

--16.  Tìm tất cả các Customers mua các sản phẩm có tên bắt đầu bằng chữ T 
--trong tháng 7 năm 1997
select [CustomerID],[CompanyName]
from [dbo].[Customers]
where CustomerID in (
	--các Customers mua các sản phẩm có tên bắt đầu bằng chữ T trong tháng 7/1997
	select O.CustomerID
	from Orders O
		join [Order Details] OD on O.OrderID=OD.OrderID
		join Products P on P.ProductID=OD.ProductID
	where ProductName like 'T%'
		and YEAR(OrderDate) = 1997 and MONTH(OrderDate) = 7
	)

--17.  Liệt kê danh sách các khách hàng mua các hóa đơn mà các hóa đơn này 
--chỉ mua những sản phẩm có mã >=3 
select distinct C.CustomerID,CompanyName,OrderID
from [dbo].[Customers] C join [dbo].[Orders] O on C.CustomerID = O.CustomerID
where not exists (
    select 1
    from [dbo].[Order Details] OD
    where OD.OrderID = O.OrderID
		and ProductID < 3
)

--18.  Tìm các Customer chưa từng lập  hóa đơn (viết bằng ba cách: dùng NOT 
--EXISTS, dùng LEFT JOIN, dùng NOT IN )
---Dùng NOT EXISTS
select CustomerID,CompanyName
from [dbo].[Customers] C
where NOT EXISTS (
    select 1
    from [dbo].[Orders] O
    where O.CustomerID = C.CustomerID
)
---dùng LEFT JOIN
select C.CustomerID,CompanyName
from [dbo].[Customers] C left join [dbo].[Orders] O 
    ON C.CustomerID = O.CustomerID
WHERE O.CustomerID IS NULL
---dùng NOT IN
select CustomerID,CompanyName
from [dbo].[Customers] C
where CustomerID NOT IN (
    select CustomerID 
    from [dbo].[Orders]
)

--19.  Bạn hãy mô tả kết quả của các câu truy vấn sau ?
Select ProductID, ProductName, UnitPrice  From [Products]
Where Unitprice>ALL (Select Unitprice from [Products] where 
ProductName like 'N%')
--Xuất danh sách sản phẩm đắt hơn mọi sản phẩm có tên bắt đầu bằng ‘N’

Select ProductId, ProductName, UnitPrice From [Products]
Where Unitprice>ANY (Select Unitprice from [Products] where 
ProductName like 'N%')
--Chọn những sản phẩm có giá bán cao hơn "sản phẩm rẻ nhất trong nhóm tên bắt đầu bằng chữ N"

Select ProductId, ProductName, UnitPrice from [Products]
Where Unitprice=ANY (Select Unitprice from [Products] where 
ProductName like 'N%')
--Các sản phẩm có UnitPrice trùng với giá của ít nhất một sản phẩm bắt đầu bằng ‘N’

Select ProductId, ProductName, UnitPrice from [Products]
Where ProductName like 'N%' and 
Unitprice>=ALL (Select Unitprice from [Products] where
ProductName like 'N%')
--Các sản phẩm đắt nhất trong nhóm tên bắt đầu bằng ‘N’