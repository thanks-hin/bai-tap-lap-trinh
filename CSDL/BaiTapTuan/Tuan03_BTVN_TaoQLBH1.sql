
/*============BÀI TẬP 1============*/
create database QLBH1
on (
	name = 'QLBH1_data',
	filename = 'D:\SQLFile\Tuan3\QLBH\QLBH1_data.mdf',
	size = 10, maxsize = 15, filegrowth = 1
	)
log on (
	name = 'QLBH1_log',
	filename = 'D:\SQLFile\Tuan3\QLBH\QLBH1_log.ldf',
	size = 10, maxsize = 15, filegrowth = 1
	)

--Sử dụng db QLBH1
use QLBH1

--Tạo bảng
create table NhomSanPham (
	MaNhom int primary key,
	TenNhom nvarchar
	)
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
	TenSP nvarchar (40) not null,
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