-- =====================================================
-- Ngọc Thạch Books - File SQL khởi tạo Database
-- Database: web
-- =====================================================

CREATE DATABASE IF NOT EXISTS `web`
  CHARACTER SET utf8mb4
  COLLATE utf8mb4_unicode_ci;

USE `web`;

-- =====================================================
-- BẢNG 1: users (Tài khoản đăng nhập)
-- =====================================================
CREATE TABLE IF NOT EXISTS `users` (
    `id`         INT AUTO_INCREMENT PRIMARY KEY,
    `username`   VARCHAR(50) UNIQUE NOT NULL,
    `password`   VARCHAR(255) NOT NULL,
    `ho_ten`     VARCHAR(100) DEFAULT NULL,
    `role`       ENUM('admin', 'customer') NOT NULL DEFAULT 'customer',
    `created_at` TIMESTAMP DEFAULT CURRENT_TIMESTAMP
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- =====================================================
-- BẢNG 2: sach (Danh sách sách)
-- =====================================================
CREATE TABLE IF NOT EXISTS `sach` (
    `id`          INT AUTO_INCREMENT PRIMARY KEY,
    `ten_sach`    VARCHAR(255) NOT NULL,
    `tac_gia`     VARCHAR(150) DEFAULT NULL,
    `danh_muc`    VARCHAR(100) DEFAULT NULL,
    `gia`         INT NOT NULL DEFAULT 0,
    `gia_goc`     INT DEFAULT NULL,
    `mo_ta`       TEXT DEFAULT NULL,
    `anh_bia`     VARCHAR(500) DEFAULT NULL,
    `so_luong`    INT NOT NULL DEFAULT 100,
    `created_at`  TIMESTAMP DEFAULT CURRENT_TIMESTAMP
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- =====================================================
-- BẢNG 3: khach_hang (Khách hàng đặt hàng)
-- =====================================================
CREATE TABLE IF NOT EXISTS `khach_hang` (
    `id`            INT AUTO_INCREMENT PRIMARY KEY,
    `ho_ten`        VARCHAR(100) NOT NULL,
    `so_dien_thoai` VARCHAR(20) NOT NULL,
    `dia_chi`       VARCHAR(300) DEFAULT NULL,
    `created_at`    TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    UNIQUE KEY `uq_sdt` (`so_dien_thoai`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- =====================================================
-- BẢNG 4: don_hang (Đơn hàng)
-- =====================================================
CREATE TABLE IF NOT EXISTS `don_hang` (
    `id`             INT AUTO_INCREMENT PRIMARY KEY,
    `khach_hang_id`  INT DEFAULT NULL,
    `ngay_dat`       DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
    `tong_tien`      INT NOT NULL DEFAULT 0,
    `trang_thai`     VARCHAR(50) NOT NULL DEFAULT 'Chờ xác nhận',
    `phuong_thuc_tt` VARCHAR(100) DEFAULT 'cod',
    CONSTRAINT `fk_donhang_khach` FOREIGN KEY (`khach_hang_id`) REFERENCES `khach_hang`(`id`) ON DELETE SET NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- =====================================================
-- BẢNG 5: chi_tiet_don_hang (Chi tiết từng đơn)
-- =====================================================
CREATE TABLE IF NOT EXISTS `chi_tiet_don_hang` (
    `id`          INT AUTO_INCREMENT PRIMARY KEY,
    `don_hang_id` INT NOT NULL,
    `sach_id`     INT DEFAULT NULL,
    `so_luong`    INT NOT NULL DEFAULT 1,
    `don_gia`     INT NOT NULL DEFAULT 0,
    CONSTRAINT `fk_chitiet_donhang` FOREIGN KEY (`don_hang_id`) REFERENCES `don_hang`(`id`) ON DELETE CASCADE,
    CONSTRAINT `fk_chitiet_sach`    FOREIGN KEY (`sach_id`)     REFERENCES `sach`(`id`) ON DELETE SET NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;


-- =====================================================
-- DỮ LIỆU MẪU
-- =====================================================

-- Tài khoản admin (password: Admin@123)
INSERT INTO `users` (`username`, `password`, `ho_ten`, `role`) VALUES
('admin', '$2y$10$92IXUNpkjO0rOQ5byMi.Ye4oKoEa3Ro9llC/.og/at2.uheWG/igi', 'Quản Trị Viên', 'admin');

-- ⚠️ Nếu password trên không hoạt động, hãy chạy file setup.php để tạo lại hash đúng.
-- Hoặc dùng lệnh này trong PHP: echo password_hash('Admin@123', PASSWORD_BCRYPT);

-- Sách mẫu
INSERT INTO `sach` (`id`, `ten_sach`, `tac_gia`, `danh_muc`, `gia`, `gia_goc`, `mo_ta`, `anh_bia`) VALUES
(1,  'Đêm Vô Tận',              'Agatha Christie',    'trinh-tham',  150000, 180000, 'Tiểu thuyết trinh thám kinh điển của Agatha Christie.',         'https://www.nxbtre.com.vn/Images/Book/nxbtre_full_24342019_043414.jpg'),
(2,  'Sherlock Holmes Toàn Tập','Arthur Conan Doyle', 'trinh-tham',  249000, 320000, 'Bộ sưu tập hoàn chỉnh những vụ án của Sherlock Holmes.',        'https://product.hstatic.net/1000328521/product/thumnb_bo_trang_da_0a57e502363b4dd6b032dba3b27ca0b3_master.jpg'),
(3,  'Năm Chú Heo Con',         'Agatha Christie',    'trinh-tham',   99000, 130000, 'Kiệt tác trinh thám tâm lý của Agatha Christie.',              'https://www.nxbtre.com.vn/Images/Book/nxbtre_full_22292020_032939.jpg'),
(4,  'Ngòi bút tẩm độc',        'Agatha Christie',    'trinh-tham',  125000, 160000, 'Hồi hộp đến trang cuối cùng.',                                  'https://static.oreka.vn/800-800_cd527af3-1b61-4e51-a081-9b0ee1f9fe17.webp'),
(5,  'Tây Du Ký (Trọn Bộ)',     'Ngô Thừa Ân',        'tieu-thuyet', 169000, 220000, 'Tây Du Ký - Tiền Truyện, bộ tiểu thuyết kinh điển Trung Hoa.', 'https://cdn1.fahasa.com/media/catalog/product/t/a/tay_du_ky_tien_truyen_1_2021_05_07_15_42_45.jpg'),
(6,  'Tận cùng là cái chết',    'Agatha Christie',    'trinh-tham',  199000, 240000, 'Một cuộc phiêu lưu bí ẩn đầy kịch tính.',                      'https://cdn1.fahasa.com/media/flashmagazine/images/page_images/tan_cung_la_cai_chet___death_comes_as_the_end_tai_ban_2026/2026_03_18_14_14_21_1-390x510.jpg'),
(7,  'Ngôi nhà quái dị',        'Agatha Christie',    'trinh-tham',  219000, 260000, 'Những bí ẩn đen tối ẩn giấu sau cánh cửa ngôi nhà kỳ lạ.',    'https://cdn1.fahasa.com/media/flashmagazine/images/page_images/ngoi_nha_quai_di_tai_ban_2020/2021_06_11_15_57_25_1-390x510.jpg'),
(8,  'Và rồi chẳng còn ai',     'Agatha Christie',    'trinh-tham',  200000, 250000, 'Mười người đến đảo hoang và không ai sống sót.',               'https://cdn1.fahasa.com/media/flashmagazine/images/page_images/va_roi_chang_con_ai___and_then_there_were_none_tu_tua_cu_muoi_nguoi_da_den_nho/2024_02_29_17_38_24_1-390x510.jpg'),
(9,  'Sau tang lễ',              'Agatha Christie',    'trinh-tham',  149000, 180000, 'Vụ án bắt đầu ngay sau buổi tang lễ bí ẩn.',                   'https://www.nxbtre.com.vn/Images/Book/nxbtre_full_15422022_094208.jpg'),
(10, 'Trường ca Achilles',       'Madeline Miller',    'tieu-thuyet', 229000, 280000, 'Câu chuyện tình yêu và chiến tranh thời Hy Lạp cổ đại.',       'https://cdn1.fahasa.com/media/catalog/product/t/r/truong_ca_achilles_1_2021_12_09_15_24_44.jpg');
