create table students (
	student_id serial primary key,
	full_name varchar(100),
	major varchar(50)
);

create table courses (
	course_id serial primary key,
	course_name varchar(100),
	credit int
);

create table enrollments (
	student_id int references students(student_id),
	course_id int references courses(course_id),
	score numeric(5,2)
);

-- students
insert into students (full_name, major) values
('Nguyễn Văn An', 'Công nghệ thông tin'),
('Trần Thị Bình', 'Công nghệ thông tin'),
('Lê Minh Cường', 'Khoa học máy tính'),
('Phạm Thu Dung', 'Hệ thống thông tin'),
('Hoàng Quốc Huy', 'Khoa học máy tính');

-- courses
insert into courses (course_name, credit) values
('Cơ sở dữ liệu', 3),
('Cấu trúc dữ liệu', 4),
('Lập trình Java', 3),
('Hệ điều hành', 3);

-- enrollments
insert into enrollments (student_id, course_id, score) values
(1, 1, 8.5),
(1, 2, 7.8),
(2, 1, 9.2),
(2, 3, 8.9),
(3, 2, 9.5),
(3, 4, 9.0),
(4, 1, 6.8),
(4, 3, 7.0),
(5, 2, 7.6),
(5, 4, 8.0);

-- Liệt kê danh sách sinh viên cùng tên môn học và điểm
-- dùng bí danh bảng ngắn (vd. s, c, e)
-- và bí danh cột như Tên sinh viên, Môn học, Điểm
select s.full_name as "Tên sinh viên", c.course_name as "Môn học", e.score as "Điểm"
from enrollments e
join students s on e.student_id = s.student_id
join courses c on e.course_id = c.course_id
group by s.full_name, c.course_name, e.score;

-- Tính cho từng sinh viên:
-- Điểm trung bình
-- Điểm cao nhất
-- Điểm thấp nhất
select s.full_name as "Tên sinh viên", round(avg(e.score),2) as "Điểm trung bình", max(e.score) as "Điểm cao nhất", min(e.score) as "Điểm thấp nhất"
from students s join enrollments e on s.student_id = e.student_id
group by s.full_name;

-- Tìm ngành học (major) có điểm trung bình cao hơn 7.5
select s.major as "Ngành học", round(avg(e.score),2) as "Điểm trung bình"
from students s join enrollments e on s.student_id = e.student_id
group by s.major
having round(avg(e.score),2) > 7.50;

-- Liệt kê tất cả sinh viên, môn học, số tín chỉ và điểm (JOIN 3 bảng)
select s.full_name, s.major, c.course_name, c.credit, e.score
from enrollments e
join students s on e.student_id = s.student_id
join courses c on e.course_id = c.course_id
group by s.full_name, s.major, c.course_name, c.credit, e.score;

-- Tìm sinh viên có điểm trung bình cao hơn điểm trung bình toàn trường
select s.full_name, round(avg(e.score),2) as "Điểm trung bình"
from enrollments e join students s on e.student_id = s.student_id
group by s.full_name
having round(avg(e.score),2) > (
select avg(total_avg) from (
select s.full_name, round(avg(e.score),2) as total_avg
from enrollments e join students s on e.student_id = s.student_id
group by s.full_name));

-- UNION: Danh sách sinh viên có điểm >= 9 hoặc đã học ít nhất một môn
select s.full_name, e.score
from students s join enrollments e on s.student_id = e.student_id
group by s.full_name, e.score
having e.score >= 9
union
select s.full_name, e.score
from students s join enrollments e on s.student_id = e.student_id;

-- INTERSECT: Danh sách sinh viên thỏa cả hai điều kiện trên
select s.full_name, e.score
from students s join enrollments e on s.student_id = e.student_id
group by s.full_name, e.score
having e.score >= 9
intersect
select s.full_name, e.score
from students s join enrollments e on s.student_id = e.student_id;