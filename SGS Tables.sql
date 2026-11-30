-- Student Grading System Tables 

DROP DATABASE IF EXISTS school;
CREATE DATABASE school;
USE school;

CREATE TABLE students (
	student_id INT UNIQUE AUTO_INCREMENT,
    first_name VARCHAR(30),
    last_name VARCHAR(30),
    date_of_birth DATE,
    student_email VARCHAR(100) UNIQUE,
    grade_level INT,
    enrollment_status ENUM('Active', 'Transferred'),
    PRIMARY KEY(student_id)
    );
    
CREATE TABLE teachers (
	teacher_id INT,
    first_name VARCHAR(15),
    last_name VARCHAR(15),
    teacher_email VARCHAR(40) NOT NULL UNIQUE,
    department VARCHAR(30),
    PRIMARY KEY(teacher_id)
	);
    
CREATE TABLE courses (
	course_id INT,
	course_name VARCHAR(30),
    course_code VARCHAR(8) NOT NULL UNIQUE,
    credits INT,
    department VARCHAR(30),
    PRIMARY KEY(course_id)
	);
    
CREATE TABLE classes (
	class_id INT,
    course_id INT,
    teacher_id INT,
    section INT,
    semester VARCHAR(10),
    academic_year INT,
    room VARCHAR(4),
    PRIMARY KEY(class_id),
    FOREIGN KEY(teacher_id) REFERENCES teachers(teacher_id) ON DELETE RESTRICT,
    FOREIGN KEY(course_id) REFERENCES courses(course_id) ON DELETE RESTRICT
	);
    
CREATE TABLE enrollment (
	enrollment_id INT UNIQUE,
    student_id INT,
    class_id INT,
    enrollment_date DATE,
    status VARCHAR(10),
    PRIMARY KEY(enrollment_id),
    FOREIGN KEY(student_id) REFERENCES students(student_id) ON DELETE RESTRICT,
    FOREIGN KEY(class_id) REFERENCES classes(class_id) ON DELETE RESTRICT
	);
    
CREATE TABLE assignments (
	assignment_id INT UNIQUE,
    class_id INT,
    assignment_name VARCHAR(15),
    assignment_type VARCHAR(15),
    due_date DATE,
    max_points INT,
    weight_percentage INT,
    PRIMARY KEY(assignment_id),
    FOREIGN KEY(class_id) REFERENCES classes(class_id) ON DELETE RESTRICT,
    CHECK (weight_percentage >= 0 AND weight_percentage <= 100),
    CHECK (max_points > 0)
	);

CREATE TABLE grades (
	grade_id INT,
    enrollment_id INT,
    assignment_id INT,
    points_earned DECIMAL(7,2) NULL,
	grade_status ENUM('Graded', 'Pending','Missing') NOT NULL DEFAULT 'Pending',
    grade_date DATE NULL,
    PRIMARY KEY(grade_id),
    FOREIGN KEY(enrollment_id) REFERENCES enrollment(enrollment_id) ON DELETE RESTRICT,
    FOREIGN KEY(assignment_id) REFERENCES assignments(assignment_id) ON DELETE RESTRICT,
    CHECK(points_earned >= 0)
	);    

    
    
    