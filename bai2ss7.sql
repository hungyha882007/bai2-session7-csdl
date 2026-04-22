SELECT SUM(total_spent)
FROM (
SELECT student_id, SUM(amount) as total_spent
FROM Payments
GROUP BY student_id
HAVING SUM(amount) > 10000000
);
-- Lỗi sai: chưa đặt bí danh cho sum
-- sửa:

SELECT SUM(vip_Students.total_spent) AS grand_total_vip
FROM (
    SELECT student_id, SUM(amount) AS total_spent
    FROM Payments
    GROUP BY student_id
    HAVING SUM(amount) > 10000000
) AS vip_Students;