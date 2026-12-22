CREATE DATABASE IF NOT EXISTS dibiedu_lms;

USE dibiedu_lms;

CREATE TABLE course_category (
    category_id INT UNSIGNED NOT NULL AUTO_INCREMENT,
    category_name VARCHAR(100) NOT NULL,
    description VARCHAR(255) NULL,
    PRIMARY KEY (category_id),
    UNIQUE KEY uq_course_category_name (category_name)
) ENGINE = InnoDB;

CREATE TABLE users (
    user_id INT UNSIGNED NOT NULL AUTO_INCREMENT,
    full_name VARCHAR(150) NOT NULL,
    email VARCHAR(255) NOT NULL,
    role ENUM('student', 'instructor', 'admin') NOT NULL DEFAULT 'student',
    registration_date DATE NOT NULL,
    PRIMARY KEY (user_id),
    UNIQUE KEY uq_users_email (email)
) ENGINE = InnoDB;

CREATE TABLE course (
    course_id INT UNSIGNED NOT NULL AUTO_INCREMENT,
    course_name VARCHAR(150) NOT NULL,
    description TEXT NULL,
    price DECIMAL(12,2) NOT NULL DEFAULT 0.00,
    quota INT UNSIGNED NOT NULL DEFAULT 0,
    category_id INT UNSIGNED NOT NULL,
    instructor_id INT UNSIGNED NOT NULL,
    created_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
    PRIMARY KEY (course_id),
    UNIQUE KEY uq_course_name (course_name),
    CONSTRAINT fk_course_category
        FOREIGN KEY (category_id) REFERENCES course_category(category_id)
        ON UPDATE CASCADE ON DELETE RESTRICT,
    CONSTRAINT fk_course_instructor
        FOREIGN KEY (instructor_id) REFERENCES users(user_id)
        ON UPDATE CASCADE ON DELETE RESTRICT,
    CONSTRAINT chk_course_price CHECK (price >= 0),
    CONSTRAINT chk_course_quota CHECK (quota >= 0)
) ENGINE = InnoDB;

-- course-category records
INSERT INTO course_category (category_name, description) VALUES
('Programming', 'Programming and software development'),
('Computer Science', 'Computer science fundamentals'),
('Web Development', 'Front-end and back-end web development'),
('Mobile Development', 'Android and iOS application development'),
('Data Science', 'Data analysis and machine learning'),
('Database', 'Database design and administration'),
('Artificial Intelligence', 'AI concepts and applications'),
('Cybersecurity', 'Information and network security'),
('Cloud Computing', 'Cloud platforms and infrastructure'),
('Software Engineering', 'Software design and development practices'),
('DevOps', 'Automation and software operations'),
('Computer Networks', 'Network architecture and protocols'),
('Algorithms', 'Data structures and algorithm design'),
('Operating Systems', 'System software and process management'),
('Programming Languages', 'Language concepts and implementations');

-- user records
INSERT INTO users (full_name, email, role, registration_date) VALUES
('Alya Putri', 'alya.putri@example.com', 'student', '2026-01-05'),
('Bima Saputra', 'bima.saputra@example.com', 'student', '2026-01-08'),
('Citra Lestari', 'citra.lestari@example.com', 'instructor', '2026-01-10'),
('Dimas Pratama', 'dimas.pratama@example.com', 'student', '2026-01-12'),
('Eka Wijaya', 'eka.wijaya@example.com', 'instructor', '2026-01-15'),
('Farah Hidayah', 'farah.hidayah@example.com', 'student', '2026-01-18'),
('Gilang Ramadhan', 'gilang.ramadhan@example.com', 'instructor', '2026-01-20'),
('Hana Salsabila', 'hana.salsabila@example.com', 'student', '2026-01-22'),
('Irfan Nugroho', 'irfan.nugroho@example.com', 'instructor', '2026-01-25'),
('Jihan Maharani', 'jihan.maharani@example.com', 'student', '2026-01-27'),
('Kevin Ananda', 'kevin.ananda@example.com', 'instructor', '2026-01-29'),
('Laras Ayu', 'laras.ayu@example.com', 'student', '2026-02-01'),
('Naufal Rizky', 'naufal.rizky@example.com', 'instructor', '2026-02-03'),
('Putri Amelia', 'putri.amelia@example.com', 'admin', '2026-02-05'),
('Raka Firmansyah', 'raka.firmansyah@example.com', 'student', '2026-02-08');

-- course records
INSERT INTO course
    (course_name, description, price, quota, category_id, instructor_id)
VALUES
('Python for Beginners', 'Introduction to Python', 75000.00, 25, 1, 3),
('Advanced JavaScript', 'Modern JavaScript and ES features', 185000.00, 18, 1, 5),
('Computer Science Fundamentals', 'Core concepts in computer science', 275000.00, 20, 2, 7),
('Responsive Web Development', 'Build responsive websites', 120000.00, 0, 3, 9),
('Android Development', 'Build Android applications with Kotlin', 95000.00, 30, 4, 11),
('Data Visualization', 'Create clear reports with visualizations', 160000.00, 22, 5, 13),
('MySQL Database Administration', 'MySQL design, backup, and optimization', 65000.00, 40, 6, 3),
('Artificial Intelligence Fundamentals', 'Core concepts and applications of AI', 550000.00, 12, 7, 5),
('Ethical Hacking', 'Introduction to penetration testing', 600000.00, 15, 8, 7),
('AWS Cloud Practitioner', 'AWS cloud concepts and services', 220000.00, 16, 9, 9),
('Software Architecture', 'Design reliable software systems', 195000.00, 0, 10, 11),
('DevOps Fundamentals', 'Automation and continuous delivery', 350000.00, 24, 11, 13),
('Computer Networking', 'Network architecture and protocols', 50000.00, 35, 12, 3),
('Data Structures and Algorithms', 'Analyze and implement algorithms', 45000.00, 50, 13, 5),
('Operating Systems', 'Processes, memory, and file systems', 230000.00, 28, 14, 7),
('Programming Language Concepts', 'Explore language design and implementation', 320000.00, 20, 15, 9),
('Python for Data Analysis', 'Analyze data with Python libraries', 145000.00, 25, 1, 3),
('Java Programming Essentials', 'Build applications with core Java', 175000.00, 20, 1, 5);


-- Indexes for filtering
CREATE INDEX idx_course_price ON course(price);
CREATE INDEX idx_course_quota ON course(quota);

-- SQL Fundamentals
SELECT * FROM course;

SELECT course_name, price FROM course;

SELECT * FROM course
WHERE price BETWEEN 50000 AND 200000;

SELECT * FROM course
WHERE quota = 0 OR price > 500000;

SELECT * FROM course
ORDER BY price DESC
LIMIT 5;

-- Aggregate and conditional logic
SELECT COUNT(*) AS total_users FROM users;

SELECT COUNT(*) AS total_courses FROM course;

SELECT c.category_id,
       c.category_name,
       COUNT(co.course_id) AS total_courses
FROM course_category AS c
LEFT JOIN course AS co ON co.category_id = c.category_id
GROUP BY c.category_id, c.category_name
ORDER BY c.category_id;

SELECT c.category_id,
       c.category_name,
       ROUND(AVG(co.price), 2) AS average_price
FROM course_category AS c
LEFT JOIN course AS co ON co.category_id = c.category_id
GROUP BY c.category_id, c.category_name
ORDER BY c.category_id;

SELECT c.category_id,
       c.category_name,
       COUNT(co.course_id) AS total_courses
FROM course_category AS c
INNER JOIN course AS co ON co.category_id = c.category_id
GROUP BY c.category_id, c.category_name
HAVING COUNT(co.course_id) > 3;

-- Join statements
SELECT co.course_id,
       co.course_name,
       ca.category_name
FROM course AS co
INNER JOIN course_category AS ca ON ca.category_id = co.category_id;

SELECT ca.category_id,
       ca.category_name,
       co.course_id,
       co.course_name
FROM course_category AS ca
LEFT JOIN course AS co ON co.category_id = ca.category_id
ORDER BY ca.category_id, co.course_id;

SELECT u.user_id,
       u.full_name,
       u.role
FROM users AS u
LEFT JOIN course AS co ON co.instructor_id = u.user_id
GROUP BY u.user_id, u.full_name, u.role
ORDER BY u.user_id;

SELECT co.course_id,
       co.course_name,
       u.full_name AS instructor_name
FROM course AS co
INNER JOIN users AS u ON u.user_id = co.instructor_id;

SELECT u.user_id,
       u.full_name AS instructor_name,
       COUNT(co.course_id) AS total_courses
FROM users AS u
LEFT JOIN course AS co ON co.instructor_id = u.user_id
WHERE u.role = 'instructor'
GROUP BY u.user_id, u.full_name
ORDER BY total_courses DESC, u.full_name;




