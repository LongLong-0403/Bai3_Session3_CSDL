-- 1. Tạo bảng khách hàng với hàng chục cột (mô phỏng bảng lớn)
use product; 

CREATE TABLE CUSTOMERS (
    CustomerID INT PRIMARY KEY ,
    FullName VARCHAR(100),
    Email VARCHAR(100),
    City VARCHAR(50),
    LastPurchaseDate DATE, -- Ngày mua hàng cuối cùng
    Status VARCHAR(20),    -- Trạng thái tài khoản (Active, Locked...)
    Gender VARCHAR(10),
    DateOfBirth DATE,
    Points INT,
    Address VARCHAR(255)
);

-- 2. Dữ liệu mẫu với các "Bẫy dữ liệu"
INSERT INTO CUSTOMERS (FullName, Email, City, LastPurchaseDate, Status)
VALUES
(N'Nguyễn Văn A', 'anv@gmail.com', N'Hà Nội', '2025-05-20', 'Active'), -- Khách tiềm năng (hơn 6 tháng)
(N'Trần Thị B', 'btt@gmail.com', N'Hà Nội', '2026-02-10', 'Active'),   -- Mới mua (loại)
(N'Lê Văn C', NULL, N'Hà Nội', '2025-01-15', 'Active'),                -- Lỗi: Không có Email
(N'Phạm Minh D', 'dpm@gmail.com', N'Hà Nội', '2024-12-01', 'Locked'),  -- Lỗi: Tài khoản bị khóa
(N'Hoàng An E', 'eha@gmail.com', N'TP HCM', '2025-03-01', 'Active');   -- Lỗi: Sai thành phố

/*
input cần quét ở đây là các cột dữ liệu trong bản customers 
output trả về là giá các cột fullname , email , city , lastPurchasedate , statys 
Giải thích tại sao sử dụng select * là sai lầm 
vì select * là lấy toàn bộ dữ liệu mà trong khi chúng ta chỉ nhập vào các cột muốn thêm ở dữ liệu mẫu 
dẫn đến việc lấy toàn bộ các cột ko cần thiết dẫn đeén việc dư thừa dữ liệu 
làm chậm hệ thống và dễ gây lỗi 
*/
-- tiển khai select 
SELECT 
    FullName,
    Email,
    City,
    LastPurchaseDate
FROM CUSTOMERS
WHERE 
    Status = 'Active'
    AND Email IS NOT NULL
    AND City = N'Hà Nội'
    AND LastPurchaseDate <= CURRENT_DATE - INTERVAL 6 MONTH;