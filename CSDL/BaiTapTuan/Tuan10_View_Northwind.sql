--1) View 
--1. Tạo view vw_Products_Info hiển thị danh sách các sản phẩm từ bảng 
--Products và bảng Categories. Thông tin bao gồm CategoryName, 
--Description, ProductName, QuantityPerUnit, UnitPrice, UnitsInStock ? 
create view vw_Products_Info as
	select CategoryName, [Description], ProductName, QuantityPerUnit, UnitPrice, UnitsInStock
	from [dbo].[Products] P join [dbo].[Categories] C on P.CategoryID=C.CategoryID

--Thực hiện truy vấn dữ liệu từ View ? 
select * from vw_Products_Info

--2. Tạo view vw_CustomerTotals hiển thị tổng tiền các hóa đơn của mỗi 
--khách hàng theo tháng và theo năm. Thông tin gồm CustomerID, 
--YEAR(OrderDate) AS Year, MONTH(OrderDate) AS Month, 
--SUM(UnitPrice*Quantity) ?  
create view vw_CustomerTotals as
	select C.CustomerID, YEAR(OrderDate) AS Year, MONTH(OrderDate) AS Month,Total = SUM(UnitPrice*Quantity)
	from [dbo].[Customers] C
		join [dbo].[Orders] O on C.CustomerID=O.CustomerID
		join [dbo].[Order Details] OD on OD.OrderID=O.OrderID
	group by C.CustomerID,OrderDate

--Xem lại cú pháp lệnh tạo view ? Thực hiện truy vấn dữ liệu từ View ? 
EXEC sp_helptext vw_CustomerTotals
select * from vw_CustomerTotals

--3. Tạo view hiển thị tổng số lượng sản phẩm bán được của mỗi nhân viên 
--theo từng năm. Thông tin gồm EmployeeID, OrderYear, SumOfQuantity.
--Yêu cầu : người dùng không xem được cú pháp lệnh tạo view ? 

create view vw_EmployeeTotalQuantityPerYear with encryption
as
	select E.EmployeeID, OrderYear = year(OrderDate), SumOfQuantity = sum([Quantity])
	from [dbo].[Employees] E
		join [dbo].[Orders] O on E.EmployeeID=O.EmployeeID
		join [dbo].[Order Details] OD on OD.OrderID=O.OrderID
	group by E.EmployeeID,year(OrderDate)

--Xem lại cú pháp lệnh tạo view ? Thực hiện truy vấn dữ liệu từ View ?
EXEC sp_helptext vw_EmployeeTotalQuantityPerYear
select * from vw_EmployeeTotalQuantityPerYear

--4. Tạo view ListCustomer_view chứa danh sách các khách hàng có trên 5 
--hóa đơn đặt hàng từ năm 1997 đến 1998, thông tin gồm mã khách hàng 
--(CustomerID) , họ tên (CompanyName), Số hóa đơn (CountOfOrders) ? 
create view ListCustomer_view as
	select C.CustomerID,CompanyName,CountOfOrders=count([OrderID])
	from [dbo].[Customers] C
		join [dbo].[Orders] O on C.CustomerID=O.CustomerID
	where year([OrderDate]) in (1997,1998)
	group by C.CustomerID,CompanyName
	having count([OrderID]) > 5

--Thực hiện truy vấn dữ liệu từ View ? 
select * from ListCustomer_view

--5. Tạo view ListProduct_view chứa danh sách những sản phẩm thuộc 
--nhóm hàng ‘Beverages’ và ‘Seafood’ có tổng số lượng bán trong mỗi 
--năm trên 30 sản phẩm, thông tin gồm CategoryName, ProductName, 
--Year, SumOfQuantity ? 
create view ListProduct_view as
	select CategoryName, ProductName, [Year]=year([OrderDate]), SumOfQuantity=sum([Quantity])
	from [dbo].[Products] P
		join [dbo].[Categories] C on P.CategoryID=C.CategoryID
		join [dbo].[Order Details] OD on OD.ProductID = P.ProductID
		join [dbo].[Orders] O on O.OrderID=OD.OrderID
	where CategoryName in ('Beverages','Seafood')
	group by CategoryName,ProductName,year(OrderDate)
	having sum([Quantity]) > 30

--Thực hiện truy vấn dữ liệu từ View ? 
select * from ListProduct_view


--6. Tạo view vw_OrderSummary với từ khóa WITH ENCRYPTION gồm 
--OrderYear (năm của ngày lập hóa đơn), OrderMonth (tháng của ngày lập 
--hóa đơn), OrderTotal (tổng tiền sum(UnitPrice*Quantity)) ? 
create view vw_OrderSummary WITH ENCRYPTION as
	select OrderYear=year(orderdate),OrderMonth=MONTH(ORDERDATE),
		OrderTotal=sum(UnitPrice*Quantity)
	from [dbo].[Orders] O
		join [dbo].[Order Details] OD on OD.OrderID=O.OrderID
	group by year(orderdate),MONTH(ORDERDATE)

--Thực hiện truy vấn dữ liệu từ View ? 
select * from vw_OrderSummary
--Viết lệnh để thấy công dụng của từ khóa trên ? 
EXEC sp_helptext vw_OrderSummary

--7. Tạo view vwProducts với từ khóa WITH SCHEMABINDING gồm 
--ProductID, ProductName, Discount ? 
create view vwProducts WITH SCHEMABINDING as
	select P.ProductID, ProductName, Discount
	from [dbo].[Products] P
		join [dbo].[Order Details] OD on P.ProductID=OD.ProductID

--Thực hiện truy vấn dữ liệu từ View ?
select * from vwProducts
--Thực hiện xóa cột Discount trong bảng Products. Có xóa được không? 
alter table [dbo].[Order Details]
	drop column Discount
--Vì sao? 
--ALTER TABLE DROP COLUMN Discount failed because one or more objects access this column.
--SQL Server ngăn không cho thay đổi cấu trúc các bảng (thêm/xóa/sửa cột) mà View đang tham chiếu

--8. Tạo view vw_Customer với với từ khóa WITH CHECK OPTION chỉ 
--chứa các khách hàng ở thành phố London và Madrid, thông tin gồm: 
--CustomerID, CompanyName, City. 
create view vw_Customer as
	select CustomerID, CompanyName, City
	from [dbo].[Customers]
	where City in ('London','Madrid')
WITH CHECK OPTION
select * from vw_Customer

--a. Chèn thêm một khách hàng mới không ở thành phố London và 
--Madrid thông qua view vừa tạo. Có chèn được không? Giải thích ? 
insert into vw_Customer values ('AAAAA','save me from SSMS','Berlin')	--Không chèn được
--The attempted insert or update failed because the target view either 
--specifies WITH CHECK OPTION or spans a view that specifies WITH CHECK OPTION
--and one or more rows resulting from the operation did not qualify under the
--CHECK OPTION constraint.
---> chỉ những bản ghi thỏa điều kiện của View mới được phép tồn tại

--b. Chèn thêm một khách hàng mới ở thành phố London và một khách 
--hàng mới ở thành phố Madrid. Dùng câu lệnh select trên bảng 
--Customers để xem kết quả ? 
insert into vw_Customer values ('AAAAA','save me from SSMS','London')
select * from vw_Customer

--9. Tạo 3 bảng lần lượt có tên là KhangHang_Bac, KhachHang_Trung, 
--KhachHang_Nam, dùng để lưu danh sách các khách hàng ở ba miền, có 
--cấu trúc như sau: MaKh, TenKH, DiaChi, KhuVuc. Trong đó,  
--KhachHang_Bac có một Check Constraint là Khuvuc là ‘Bac Bo’  
--KhachHang_Nam có một Check Constraint là Khuvuc là ‘Nam Bo’ 
--KhachHang_Trung có một Check Constraint là Khuvuc là ‘Trung Bo’ 
--Khoá chính là MaKH và KhuVuc. 
create table khachhang_bac (
    makh char(5),
    tenkh nvarchar(50),
    diachi nvarchar(100),
    khuvuc nvarchar(20)
    constraint ck_kh_bac check (khuvuc = N'bac bo'),
    constraint pk_kh_bac primary key (makh, khuvuc)
)
create table khachhang_trung (
    makh char(5),
    tenkh nvarchar(50),
    diachi nvarchar(100),
    khuvuc nvarchar(20)
    constraint ck_kh_trung check (khuvuc = N'trung bo'),
    constraint pk_kh_trung primary key (makh, khuvuc)
)
create table khachhang_nam (
    makh char(5),
    tenkh nvarchar(50),
    diachi nvarchar(100),
    khuvuc nvarchar(20)
    constraint ck_kh_nam check (khuvuc = N'nam bo'),
    constraint pk_kh_nam primary key (makh, khuvuc)
)

--Tạo một partition view từ ba bảng trên, sau đó chèn mẫu tin tuỳ ý thông 
--qua view. Kiểm tra xem mẫu tin được lưu vào bảng nào khi 
--thêm/sửa/xóa dữ liệu vào view?  
create view v_khachhang_all as
	select * from khachhang_bac
	union all
	select * from khachhang_trung
	union all
	select * from khachhang_nam

insert into v_khachhang_all (makh, tenkh, diachi, khuvuc)
values ('KH01', N'nguyễn văn a', N'12 lê lợi, hà nội', N'bac bo')

insert into v_khachhang_all (makh, tenkh, diachi, khuvuc)
values ('KH02', N'phạm thị b', N'45 lý thường kiệt, đà nẵng', N'trung bo')

insert into v_khachhang_all (makh, tenkh, diachi, khuvuc)
values ('KH03', N'lê minh c', N'90 nguyễn trãi, tp.hcm', N'nam bo')

select * from khachhang_bac
select * from khachhang_trung
select * from khachhang_nam

update v_khachhang_all
	set diachi = N'123 trần hưng đạo'
	where makh = 'KH03'
	delete from v_khachhang_all
	where makh = 'KH02'

select * from khachhang_nam
select * from khachhang_trung

--10. Lần lượt tạo các view sau, đặt tên tùy ý, sau đó thực hiện truy vấn dữ liệu 
--từ view.  
-- Danh sách các sản phẩm có chữ ‘Boxes’ trong DonViTinh.
create view v_sanpham_boxes
as
	select productid, productname, quantityperunit, unitprice
	from products
	where quantityperunit like N'%boxes%'
select * from v_sanpham_boxes

-- Danh sách các sản phẩm có đơn giá <10. 
create view v_sanpham_dongia_nho10
as
	select productid, productname, unitprice
	from products
	where unitprice < 10
select * from v_sanpham_dongia_nho10

-- Các sản phẩm có đơn giá gốc lớn hơn hay bằng đơn giá gốc trung 
--bình. 
create view v_sanpham_dongia_lon_tb
as
	select productid, productname, unitprice
	from products
	where unitprice >= (select avg(unitprice) from products)
select * from v_sanpham_dongia_lon_tb

-- Danh sách các khách hàng ứng với các hóa đơn được lập. Thông 
--tin gồm CustomerID, CompanyName, OrderID, Orderdate.  
create view v_khachhang_hoadon
as
	select c.customerid, c.companyname, o.orderid, o.orderdate
	from customers c
	join orders o on c.customerid = o.customerid
select * from v_khachhang_hoadon

--Có thể INSERT, UPDATE, DELETE dữ liệu thông qua view nào trong 
--các view trên ? Hãy Insert/Update/Delete thử dữ liệu tùy ý.
insert into v_sanpham_dongia_nho10 (productid, productname, unitprice)
values (999, N'sản phẩm thử', 8)	--k thêm được

update v_sanpham_dongia_nho10
	set unitprice = 9
	where productid = 999
	delete from v_sanpham_dongia_nho10
	where productid = 999	--k lỗi nhưng cũng k thêm cái gì (0 rows affected)

--2) Index 
--1. Sử dụng Northwind database 
--a. Xem thông tin các chỉ mục hiện hành trên bảng Orders bằng lệnh 
--sp_helpindex ? 
sp_helpindex Orders
--b. SQL Server tìm kiếm dựa trên index như thế nào ? 
--Thực thi các truy vấn sau trên Orders và xem thông tin trên cửa sổ 
--Execution Plan  
select * 
from orders 
where orderid = 10375 
go 
select *
from orders 
where customerid = 'vinet' 
go 
select * 
from orders 
where customerid like 'v%' 
go 
select orderid, customerid 
from orders 
where customerid like 'b%' 
go 
select  customerid 
from orders 
where customerid like 't%' 
--2. Sử dụng QLBH database, thực hiện : 
--a. Xem thông tin các chỉ mục hiện hành trên bảng Hoadon ? 
use qlbh1
sp_helpindex hoadon

--b. Tạo chỉ mục dạng NONCLUSTERED cho bảng Hoadon với cột 
--làm chỉ mục là MaKH ? Xem thông tin về chỉ mục vừa tạo ? Chỉ 
--mục này hỗ trợ cho câu truy vấn nào , hãy viết và thực thi câu truy 
--vấn để kiểm chứng ?
create nonclustered index idx_hoadon_makh
on hoadon(makh)
sp_helpindex hoadon
--thử kiểm chứng:
select * 
from hoadon 
where makh = 'VL001'