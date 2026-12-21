
/*============BÀI TẬP 1============*/
--Tuan 3
create database QLBH1
on (
	name = 'QLBH1_data',
	filename = 'D:\QLBH\QLBH1_data.mdf',
	size = 10, maxsize = 15, filegrowth = 1
	)
log on (
	name = 'QLBH1_log',
	filename = 'D:\QLBH\QLBH1_log.ldf',
	size = 10, maxsize = 15, filegrowth = 1
	)

--Sử dụng db QLBH1
use QLBH1

--Tạo bảng
create table NhomSanPham (
	MaNhom int primary key,
	TenNhom nvarchar   --quên thêm kí tự
	)
alter table NhomSanPham
	alter column TenNhom nvarchar(25)
create table NhaCungCap (
	MaNCC INT PRIMARY KEY,
    TenNCC NVARCHAR(40) NOT NULL,
    DiaChi NVARCHAR(60),
    Phone NVARCHAR(24),
    SoFax NVARCHAR(24),
    DCMail NVARCHAR(50)
	)
create table KhachHang (
	MaKH CHAR(5) PRIMARY KEY,
	TenKH NVARCHAR(40) NOT NULL,
	LoaiKH NVARCHAR(3) CHECK (LOAIKH IN ('VIP','TV','VL')),
	DiaChi NVARCHAR(60),
	Phone NVARCHAR(24),
	DCMail NVARCHAR(50),
	DiemTL INT
	)
create table HoaDon (
	MaHD INT NOT NULL PRIMARY KEY,
    NgayLapHD DATETIME NOT NULL 
        CONSTRAINT DF_HoaDon_NgayLap DEFAULT (GETDATE())
        CHECK (NgayLapHD >= GETDATE()),
    NgayGiao DATETIME,
    NoiChuyen NVARCHAR(60) NOT NULL,
    MaKH CHAR(5),
    FOREIGN KEY (MaKH) REFERENCES KhachHang(MaKH)
	)
create table SanPham (
	MaSP int primary key,
	TenSP nvarchar(40) not null,
	MaNCC int references NhaCungCap(MaNCC),
	MoTa nvarchar(50),
	MaNhom int references NhomSanPham(MaNhom),
	Donvitinh nvarchar(20),
	GiaGoc money check (GiaGoc > 0),
	SLTon int check (SLTon >= 0)
	)
create table CTHoadon (
	MaHD int references HoaDon(MaHD),
	MaSP int references SanPham(MaSP),
	Soluong smallint check (Soluong > 0),
	Dongia money,
	Chietkhau money check (Chietkhau >= 0),
	primary key(MaHD,MaSP)
	)

sp_helpdb qlbh1

--Thêm cột LoaiHD vào bảng HoaDon
alter table HoaDon
	add LoaiHD char(1) check (LoaiHD in ('N','X','C','T'))
	default 'N'

--Tạo thêm ràng buộc trên bảng HoaDon :  NgayGiao>=NgayLapHD
alter table HoaDon
	add constraint CK_NgayGiao_NgayLapHD check (NgayGiao >= NgayLapHD)
alter authorization on database::qlbh1 to sa

--Tuan4
--Sử dụng lệnh Insert để nhập dữ liệu vào các bảng trong CSDL QLBH

--NhomSanPham
insert NhomSanPham values(1,N'Điện Tử')
insert NhomSanPham values(2,N'Gia Dụng')
insert NhomSanPham values(3,N'Dụng Cụ Gia Đình')
insert NhomSanPham values(4,N'Các Mặt Hàng Khác')
select * from NhomSanPham

--NCC
insert NhaCungCap values(1,N'Công ty TNHH Nam Phương',N'1 Lê Lợi Phường 4 Quận Gò Vấp',
						'083843456', '32343434', 'NamPhuong@yahoo.com')
insert NhaCungCap values(2,N'Công ty Lan Ngọc',N'12 Cao Bá Quát Quận 1 TP.HCM',
						'086534567', '83434355', 'LanNgoc@gmail.com')
select * from NhaCungCap

--SanPham
insert SanPham values (1, N'Máy Tính', 1, N'Máy Sony Ram 2GB',1,N'Cái',
					  7000, 100)
insert SanPham values (2, N'Bàn phím', 1, N'Bàn phím 101 phím',1,N'Cái',
					  1000, 50)
insert SanPham values (3, N'Chuột', 1, N'Chuột không dây',1,N'Cái',
					  800, 150)
insert SanPham values (4, N'CPU', 1, N'CPU',1,N'Cái',
					  3000, 200)
insert SanPham values (5, N'USB', 1, N'8GB',1,N'Cái',
					  500, 100)
insert SanPham values (6, N'Lò Vi Sóng',1,NULL,1,N'Cái',
					  1000000, 20)	--Sai giá trị Manhom, mancc
--Sửa lại
update SanPham set MaNhom = 3,MaNCC = 2 where MaSP = 6
select * from SanPham

--KhachHang (bảng gốc k có số fax)
insert KhachHang values ('KH1',N'Nguyễn Thu Hằng','VL',
						N'12 Nguyễn Du','',NULL,Null)
insert KhachHang values ('KH2',N'Lê Minh','TV',N'34 Điện Biên Phủ',
						'0123943455','LeMinh@yahoo.com',100)
insert KhachHang values ('KH3',N'Nguyễn Minh Trung','VIP',N'3 Lê Lợi Quận Gò Vấp',
						'098343434','Trung@gmail.com',800)
alter table KhachHang add SoFax char(15)
select * from SanPham

--HoaDon
insert HoaDon values (1, '2025-09-30','2025-10-05',N'Cửa Hàng ABC 3 Lý Chính Thắng Quận 3',
					 'KH1',null)
insert HoaDon values (2, '2026-07-29','2026-08-10',N'23 Lê Lợi Quận Gò Vấp',
					 'KH2',null)
insert HoaDon values (3, '2026-10-01','2026-10-01',N'2 Nguyễn Du Quận Gò Vấp',
					 'KH3',null)
select * from HoaDon

--CTHoaDon
insert CTHoadon values (1,1,5,8000,null)
insert CTHoadon values (1,2,3,1200,null)
insert CTHoadon values (1,3,15,1000,null)
insert CTHoadon values (2,2,9,1200,null)
insert CTHoadon values (2,4,5,800,null)
insert CTHoadon values (3,2,20,3500,null)
insert CTHoadon values (3,3,15,1000,null)
select * from CTHoadon

--Dùng lệnh Update chỉnh sửa dữ liệu theo yêu cầu : 
--a) Tăng đơn giá bán lên 5% cho các sản phẩm có mã là 2
update CTHoadon
	set Dongia = Dongia + (Dongia*5*1.0)/100
	where MaSP = 2
	select * from CTHoadon

--b) Tăng số lượng tồn lên 100 cho các sản phẩm có nhóm
--mặt hàng là 3 của nhà cung cấp có mã là 2
update SanPham
	set SLTon = 100 where MaNhom = 3 and MaNCC = 2
	select * from SanPham

--c) Cập nhật cột mô tả với nội dung tùy ý cho sản phẩm
--có tên là Lò vi sóng.
update SanPham
	set MoTa = N'Lò vi sóng xịn s1tg'
	where MaSP = 6
	select * from SanPham

--d) Trên bảng KhachHang, cập nhật mã khách hàng ‘KH3’
--thành ‘VI003’
--Sửa lại ràng buộc
alter table HoaDon
	drop constraint FK__HoaDon__MaKH__5CD6CB2B
alter table HoaDon
	add constraint FK_HoaDon_MaKH
	foreign key (MaKH) references KhachHang(MaKH)
	on update cascade
--Cập nhật mã khách hàng
update KhachHang
	set MaKH = 'VI003' where MaKH = 'KH3'
	select * from KhachHang

--Tương tự, sửa mã khách hàng ‘KH1’ thành ‘VL001’, ‘KH2’  thành ‘T0002’
update KhachHang
	set MaKH = 'VL001' where MaKH = 'KH1'
update KhachHang
	set MaKH = 'T0002' where MaKH = 'KH2'
	select * from KhachHang

--Xóa dòng trong NhomHang  có mã 4
delete from NhomSanPham where Manhom = 4
select * from NhomSanPham

--Xóa dòng trong CT_Hoadon  có MaHD là 1 và MaSP là 3
delete from CTHoadon where MaHD = 1 and MaSP = 3
select * from CTHoadon

--Xóa dòng trong bảng HoaDon có mã là 1
/*HD : Đọc và hiểu thông báo lỗi khi thực hiện xóa dòng có mã là 1 
trong bảng HoaDon. Để  xóa thành công, hãy xóa các dòng trong 
CT_Hoadon có tham chiếu tới (có MaHD = 1) , sau đó thực hiện xóa 
dòng trong bảng HoaDon.*/
delete from CTHoadon where MaHD = 1
delete from HoaDon where MaHD = 1

--Tương tự , xóa dòng trong bảng HoaDon có mã là 2 
/*HD : Thiết lập lại ràng buộc khóa ngoại trên bảng CT_HoaDon để 
cho phép khi xóa dòng trên bảng HoaDon thì tự động xóa các dòng 
trong CT_HoaDon mà có tham chiếu đến dòng đang xóa trong 
HoaDon. */
--Thiết lập lại ràng buộc
alter table CTHoadon
	drop constraint FK__CTHoadon__MaHD__6B24EA82
alter table CTHoadon
	add constraint FK_CTHoadon_MaHD
	foreign key (MaHD) references HoaDon(MaHD)
	on delete cascade
--Tiến hành xóa
delete from HoaDon where MaHD = 2
select * from HoaDon