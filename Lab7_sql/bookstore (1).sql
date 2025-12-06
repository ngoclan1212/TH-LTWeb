-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Máy chủ: 127.0.0.1:3306
-- Thời gian đã tạo: Th12 06, 2025 lúc 02:09 AM
-- Phiên bản máy phục vụ: 8.2.0
-- Phiên bản PHP: 8.2.13

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Cơ sở dữ liệu: `bookstore`
--

DELIMITER $$
--
-- Thủ tục
--
DROP PROCEDURE IF EXISTS `capnhat`$$
CREATE DEFINER=`root`@`localhost` PROCEDURE `capnhat` (IN `book_id` VARCHAR(15), IN `new_price` FLOAT)   BEGIN
    UPDATE sach
    SET gia = new_price
    WHERE masach = book_id;
END$$

DROP PROCEDURE IF EXISTS `lietke`$$
CREATE DEFINER=`root`@`localhost` PROCEDURE `lietke` (IN `category_code` VARCHAR(5))   BEGIN
    SELECT masach, tensach
    FROM sach
    WHERE maloai = category_code;
END$$

DELIMITER ;

-- --------------------------------------------------------

--
-- Cấu trúc bảng cho bảng `chitiethd`
--

DROP TABLE IF EXISTS `chitiethd`;
CREATE TABLE IF NOT EXISTS `chitiethd` (
  `mahd` int NOT NULL,
  `masach` varchar(15) NOT NULL,
  `soluong` tinyint NOT NULL,
  `gia` float NOT NULL,
  PRIMARY KEY (`mahd`,`masach`),
  KEY `KhoaNgoai_chitietHD_Sach` (`masach`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

--
-- Đang đổ dữ liệu cho bảng `chitiethd`
--

INSERT INTO `chitiethd` (`mahd`, `masach`, `soluong`, `gia`) VALUES
(1, 'M001', 2, 150000),
(1, 'M005', 1, 120000),
(2, 'M003', 3, 180000),
(2, 'M010', 2, 220000),
(3, 'M004', 1, 250000),
(3, 'M008', 2, 210000),
(4, 'M002', 3, 200000),
(4, 'M007', 5, 160000),
(5, 'M009', 1, 130000),
(5, 'M015', 2, 175000);

-- --------------------------------------------------------

--
-- Cấu trúc bảng cho bảng `hoadon`
--

DROP TABLE IF EXISTS `hoadon`;
CREATE TABLE IF NOT EXISTS `hoadon` (
  `mahd` int NOT NULL,
  `email` varchar(50) NOT NULL,
  `ngayhd` datetime NOT NULL,
  `tennguoinhan` varchar(50) NOT NULL,
  `diachinguoinhan` varchar(80) NOT NULL,
  `ngaynhan` date NOT NULL,
  `dienthoainguoinhan` varchar(11) NOT NULL,
  `trangthai` tinyint NOT NULL DEFAULT '0',
  PRIMARY KEY (`mahd`),
  KEY `KhoaNgoai_hoadon_khachhang` (`email`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

--
-- Đang đổ dữ liệu cho bảng `hoadon`
--

INSERT INTO `hoadon` (`mahd`, `email`, `ngayhd`, `tennguoinhan`, `diachinguoinhan`, `ngaynhan`, `dienthoainguoinhan`, `trangthai`) VALUES
(1, 'minh@abc.com', '2025-12-06 10:00:00', 'Minh Nguyễn', 'Quận 1, TP HCM', '2025-12-08', '0987123456', 0),
(2, 'tuananh@abc.com', '2025-12-05 14:00:00', 'Tuấn Anh Trần', 'Hà Nội', '2025-12-07', '0934000001', 0),
(3, 'thuy@abc.com', '2025-12-04 09:30:00', 'Thùy Vũ', 'Đà Nẵng', '2025-12-06', '0945000002', 1),
(4, 'hieu@abc.com', '2025-12-03 18:45:00', 'Hieu Lê', 'Cần Thơ', '2025-12-05', '0917000003', 0),
(5, 'linh@abc.com', '2025-12-02 11:20:00', 'Linh Hoàng', 'Hải Phòng', '2025-12-04', '0928000004', 1);

-- --------------------------------------------------------

--
-- Cấu trúc bảng cho bảng `khachhang`
--

DROP TABLE IF EXISTS `khachhang`;
CREATE TABLE IF NOT EXISTS `khachhang` (
  `email` varchar(50) NOT NULL,
  `matkhau` varchar(32) NOT NULL,
  `tenkh` varchar(50) NOT NULL,
  `diachi` varchar(100) NOT NULL,
  `dienthoai` varchar(11) NOT NULL,
  PRIMARY KEY (`email`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

--
-- Đang đổ dữ liệu cho bảng `khachhang`
--

INSERT INTO `khachhang` (`email`, `matkhau`, `tenkh`, `diachi`, `dienthoai`) VALUES
('hieu@abc.com', 'password404', 'Hieu Lê', 'Cần Thơ', '0917000003'),
('linh@abc.com', 'password505', 'Linh Hoàng', 'Hải Phòng', '0928000004'),
('minh@abc.com', 'password101', 'Minh Nguyễn', 'Quận 1, TP HCM', '0987123456'),
('thuy@abc.com', 'password303', 'Thùy Vũ', 'Đà Nẵng', '0945000002'),
('tuananh@abc.com', 'password202', 'Tuấn Anh Trần', 'Hà Nội', '0934000001');

-- --------------------------------------------------------

--
-- Cấu trúc bảng cho bảng `loai`
--

DROP TABLE IF EXISTS `loai`;
CREATE TABLE IF NOT EXISTS `loai` (
  `maloai` varchar(5) NOT NULL,
  `tenloai` varchar(50) NOT NULL,
  PRIMARY KEY (`maloai`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

--
-- Đang đổ dữ liệu cho bảng `loai`
--

INSERT INTO `loai` (`maloai`, `tenloai`) VALUES
('L01', 'Văn học'),
('L02', 'Khoa học'),
('L03', 'Lịch sử'),
('L04', 'Kinh tế'),
('L05', 'Thể thao'),
('L06', 'Sách thiếu nhi'),
('L07', 'Trinh thám'),
('L08', 'Giáo trình'),
('L09', 'Tâm lý học'),
('L10', 'Lý luận văn học');

-- --------------------------------------------------------

--
-- Cấu trúc bảng cho bảng `nhaxb`
--

DROP TABLE IF EXISTS `nhaxb`;
CREATE TABLE IF NOT EXISTS `nhaxb` (
  `manxb` varchar(5) NOT NULL,
  `tensach` text NOT NULL,
  PRIMARY KEY (`manxb`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

--
-- Đang đổ dữ liệu cho bảng `nhaxb`
--

INSERT INTO `nhaxb` (`manxb`, `tensach`) VALUES
('NXB01', 'Nhà xuất bản Kim Đồng'),
('NXB02', 'Nhà xuất bản Trẻ'),
('NXB03', 'Nhà xuất bản Giáo dục Việt Nam'),
('NXB04', 'Nhà xuất bản Hà Nội'),
('NXB05', 'Nhà xuất bản Dân Trí'),
('NXB06', 'Nhà xuất bản Thế giới'),
('NXB07', 'Nhà xuất bản Phụ nữ'),
('NXB08', 'Nhà xuất bản Thanh niên'),
('NXB09', 'Nhà xuất bản Lao động'),
('NXB10', 'Nhà xuất bản Quân đội Nhân dân');

-- --------------------------------------------------------

--
-- Cấu trúc bảng cho bảng `sach`
--

DROP TABLE IF EXISTS `sach`;
CREATE TABLE IF NOT EXISTS `sach` (
  `masach` varchar(15) NOT NULL,
  `tensach` varchar(250) NOT NULL,
  `mota` text NOT NULL,
  `gia` float NOT NULL,
  `hinh` varchar(50) NOT NULL,
  `manxb` varchar(5) NOT NULL,
  `maloai` varchar(5) NOT NULL,
  PRIMARY KEY (`masach`),
  KEY `KhoaNgoai_Sach_Loai` (`maloai`),
  KEY `KhoaNgoai_Sach_Nhaxb` (`manxb`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

--
-- Đang đổ dữ liệu cho bảng `sach`
--

INSERT INTO `sach` (`masach`, `tensach`, `mota`, `gia`, `hinh`, `manxb`, `maloai`) VALUES
('M001', 'Lịch sử Việt Nam', 'Cuốn sách về lịch sử Việt Nam', 99, 'lvsach.jpg', 'NXB01', 'L01'),
('M002', 'Vật lý học cơ bản', 'Cuốn sách về lý thuyết vật lý', 200000, 'vlyhoc.jpg', 'NXB02', 'L02'),
('M003', 'Hóa học ứng dụng', 'Cuốn sách về hóa học trong đời sống', 180000, 'hoahoc.jpg', 'NXB03', 'L02'),
('M004', 'Nền kinh tế Việt Nam', 'Tổng quan về kinh tế Việt Nam', 250000, 'kinhte.jpg', 'NXB04', 'L04'),
('M005', 'Thể thao và sức khỏe', 'Sách hướng dẫn về thể thao', 120000, 'thethao.jpg', 'NXB05', 'L05'),
('M006', 'Sách thiếu nhi - Màu sắc', 'Sách thiếu nhi với nhiều hình ảnh sinh động', 80000, 'thieunhi.jpg', 'NXB06', 'L06'),
('M007', 'Truyện Trinh Thám', 'Một cuốn truyện đầy kịch tính', 160000, 'trinhtham.jpg', 'NXB07', 'L07'),
('M008', 'Tâm lý học trong cuộc sống', 'Những nguyên lý cơ bản trong tâm lý học', 210000, 'tamhoc.jpg', 'NXB08', 'L09'),
('M009', 'Giáo trình lập trình C', 'Sách giáo trình về lập trình C', 130000, 'laptrinhC.jpg', 'NXB09', 'L08'),
('M010', 'Nghệ thuật viết văn', 'Giới thiệu các kỹ năng viết văn', 220000, 'nghethuat.jpg', 'NXB10', 'L01'),
('M011', 'Kinh tế vĩ mô', 'Sách về các lý thuyết kinh tế vĩ mô', 260000, 'kinhtevimo.jpg', 'NXB01', 'L04'),
('M012', 'Khoa học tự nhiên', 'Giới thiệu các khái niệm trong khoa học tự nhiên', 170000, 'khoahoc.jpg', 'NXB02', 'L02'),
('M013', 'Chế độ ăn uống lành mạnh', 'Cuốn sách về dinh dưỡng và sức khỏe', 140000, 'an-uong.jpg', 'NXB03', 'L05'),
('M014', 'Sự phát triển của nền văn hóa', 'Cuốn sách phân tích sự phát triển văn hóa qua các thời kỳ', 190000, 'vancu.jpg', 'NXB04', 'L01'),
('M015', 'Những câu chuyện nổi tiếng trong văn học', 'Những câu chuyện văn học nổi tiếng từ xưa đến nay', 175000, 'cauchuyen.jpg', 'NXB05', 'L01'),
('M016', 'Lịch sử thế giới', 'Cuốn sách cung cấp thông tin về lịch sử thế giới', 300000, 'lichsu.jpg', 'NXB06', 'L10'),
('M017', 'Vấn đề môi trường toàn cầu', 'Tìm hiểu về vấn đề môi trường trong thế giới hiện đại', 240000, 'moitruong.jpg', 'NXB07', 'L02'),
('M018', 'Dạy học trực tuyến', 'Phương pháp dạy học qua internet', 110000, 'dayhoc.jpg', 'NXB08', 'L08'),
('M019', 'Các cuộc chiến tranh lớn', 'Cuốn sách nghiên cứu các cuộc chiến tranh lớn trong lịch sử', 220000, 'chientran.jpg', 'NXB09', 'L10'),
('M020', 'Sách hướng dẫn lập trình Python', 'Một cuốn sách cho những ai muốn học lập trình Python', 160000, 'python.jpg', 'NXB10', 'L08');

-- --------------------------------------------------------

--
-- Cấu trúc đóng vai cho view `top_10`
-- (See below for the actual view)
--
DROP VIEW IF EXISTS `top_10`;
CREATE TABLE IF NOT EXISTS `top_10` (
`masach` varchar(15)
,`tensach` varchar(250)
,`gia` float
);

-- --------------------------------------------------------

--
-- Cấu trúc đóng vai cho view `top_10_ban_chay`
-- (See below for the actual view)
--
DROP VIEW IF EXISTS `top_10_ban_chay`;
CREATE TABLE IF NOT EXISTS `top_10_ban_chay` (
`masach` varchar(15)
,`tensach` varchar(250)
,`tongsoluong` decimal(25,0)
);

-- --------------------------------------------------------

--
-- Cấu trúc cho view `top_10`
--
DROP TABLE IF EXISTS `top_10`;

DROP VIEW IF EXISTS `top_10`;
CREATE ALGORITHM=UNDEFINED DEFINER=`root`@`localhost` SQL SECURITY DEFINER VIEW `top_10`  AS SELECT `sach`.`masach` AS `masach`, `sach`.`tensach` AS `tensach`, `sach`.`gia` AS `gia` FROM `sach` ORDER BY `sach`.`gia` DESC LIMIT 0, 10 ;

-- --------------------------------------------------------

--
-- Cấu trúc cho view `top_10_ban_chay`
--
DROP TABLE IF EXISTS `top_10_ban_chay`;

DROP VIEW IF EXISTS `top_10_ban_chay`;
CREATE ALGORITHM=UNDEFINED DEFINER=`root`@`localhost` SQL SECURITY DEFINER VIEW `top_10_ban_chay`  AS SELECT `s`.`masach` AS `masach`, `s`.`tensach` AS `tensach`, sum(`ct`.`soluong`) AS `tongsoluong` FROM (`chitiethd` `ct` join `sach` `s` on((`ct`.`masach` = `s`.`masach`))) GROUP BY `s`.`masach`, `s`.`tensach` ORDER BY `tongsoluong` DESC LIMIT 0, 10 ;

--
-- Các ràng buộc cho các bảng đã đổ
--

--
-- Các ràng buộc cho bảng `chitiethd`
--
ALTER TABLE `chitiethd`
  ADD CONSTRAINT `KhoaNgoai_chitietHD_hoadon` FOREIGN KEY (`mahd`) REFERENCES `hoadon` (`mahd`) ON DELETE RESTRICT ON UPDATE RESTRICT,
  ADD CONSTRAINT `KhoaNgoai_chitietHD_Sach` FOREIGN KEY (`masach`) REFERENCES `sach` (`masach`) ON DELETE RESTRICT ON UPDATE RESTRICT;

--
-- Các ràng buộc cho bảng `hoadon`
--
ALTER TABLE `hoadon`
  ADD CONSTRAINT `KhoaNgoai_hoadon_khachhang` FOREIGN KEY (`email`) REFERENCES `khachhang` (`email`) ON DELETE RESTRICT ON UPDATE RESTRICT;

--
-- Các ràng buộc cho bảng `sach`
--
ALTER TABLE `sach`
  ADD CONSTRAINT `KhoaNgoai_Sach_Loai` FOREIGN KEY (`maloai`) REFERENCES `loai` (`maloai`) ON DELETE RESTRICT ON UPDATE RESTRICT,
  ADD CONSTRAINT `KhoaNgoai_Sach_Nhaxb` FOREIGN KEY (`manxb`) REFERENCES `nhaxb` (`manxb`) ON DELETE RESTRICT ON UPDATE RESTRICT;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
