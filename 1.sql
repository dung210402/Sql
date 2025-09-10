CREATE DATABASE `ViDu`;
USE `ViDu`;

CREATE TABLE Lop
(
	MaLop INT AUTO_INCREMENT  PRIMARY KEY,
	TenLop NVARCHAR(10) NOT NULL UNIQUE
);
CREATE TABLE SinhVien
(
	MaSinhVien VARCHAR(5) PRIMARY KEY,
	HoTen NVARCHAR(30) NOT NULL,
	NgaySinh DATE NOT NULL,
	MaLop INT NOT NULL REFERENCES Lop(MaLop)
);

INSERT Lop(TenLop) VALUES(N'CNT61ĐH1');
INSERT Lop(TenLop) VALUES(N'CNT61ĐH2');
INSERT Lop(TenLop) VALUES(N'CNT61ĐH3');

SELECT * FROM Lop;
INSERT SinhVien(MaSinhVien,HoTen,NgaySinh,MaLop) VALUES('12345',N'Nguyễn Văn An','1/15/2000',1);
INSERT SinhVien(MaSinhVien,HoTen,NgaySinh,MaLop) VALUES('12346',N'Nguyễn Văn Bình','2/15/2001',2);
INSERT SinhVien(MaSinhVien,HoTen,NgaySinh,MaLop) VALUES('12347',N'Nguyễn Văn Cường','3/15/2000',2);
INSERT SinhVien(MaSinhVien,HoTen,NgaySinh,MaLop) VALUES('12348',N'Nguyễn Văn Dũng','3/15/1998',1);
SELECT * FROM SinhVien;
/*PHÉP CHIẾU: LỌC BẢNG THEO CỘT, CHIỀU DỌC*/
SELECT MaSinhVien,HoTen FROM SinhVien;
/*PHÉP CHỌN: LỌC BẢNG THEO DÒNG, CHIỀU NGANG*/
SELECT * FROM SinhVien
WHERE MONTH(NgaySinh) = 1;
/*PHÉP TÍCH ĐỀ CÁC*/
SELECT * FROM SinhVien,Lop;
/*PHÉP CHỌN + PHÉP TÍCH ĐỀ CÁC*/
SELECT * FROM SinhVien,Lop
WHERE SinhVien.MaLop = Lop.MaLop;
/*PHÉP CHỌN + CHIẾU + TÍCH ĐỀ CÁC*/
SELECT MaSinhVien,HoTen,NgaySinh,TenLop FROM SinhVien,Lop
WHERE SinhVien.MaLop = Lop.MaLop;
/*PHÉP KẾT NỐI = PHÉP TÍCH ĐỀ CÁC + PHÉP CHỌN*/
SELECT * FROM SinhVien INNER JOIN Lop ON SinhVien.MaLop = Lop.MaLop;
/*PHÉP GỘP NHÓM*/
SELECT TenLop, COUNT(MaSinhVien) AS SoSinhVien, AVG(YEAR(GETDATE()) - YEAR(NgaySinh) + 0.0) AS TuoiTrungBinh, MIN(YEAR(GETDATE()) - YEAR(NgaySinh)) AS TuoiNhoNhat, MAX(YEAR(GETDATE()) - YEAR(NgaySinh)) AS TuoiLonNhat FROM SinhVien INNER JOIN Lop ON SinhVien.MaLop = Lop.MaLop
GROUP BY TenLop;