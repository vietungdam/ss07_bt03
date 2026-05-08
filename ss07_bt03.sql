-- NOT EXISTS thắng vì nó dừng quét ngay khi tìm thấy bản ghi đầu tiên khớp điều kiện (Short-circuit),
-- giúp tối ưu tốc độ và tránh lỗi dữ liệu NULL so với NOT IN.
-- nếu trong bảng Payments có bất kỳ giá trị NULL nào, NOT IN sẽ trả về kết quả rỗng, gây lỗi logic 
FROM Students s
WHERE NOT EXISTS (
    SELECT 1
    FROM Payments p
    WHERE p.student_id = s.id 
      AND p.payment_date >= '2024-01-01' 
      AND p.payment_date <= '2024-12-31'
);