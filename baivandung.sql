use bookingbar;

alter table bookings add `status` varchar(20);
SELECT u.id AS 'mã người dùng', u.username, COUNT(b.id) AS total_bookings, SUM(CASE WHEN b.status = 'CANCELLED' THEN 1 ELSE 0 END) AS total_cancelled
FROM users u

JOIN bookings b ON u.id = b.iduser
GROUP BY u.id, u.username
HAVING COUNT(b.id) >= 1 AND SUM(CASE WHEN b.status = 'cancelled' THEN 1 ELSE 0 END) > 0;
-- tạo thêm cột ảo như gắn cờ 1 - 0
-- sẽ nhóm các tên khách sạn lại cùng với nnhau và đếm số lượng khách sạn đó trạng thái cancelled
-- sử dụng điều kiện 1 - 0 trong bảng cột tạm thời để làm điều kiện cho having