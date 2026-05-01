CREATE DATABASE edu_pro;
USE edu_pro;

-- Bảng giảng viên
CREATE TABLE teachers (
    id INT PRIMARY KEY,
    full_name VARCHAR(100),
    salary DECIMAL(10,2)
);

-- Bảng khóa học
CREATE TABLE courses (
    id INT PRIMARY KEY,
    course_name VARCHAR(100),
    teacher_id INT,
    credits INT,
    tuition_fee DECIMAL(10,2),
    FOREIGN KEY (teacher_id) REFERENCES teachers(id)
);

-- Bảng sinh viên
CREATE TABLE students (
    id INT PRIMARY KEY,
    full_name VARCHAR(100),
    date_of_birth DATE
);

-- Bảng điểm
CREATE TABLE grades (
    id INT PRIMARY KEY,
    student_id INT,
    course_id INT,
    score DECIMAL(4,2),
    FOREIGN KEY (student_id) REFERENCES students(id),
    FOREIGN KEY (course_id) REFERENCES courses(id)
);