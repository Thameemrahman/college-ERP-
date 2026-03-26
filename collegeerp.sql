CREATE DATABASE college_erp;
USE college_erp;
CREATE TABLE students (
    student_id INT PRIMARY KEY,
    student_name VARCHAR(50),
    department VARCHAR(30),
    year INT,
    semester INT
);

INSERT INTO students VALUES
(101, 'Arun', 'CSE', 2, 4),
(102, 'Divya', 'IT', 3, 6),
(103, 'Suresh', 'ECE', 1, 2),
(104, 'Priya', 'AIML', 4, 8),
(105, 'Karthik', 'CSE', 3, 6);

CREATE TABLE faculty (
    faculty_id INT PRIMARY KEY,
    faculty_name VARCHAR(50),
    department VARCHAR(30),
    designation VARCHAR(30),
    experience INT
);

INSERT INTO faculty VALUES
(1, 'Dr. Raman', 'CSE', 'Professor', 15),
(2, 'Ms. Anitha', 'IT', 'Asst Professor', 8),
(3, 'Mr. Kumar', 'ECE', 'Lecturer', 5),
(4, 'Dr. Meena', 'AIML', 'Professor', 12),
(5, 'Mr. Siva', 'CSE', 'Asst Professor', 6);

CREATE TABLE courses (
    course_id INT PRIMARY KEY,
    course_name VARCHAR(50),
    department VARCHAR(30),
    semester INT,
    credits INT
);

INSERT INTO courses VALUES
(201, 'DBMS', 'CSE', 4, 4),
(202, 'OS', 'CSE', 4, 3),
(203, 'CN', 'IT', 6, 3),
(204, 'ML', 'AIML', 8, 4),
(205, 'VLSI', 'ECE', 6, 3);

CREATE TABLE attendance (
    attendance_id INT PRIMARY KEY,
    student_id INT,
    course_id INT,
    total_classes INT,
    attended_classes INT
);

INSERT INTO attendance VALUES
(1, 101, 201, 50, 45),
(2, 102, 203, 48, 40),
(3, 103, 205, 46, 38),
(4, 104, 204, 50, 48),
(5, 105, 202, 49, 44);

CREATE TABLE marks (
    mark_id INT PRIMARY KEY,
    student_id INT,
    course_id INT,
    internal INT,
    external INT
);

INSERT INTO marks VALUES
(1, 101, 201, 40, 55),
(2, 102, 203, 38, 50),
(3, 103, 205, 35, 48),
(4, 104, 204, 45, 58),
(5, 105, 202, 42, 54);

CREATE TABLE fees (
    fee_id INT PRIMARY KEY,
    student_id INT,
    total_fee INT,
    paid_fee INT,
    due_fee INT
);

INSERT INTO fees VALUES
(1, 101, 80000, 60000, 20000),
(2, 102, 85000, 85000, 0),
(3, 103, 78000, 50000, 28000),
(4, 104, 90000, 90000, 0),
(5, 105, 82000, 70000, 12000);

CREATE TABLE exams (
    exam_id INT PRIMARY KEY,
    exam_name VARCHAR(30),
    semester INT,
    exam_type VARCHAR(20),
    exam_date DATE
);

INSERT INTO exams VALUES
(1, 'Midterm', 4, 'Internal', '2026-03-10'),
(2, 'End Sem', 4, 'External', '2026-04-20'),
(3, 'Midterm', 6, 'Internal', '2026-03-15'),
(4, 'End Sem', 8, 'External', '2026-04-25'),
(5, 'Model Exam', 6, 'Internal', '2026-03-28');

CREATE TABLE library (
    book_id INT PRIMARY KEY,
    book_name VARCHAR(50),
    author VARCHAR(50),
    student_id INT,
    issue_date DATE
);

INSERT INTO library VALUES
(1, 'DBMS Concepts', 'Korth', 101, '2026-02-10'),
(2, 'OS Internals', 'Tanenbaum', 102, '2026-02-12'),
(3, 'Digital Circuits', 'Morris Mano', 103, '2026-02-15'),
(4, 'Machine Learning', 'Tom Mitchell', 104, '2026-02-18'),
(5, 'Computer Networks', 'Forouzan', 105, '2026-02-20');

CREATE TABLE hostel (
    hostel_id INT PRIMARY KEY,
    student_id INT,
    room_no INT,
    hostel_name VARCHAR(30),
    fees INT
);

INSERT INTO hostel VALUES
(1, 101, 201, 'Boys Hostel', 30000),
(2, 102, 301, 'Girls Hostel', 32000),
(3, 103, 202, 'Boys Hostel', 30000),
(4, 104, 302, 'Girls Hostel', 32000),
(5, 105, 203, 'Boys Hostel', 30000);

CREATE TABLE placement (
    placement_id INT PRIMARY KEY,
    student_id INT,
    company_name VARCHAR(50),
    package DECIMAL(4,2),
    status VARCHAR(20)
);

INSERT INTO placement VALUES
(1, 101, 'TCS', 4.5, 'Placed'),
(2, 102, 'Infosys', 5.0, 'Placed'),
(3, 103, 'Wipro', 3.8, 'Placed'),
(4, 104, 'Google', 18.0, 'Placed'),
(5, 105, 'Accenture', 4.2, 'Placed');

select * from students
select student_name,department from students
select * from faculty
select * from courses where department ="CSE";
select * from students where semester ="6";
select * from library ;
select * from hostel;
select * from exams where semester="4";
select  company_name from placement;
select* from fees;
select* from attendance;
select student_id, internal, external from marks;
select * from faculty where experience < 5;
select * from courses where credits > 3;