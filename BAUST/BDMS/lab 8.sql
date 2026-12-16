CREATE DATABASE LAB19;
use LAB19;

CREATE TABLE Students (
    student_id INT PRIMARY KEY,
    name VARCHAR(50),
    course_id INT
);

CREATE TABLE Courses (
    course_id INT PRIMARY KEY,
    course_name VARCHAR(50)
);

INSERT INTO Students (student_id, name, course_id) VALUES
(1, 'Alice', 101),
(2, 'Bob', 102),
(3, 'Charlie', NULL),
(4, 'David', 103);


INSERT INTO Courses (course_id, course_name) 
VALUES(101, 'Mathematics'),
(102, 'Physics'),
(104, 'Chemistry');


select * from Students;

select * from Courses;

SELECT s.name, c.course_name
FROM Students s
CROSS JOIN Courses c;

select *from Students
cross join Courses;