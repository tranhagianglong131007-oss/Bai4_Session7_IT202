SELECT * FROM Courses
WHERE id NOT IN (SELECT course_id FROM Enrollments);

/*
NOT IN bị phá hỏng bởi NULL vì logic ba giá trị khiến toàn bộ biểu thức thành UNKNOWN.
Giải pháp là lọc NULL trong subquery hoặc chuyển sang NOT EXISTS để đảm bảo truy vấn sống sót qua mọi tình huống dữ liệu rác.

*/

-- sửa code 
SELECT *
FROM Courses
WHERE id NOT IN (
    SELECT course_id
    FROM Enrollments
    WHERE course_id IS NOT NULL
);
