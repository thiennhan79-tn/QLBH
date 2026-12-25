USE QuanLyBanHang;
GO

CREATE TABLE KhachHang (
    MaKhachHang INT NOT NULL,
    HoTen NVARCHAR(100) NOT NULL,
    SoDienThoai VARCHAR(15),
    Email VARCHAR(100),
    DiaChi NVARCHAR(200),
    NgayTao DATE
);
GO

CREATE TABLE DanhMuc (
    MaDanhMuc INT NOT NULL,
    TenDanhMuc NVARCHAR(100) NOT NULL
);
GO

CREATE TABLE SanPham (
    MaSanPham INT NOT NULL,
    TenSanPham NVARCHAR(150) NOT NULL,
    DonGia DECIMAL(18,2) NOT NULL,
    SoLuongTon INT NOT NULL,
    MaDanhMuc INT NOT NULL
);
GO

CREATE TABLE DonHang (
    MaDonHang INT NOT NULL,
    MaKhachHang INT NOT NULL,
    NgayDat DATE NOT NULL,
    TrangThai NVARCHAR(50) NOT NULL
);
GO

CREATE TABLE ChiTietDonHang (
    MaDonHang INT NOT NULL,
    MaSanPham INT NOT NULL,
    SoLuong INT NOT NULL,
    DonGia DECIMAL(18,2) NOT NULL
);
GO

GO
-- Khoa chinh
ALTER TABLE KhachHang
ADD CONSTRAINT PK_KhachHang
PRIMARY KEY (MaKhachHang);

ALTER TABLE DanhMuc
ADD CONSTRAINT PK_DanhMuc
PRIMARY KEY (MaDanhMuc);

ALTER TABLE SanPham
ADD CONSTRAINT PK_SanPham
PRIMARY KEY (MaSanPham);

ALTER TABLE DonHang
ADD CONSTRAINT PK_DonHang
PRIMARY KEY (MaDonHang);

ALTER TABLE ChiTietDonHang
ADD CONSTRAINT PK_ChiTietDonHang
PRIMARY KEY (MaDonHang, MaSanPham);
GO

-- Khoa ngoai
ALTER TABLE SanPham
ADD CONSTRAINT FK_SanPham_DanhMuc
FOREIGN KEY (MaDanhMuc)
REFERENCES DanhMuc(MaDanhMuc);

ALTER TABLE DonHang
ADD CONSTRAINT FK_DonHang_KhachHang
FOREIGN KEY (MaKhachHang)
REFERENCES KhachHang(MaKhachHang);

ALTER TABLE ChiTietDonHang
ADD CONSTRAINT FK_ChiTiet_DonHang
FOREIGN KEY (MaDonHang)
REFERENCES DonHang(MaDonHang);

ALTER TABLE ChiTietDonHang
ADD CONSTRAINT FK_ChiTiet_SanPham
FOREIGN KEY (MaSanPham)
REFERENCES SanPham(MaSanPham);
GO

-- Rang buoc CHECK
ALTER TABLE SanPham
ADD CONSTRAINT CK_SanPham_DonGia
CHECK (DonGia >= 0);

ALTER TABLE SanPham
ADD CONSTRAINT CK_SanPham_SoLuongTon
CHECK (SoLuongTon >= 0);

ALTER TABLE ChiTietDonHang
ADD CONSTRAINT CK_ChiTiet_SoLuong
CHECK (SoLuong > 0);

ALTER TABLE ChiTietDonHang
ADD CONSTRAINT CK_ChiTiet_DonGia
CHECK (DonGia >= 0);

ALTER TABLE DonHang
ADD CONSTRAINT CK_DonHang_TrangThai
CHECK (TrangThai IN (
    N'Chờ xử lý',
    N'Đang giao',
    N'Hoàn thành',
    N'Đã hủy'
));
GO
