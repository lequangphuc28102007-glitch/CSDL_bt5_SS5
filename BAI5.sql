-- Công cụ SQL phù hợp ở đây là CASE WHEN.
-- Nó cho phép SQL tự “rẽ nhánh logic”, giống kiểu if - else if - else trong code, và tạo luôn một cột ảo ngay trong SELECT.

-- Nếu total_orders có giá trị → dùng giá trị đó
-- Nếu NULL → thay bằng 0

SELECT 
    customer_name AS Ten_Khach_Hang,
    CASE
        WHEN COALESCE(total_orders, 0) > 500 THEN 'Kim Cương'
        WHEN COALESCE(total_orders, 0) BETWEEN 100 AND 500 THEN 'Vàng'
        ELSE 'Bạc'
    END AS Xep_Hang
FROM Users;