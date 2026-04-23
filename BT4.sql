-- 1. Thiết lập bảng và dữ liệu ban đầu
CREATE TABLE ORDERS (
    OrderID INT PRIMARY KEY AUTO_INCREMENT,
    CustomerName VARCHAR(100),
    OrderDate DATETIME,
    TotalAmount DECIMAL(18, 2),
    Status VARCHAR(20), -- 'Completed', 'Canceled', 'Pending'
    IsDeleted TINYINT(1) DEFAULT 0 -- 0: Sống, 1: Đã xóa logic
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

INSERT INTO ORDERS (CustomerName, OrderDate, TotalAmount, Status) VALUES 
('Nguyên Văn A', '2023-01-10', 500000, 'Completed'),
('Khách hàng vãng lai', '2023-02-15', 1200000, 'Canceled'),
('Trần Thị B', '2023-05-20', 300000, 'Canceled'),
('Lê Văn C', '2024-01-05', 850000, 'Completed');

-- 2. THỰC THI "DỌN DẸP" (SOFT DELETE)
-- Đánh dấu tất cả đơn hàng 'Canceled' là đã xóa logic
SET SQL_SAFE_UPDATES = 0;

UPDATE ORDERS 
SET IsDeleted = 1 
WHERE Status = 'Canceled';

SET SQL_SAFE_UPDATES = 1;

-- 3. KẾT QUẢ TRUY VẤN THEO NGHIỆP VỤ

-- Truy vấn cho ứng dụng bán hàng: Chỉ xem những đơn hàng "Sống"
-- Các đơn hàng 'Canceled' sẽ biến mất khỏi danh sách này.
SELECT * FROM ORDERS WHERE IsDeleted = 0;

-- Truy vấn cho Kế toán: Vẫn xem được các đơn hàng hủy để đối soát
SELECT * FROM ORDERS WHERE Status = 'Canceled';