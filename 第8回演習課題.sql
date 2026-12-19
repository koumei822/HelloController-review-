USE practice_db;
SHOW TABLES;

DESCRIBE students;

CREATE TABLE students (
    id INT AUTO_INCREMENT PRIMARY KEY,
    name VARCHAR(100),
    furigana VARCHAR(100),
    nickname VARCHAR(100),
    email VARCHAR(255),
    region VARCHAR(100),
    age INT,
    gender VARCHAR(50)
);

CREATE TABLE students_courses (
    id INT AUTO_INCREMENT PRIMARY KEY,
    student_id INT,
    course_name VARCHAR(100),
    start_date DATE,
    end_date DATE,
    FOREIGN KEY (student_id)
        REFERENCES students(id)
);
DESCRIBE students_courses;
INSERT INTO students (name,age) VALUES ('田中次郎', 22);
SELECT * FROM students;

SHOW TABLES;

DESCRIBE students_courses;
INSERT INTO students (name, furigana, nickname, email, region, age, gender)
VALUES
('田中次郎', 'たなかじろう', 'じろう', 'jiro@example.com', '奈良県', 22, '男性');

SELECT * FROM students;
INSERT INTO students_courses
(student_id, course_name, start_date, end_date)
VALUES
(1, 'Java', '2026-12-19', '2027-03-19');
SELECT * FROM students_courses;