create database practice;
use practice;

create table students(
	student_id int primary key auto_increment,
    student_name varchar(100) not null,
    email varchar(100),
    phone_number varchar(100)
);

create table course(
	course_id int primary key auto_increment,
    course_name varchar(100) not null,
    credits int check(credits > 0)
);

create table enrollment(
	student_id int,
    course_id int,
    grade decimal(4,2) default 0,
	primary key (student_id, course_id),

    foreign key (student_id) references students(student_id),
    foreign key (course_id) references course(course_id)
);


INSERT INTO students (student_name,email,phone_number) VALUES
( 'Nguyen Van A', 'a@gmail.com', '0123456789'),
( 'Tran Thi B', 'b@gmail.com', '0012345678'),
( 'Le Van C', 'c@gmail.com', '0001234567'),
( 'Pham Thi D', 'd@gmail.com', '00000123456'),
( 'Hoang Van E', 'e@gmail.com', '0909999999');


INSERT INTO course (course_name,credits) VALUES
( 'Co so du lieu', 3),
( 'Lap trinh C', 4),
( 'Lap trinh Java', 3),
( 'Mang may tinh', 3),
( 'He dieu hanh', 4);


INSERT INTO enrollment (student_id,course_id,grade) VALUES
(1, 1, 8.5),
(2, 2, 7.0),
(3, 3, 6.5),
(4, 4, 9.0),
(5, 5, 0);

UPDATE enrollment
SET grade = 9.0
WHERE student_id = 2 AND course_id = 3;

SELECT student_name, email, phone_number
FROM students;

DELETE FROM course
WHERE course_iD = 101;

-- Nếu không xóa được:
-- Lý do: Khóa học có course_id = 101 đang được tham chiếu
-- trong bảng enrollment thông qua khóa ngoại.