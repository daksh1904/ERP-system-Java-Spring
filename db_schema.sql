-- 1. AUTH DB
CREATE DATABASE IF NOT EXISTS auth_db;
USE auth_db;

CREATE TABLE users_auth (
    user_id INT AUTO_INCREMENT PRIMARY KEY,
    username VARCHAR(50) UNIQUE NOT NULL,
    role ENUM('STUDENT', 'INSTRUCTOR', 'ADMIN') NOT NULL,
    password_hash VARCHAR(255) NOT NULL,
    status VARCHAR(20) DEFAULT 'ACTIVE',
    last_login DATETIME
);

-- 2. ERP DB
CREATE DATABASE IF NOT EXISTS erp_db;
USE erp_db;

CREATE TABLE students (
    user_id INT PRIMARY KEY,
    roll_no VARCHAR(20) UNIQUE,
    program VARCHAR(50),
    year INT
);

CREATE TABLE instructors (
    user_id INT PRIMARY KEY,
    department VARCHAR(50)
);

CREATE TABLE courses (
    code VARCHAR(10) PRIMARY KEY,
    title VARCHAR(100),
    credits INT
);

CREATE TABLE sections (
    section_id INT AUTO_INCREMENT PRIMARY KEY,
    course_code VARCHAR(10),
    instructor_id INT,
    room VARCHAR(20),
    capacity INT,
    day_time VARCHAR(50),
    FOREIGN KEY (course_code) REFERENCES courses(code),
    FOREIGN KEY (instructor_id) REFERENCES instructors(user_id)
);

CREATE TABLE enrollments (
    enrollment_id INT AUTO_INCREMENT PRIMARY KEY,
    student_id INT,
    section_id INT,
    grade DECIMAL(5,2),
    FOREIGN KEY (student_id) REFERENCES students(user_id),
    FOREIGN KEY (section_id) REFERENCES sections(section_id)
);

-- Default Admin (Password: admin123)
INSERT INTO auth_db.users_auth (username, role, password_hash) 
VALUES ('admin', 'ADMIN', '$2a$10$wS9/.wHw.w/wS9/.wHw.w/wS9/.wHw.w/wS9/.wHw.w/wS9/.wHw.w/');