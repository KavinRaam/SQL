
-- ==================================================
-- STUDENT MANAGEMENT DATABASE - SUBQUERY PRACTICE
-- ==================================================

-- 1. CREATE DATABASE
CREATE DATABASE IF NOT EXISTS subquery_practice;
USE subquery_practice;


-- 2. CREATE TABLES

CREATE TABLE students (
    studentid INT PRIMARY KEY,
    firstname VARCHAR(50),
    gender VARCHAR(10),
    age INT
);

CREATE TABLE courses (
    courseid INT PRIMARY KEY,
    coursename VARCHAR(50),
    credits INT
);

CREATE TABLE enrollment (
    enrollmentid INT PRIMARY KEY,
    studentid INT,
    courseid INT,
    enrollmentdate DATE,

    FOREIGN KEY (studentid) REFERENCES students(studentid),
    FOREIGN KEY (courseid) REFERENCES courses(courseid)
);


-- 3. INSERT SAMPLE DATA

INSERT INTO students VALUES
(1, 'Arun', 'Male', 22),
(2, 'Priya', 'Female', 21),
(3, 'Rahul', 'Male', 23),
(4, 'Divya', 'Female', 22),
(5, 'Kavin', 'Male', 24);

INSERT INTO courses VALUES
(101, 'SQL', 4),
(102, 'Python', 3),
(103, 'Networking', 5),
(104, 'Cloud Computing', 2);

INSERT INTO enrollment VALUES
(1, 1, 101, '2026-01-10'),
(2, 1, 102, '2026-01-12'),
(3, 2, 101, '2026-01-15'),
(4, 3, 103, '2026-02-01'),
(5, 4, 102, '2026-02-03');


-- ==================================================
-- 4. SINGLE-ROW SUBQUERY
-- Find courses with credits above average credits
-- ==================================================

SELECT *
FROM courses
WHERE credits > (
    SELECT AVG(credits)
    FROM courses
);


-- ==================================================
-- 5. MULTI-ROW SUBQUERY
-- Find courses taken by Arun or Priya
-- ==================================================

SELECT *
FROM courses
WHERE courseid IN (
    SELECT courseid
    FROM enrollment
    WHERE studentid IN (1, 2)
);


-- ==================================================
-- 6. MULTI-COLUMN SUBQUERY
-- Find enrollment records for Python
-- ==================================================

SELECT *
FROM enrollment
WHERE (studentid, courseid) IN (
    SELECT studentid, courseid
    FROM enrollment
    WHERE courseid = 102
);


-- ==================================================
-- 7. CORRELATED SUBQUERY
-- Find students enrolled in more than one course
-- ==================================================

SELECT *
FROM students AS s
WHERE (
    SELECT COUNT(*)
    FROM enrollment AS e
    WHERE e.studentid = s.studentid
) > 1;


-- ==================================================
-- 8. SUBQUERY IN WHERE
-- Find students who have enrolled in courses
-- ==================================================

SELECT *
FROM students
WHERE studentid IN (
    SELECT studentid
    FROM enrollment
);


-- ==================================================
-- 9. SUBQUERY IN SELECT
-- Display each student's enrollment count
-- ==================================================

SELECT
    firstname,
    (
        SELECT COUNT(*)
        FROM enrollment
        WHERE enrollment.studentid = students.studentid
    ) AS total_enrollments
FROM students;


-- ==================================================
-- 10. SUBQUERY IN FROM
-- Find students with more than one enrollment
-- ==================================================

SELECT *
FROM (
    SELECT
        studentid,
        COUNT(*) AS total_enrollments
    FROM enrollment
    GROUP BY studentid
) AS enrollment_summary
WHERE total_enrollments > 1;


-- ==================================================
-- 11. EXISTS SUBQUERY
-- Find students who have enrolled in a course
-- ==================================================

SELECT *
FROM students AS s
WHERE EXISTS (
    SELECT 1
    FROM enrollment AS e
    WHERE e.studentid = s.studentid
);


-- ==================================================
-- 12. NOT EXISTS SUBQUERY
-- Find students who have not enrolled in any course
-- ==================================================

SELECT *
FROM students AS s
WHERE NOT EXISTS (
    SELECT 1
    FROM enrollment AS e
    WHERE e.studentid = s.studentid
);
