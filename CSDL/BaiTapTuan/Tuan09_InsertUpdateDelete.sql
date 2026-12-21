--BÀI TẬP 1: INSERT dữ liệu
use QLBH1
--1. Dùng lệnh Insert…Select…
--Lệnh INSERT … SELECT … cho phép nhập dữ liệu vào một bảng
--(bảng đích) bằng cách lấy (truy vấn) dữ liệu từ bảng đã tồn tại (bảng
--nguồn). Bảng đích và bảng nguồn có thể nằm trong cùng CSDL hay thuộc
--những CSDL khác nhau.
--Lưu ý : tập dữ liệu lấy từ bảng nguồn phải phù hợp cấu trúc, kiểu dữ liệu
--và ràng buộc dữ liệu trên bảng đích.
--Áp dụng lệnh INSERT … SELECT … để nhập dữ liệu vào các bảng
--trong csdl QLBH dựa trên dữ liệu trong csdl Northwind ? Kiểm tra kết quả
--sau mỗi lần thực hiện ?

--a. Insert dữ liệu vào bảng KhachHang trong QLBH với dữ liệu nguồn là
--bảng Customers trong NorthWind.
INSERT QLBH1..[KhachHang] (MaKH, TenKH, LoaiKH, DiaChi, Phone, DCMail, DiemTL)
SELECT CustomerID,CompanyName,null,[Address],Phone,null,null
FROM Northwind.dbo.Customers
SELECT * FROM dbo.KhachHang

--b. Insert dữ liệu vào bảng Sanpham trong QLBH. Dữ liệu nguồn là các
--sản phẩm có SupplierID từ 4 đến 29 trong bảng
--Northwind.dbo.Products
INSERT QLBH1..[NhaCungCap] ([MaNCC],[TenNCC],[DiaChi],[Phone],[SoFax],[DCMail])
SELECT [SupplierID],[CompanyName],[Address],[Phone],[Fax],null
FROM Northwind.dbo.[Suppliers]



INSERT QLBH1..SanPham (MaSP, TenSP, MaNCC, MoTa, MaNhom, Donvitinh, GiaGoc, SLTon)
SELECT ProductID,ProductName,SupplierID,null,CategoryID,QuantityPerUnit,UnitPrice,UnitsInStock
FROM Northwind.dbo.Products
WHERE SupplierID BETWEEN 4 AND 29
SELECT * FROM dbo.SanPham

--c. Insert dữ liệu vào bảng HoaDon trong QLBH. Dữ liệu nguồn là các
--hoá đơn có OrderID nằm trong khoảng 10248 đến 10350 trong
--NorthWind.dbo.[Orders]
INSERT QLBH1..HoaDon (MaHD, NgayLapHD, NgayGiao, NoiChuyen, MaKH, LoaiHD)
SELECT OrderID,OrderDate,ShippedDate,ShipAddress,CustomerID,null
FROM Northwind.dbo.Orders
WHERE OrderID BETWEEN 10248 AND 10350
SELECT * FROM QLBH1..HoaDon

--d. Insert dữ liệu vào bảng CT_HoaDon trong QLBH. Dữ liệu nguồn là
--các chi tiết hoá đơn có OderID nằm trong khoảng 10248 đến 10350
--trong NorthWind.dbo.[Order Detail]
INSERT QLBH1..CTHoadon (MaHD, MaSP, Soluong, Dongia, Chietkhau)
SELECT OrderID,ProductID,Quantity,UnitPrice,null
FROM Northwind.dbo.[Order Details]
WHERE OrderID BETWEEN 10248 AND 10350
SELECT * FROM QLBH1..CTHoadon

--------------------------------------------------

--BÀI TẬP 2: LỆNH UPDATE
use Northwind

--UPDATE <table_name>
--SET <column_name> = value , [, …]
--FROM <table_name> [, …]
--WHERE <condition> 

--1. Cập nhật chiết khấu 0.1 cho các mặt hàng trong các hóa đơn xuất bán
--vào ngày ‘1/1/1997’
update [dbo].[Order Details]
set [Discount] = 0.1
from [dbo].[Order Details] OD join [dbo].[Orders] O on OD.OrderID=O.OrderID
where [OrderDate] = '1/1/1997'

select *
from [dbo].[Order Details] OD join [dbo].[Orders] O on OD.OrderID=O.OrderID
where [OrderDate] = '1/1/1997'

--2. Cập nhật đơn giá bán 17.5 cho mặt hàng có mã 11 trong các hóa đơn
--xuất bán vào tháng 2 năm 1997
update [dbo].[Order Details]
set [UnitPrice] = 17.5
from [dbo].[Order Details] OD join [dbo].[Orders] O on OD.OrderID=O.OrderID
where [ProductID] = 11 and MONTH([ShippedDate]) = 2 and YEAR([ShippedDate]) = 1997

select *
from [dbo].[Order Details] OD join [dbo].[Orders] O on OD.OrderID=O.OrderID
where [ProductID] = 11 and MONTH([ShippedDate]) = 2 and YEAR([ShippedDate]) = 1997

--3. Cập nhật giá bán các sản phẩm trong bảng [Order Details] bằng với đơn
--giá mua trong bảng [Products] của các sản phẩm được cung cấp từ nhà
--cung cấp có mã là 4 hay 7 và xuất bán trong tháng 4 năm 1997
update OD
set OD.[UnitPrice]=P.[UnitPrice]
from [dbo].[Order Details] OD
	join [dbo].[Products] P on OD.ProductID=P.ProductID
	join [dbo].[Orders] O on OD.OrderID=O.OrderID
where [SupplierID] in (4,7) and MONTH([ShippedDate]) = 4 and YEAR(ShippedDate) = 1997

select *
from [dbo].[Order Details] OD
	join [dbo].[Products] P on OD.ProductID=P.ProductID
	join [dbo].[Orders] O on OD.OrderID=O.OrderID
where [SupplierID] in (4,7) and MONTH([ShippedDate]) = 4 and YEAR(ShippedDate) = 1997

--4. Cập nhật tăng phí vận chuyển (Freight) lên 20% cho những hóa đơn có
--tổng trị giá hóa đơn >= 10000 và xuất bán trong tháng 1/1997
update O
set [Freight] = [Freight] + 0.2*[Freight]
from [dbo].[Order Details] OD join [dbo].[Orders] O on OD.OrderID=O.OrderID
where [UnitPrice]*[Quantity] >= 10000
	and MONTH([ShippedDate]) = 1 and YEAR(ShippedDate) = 1997

select O.[OrderID],[ShippedDate],ToTal = [UnitPrice]*[Quantity]
from [dbo].[Orders] O join [dbo].[Order Details] OD on OD.OrderID=O.OrderID
where [UnitPrice]*[Quantity] >= 10000
	and MONTH([ShippedDate]) = 1 and YEAR(ShippedDate) = 1997

--5. Thêm 1 cột vào bảng Customers lưu thông tin về loại thành viên :
--Member97 varchar(3) . Cập nhật cột Member97 là ‘VIP’ cho những
--khách hàng có tổng trị giá các đơn hàng trong năm 1997 từ 50000 trở
--lên.
--thêm cột Member97
alter table [dbo].[Customers]
	add Member97 varchar(3)

--những khách hàng có tổng trị giá các đơn hàng trong năm 1997 từ 50000 trở lên.
select *
from [dbo].[Customers] C
	join [dbo].[Orders] O on C.CustomerID=O.CustomerID
	join [dbo].[Order Details] OD on O.OrderID=OD.OrderID
where YEAR(OrderDate) = 1997 and 