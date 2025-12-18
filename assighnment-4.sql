/* ===============================
  -- Part 1: Database Creation
   =============================== */
CREATE DATABASE university_db;

/* ===============================
   Part 2: Table Creation
   =============================== */

-- departments
CREATE TABLE departments (
    dept_id INT AUTO_INCREMENT PRIMARY KEY,
    dept_name VARCHAR(50) NOT NULL
);

-- courses
CREATE TABLE courses (
    course_id INT AUTO_INCREMENT PRIMARY KEY,
    course_name VARCHAR(50) NOT NULL,
    credits INT NOT NULL DEFAULT 3,
    dept_id INT,
    FOREIGN KEY (dept_id) REFERENCES departments(dept_id)
        ON DELETE CASCADE
);

-- students
CREATE TABLE students (
    student_id INT AUTO_INCREMENT PRIMARY KEY,
    student_name VARCHAR(50) NOT NULL
);

-- enrollments (M:N)
CREATE TABLE enrollments (
    enrollment_id INT AUTO_INCREMENT PRIMARY KEY,
    student_id INT,
    course_id INT,
    FOREIGN KEY (student_id) REFERENCES students(student_id)
        ON DELETE CASCADE,
    FOREIGN KEY (course_id) REFERENCES courses(course_id)
        ON DELETE CASCADE
);

-- health_records (1:N)
CREATE TABLE health_records (
    record_id INT AUTO_INCREMENT PRIMARY KEY,
    student_id INT,
    blood_group VARCHAR(5),
    FOREIGN KEY (student_id) REFERENCES students(student_id)
        ON DELETE CASCADE
);

/* ===============================
   Part 3: Data Insertion
   =============================== */

-- departments data
INSERT INTO departments (dept_name) VALUES
('computer science'),
('mathematics'),
('physics');

-- courses data
INSERT INTO courses (course_name, credits, dept_id) VALUES
('database systems', 4, 1),
('algorithms', 3, 1),
('calculus', 4, 2),
('quantum mechanics', 5, 3);

-- students data
INSERT INTO students (student_name) VALUES
('alice'),
('bob'),
('charlie'),
('samy'),
('eva');

-- enrollments data
INSERT INTO enrollments (student_id, course_id) VALUES
(1, 1),
(1, 2),
(2, 1),
(3, 2),
(3, 3),
(4, 3),
(4, 4);

-- health records data
INSERT INTO health_records (student_id, blood_group) VALUES
(1, 'A+'),
(2, 'B+'),
(3, 'O-'),
(4, 'AB+'),
(5, 'A-');

/* ===============================
   Part 4: Joins
   =============================== */

-- INNER JOIN: student name + blood group
SELECT s.student_name, h.blood_group
FROM students s
INNER JOIN health_records h
ON s.student_id = h.student_id;

-- INNER JOIN: students with courses and blood group
SELECT s.student_name, h.blood_group, c.course_name
FROM students s
INNER JOIN health_records h ON s.student_id = h.student_id
INNER JOIN enrollments e ON s.student_id = e.student_id
INNER JOIN courses c ON e.course_id = c.course_id;

-- LEFT JOIN: all students (even without courses)
SELECT s.student_name, c.course_name
FROM students s
LEFT JOIN enrollments e ON s.student_id = e.student_id
LEFT JOIN courses c ON e.course_id = c.course_id;

-- RIGHT JOIN: all courses (even without students)
SELECT c.course_name, s.student_name
FROM students s
RIGHT JOIN enrollments e ON s.student_id = e.student_id
RIGHT JOIN courses c ON e.course_id = c.course_id;

/* ===============================
   Part 5: Aggregate Functions
   =============================== */

-- total students
SELECT COUNT(*) AS total_students FROM students;

-- average credits
SELECT AVG(credits) AS avg_credits FROM courses;

-- highest credit
SELECT MAX(credits) AS highest_credit FROM courses;

-- lowest credit
SELECT MIN(credits) AS lowest_credit FROM courses;

-- students with A+ blood group
SELECT COUNT(*) AS A_plus_students
FROM health_records
WHERE blood_group = 'A+' ;