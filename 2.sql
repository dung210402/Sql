CREATE DATABASE ViDu;

USE ViDu;

CREATE TABLE Lop
(
	MaLop INT AUTO_INCREMENT  PRIMARY KEY,
	TenLop VARCHAR(10) NOT NULL UNIQUE
);
CREATE TABLE SinhVien
(
	MaSinhVien VARCHAR(5) PRIMARY KEY,
	HoTen VARCHAR(30) NOT NULL,
	NgaySinh DATE NOT NULL,
	MaLop INT NOT NULL REFERENCES Lop(MaLop)
);

INSERT Lop(TenLop) VALUES('CNT61DH1');
INSERT Lop(TenLop) VALUES('CNT61DH2');
INSERT Lop(TenLop) VALUES('CNT61DH3');

SELECT * FROM Lop;
INSERT SinhVien(MaSinhVien,HoTen,NgaySinh,MaLop) VALUES('12345','Nguyen Van An','2000-01-15',1);
INSERT SinhVien(MaSinhVien,HoTen,NgaySinh,MaLop) VALUES('12346','Nguyen Van Binh','2001-02-15',2);
INSERT SinhVien(MaSinhVien,HoTen,NgaySinh,MaLop) VALUES('12347','Nguyen Van Cuong','2000-03-15',2);
INSERT SinhVien(MaSinhVien,HoTen,NgaySinh,MaLop) VALUES('12348','Nguyen Van Dung','1999-04-15',1);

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
SELECT TenLop, COUNT(MaSinhVien) AS SoSinhVien, AVG(YEAR(CURDATE()) - YEAR(NgaySinh) + 0.0) AS TuoiTrungBinh, MIN(YEAR(CURDATE()) - YEAR(NgaySinh)) AS TuoiNhoNhat, MAX(YEAR(CURDATE()) - YEAR(NgaySinh)) AS TuoiLonNhat FROM SinhVien INNER JOIN Lop ON SinhVien.MaLop = Lop.MaLop
GROUP BY TenLop;