
-- ==========================================
-- BE07: SCHOOL MANAGEMENT SYSTEM
-- ==========================================

CREATE DATABASE IF NOT EXISTS school_management;

USE school_management;


-- ==========================================
-- 1. STUDENTS TABLE
-- ==========================================

CREATE TABLE students (
    student_id INT AUTO_INCREMENT PRIMARY KEY,
    first_name VARCHAR(50) NOT NULL,
    last_name VARCHAR(50) NOT NULL,
    email VARCHAR(100) NOT NULL UNIQUE,
    phone VARCHAR(20) UNIQUE,
    date_of_birth DATE,
    gender VARCHAR(20),
    address TEXT,
    admission_date DATE NOT NULL,
    created_at DATETIME DEFAULT CURRENT_TIMESTAMP
);


-- ==========================================
-- 2. TEACHERS TABLE
-- ==========================================

CREATE TABLE teachers (
    teacher_id INT AUTO_INCREMENT PRIMARY KEY,
    first_name VARCHAR(50) NOT NULL,
    last_name VARCHAR(50) NOT NULL,
    email VARCHAR(100) NOT NULL UNIQUE,
    phone VARCHAR(20) UNIQUE,
    specialization VARCHAR(100),
    hire_date DATE NOT NULL,
    created_at DATETIME DEFAULT CURRENT_TIMESTAMP
);


-- ==========================================
-- 3. COURSES TABLE
-- ==========================================

CREATE TABLE courses (
    course_id INT AUTO_INCREMENT PRIMARY KEY,
    course_name VARCHAR(100) NOT NULL,
    course_code VARCHAR(20) NOT NULL UNIQUE,
    description TEXT,
    credits INT NOT NULL DEFAULT 3,
    created_at DATETIME DEFAULT CURRENT_TIMESTAMP
);


-- ==========================================
-- 4. CLASSES TABLE
-- ==========================================

CREATE TABLE classes (
    class_id INT AUTO_INCREMENT PRIMARY KEY,
    class_name VARCHAR(100) NOT NULL,
    course_id INT NOT NULL,
    teacher_id INT NOT NULL,
    start_date DATE NOT NULL,
    end_date DATE,
    schedule VARCHAR(100),
    capacity INT NOT NULL DEFAULT 30,
    is_active BOOLEAN NOT NULL DEFAULT TRUE,

    FOREIGN KEY (course_id)
        REFERENCES courses(course_id),

    FOREIGN KEY (teacher_id)
        REFERENCES teachers(teacher_id),

    CHECK (capacity > 0),
    CHECK (end_date IS NULL OR end_date >= start_date)
);


-- ==========================================
-- 5. ENROLLMENTS TABLE
-- ==========================================

CREATE TABLE enrollments (
    enrollment_id INT AUTO_INCREMENT PRIMARY KEY,
    student_id INT NOT NULL,
    class_id INT NOT NULL,
    enrollment_date DATE NOT NULL,
    status VARCHAR(20) NOT NULL DEFAULT 'active',

    FOREIGN KEY (student_id)
        REFERENCES students(student_id),

    FOREIGN KEY (class_id)
        REFERENCES classes(class_id),

    UNIQUE (student_id, class_id)
);


-- ==========================================
-- 6. STUDENT ATTENDANCE TABLE
-- ==========================================

CREATE TABLE student_attendance (
    attendance_id INT AUTO_INCREMENT PRIMARY KEY,
    enrollment_id INT NOT NULL,
    attendance_date DATE NOT NULL,
    status VARCHAR(20) NOT NULL DEFAULT 'present',
    remarks TEXT,

    FOREIGN KEY (enrollment_id)
        REFERENCES enrollments(enrollment_id),

    UNIQUE (enrollment_id, attendance_date)
);


-- ==========================================
-- INDEXES
-- ==========================================

CREATE INDEX idx_students_name
ON students(last_name, first_name);

CREATE INDEX idx_classes_course
ON classes(course_id);

CREATE INDEX idx_classes_teacher
ON classes(teacher_id);

CREATE INDEX idx_enrollments_student
ON enrollments(student_id);

CREATE INDEX idx_enrollments_class
ON enrollments(class_id);

CREATE INDEX idx_attendance_date
ON student_attendance(attendance_date);


-- ==========================================
-- SAMPLE STUDENTS
-- ==========================================

INSERT INTO students
(first_name, last_name, email, phone, date_of_birth,
 gender, address, admission_date)
VALUES
('Ali', 'Khan', 'ali@example.com', '03001234567',
 '2005-04-12', 'Male', 'Lahore', '2026-01-10'),

('Sara', 'Ahmed', 'sara@example.com', '03007654321',
 '2004-08-20', 'Female', 'Lahore', '2026-01-12'),

('Usman', 'Malik', 'usman@example.com', '03001112223',
 '2005-02-15', 'Male', 'Islamabad', '2026-01-15');


-- ==========================================
-- SAMPLE TEACHERS
-- ==========================================

INSERT INTO teachers
(first_name, last_name, email, phone,
 specialization, hire_date)
VALUES
('Ahmed', 'Raza', 'ahmed@example.com',
 '03111234567', 'Web Development', '2024-01-10'),

('Fatima', 'Noor', 'fatima@example.com',
 '03117654321', 'Database Systems', '2023-05-15');


-- ==========================================
-- SAMPLE COURSES
-- ==========================================

INSERT INTO courses
(course_name, course_code, description, credits)
VALUES
('PHP Development', 'PHP101',
 'Introduction to PHP backend development', 3),

('MySQL Database', 'DB101',
 'Database design and SQL fundamentals', 4);


-- ==========================================
-- SAMPLE CLASSES
-- ==========================================

INSERT INTO classes
(class_name, course_id, teacher_id,
 start_date, end_date, schedule, capacity)
VALUES
('PHP Morning Batch', 1, 1,
 '2026-12-01', '2027-03-01',
 'Monday and Wednesday 9 AM', 30),

('MySQL Evening Batch', 2, 2,
 '2026-12-01', '2027-03-01',
 'Tuesday and Thursday 5 PM', 25);


-- ==========================================
-- SAMPLE ENROLLMENTS
-- ==========================================

INSERT INTO enrollments
(student_id, class_id, enrollment_date, status)
VALUES
(1, 1, '2026-12-01', 'active'),
(2, 1, '2026-12-01', 'active'),
(3, 2, '2026-12-02', 'active'),
(1, 2, '2026-12-02', 'active');


-- ==========================================
-- SAMPLE ATTENDANCE
-- ==========================================

INSERT INTO student_attendance
(enrollment_id, attendance_date, status, remarks)
VALUES
(1, '2026-12-02', 'present', 'On time'),
(2, '2026-12-02', 'absent', 'Not present'),
(3, '2026-12-02', 'present', 'On time'),
(4, '2026-12-02', 'late', 'Arrived late');
