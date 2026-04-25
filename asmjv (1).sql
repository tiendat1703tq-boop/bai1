

-- 2. Tạo Database mới
CREATE DATABASE Poly1
GO
USE Poly1
GO

-- =============================================
-- 3. TẠO BẢNG (TABLES) - CẤU TRÚC CHUẨN
-- =============================================

-- Bảng User (Người dùng)
CREATE TABLE [User] (
    Id NVARCHAR(50) PRIMARY KEY,
    Password NVARCHAR(100) NOT NULL,
    Email NVARCHAR(100) NOT NULL UNIQUE,
    Fullname NVARCHAR(100) NOT NULL, -- NVARCHAR để gõ tiếng Việt
    Admin BIT DEFAULT 0 -- 1 là Admin, 0 là User thường
);
GO

-- Bảng Video (Phim/Clip)
CREATE TABLE Video (
    Id NVARCHAR(50) PRIMARY KEY, -- Đây sẽ là Youtube ID (Ví dụ: aWzlQ2N6qqg)
    Title NVARCHAR(255) NOT NULL,
    Poster NVARCHAR(500), -- Link ảnh thumbnail từ Youtube
    [Views] INT DEFAULT 0,
    [Description] NVARCHAR(MAX),
    Active BIT DEFAULT 1
);
GO

-- Bảng Favorite (Yêu thích)
CREATE TABLE Favorite (
    Id BIGINT PRIMARY KEY IDENTITY(1,1),
    UserId NVARCHAR(50) REFERENCES [User](Id),
    VideoId NVARCHAR(50) REFERENCES Video(Id),
    LikeDate DATE NOT NULL DEFAULT GETDATE(),
    UNIQUE (UserId, VideoId) -- Một người chỉ like 1 video 1 lần
);
GO

-- Bảng Share (Chia sẻ)
CREATE TABLE Share (
    Id BIGINT PRIMARY KEY IDENTITY(1,1),
    UserId NVARCHAR(50) REFERENCES [User](Id),
    VideoId NVARCHAR(50) REFERENCES Video(Id),
    Emails NVARCHAR(MAX) NOT NULL,
    ShareDate DATE NOT NULL DEFAULT GETDATE()
);
GO

-- =============================================
-- 4. CHÈN DỮ LIỆU MẪU (INSERT DATA)
-- =============================================

-- --- INSERT USER ---
-- Admin: LTPhuc / 123
-- User: NVTeo / 123
INSERT INTO [User] (Id, Password, Email, Fullname, Admin) VALUES
('LTPhuc', '123', 'phuc@fpt.edu.vn', N'Lê Tấn Phúc', 1),
('NVTeo', '123', 'teo@gmail.com', N'Nguyễn Văn Tèo', 0),
('TTHoa', '123', 'hoa@gmail.com', N'Trần Thị Hoa', 0),
('Admin01', '123', 'admin@poly.edu.vn', N'Quản Trị Viên', 1);
GO

-- --- INSERT VIDEO (DÙNG ID YOUTUBE THẬT) ---
-- Lưu ý: ID là chuỗi 11 ký tự sau "v=" trên link Youtube
-- Ảnh Poster tự động lấy theo công thức: https://img.youtube.com/vi/{ID}/maxresdefault.jpg

INSERT INTO Video (Id, Title, Poster, [Views], [Description], Active) VALUES
-- 1. Trailer Phim
('aWzlQ2N6qqg', N'Doctor Strange in the Multiverse of Madness', 'https://img.youtube.com/vi/aWzlQ2N6qqg/maxresdefault.jpg', 150000, N'Trailer phim bom tấn Marvel mới nhất với kỹ xảo mãn nhãn.', 1),

-- 2. Video Ca Nhạc
('knW7-x7Y7RE', N'LẠC TRÔI | OFFICIAL MUSIC VIDEO', 'https://img.youtube.com/vi/knW7-x7Y7RE/maxresdefault.jpg', 250000, N'MV ca nhạc cổ trang nổi tiếng của Sơn Tùng MTP.', 1),

-- 3. Video Học Tập (Java)
('2Z4m4lnjxkY', N'Lập trình Java Web cơ bản', 'https://img.youtube.com/vi/2Z4m4lnjxkY/maxresdefault.jpg', 5000, N'Hướng dẫn học Java Servlet JSP cho người mới bắt đầu.', 1),

-- 4. Hoạt hình
('t0Q2otsqC4I', N'Tom & Jerry: Những tập hay nhất', 'https://img.youtube.com/vi/t0Q2otsqC4I/maxresdefault.jpg', 900000, N'Tuyển tập những khoảnh khắc hài hước của Tom và Jerry.', 1),

-- 5. Kiến thức IT
('9sgdRzInT_g', N'Spring Boot Full Course', 'https://img.youtube.com/vi/9sgdRzInT_g/maxresdefault.jpg', 1200, N'Khóa học Spring Boot toàn tập trong 2 giờ.', 1),

-- 6. Nhạc thư giãn
('lTRiuFIWV54', N'Nhạc Lofi Chill học bài', 'https://img.youtube.com/vi/lTRiuFIWV54/maxresdefault.jpg', 80000, N'Nhạc không lời nhẹ nhàng giúp tập trung học tập và làm việc.', 1);
GO

-- --- INSERT FAVORITE (Tạo dữ liệu Like ảo) ---
INSERT INTO Favorite (UserId, VideoId, LikeDate) VALUES
('NVTeo', 'aWzlQ2N6qqg', '2024-01-12'), -- Tèo thích Doctor Strange
('NVTeo', '2Z4m4lnjxkY', '2025-02-20'), -- Tèo thích Java
('TTHoa', 'knW7-x7Y7RE', '2025-03-15'), -- Hoa thích Sơn Tùng
('LTPhuc', '9sgdRzInT_g', '2025-01-10'); -- Phúc thích Spring Boot
GO

-- --- INSERT SHARE (Tạo dữ liệu Share ảo) ---
INSERT INTO Share (UserId, VideoId, Emails, ShareDate) VALUES
('NVTeo', '2Z4m4lnjxkY', 'banbe@gmail.com, lopjava@fpt.edu.vn', '2025-02-21'),
('LTPhuc', 'aWzlQ2N6qqg', 'admin@poly.edu.vn', '2025-01-30');
GO

-- =============================================
-- 5. KIỂM TRA KẾT QUẢ
-- =============================================
SELECT * FROM [User];
SELECT * FROM Video;