
-- TẠO BẢNG OrderInfo (Dựa trên cấu trúc đã cung cấp)
CREATE TABLE OrderInfo (
    id SERIAL PRIMARY KEY,
    customer_id INT,
    order_date DATE,
    total NUMERIC(10, 2),
    status VARCHAR(20)
);

-- DỮ LIỆU MẪU BAN ĐẦU (Chuyển dữ liệu từ bảng 'orders' sang OrderInfo)
INSERT INTO OrderInfo (id, customer_id, order_date, total, status) VALUES
(101, 1, '2024-12-20', 3000, 'Completed'),
(102, 2, '2025-01-05', 1500, 'Completed'),
(103, 1, '2025-02-10', 2500, 'Processing'), -- Thêm trạng thái mẫu
(104, 3, '2025-02-15', 4000, 'Completed'),
(105, 4, '2025-03-01', 800, 'Completed');


-- 1. Thêm 5 đơn hàng mẫu mới với tổng tiền khác nhau
INSERT INTO OrderInfo (customer_id, order_date, total, status) VALUES
(1, '2024-10-15', 1200000, 'Completed'), -- Đơn hàng trong T10/2024
(2, '2024-11-20', 550000, 'Pending'),
(3, '2025-03-10', 5000000, 'Completed'),
(4, '2025-03-15', 400000, 'Cancelled'),
(1, '2024-10-25', 200000, 'Completed'); -- Đơn hàng trong T10/2024


-- 2. Truy vấn các đơn hàng có tổng tiền lớn hơn 500,000
SELECT
    id,
    order_date,
    total
FROM
    OrderInfo
WHERE
    total > 500000.00;


-- 3. Truy vấn các đơn hàng có ngày đặt trong tháng 10 năm 2024
SELECT
    id,
    order_date,
    total
FROM
    OrderInfo
WHERE
    EXTRACT(MONTH FROM order_date) = 10
    AND EXTRACT(YEAR FROM order_date) = 2024;


-- 4. Liệt kê các đơn hàng có trạng thái khác “Completed”
SELECT
    id,
    order_date,
    status
FROM
    OrderInfo
WHERE
    status <> 'Completed';
-- Hoặc: WHERE status != 'Completed'


-- 5. Lấy 2 đơn hàng mới nhất
SELECT
    id,
    order_date,
    total
FROM
    OrderInfo
ORDER BY
    order_date DESC,
    id DESC
LIMIT 2;