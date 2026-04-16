
CREATE DATABASE IF NOT EXISTS Session02_Exercise;
USE Session02_Exercise;


/* PHÂN TÍCH LOGIC:
- Sai lệch tiền bạc: Do dùng DECIMAL(18, 2) có ít số thập phân, khi tính toán phần trăm thuế hoặc chiết khấu 
  sẽ bị sai số tích tụ. Sửa thành DECIMAL(19, 4) để đảm bảo độ chính xác cao hơn.
- Lãng phí tài nguyên: Kiểu dữ liệu TEXT chiếm nhiều bộ nhớ không cần thiết cho các mô tả ngắn. 
  Sửa thành VARCHAR(255) để tối ưu dung lượng máy chủ và tăng tốc độ truy vấn.
*/

CREATE TABLE Products (
    ProductID INT PRIMARY KEY,
    ProductName VARCHAR(100) NOT NULL,
    Price DECIMAL(19, 4) NOT NULL,
    Description VARCHAR(255)
);