USE master
GO
CREATE DATABASE CSDL_TRANGBAO1

USE CSDL_TRANGBAO1
GO
CREATE TABLE NguoiDung (
     MaSoND INT NOT NULL CONSTRAINT PK_NguoiDung PRIMARY KEY,
	 HoTen NVARCHAR(50) NOT NULL,
	 GioiTinh CHAR(1) NOT NULL,
	 NgaySinh DATETIME NOT NULL,
	 Email VARCHAR(50) NOT NULL UNIQUE,
	 SoDienThoai VARCHAR(10) NOT NULL,
	 DiaChi NVARCHAR(100),
	 TenTaiKhoan NVARCHAR(50) NOT NULL UNIQUE,
	 MatKhau VARCHAR(10) NOT NULL,
	 VaiTro VARCHAR(20) NOT NULL DEFAULT 'Khach',
	 NgayTaoTK DATETIME NOT NULL DEFAULT GETDATE(),
	 TinhTrangTK BIT NOT NULL,
	 GhiChu NVARCHAR(200),
)

GO
CREATE TABLE TheLoai (
     MaSoTL INT NOT NULL CONSTRAINT PK_TheLoai PRIMARY KEY,
	 TenTL NVARCHAR(50) NOT NULL,
	 AnHienTL BIT NOT NULL
)

GO
CREATE TABLE ChuDe (
     MaSoCD INT NOT NULL CONSTRAINT PK_ChuDe PRIMARY KEY,
	 MaSoTL INT NOT NULL,
	 TenCD NVARCHAR(50) NOT NULL,
	 AnHienCD BIT NOT NULL
)

GO
CREATE TABLE BaiBao (
     MaSoBB INT NOT NULL CONSTRAINT PK_BaiBao PRIMARY KEY,
	 TieuDe NVARCHAR(100) NOT NULL,
	 MaSoCD INT NOT NULL,
	 TacGia INT NOT NULL,
	 TGNopBai DATETIME DEFAULT GETDATE(),
	 NguoiDuyet INT NOT NULL,
	 TGDang DATETIME DEFAULT GETDATE(),
	 NDTomTat NVARCHAR(500),
	 NDChiTiet NVARCHAR(MAX),
	 urlHinhAnh NVARCHAR(100),
	 AnHienBB BIT NOT NULL
)

GO
CREATE TABLE BinhLuan (
     MaSoBL INT NOT NULL CONSTRAINT PK_BinhLuan PRIMARY KEY,
	 TenTaiKhoanBL NVARCHAR(50),
	 EmailBL VARCHAR(20),
	 MaSoBB INT NOT NULL,
	 MaSoND INT,
	 NoiDungBL NVARCHAR(200) NOT NULL,
	 ThoiGianBL DATETIME NOT NULL DEFAULT GETDATE(),
	 AnHienBL BIT NOT NULL,
)

GO
CREATE TABLE DanhGia (
     MaSoDG INT NOT NULL CONSTRAINT PK_MaSoDG PRIMARY KEY,
	 MaSoND INT NOT NULL,
	 MaSoBB INT NOT NULL,
	 CapDoDG CHAR(1) NOT NULL,
	 ThoiGianDG DATETIME NOT NULL DEFAULT GETDATE()	
)

ALTER TABLE NguoiDung
ADD  CONSTRAINT chkVaiTro CHECK (VaiTro IN ('Khach', 'PhongVien', 'BienTapVien')),
	 CONSTRAINT chkNgaySinh CHECK (NgaySinh<NgayTaoTK),
	 CONSTRAINT chkSoDienThoai CHECK (LEN(SoDienThoai)=10),
	 CONSTRAINT chkMatKhau CHECK (LEN(MatKhau)=10)

ALTER TABLE dbo.ChuDe
ADD CONSTRAINT FK_ChuDe_TheLoai FOREIGN KEY (MaSoTL) REFERENCES dbo.TheLoai(MaSoTL)

ALTER TABLE dbo.BaiBao
ADD CONSTRAINT FK_BaiBao_ChuDe FOREIGN KEY (MaSoCD) REFERENCES ChuDe(MaSoCD),
	CONSTRAINT FK_BaiBao_TacGia FOREIGN KEY (TacGia) REFERENCES NguoiDung(MaSoND),
	CONSTRAINT FK_BaiBao_NguoiDuyet FOREIGN KEY (NguoiDuyet) REFERENCES NguoiDung(MaSoND)

ALTER TABLE dbo.BinhLuan
ADD CONSTRAINT FK_BinhLuan_BaiBao FOREIGN KEY (MaSoBB) REFERENCES dbo.BaiBao(MaSoBB),
    CONSTRAINT FK_BinhLuan_NguoiDung FOREIGN KEY (MaSoND) REFERENCES dbo.NguoiDung(MaSoND)

ALTER TABLE dbo.DanhGia
ADD CONSTRAINT FK_DanhGia_NguoiDung FOREIGN KEY (MaSoND) REFERENCES dbo.NguoiDung(MaSoND),
    CONSTRAINT FK_DanhGia_BaiBao FOREIGN KEY (MaSoBB) REFERENCES dbo.BaiBao(MaSoBB)

INSERT INTO dbo.NguoiDung (MaSoND, HoTen, GioiTinh, NgaySinh, Email, SoDienThoai, DiaChi, TenTaiKhoan, MatKhau, VaiTro, NgayTaoTK, TinhTrangTK, GhiChu ) VALUES('123', N'Nguyễn Văn An','F', '1990-05-12', 'nguyenvanan@gmail.com','0987654321',N'123 Đường ABC, Quận XYZ, TP. Hồ Chí Minh',N'nguyenvana90','matkhauabc',DEFAULT,DEFAULT,'1',N'Khách hàng thân thiết')
INSERT INTO dbo.NguoiDung (MaSoND, HoTen, GioiTinh, NgaySinh, Email, SoDienThoai, DiaChi, TenTaiKhoan, MatKhau, VaiTro, NgayTaoTK, TinhTrangTK, GhiChu ) VALUES('124', N'Trần Thị B','M', '1999-07-13', 'tranthib@gmail.com','0912345678',N'456 Đường XYZ, Quận ABC, TP. Hồ Chí Minh',N'tranthib85','matkhauASD','BienTapVien',DEFAULT,'0',N'Nhân viên kế toán')
INSERT INTO dbo.NguoiDung (MaSoND, HoTen, GioiTinh, NgaySinh, Email, SoDienThoai, DiaChi, TenTaiKhoan, MatKhau, VaiTro, NgayTaoTK, TinhTrangTK, GhiChu ) VALUES('125', N'Lê Văn C','F', '1989-08-23', 'levanc@gmail.com','0977123456',N'789 Đường DEF, Quận LMN, TP. Hà Nội',N'levanc88','matkhauZXC','PhongVien',DEFAULT,'0',N'Sinh viên đại học')
INSERT INTO dbo.NguoiDung (MaSoND, HoTen, GioiTinh, NgaySinh, Email, SoDienThoai, DiaChi, TenTaiKhoan, MatKhau, VaiTro, NgayTaoTK, TinhTrangTK, GhiChu ) VALUES('126', N'Phạm Thị D','M', '1993-06-23', 'phamthid@gmail.com','0965432109',N'567 Đường LMN, Quận XYZ, TP. Đà Nẵng',N'phamthid95','matkhTGZXC',DEFAULT,DEFAULT,'0',N'Nhân viên bán hàng')
INSERT INTO dbo.NguoiDung (MaSoND, HoTen, GioiTinh, NgaySinh, Email, SoDienThoai, DiaChi, TenTaiKhoan, MatKhau, VaiTro, NgayTaoTK, TinhTrangTK, GhiChu ) VALUES('127', N'Hoàng Thị E','M', '1998-10-22', 'hoangthie@gmail.com','0932109876',N'789 Đường XYZ, Quận ABC, TP. Hà Nội',N'hoangthie82','mDHkhTGZXC',DEFAULT,DEFAULT,'1',N'Giáo viên tiểu học')
INSERT INTO dbo.NguoiDung (MaSoND, HoTen, GioiTinh, NgaySinh, Email, SoDienThoai, DiaChi, TenTaiKhoan, MatKhau, VaiTro, NgayTaoTK, TinhTrangTK, GhiChu ) VALUES('128', N'Trần Văn F','F', '2001-11-05', 'tranvanf@gmail.com','0945678901',N'234 Đường DEF, Quận LMN, TP. Đà Lạt',N'tranvanf98','mDHkhTGZXC','PhongVien',DEFAULT,'1',N'Sinh viên đại học')
INSERT INTO dbo.NguoiDung (MaSoND, HoTen, GioiTinh, NgaySinh, Email, SoDienThoai, DiaChi, TenTaiKhoan, MatKhau, VaiTro, NgayTaoTK, TinhTrangTK, GhiChu ) VALUES('129', N'Lê Thị G','M', '2001-05-25', 'lethig@gmail.com','0923456789',N'345 Đường ABC, Quận XYZ, TP. Hồ Chí Minh',N'lethig93','mDHkDHGZXC','BienTapVien',DEFAULT,'1',N'Kế toán viên')
INSERT INTO dbo.NguoiDung (MaSoND, HoTen, GioiTinh, NgaySinh, Email, SoDienThoai, DiaChi, TenTaiKhoan, MatKhau, VaiTro, NgayTaoTK, TinhTrangTK, GhiChu ) VALUES('130', N'Đào Việt Anh','M', '2005-12-15', 'vietanh125@gmail.com','0374122137',N'345 Đường ABC, Quận XYZ, TP. Hồ Chí Minh',N'vietanh125','vietanhhhh','PhongVien',DEFAULT,'1',N'Sinh viên ĐH Ngân Hàng')
INSERT INTO dbo.NguoiDung (MaSoND, HoTen, GioiTinh, NgaySinh, Email, SoDienThoai, DiaChi, TenTaiKhoan, MatKhau, VaiTro, NgayTaoTK, TinhTrangTK, GhiChu ) VALUES('131', N'Nguyễn Thị H','M', '2000-02-05', 'nguyenthih@gmail.com','0912345678',N'456 Đường XYZ, Quận ABC, TP. Hồ Chí Minh',N'nguyenthih87','dhrkshcgru','BienTapVien',DEFAULT,'1',N'Quản lý nhân sự')
INSERT INTO dbo.NguoiDung (MaSoND, HoTen, GioiTinh, NgaySinh, Email, SoDienThoai, DiaChi, TenTaiKhoan, MatKhau, VaiTro, NgayTaoTK, TinhTrangTK, GhiChu ) VALUES('132', N'Trương Văn L','F', '2000-11-15', 'truongvanl@gmail.com','0901234567',N'789 Đường XYZ, Quận ABC, TP. Đà Nẵng',N'truongvanl86','alryskchqt','Khach',DEFAULT,'1',N'Giám đốc kinh doanh')

INSERT INTO dbo.TheLoai ( MaSoTL, TenTL, AnHienTL ) VALUES ( 1, N'Xã Hội', '1' )
INSERT INTO dbo.TheLoai ( MaSoTL, TenTL, AnHienTL ) VALUES ( 2, N'Khoa Học', '1' )
INSERT INTO dbo.TheLoai ( MaSoTL, TenTL, AnHienTL ) VALUES ( 3, N'Giáo Dục', '1' )
INSERT INTO dbo.TheLoai ( MaSoTL, TenTL, AnHienTL ) VALUES ( 4, N'Thể Thao', '1' )
INSERT INTO dbo.TheLoai ( MaSoTL, TenTL, AnHienTL ) VALUES ( 5, N'Sức Khỏe', '1' )
INSERT INTO dbo.TheLoai ( MaSoTL, TenTL, AnHienTL ) VALUES ( 6, N'Du Lịch', '1' )
INSERT INTO dbo.TheLoai ( MaSoTL, TenTL, AnHienTL ) VALUES ( 7, N'Kinh Doanh', '1' )

INSERT INTO dbo.ChuDe(MaSoCD, MaSoTL,TenCD,AnHienCD)VALUES(11,1,N'Giao Thông',1)
INSERT INTO dbo.ChuDe(MaSoCD, MaSoTL,TenCD,AnHienCD)VALUES(22,2,N'Công Nghệ',1)
INSERT INTO dbo.ChuDe(MaSoCD, MaSoTL,TenCD,AnHienCD)VALUES(33,3,N'Bóng Đá',1)
INSERT INTO dbo.ChuDe(MaSoCD, MaSoTL,TenCD,AnHienCD)VALUES(44,4,N'Tuyển Sinh',1)
INSERT INTO dbo.ChuDe(MaSoCD, MaSoTL,TenCD,AnHienCD)VALUES(55,4,N'Dinh Dưỡng',1)
INSERT INTO dbo.ChuDe(MaSoCD, MaSoTL,TenCD,AnHienCD)VALUES(66,1,N'Phát Minh',1)
INSERT INTO dbo.ChuDe(MaSoCD, MaSoTL,TenCD,AnHienCD)VALUES(77,7,N'Chứng Khoán',1)
INSERT INTO dbo.ChuDe(MaSoCD, MaSoTL,TenCD,AnHienCD)VALUES(88,5,N'Cầu Lông',1)
INSERT INTO dbo.ChuDe(MaSoCD, MaSoTL,TenCD,AnHienCD)VALUES(99,6,N'Khu Vui Chơi',1)
INSERT INTO dbo.ChuDe(MaSoCD, MaSoTL,TenCD,AnHienCD)VALUES(12,7,N'Báo Mới',1)
INSERT INTO dbo.ChuDe(MaSoCD, MaSoTL,TenCD,AnHienCD)VALUES(13,1,N'Lịch Sử',1)

INSERT INTO dbo.BaiBao (MaSoBB,TieuDe,MaSoCD,TacGia,TGNopBai,NguoiDuyet,TGDang,NDTomTat,NDChiTiet,urlHinhAnh,AnHienBB)
VALUES
(   111,
    N'Oklahoma makes EA Sports list of toughest places to play',
    11,
    125,
    GETDATE(),
    124,
    GETDATE(),
    N'On Tuesday, "CFB 25" released their rankings of the top ten toughest places to play in college football. The Oklahoma Sooners found their way onto the list',
    N'The highly-anticipated release of new college football video game is less than a month away. News continues to trickle out about what the game will look and feel like [autotag]College Football 25[/autotag] will be released on July 19, and the company has been relentlessly marketing the game on social media.',
    N'https://www.msn.com/en-us/sports/other/oklahoma-makes-eaedgntphdr&cvid=4036fd',
    1
    )

INSERT INTO dbo.BaiBao (MaSoBB,TieuDe,MaSoCD,TacGia,TGNopBai,NguoiDuyet,TGDang,NDTomTat,NDChiTiet,urlHinhAnh,AnHienBB)
VALUES
(   222,
    N'Photos show what it was like to eat at McDonalds in the 1970s',
    22,
    128,
    GETDATE(),
    129,
    GETDATE(),
    N'On Tuesday, "CFB 25" released their rankings of the top ten toughest places to play in college football. The Oklahoma Sooners found their way onto the list',
    N'Richard and Maurice "Mac" McDonald opened the first McDonalds in 1940 as a barbecue restaurant, and Kroc opened its first franchise location in Des Plaines, Illinois, on April 15, 1955. That year, he also founded McDonalds System, Inc., which would become the McDonalds Corporation we know today.',
    N'https://www.msn.com/en-us/mon=msedgntp&pc=ASTS&cvid=92abedea1d5972bd&ei=13',
    1
    )

INSERT INTO dbo.BaiBao (MaSoBB,TieuDe,MaSoCD,TacGia,TGNopBai,NguoiDuyet,TGDang,NDTomTat,NDChiTiet,urlHinhAnh,AnHienBB)
VALUES
(   333,
    N'Deion Sanders addresses career plans after sons leave Colorado',
    33,
    130,
    GETDATE(),
    131,
    GETDATE(),
    N'There has been some speculation just one year into Deion Sanders time at Colorado that hes in Boulder for the short haul.',
    N'Sanders son, quarterback Shedeur Sanders, could be a top pick in the 2025 NFL Draft and his honorary son, two-way star Travis Hunter, has similar aspirations. Deions kid on the defensive side of the ball, safety Shilo Sanders, may not be an NFL lock, but he will certainly get looks if only because of the potential that comes along with his last name.',
    N'https://www.msn.com/en-us/sportPouY?ocid=msedgntp&pc=ASTS&cvid=9672bd&ei=42',
    1
    )

INSERT INTO dbo.BaiBao (MaSoBB,TieuDe,MaSoCD,TacGia,TGNopBai,NguoiDuyet,TGDang,NDTomTat,NDChiTiet,urlHinhAnh,AnHienBB)
VALUES
(   444,
    N'Most Valuable Silver Dollars Worth Money',
    44,
    129,
    GETDATE(),
    131,
    GETDATE(),
    N'So how much are silver dollars worth? A valuable silver dollar won not just change your life. If you find one of these coins and they happen to be in fantastic condition, you could start a whole new life after selling them.',
    N'Morgan Dollars and Peace Dollars — often just called "silver dollars" — are the most collectible coins in the world outside of the Lincoln penny. They are also some of the rarest and most expensive slider dollars, or coins that are almost uncirculated. But they are not the most expensive coins. ',
    N'https://www.msn.com/en-us/money/markets/most-=ASTS&cvid=92abedea1d59&ei=49',
    1
    )

INSERT INTO dbo.BinhLuan(MaSoBL,TenTaiKhoanBL,EmailBL,MaSoBB,MaSoND,NoiDungBL,ThoiGianBL,AnHienBL)VALUES(1111, N'taikhoanao1',NULL,111,123,N'good',GETDATE(),1)
INSERT INTO dbo.BinhLuan(MaSoBL,TenTaiKhoanBL,EmailBL,MaSoBB,MaSoND,NoiDungBL,ThoiGianBL,AnHienBL)VALUES(2222, N'taikhoanao2',NULL,222,126,N'hay',GETDATE(),1)
INSERT INTO dbo.BinhLuan(MaSoBL,TenTaiKhoanBL,EmailBL,MaSoBB,MaSoND,NoiDungBL,ThoiGianBL,AnHienBL)VALUES(3333, N'taikhoanao3',NULL,444,127,N'muoi diem',GETDATE(),1)
INSERT INTO dbo.BinhLuan(MaSoBL,TenTaiKhoanBL,EmailBL,MaSoBB,MaSoND,NoiDungBL,ThoiGianBL,AnHienBL)VALUES(4444, N'taikhoanao4',NULL,333,132,N'tuyet voi',GETDATE(),1)
INSERT INTO dbo.BinhLuan(MaSoBL,TenTaiKhoanBL,EmailBL,MaSoBB,MaSoND,NoiDungBL,ThoiGianBL,AnHienBL)VALUES(5555, N'taikhoanao5',NULL,333,126,N'hay qua',GETDATE(),1)
INSERT INTO dbo.BinhLuan(MaSoBL,TenTaiKhoanBL,EmailBL,MaSoBB,MaSoND,NoiDungBL,ThoiGianBL,AnHienBL)VALUES(6666, N'taikhoanao6',NULL,333,123,N'rat tuyet',GETDATE(),1)

INSERT INTO dbo.DanhGia(MaSoDG,MaSoND,MaSoBB,CapDoDG,ThoiGianDG)VALUES(11111,123,111,'1',GETDATE())
INSERT INTO dbo.DanhGia(MaSoDG,MaSoND,MaSoBB,CapDoDG,ThoiGianDG)VALUES(22222,126,222,'2',GETDATE())
INSERT INTO dbo.DanhGia(MaSoDG,MaSoND,MaSoBB,CapDoDG,ThoiGianDG)VALUES(33333,127,444,'3',GETDATE())
INSERT INTO dbo.DanhGia(MaSoDG,MaSoND,MaSoBB,CapDoDG,ThoiGianDG)VALUES(44444,132,333,'1',GETDATE())

/*Truy vấn dữ liệu trên bảng NguoiDung*/
SELECT *
FROM dbo.NguoiDung

/*Liệt kê và sắp xếp theo thứ tự giảm dần của mã số bài báo*/
SELECT MaSoBB
FROM dbo.BaiBao
ORDER BY MaSoBB DESC

/*Đếm số lượng các tài khoản có mật khẩu chứa từ 'mat'*/
SELECT COUNT(MatKhau)
FROM dbo.NguoiDung
WHERE MatKhau LIKE '%mat%'

/*Liệt kê ra những chủ đề có mã số là 4*/
SELECT MaSoCD, TenCD
FROM dbo.ChuDe
WHERE MaSoTL = '4'

/*Liệt kê những người sinh từ 1998 đến 2001*/
SELECT *
FROM  dbo.NguoiDung
WHERE YEAR(NgaySinh)>=1998 AND YEAR(NgaySinh)<=2001

/*Liệt kê những người dùng có bình luận*/
SELECT *
FROM dbo.NguoiDung INNER JOIN dbo.BinhLuan
ON BinhLuan.MaSoND = NguoiDung.MaSoND

/*Truy vấn sử dụng Self join, Outer join.*/
SELECT nd.MaSoND
      , nd.HoTen
	  , nd.Email
	  , bb.MaSoBB
	  ,bb.TieuDe
	  ,bb.NguoiDuyet
	  ,bb.TacGia
FROM dbo.NguoiDung nd, dbo.BaiBao bb
WHERE nd.MaSoND=bb.TacGia

SELECT *
FROM dbo.NguoiDung
LEFT OUTER JOIN dbo.BinhLuan
ON BinhLuan.MaSoND = NguoiDung.MaSoND

SELECT *
FROM dbo.NguoiDung
RIGHT OUTER JOIN dbo.BinhLuan
ON BinhLuan.MaSoND = NguoiDung.MaSoND

SELECT *
FROM dbo.NguoiDung
FULL  OUTER JOIN dbo.BinhLuan
ON BinhLuan.MaSoND = NguoiDung.MaSoND


/*Truy vấn sử dụng truy vấn con*/
SELECT *
FROM dbo.NguoiDung
WHERE NgaySinh IN (SELECT NgaySinh
                   FROM dbo.NguoiDung
				   WHERE YEAR(NgaySinh)>=1999)

/*Truy vấn sử dụng With*/
WITH BaiBao_TacGia AS 
(
    SELECT MaSoBB
        ,TieuDe
        ,NDTomTat
        ,TacGia
    FROM dbo.BaiBao
    JOIN
        dbo.NguoiDung ON dbo.NguoiDung.MaSoND=dbo.BaiBao.TacGia)
SELECT * FROM BaiBao_TacGia

/*Cho biết Thể Loại nào có nhiều hơn 1 chủ đề và sắp xếp tổng số chủ đề tăng dần*/
SELECT MaSoTL AS Thể_Loại
     , COUNT(MaSoCD) AS Số_Lượng_Chủ_Đề
FROM dbo.ChuDe
GROUP BY MaSoTL
HAVING COUNT(MaSoCD)>1
ORDER BY COUNT(MaSoCD) ASC

/*Tạo Function xem bài báo có nhiều bình luận nhất*/
CREATE OR ALTER FUNCTION FU_BinhLuan
()
RETURNS TABLE AS RETURN
(
	SELECT * FROM 
	(SELECT BaiBao.MaSoBB, COUNT(BaiBao.MaSoBB) AS BinhLuan, DENSE_RANK() OVER(ORDER BY COUNT(BaiBao.MaSoBB) DESC) AS Thứ_Tự
		FROM BaiBao, BinhLuan
		WHERE BaiBao.MaSoBB = BinhLuan.MaSoBB
		GROUP BY BaiBao.MaSoBB) as t
	WHERE t.Thứ_Tự <= 2
)
GO

SELECT * FROM FU_BinhLuan()
