CREATE DATABASE IF NOT EXISTS course_platform;
USE course_platform;

CREATE TABLE Courses (
    id INT AUTO_INCREMENT PRIMARY KEY,
    title VARCHAR(255)
);

CREATE TABLE Enrollments (
    enrollment_id INT AUTO_INCREMENT PRIMARY KEY,
    course_id INT NULL
);

INSERT INTO Courses(title)
VALUES
('Java'),
('Python'),
('NodeJS'),
('ReactJS');

INSERT INTO Enrollments(course_id)
VALUES
(1),
(2),
(NULL);

SELECT *
FROM Courses
WHERE id NOT IN (
    SELECT course_id
    FROM Enrollments
    WHERE course_id IS NOT NULL
);

SELECT *
FROM Courses c
WHERE NOT EXISTS (
    SELECT 1
    FROM Enrollments e
    WHERE e.course_id = c.id
);