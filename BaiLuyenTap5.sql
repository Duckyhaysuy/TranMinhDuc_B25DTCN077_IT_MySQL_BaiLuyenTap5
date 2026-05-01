CREATE DATABASE EDU_MANAGER;
USE EDU_MANAGER;

CREATE TABLE teachers (
    teacher_id INT PRIMARY KEY AUTO_INCREMENT,
    teacher_name VARCHAR(100) NOT NULL
);

CREATE TABLE courses (
    course_id INT PRIMARY KEY AUTO_INCREMENT,
    course_name VARCHAR(100) NOT NULL,
    teacher_id INT,
    FOREIGN KEY (teacher_id) REFERENCES teachers(teacher_id)
);

CREATE TABLE students (
    student_id VARCHAR(20) PRIMARY KEY,
    student_name VARCHAR(100) NOT NULL,
    birth_year INT
);

CREATE TABLE enrollments (
    student_id VARCHAR(20),
    course_id INT,
    score DECIMAL(4,2),
    PRIMARY KEY (student_id, course_id),
    FOREIGN KEY (student_id) REFERENCES students(student_id),
    FOREIGN KEY (course_id) REFERENCES courses(course_id)
);


INSERT INTO teachers (teacher_name) VALUES ('Nguyễn Văn A'), ('Lê Thị B'), ('Trần Văn C');

INSERT INTO courses (course_name, teacher_id) VALUES 
('Lập trình Web', 1), 
('Cơ sở dữ liệu', 2), 
('Kỹ năng mềm', NULL);

INSERT INTO students (student_id, student_name, birth_year) VALUES 
('SV001', 'Nguyễn Huy Hoàng', 2005),
('SV002', 'Phan Thảo Vy', 2005),
('SV003', 'Lê Anh Tuấn', 2004);

INSERT INTO enrollments (student_id, course_id, score) VALUES 
('SV001', 1, 8.5),
('SV002', 1, 9.0),
('SV003', 1, 7.0);


SELECT c.course_name, t.teacher_name
FROM courses c
LEFT JOIN teachers t ON c.teacher_id = t.teacher_id;

SELECT * 
FROM students 
WHERE birth_year = 2005;

SELECT s.student_name, s.student_id, e.score
FROM students s
JOIN enrollments e ON s.student_id = e.student_id
JOIN courses c ON e.course_id = c.course_id
WHERE c.course_name = 'Lập trình Web'
ORDER BY e.score DESC;

SELECT s.student_name, c.course_name, t.teacher_name
FROM enrollments e
JOIN students s ON e.student_id = s.student_id
JOIN courses c ON e.course_id = c.course_id
LEFT JOIN teachers t ON c.teacher_id = t.teacher_id;