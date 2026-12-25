USE QuanLyBanHang;
GO

-- Them khach hang
INSERT INTO KhachHang
VALUES
(1, N'Nguyễn Văn An', '0901234567', 'an@gmail.com', N'TP. Hồ Chí Minh', '2026-01-01'),
(2, N'Trần Thị Bình', '0912345678', 'binh@gmail.com', N'Tây Ninh', '2026-01-02'),
(3, N'Lê Văn Cường', '0923456789', 'cuong@gmail.com', N'Đồng Nai', '2026-01-03'),
(4, N'Phạm Thị Dung', '0934567890', 'dung@gmail.com', N'Bình Dương', '2026-01-04'),
(5, N'Hoàng Văn Em', '0945678901', 'em@gmail.com', N'TP. Hồ Chí Minh', '2026-01-05');
GO

-- Them danh muc
INSERT INTO DanhMuc
VALUES
(1, N'Điện thoại'),
(2, N'Laptop'),
(3, N'Phụ kiện'),
(4, N'Máy tính bảng');
GO

-- Them san pham
INSERT INTO SanPham
VALUES
(1, N'iPhone 15', 18000000, 20, 1),
(2, N'Samsung Galaxy S24', 16000000, 15, 1),
(3, N'Dell Inspiron', 15000000, 10, 2),
(4, N'HP Pavilion', 17000000, 12, 2),
(5, N'Chuột Logitech', 350000, 50, 3),
(6, N'Bàn phím cơ', 800000, 30, 3),
(7, N'iPad Air', 15000000, 8, 4),
(8, N'Sạc nhanh USB-C', 450000, 40, 3);
GO

-- Them don hang
INSERT INTO DonHang
VALUES
(1, 1, '2026-01-10', N'Hoàn thành'),
(2, 2, '2026-01-15', N'Hoàn thành'),
(3, 3, '2026-02-05', N'Đang giao'),
(4, 4, '2026-02-12', N'Hoàn thành'),
(5, 5, '2026-03-01', N'Chờ xử lý'),
(6, 1, '2026-03-10', N'Hoàn thành');
GO

-- Them chi tiet don hang
INSERT INTO ChiTietDonHang
VALUES
(1, 1, 1, 18000000),
(1, 5, 2, 350000),
(2, 2, 1, 16000000),
(2, 6, 1, 800000),
(3, 3, 1, 15000000),
(4, 4, 1, 17000000),
(4, 8, 2, 450000),
(5, 7, 1, 15000000),
(6, 1, 1, 18000000),
(6, 6, 2, 800000);
GO
