--Tuần 2

/*=========Bài tập 1=========*/

CREATE DATABASE QLBH_sieuthi
ON (
	NAME = 'QLBH_sieuthi_data',
	FILENAME = 'D:\SQLFile\Tuan2\QLBH\QLBH_sieuthi_data.mdf',
	SIZE = 5,
	MAXSIZE = 10,
	FILEGROWTH = 1
	)
LOG ON (
	NAME = 'QLBH_sieuthi_log',
	FILENAME = 'D:\SQLFile\Tuan2\QLBH\QLBH_sieuthi_log.ldf',
	SIZE = 5,
	MAXSIZE = 10,
	FILEGROWTH = 1
	);

USE QLBH_sieuthi

-- Bảng Nhóm Sản Phẩm
CREATE TABLE NhomSanPham (
    MaNhom INT NOT NULL PRIMARY KEY,
    TenNhom NVARCHAR(15)
);

--Bảng Nhà Cung Cấp (để lên trước để tạo bảng sau không bị lỗi)
CREATE TABLE NhaCungCap (
    MaNCC INT NOT NULL PRIMARY KEY,
    TenNCC NVARCHAR(40) NOT NULL,
    DiaChi NVARCHAR(60),
    Phone NVARCHAR(24),
    SoFax NVARCHAR(24),
    DCMail NVARCHAR(50)
);

-- Bảng Sản Phẩm
CREATE TABLE SanPham (
    MaSP INT NOT NULL PRIMARY KEY,
    TenSP NVARCHAR(40) NOT NULL,
    MaNCC INT,
    MoTa NVARCHAR(50),
    MaNhom INT,
    DonViTinh NVARCHAR(20),
    GiaGoc MONEY check (GiaGoc > 0),
    SLTON INT CHECK (SLTON >= 0),
    FOREIGN KEY (MaNCC) REFERENCES NhaCungCap(MaNCC),
    FOREIGN KEY (MaNhom) REFERENCES NhomSanPham(MaNhom)
);

-- Bảng Khách Hàng
CREATE TABLE KhachHang (
    MaKH CHAR(5) NOT NULL PRIMARY KEY,
    TenKH NVARCHAR(40) NOT NULL,
    LoaiKH NVARCHAR(3) CHECK (LoaiKH IN ('VIP','TV','VL')),
    DiaChi NVARCHAR(60),
    Phone NVARCHAR(24),
    DCMail NVARCHAR(50),
    DiemTL INT CHECK (DiemTL >= 0)
);

-- Bảng Hóa Đơn
CREATE TABLE HoaDon (
    MaHD INT NOT NULL PRIMARY KEY,
    NgayLapHD DATETIME NOT NULL 
        CONSTRAINT DF_HoaDon_NgayLap DEFAULT (GETDATE())
        CHECK (NgayLapHD >= GETDATE()),
    NgayGiao DATETIME,
    NoiChuyen NVARCHAR(60) NOT NULL,
    MaKH CHAR(5),
    FOREIGN KEY (MaKH) REFERENCES KhachHang(MaKH)
);

-- Bảng Chi Tiết Hóa Đơn
CREATE TABLE CT_HoaDon (
    MaHD INT NOT NULL,
    MaSP INT NOT NULL,
    Soluong SMALLINT CHECK (Soluong > 0),
    Dongia MONEY,
    ChietKhau MONEY CHECK (ChietKhau >= 0),
    PRIMARY KEY (MaHD, MaSP),
    FOREIGN KEY (MaHD) REFERENCES HoaDon(MaHD),
    FOREIGN KEY (MaSP) REFERENCES SanPham(MaSP)
);

--Thêm cột LoaiHD vào bảng HoaDon

ALTER TABLE HoaDon 
ADD LoaiHD CHAR(1) 
    CONSTRAINT DF_HoaDon_LoaiHD DEFAULT 'N' 
    CONSTRAINT CK_HoaDon_LoaiHD CHECK (LoaiHD IN ('N','X','C','T'));

--Tạo ràng buộc NgayGiao >= NgayLapHD
ALTER TABLE HoaDon 
ADD CONSTRAINT CK_HoaDon_NgayGiao CHECK (NgayGiao >= NgayLapHD);
