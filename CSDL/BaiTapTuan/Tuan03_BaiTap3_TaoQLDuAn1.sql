--Tuan3, BaiTap3

create database QLDuAn1
on (
	name = 'QLDuAn1_data',
	filename = 'D:\SQLFile\Tuan3\QLDuAn\QLDuAn1_data.mdf'
	)
log on (
	name = 'QLDuAn1_log',
	filename = 'D:\SQLFile\Tuan3\QLDuAn\QLDuAn1_log.ldf'
	)

use qlduan1

create table DuAn (
	MaDA char(5) primary key,
	TenDA nvarchar(20) not null
	)
create table CongViec (
	MaCV char(5) primary key,
	TenCV nvarchar(20) not null
	)
create table Phongban (
	MaPB char(3) primary key,
	TenPB nvarchar(20),
	MaTruongPhong char(3)
	)
create table Nhanvien (
	MaNV char(3) primary key,
	Hoten nvarchar(30) not null,
	Phai nvarchar(3) check (Phai in ('nam','nữ')),
	Ngaysinh date,
	MaPB char(3) references Phongban(MaPB),
	NhomTruong char(3) references Nhanvien(MaNV)
	)
alter table Phongban
	add constraint FK_PHONGBAN_NHANVIEN foreign key (MaTruongPhong) references Nhanvien(MaNV)
create table Nhanvien_duan (
	MaDA char(5) references DuAn(MaDA),
	MaNV char(3) references Nhanvien(MaNV),
	MaCV char(5) references CongViec(MaCV),
	Thoigian datetime
	)

--Đổi quyền truy cập để tạo diagram (check có đúng yêu cầu đề không)
alter authorization on database::QLDUAN to sa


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