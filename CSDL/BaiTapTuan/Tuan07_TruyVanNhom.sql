
--1 CHO BIET TONG TIEN CUA TUNG HOA DON
SELECT [OrderID], TONGTIEN = SUM([UnitPrice]*[Quantity])
FROM [dbo].[Order Details]
GROUP BY [OrderID]

--
SELECT [OrderID],[Quantity], [UnitPrice],TONGTIEN = SUM([UnitPrice]*[Quantity])
FROM [dbo].[Order Details]
GROUP BY [OrderID],[Quantity], [UnitPrice] ---SAI
--
SELECT O.[OrderID], [CustomerID],[EmployeeID],[OrderDate],TONGTIEN = SUM([UnitPrice]*[Quantity])
FROM [dbo].[Order Details] OD JOIN ORDERS O ON OD.OrderID =O.OrderID
GROUP BY O.[OrderID], [CustomerID],[EmployeeID],[OrderDate]

--CHO BIET TONG SL, TRUNG BINH , GIA TRI LON NHAT, GIA TRI NHO NHAT, BAN Duoc BAO NHIEU LAN CUA MOI SAN PHAM
SELECT P.[ProductID],[ProductName], TONGSL =SUM([Quantity]), TB= AVG([Quantity]),SLLN=MAX(QUANTITY),SLNN=MIN(QUANTITY), SLBANDUOC=COUNT(OD.PRODUCTID)
FROM [dbo].[Order Details] OD JOIN [dbo].[Products] P ON P.ProductID =OD.ProductID
GROUP BY P.[ProductID],[ProductName]
ORDER BY  P.[ProductID]
---CHO BIET TONG TIEN CUA CAC HOA DON DUOC LAP TRONG THANG 9
SELECT O.[OrderID], [CustomerID],[EmployeeID],[OrderDate],TONGTIEN = SUM([UnitPrice]*[Quantity])
FROM [dbo].[Order Details] OD JOIN ORDERS O ON OD.OrderID =O.OrderID
WHERE MONTH(ORDERDATE)=9
GROUP BY O.[OrderID], [CustomerID],[EmployeeID],[OrderDate]
--CHO BIET HOA DON NAO CO TONG TIEN >3000
SELECT O.[OrderID], [CustomerID],[EmployeeID],[OrderDate],TONGTIEN = SUM([UnitPrice]*[Quantity])
FROM [dbo].[Order Details] OD JOIN ORDERS O ON OD.OrderID =O.OrderID
GROUP BY O.[OrderID], [CustomerID],[EmployeeID],[OrderDate]
HAVING SUM([UnitPrice]*[Quantity])>3000
--CHO BIET HOA DON NAO CO THANH TIEN LON NHAT 
SELECT TOP 1 WITH TIES O.[OrderID], [CustomerID],[EmployeeID],[OrderDate],THANHTIEN=[UnitPrice]*[Quantity]
FROM [dbo].[Order Details] OD JOIN ORDERS O ON OD.OrderID =O.OrderID
ORDER BY THANHTIEN DESC
--CHO BIET HOA DON NAO CO TONG TIEN LON NHAT
SELECT TOP 1 WITH TIES O.[OrderID], [CustomerID],[EmployeeID],[OrderDate],TONGTIEN = SUM([UnitPrice]*[Quantity])
FROM [dbo].[Order Details] OD JOIN ORDERS O ON OD.OrderID =O.OrderID
GROUP BY O.[OrderID], [CustomerID],[EmployeeID],[OrderDate]
ORDER BY TONGTIEN DESC
--CHO BIET THANH TIEN LON NHAT CUA TUNG HOA DON
SELECT  O.[OrderID], [CustomerID],[EmployeeID],[OrderDate],TONGTIEN = MAX([UnitPrice]*[Quantity])
FROM [dbo].[Order Details] OD JOIN ORDERS O ON OD.OrderID =O.OrderID
GROUP BY O.[OrderID], [CustomerID],[EmployeeID],[OrderDate]
ORDER BY TONGTIEN DESC

--BÀI TẬP 3: LỆNH SELECT – TRUY VẤN GOM NHÓM
--1.  Liệt kê danh sách các orders ứng với tổng tiền của từng hóa đơn. Thông tin 
--bao gồm OrderID, OrderDate, Total. Trong đó Total là Sum của Quantity * 
--Unitprice, kết nhóm theo OrderID.
select OD.[OrderID],[OrderDate],Total = sum([UnitPrice]*[Quantity])
from [dbo].[Order Details] OD join [dbo].[Orders] O on OD.OrderID=O.OrderID
group by OD.[OrderID],[OrderDate]

--2.  Liệt kê danh sách các orders  mà địa chỉ nhận hàng ở  thành phố    ‘Madrid’
--(Shipcity). Thông tin bao gồm OrderID, OrderDate, Total. Trong đó Total
--là tổng trị giá hóa đơn, kết nhóm theo OrderID. 
select O.[OrderID],O.[OrderDate],Total = sum([UnitPrice]*[Quantity]*(1-[Discount]))
from [dbo].[Orders] O join [dbo].[Order Details] OD on O.[OrderID]=OD.OrderID
where [ShipCity] = 'Madrid'
group by O.OrderID,O.[OrderDate]

--3.  Viết các truy vấn để thống kê số lượng các hóa đơn : 
---  Trong mỗi năm. Thông tin hiển thị : Year , CoutOfOrders ?
select [Year] = YEAR([OrderDate]), [CoutOfOrders] = COUNT([OrderID])
from [dbo].[Orders]
group by YEAR([OrderDate])
order by [YEAR]

---  Trong  mỗi  tháng/năm  .  Thông  tin  hiển  thị  :  Year  ,  Month, 
--CoutOfOrders ?
select [Year] = YEAR([OrderDate]), [Month] = MONTH([OrderDate]), [CoutOfOrders] = COUNT([OrderID])
from [dbo].[Orders]
group by MONTH([OrderDate]),YEAR([OrderDate])
order by [Year],[Month]

---  Trong mỗi tháng/năm và ứng với mỗi nhân viên. Thông tin hiển 
--thị : Year, Month, EmployeeID, CoutOfOrders ?
select [Year] = YEAR([OrderDate]), [Month] = MONTH([OrderDate]), [CoutOfOrders] = COUNT([OrderID]),
	   [EmployeeID]
from [dbo].[Orders]
group by YEAR([OrderDate]),MONTH([OrderDate]),[EmployeeID]
order by [Year],[Month],[EmployeeID]

--4.  Cho  biết  mỗi  Employee  đã  lập  bao  nhiêu  hóa  đơn.  Thông  tin  gồm 
--EmployeeID,  EmployeeName,  CountOfOrder. Trong đó CountOfOrder là 
--tổng  số  hóa  đơn  của  từng  employee.  EmployeeName  được  ghép  từ 
--LastName và FirstName.
select [CoutOfOrders] = COUNT([OrderID]),E.[EmployeeID],[EmployeeName]=[LastName]+' '+[FirstName]
from [dbo].[Employees] E join [dbo].[Orders] O on E.EmployeeID=O.EmployeeID
group by E.[EmployeeID],[LastName],[FirstName]
order by [EmployeeID]

--5.  Cho biết mỗi Employee đã  lập được bao nhiêu hóa đơn, ứng với tổng tiền
--các  hóa  đơn  tương  ứng.  Thông  tin  gồm  EmployeeID,  EmployeeName, 
--CountOfOrder , Total.
select E.[EmployeeID],
	   [EmployeeName]=[LastName]+' '+[FirstName],
	   [CoutOfOrders] = COUNT(O.[OrderID]),
	   [Total] = sum([UnitPrice]*[Quantity]*(1-[Discount]))
from [dbo].[Employees] E join [dbo].[Orders] O on E.EmployeeID=O.EmployeeID
	 join [dbo].[Order Details] OD on O.OrderID=OD.OrderID
group by E.[EmployeeID],[LastName],[FirstName]
order by [EmployeeID]

--6.  Liệt  kê  bảng  lương  của  mỗi  Employee  theo  từng  tháng  trong  năm  1996 
--gồm  EmployeeID,  EmployName,  Month_Salary,  Salary  = 
--sum(quantity*unitprice)*10%.  Được  sắp  xếp  theo  Month_Salary,  cùmg 
--Month_Salary thì sắp xếp theo Salary giảm dần.
select E.[EmployeeID],
	   [EmployeeName]=[LastName]+' '+[FirstName],
	   [Month_Salary] = MONTH([OrderDate]),
	   [Salary] = sum(quantity*unitprice)*0.1
from [dbo].[Employees] E join [dbo].[Orders] O on E.EmployeeID=O.EmployeeID
	 join [dbo].[Order Details] OD on O.OrderID=OD.OrderID
where YEAR([OrderDate]) = '1996'
group by E.[EmployeeID],[LastName],[FirstName],MONTH([OrderDate])
order by [Month_Salary], Salary desc

--7.  Tính tổng số hóa đơn và tổng tiền các hóa đơn  của mỗi nhân viên đã bán 
--trong  tháng  3/1997,  có  tổng  tiền  >4000.  Thông  tin  gồm  EmployeeID, 
--LastName, FirstName, CountofOrder, Total. 
SELECT 
	E.[EmployeeID],
	E.[LastName],
	E.[FirstName],
	[CountOfOrders] = COUNT(DISTINCT O.[OrderID]),
	[Total] = SUM(OD.[UnitPrice] * OD.[Quantity] * (1 - OD.[Discount]))
FROM 
	[dbo].[Employees] AS E
	JOIN [dbo].[Orders] AS O ON E.[EmployeeID] = O.[EmployeeID]
	JOIN [dbo].[Order Details] AS OD ON O.[OrderID] = OD.[OrderID]
WHERE 
	YEAR(O.[OrderDate]) = 1997
	AND MONTH(O.[OrderDate]) = 3
GROUP BY 
	E.[EmployeeID], E.[LastName], E.[FirstName]
HAVING 
	SUM(OD.[UnitPrice] * OD.[Quantity] * (1 - OD.[Discount])) > 4000
ORDER BY 
	[Total] DESC

--8.  Liệt kê danh sách các customer ứng với tổng số hoá đơn, tổng tiền các hoá 
--đơn, mà các hóa đơn được lập từ 31/12/1996 đến 1/1/1998 và tổng tiền các 
--hóa  đơn  >20000.  Thông  tin  được  sắp  xếp  theo  CustomerID,  cùng  mã  thì 
--sắp xếp theo tổng tiền giảm dần.
SELECT 
	C.[CustomerID],
	C.[CompanyName],
	[CountOfOrders] = COUNT(DISTINCT O.[OrderID]),
	[Total] = SUM(OD.[UnitPrice] * OD.[Quantity] * (1 - OD.[Discount]))
FROM 
	[dbo].[Customers] AS C
	JOIN [dbo].[Orders] AS O ON C.[CustomerID] = O.[CustomerID]
	JOIN [dbo].[Order Details] AS OD ON O.[OrderID] = OD.[OrderID]
WHERE 
	O.[OrderDate] BETWEEN '1996-12-31' AND '1998-01-01'
GROUP BY 
	C.[CustomerID], C.[CompanyName]
HAVING 
	SUM(OD.[UnitPrice] * OD.[Quantity] * (1 - OD.[Discount])) > 20000
ORDER BY 
	C.[CustomerID],
	[Total] DESC

--9.  Liệt kê danh sách các customer ứng với tổng tiền của các hóa đơn ở từng 
--tháng.  Thông  tin  bao  gồm  CustomerID,  CompanyName,  Month_Year, 
--Total. Trong đó Month_year là tháng và năm lập hóa đơn, Total là tổng của 
--Unitprice* Quantity.
SELECT 
	C.[CustomerID],
	C.[CompanyName],
	[Month_Year] = CAST(MONTH(O.[OrderDate]) AS VARCHAR(2)) + '/' + CAST(YEAR(O.[OrderDate]) AS VARCHAR(4)),
	[Total] = SUM(OD.[UnitPrice] * OD.[Quantity])
FROM 
	[dbo].[Customers] AS C
	JOIN [dbo].[Orders] AS O ON C.[CustomerID] = O.[CustomerID]
	JOIN [dbo].[Order Details] AS OD ON O.[OrderID] = OD.[OrderID]
GROUP BY 
	C.[CustomerID],
	C.[CompanyName],
	MONTH(O.[OrderDate]),
	YEAR(O.[OrderDate])
ORDER BY 
	C.[CustomerID],
	YEAR(O.[OrderDate]),
	MONTH(O.[OrderDate])

--10.  Liệt  kê  danh  sách  các  nhóm  hàng  (category)  có  tổng  số  lượng  tồn 
--(UnitsInStock) lớn hơn 300, đơn giá trung bình nhỏ hơn 25. Thông tin bao 
--gồm CategoryID, CategoryName, Total_UnitsInStock, Average_Unitprice.
SELECT 
	C.[CategoryID],
	C.[CategoryName],
	[Total_UnitsInStock] = SUM(P.[UnitsInStock]),
	[Average_UnitPrice] = AVG(P.[UnitPrice])
FROM 
	[dbo].[Categories] AS C
	JOIN [dbo].[Products] AS P ON C.[CategoryID] = P.[CategoryID]
GROUP BY 
	C.[CategoryID], C.[CategoryName]
HAVING 
	SUM(P.[UnitsInStock]) > 300 
	AND AVG(P.[UnitPrice]) < 25
ORDER BY 
	C.[CategoryID]

--11.  Liệt kê danh sách các  nhóm hàng (category)  có tổng số mặt hàng  (product)
--nhỏ  hớn  10.  Thông  tin  kết  quả  bao  gồm  CategoryID,  CategoryName, 
--CountOfProducts.  Được sắp xếp theo CategoryName, cùng  CategoryName
--thì sắp theo CountOfProducts giảm dần.
SELECT 
	C.[CategoryID],
	C.[CategoryName],
	[CountOfProducts] = COUNT(P.[ProductID])
FROM 
	[dbo].[Categories] AS C
	JOIN [dbo].[Products] AS P ON C.[CategoryID] = P.[CategoryID]
GROUP BY 
	C.[CategoryID], C.[CategoryName]
HAVING 
	COUNT(P.[ProductID]) < 10
ORDER BY 
	C.[CategoryName],
	[CountOfProducts] DESC

--12.  Liệt kê danh sách các Product  bán trong  quý 1 năm 1998 có tổng số lượng 
--bán ra >200, thông tin gồm [ProductID], [ProductName], SumofQuatity 
SELECT 
	P.[ProductID],
	P.[ProductName],
	[SumOfQuantity] = SUM(OD.[Quantity])
FROM 
	[dbo].[Products] AS P
	JOIN [dbo].[Order Details] AS OD ON P.[ProductID] = OD.[ProductID]
	JOIN [dbo].[Orders] AS O ON OD.[OrderID] = O.[OrderID]
WHERE 
	YEAR(O.[OrderDate]) = 1998
	AND MONTH(O.[OrderDate]) BETWEEN 1 AND 3
GROUP BY 
	P.[ProductID], P.[ProductName]
HAVING 
	SUM(OD.[Quantity]) > 200
ORDER BY 
	[SumOfQuantity] DESC

--13.  Cho biết Employee nào bán được nhiều tiền nhất trong tháng 7 năm 1997
SELECT TOP 1
	E.[EmployeeID],
	E.[LastName],
	E.[FirstName],
	[Total] = SUM(OD.[UnitPrice] * OD.[Quantity] * (1 - OD.[Discount]))
FROM 
	[dbo].[Employees] AS E
	JOIN [dbo].[Orders] AS O ON E.[EmployeeID] = O.[EmployeeID]
	JOIN [dbo].[Order Details] AS OD ON O.[OrderID] = OD.[OrderID]
WHERE 
	YEAR(O.[OrderDate]) = 1997
	AND MONTH(O.[OrderDate]) = 7
GROUP BY 
	E.[EmployeeID], E.[LastName], E.[FirstName]
ORDER BY 
	[Total] DESC

--14.  Liệt kê danh sách 3 Customer có nhiều đơn hàng nhất của năm 1996.
SELECT TOP 3
	C.[CustomerID],
	C.[CompanyName],
	[CountOfOrders] = COUNT(DISTINCT O.[OrderID])
FROM 
	[dbo].[Customers] AS C
	JOIN [dbo].[Orders] AS O ON C.[CustomerID] = O.[CustomerID]
WHERE 
	YEAR(O.[OrderDate]) = 1996
GROUP BY 
	C.[CustomerID], C.[CompanyName]
ORDER BY 
	[CountOfOrders] DESC

--15.  Liệt  kê  danh  sách  các  Products  có  tổng  số  lượng  lập  hóa  đơn  lớn  nhất.
--Thông tin gồm ProductID, ProductName, CountOfOrders.
SELECT 
	P.[ProductID],
	P.[ProductName],
	[CountOfOrders] = COUNT(DISTINCT OD.[OrderID])
FROM 
	[dbo].[Products] AS P
	JOIN [dbo].[Order Details] AS OD ON P.[ProductID] = OD.[ProductID]
GROUP BY 
	P.[ProductID], P.[ProductName]
HAVING 
	COUNT(DISTINCT OD.[OrderID]) = (
		SELECT MAX(COUNT(DISTINCT OD2.[OrderID]))
		FROM [dbo].[Order Details] AS OD2
		GROUP BY OD2.[ProductID]
	)
ORDER BY 
	P.[ProductID]