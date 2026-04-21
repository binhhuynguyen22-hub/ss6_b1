-- SUM(total_price) là hàm tổng hợp (aggregate function)
-- Nhưng lại được dùng trong WHERE
-- thứ tự thực thi bị sai, đúng phải là 
-- FROM → WHERE → GROUP BY → HAVING → SELECT

-- vấn đề cốt lõi
-- WHERE chạy trước GROUP BY
-- Nhưng SUM(total_price) chỉ tồn tại sau khi GROUP BY

-- Tại thời điểm WHERE, database chưa biết SUM là gì

-- sửa 
SELECT city, SUM(total_price) AS revenue
FROM Bookings
WHERE status = 'COMPLETED'
GROUP BY city
HAVING SUM(total_price) > 0;