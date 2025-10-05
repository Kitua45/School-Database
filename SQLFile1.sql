-- 1. Create Database
CREATE DATABASE SchoolDB;
USE SchoolDB;

-------------------------------------------------
-- 2. Students Table (PRIMARY KEY, NOT NULL, UNIQUE, CHECK)
-------------------------------------------------
CREATE TABLE Students (
    student_id INT PRIMARY KEY,             -- PRIMARY KEY
    first_name VARCHAR(50) NOT NULL,        -- NOT NULL
    last_name VARCHAR(50) NOT NULL,
    email VARCHAR(100) UNIQUE,              -- UNIQUE
    age INT CHECK (age >= 18),              -- CHECK
    gender CHAR(1) DEFAULT 'M'              -- DEFAULT value if none provided
);

-------------------------------------------------
-- 3. Courses Table (PRIMARY KEY)
-------------------------------------------------
CREATE TABLE Courses (
    course_id INT PRIMARY KEY,
    course_name VARCHAR(100) NOT NULL UNIQUE  -- UNIQUE course names
);

-------------------------------------------------
-- 4. Enrollments Table (PRIMARY KEY + FOREIGN KEY)
-------------------------------------------------
CREATE TABLE Enrollments (
    enrollment_id INT PRIMARY KEY,
    student_id INT NOT NULL,
    course_id INT NOT NULL,
    FOREIGN KEY (student_id) REFERENCES Students(student_id),
    FOREIGN KEY (course_id) REFERENCES Courses(course_id)
);
CREATE TABLE Enrollments (
    enrollment_id INT PRIMARY KEY,
    student_id INT NOT NULL,
    course_id INT NOT NULL,
    FOREIGN KEY (student_id) REFERENCES Students(student_id),
    FOREIGN KEY (course_id) REFERENCES Courses(course_id)
);

-------------------------------------------------
-- 5. Teachers Table (PRIMARY KEY + NOT NULL)
-------------------------------------------------
CREATE TABLE Teachers (
    teacher_id INT PRIMARY KEY,
    teacher_name VARCHAR(100) NOT NULL,
    subject VARCHAR(100) NOT NULL
);




