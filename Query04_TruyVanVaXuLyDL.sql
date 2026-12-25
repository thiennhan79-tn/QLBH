USE QuanLyBanHang;
GO

-- 1. Hien thi danh sach khach hang
SELECT * FROM KhachHang;

-- 2. Hien thi danh sach danh muc
SELECT * FROM DanhMuc;

-- 3. Hien thi danh sach san pham
SELECT * FROM SanPham;

-- 4. Hien thi danh sach don hang
SELECT * FROM DonHang;

-- 5. Hien thi chi tiet don hang
SELECT * FROM ChiTietDonHang;

-- 6. Tim san pham co gia tren 10 trieu
SELECT *
FROM SanPham
WHERE DonGia > 10000000;

-- 7. Tim san pham co ton kho duoi 20
SELECT *
FROM SanPham
WHERE SoLuongTon < 20;

-- 8. Sap xep san pham theo gia tang dan
SELECT *
FROM SanPham
ORDER BY DonGia ASC;

-- 9. Sap xep san pham theo gia giam dan
SELECT *
FROM SanPham
ORDER BY DonGia DESC;

-- 10. Tim khach hang co ten chua chu Nguyen
SELECT *
FROM KhachHang
WHERE HoTen LIKE N'%Nguyễn%';

GO


-- 11. Cap nhat so dien thoai khach hang
UPDATE KhachHang
SET SoDienThoai = '0988888888'
WHERE MaKhachHang = 1;

-- 12. Cap nhat gia san pham
UPDATE SanPham
SET DonGia = 19000000
WHERE MaSanPham = 1;

-- 13. Cap nhat so luong ton kho
UPDATE SanPham
SET SoLuongTon = 25
WHERE MaSanPham = 1;

-- 14. Cap nhat trang thai don hang
UPDATE DonHang
SET TrangThai = N'Hoàn thành'
WHERE MaDonHang = 3;

-- 15. Kiem tra ket qua UPDATE
SELECT * FROM KhachHang;
SELECT * FROM SanPham;
SELECT * FROM DonHang;
GO

-- 17. Hien thi san pham va ten danh muc
SELECT
    SP.MaSanPham,
    SP.TenSanPham,
    SP.DonGia,
    DM.TenDanhMuc
FROM SanPham SP
INNER JOIN DanhMuc DM
ON SP.MaDanhMuc = DM.MaDanhMuc;

-- 18. Hien thi don hang va ten khach hang
SELECT
    DH.MaDonHang,
    KH.HoTen,
    DH.NgayDat,
    DH.TrangThai
FROM DonHang DH
INNER JOIN KhachHang KH
ON DH.MaKhachHang = KH.MaKhachHang;

-- 19. Hien thi chi tiet don hang
SELECT
    DH.MaDonHang,
    KH.HoTen,
    SP.TenSanPham,
    CT.SoLuong,
    CT.DonGia,
    CT.SoLuong * CT.DonGia AS ThanhTien
FROM ChiTietDonHang CT
INNER JOIN DonHang DH
ON CT.MaDonHang = DH.MaDonHang
INNER JOIN KhachHang KH
ON DH.MaKhachHang = KH.MaKhachHang
INNER JOIN SanPham SP
ON CT.MaSanPham = SP.MaSanPham;

-- 20. Hien thi tat ca khach hang va don hang
SELECT
    KH.MaKhachHang,
    KH.HoTen,
    DH.MaDonHang,
    DH.NgayDat
FROM KhachHang KH
LEFT JOIN DonHang DH
ON KH.MaKhachHang = DH.MaKhachHang;

GO

-- 21. Dem so luong khach hang
SELECT COUNT(*) AS TongSoKhachHang
FROM KhachHang;

-- 22. Dem so san pham trong tung danh muc
SELECT
    DM.TenDanhMuc,
    COUNT(SP.MaSanPham) AS SoLuongSanPham
FROM DanhMuc DM
LEFT JOIN SanPham SP
ON DM.MaDanhMuc = SP.MaDanhMuc
GROUP BY DM.TenDanhMuc;

-- 23. Tinh tong tien tung don hang
SELECT
    MaDonHang,
    SUM(SoLuong * DonGia) AS TongTien
FROM ChiTietDonHang
GROUP BY MaDonHang;

-- 24. Thong ke doanh thu theo thang
SELECT
    MONTH(DH.NgayDat) AS Thang,
    YEAR(DH.NgayDat) AS Nam,
    SUM(CT.SoLuong * CT.DonGia) AS DoanhThu
FROM DonHang DH
INNER JOIN ChiTietDonHang CT
ON DH.MaDonHang = CT.MaDonHang
WHERE DH.TrangThai = N'Hoàn thành'
GROUP BY YEAR(DH.NgayDat), MONTH(DH.NgayDat)
ORDER BY Nam, Thang;

-- 25. Tim danh muc co tu 2 san pham tro len
SELECT
    DM.TenDanhMuc,
    COUNT(SP.MaSanPham) AS SoLuong
FROM DanhMuc DM
INNER JOIN SanPham SP
ON DM.MaDanhMuc = SP.MaDanhMuc
GROUP BY DM.TenDanhMuc
HAVING COUNT(SP.MaSanPham) >= 2;

-- 26. Tinh tong so luong ban cua tung san pham
SELECT
    SP.TenSanPham,
    SUM(CT.SoLuong) AS TongSoLuongBan
FROM SanPham SP
INNER JOIN ChiTietDonHang CT
ON SP.MaSanPham = CT.MaSanPham
GROUP BY SP.TenSanPham;

GO

-- 27. San pham co gia cao hon gia trung binh
SELECT *
FROM SanPham
WHERE DonGia > (
    SELECT AVG(DonGia)
    FROM SanPham
);

-- 28. San pham co gia cao nhat
SELECT *
FROM SanPham
WHERE DonGia = (
    SELECT MAX(DonGia)
    FROM SanPham
);

-- 29. Khach hang da tung dat hang
SELECT *
FROM KhachHang
WHERE MaKhachHang IN (
    SELECT MaKhachHang
    FROM DonHang
);

-- 30. Khach hang chua dat hang
SELECT *
FROM KhachHang
WHERE MaKhachHang NOT IN (
    SELECT MaKhachHang
    FROM DonHang
);

-- 31. Don hang co tong tien tren 10 trieu
SELECT *
FROM DonHang
WHERE MaDonHang IN (
    SELECT MaDonHang
    FROM ChiTietDonHang
    GROUP BY MaDonHang
    HAVING SUM(SoLuong * DonGia) > 10000000
);

GO

-- 32. View danh sach san pham
CREATE VIEW V_DanhSachSanPham
AS
SELECT
    SP.MaSanPham,
    SP.TenSanPham,
    SP.DonGia,
    SP.SoLuongTon,
    DM.TenDanhMuc
FROM SanPham SP
INNER JOIN DanhMuc DM
ON SP.MaDanhMuc = DM.MaDanhMuc;
GO

-- 32. View thong tin don hang
CREATE VIEW V_ThongTinDonHang
AS
SELECT
    DH.MaDonHang,
    KH.HoTen,
    DH.NgayDat,
    DH.TrangThai
FROM DonHang DH
INNER JOIN KhachHang KH
ON DH.MaKhachHang = KH.MaKhachHang;
GO

-- 33. View doanh thu tung don hang
CREATE VIEW V_DoanhThuDonHang
AS
SELECT
    DH.MaDonHang,
    DH.NgayDat,
    KH.HoTen,
    SUM(CT.SoLuong * CT.DonGia) AS TongTien
FROM DonHang DH
INNER JOIN KhachHang KH
ON DH.MaKhachHang = KH.MaKhachHang
INNER JOIN ChiTietDonHang CT
ON DH.MaDonHang = CT.MaDonHang
WHERE DH.TrangThai = N'Hoàn thành'
GROUP BY DH.MaDonHang, DH.NgayDat, KH.HoTen;
GO

-- Kiem tra VIEW
SELECT * FROM V_DanhSachSanPham;
SELECT * FROM V_ThongTinDonHang;
SELECT * FROM V_DoanhThuDonHang;

GO

-- 34. Tim khach hang theo ma
CREATE PROCEDURE SP_TimKhachHang
    @MaKhachHang INT
AS
BEGIN
    SELECT *
    FROM KhachHang
    WHERE MaKhachHang = @MaKhachHang;
END;
GO

-- 35. Tim san pham theo danh muc
CREATE PROCEDURE SP_TimSanPhamTheoDanhMuc
    @MaDanhMuc INT
AS
BEGIN
    SELECT *
    FROM SanPham
    WHERE MaDanhMuc = @MaDanhMuc;
END;
GO

-- 36. Thong ke doanh thu theo nam
CREATE PROCEDURE SP_DoanhThuTheoNam
    @Nam INT
AS
BEGIN
    SELECT
        MONTH(DH.NgayDat) AS Thang,
        SUM(CT.SoLuong * CT.DonGia) AS DoanhThu
    FROM DonHang DH
    INNER JOIN ChiTietDonHang CT
    ON DH.MaDonHang = CT.MaDonHang
    WHERE YEAR(DH.NgayDat) = @Nam
      AND DH.TrangThai = N'Hoàn thành'
    GROUP BY MONTH(DH.NgayDat)
    ORDER BY Thang;
END;
GO

-- Procedure
EXEC SP_TimKhachHang @MaKhachHang = 1;

EXEC SP_TimSanPhamTheoDanhMuc @MaDanhMuc = 1;

EXEC SP_DoanhThuTheoNam @Nam = 2026;

GO

-- 37. Function tinh tong tien don hang
CREATE FUNCTION FN_TinhTongTienDonHang
(
    @MaDonHang INT
)
RETURNS DECIMAL(18,2)
AS
BEGIN
    DECLARE @TongTien DECIMAL(18,2);

    SELECT @TongTien =
        SUM(SoLuong * DonGia)
    FROM ChiTietDonHang
    WHERE MaDonHang = @MaDonHang;

    RETURN ISNULL(@TongTien, 0);
END;
GO

-- 38. Function dem so don hang cua khach hang
CREATE FUNCTION FN_DemDonHang
(
    @MaKhachHang INT
)
RETURNS INT
AS
BEGIN
    DECLARE @SoDonHang INT;

    SELECT @SoDonHang = COUNT(*)
    FROM DonHang
    WHERE MaKhachHang = @MaKhachHang;

    RETURN @SoDonHang;
END;
GO

-- Function 1
SELECT
    MaDonHang,
    dbo.FN_TinhTongTienDonHang(MaDonHang) AS TongTien
FROM DonHang;

-- Function 2
SELECT
    MaKhachHang,
    HoTen,
    dbo.FN_DemDonHang(MaKhachHang) AS SoDonHang
FROM KhachHang;

GO
