-- Student Grading System Queries 

-- 1. Display all students.
SELECT *
FROM students;

-- 2. Display students' first names, last names, and email addresses.
SELECT 
	first_name,
    last_name,
    student_email
FROM students;

-- 3. Display all active students.
SELECT *
FROM students 
WHERE enrollment_status = 'Active';

-- 4. Display students in grade level 12.
SELECT *
FROM students 
WHERE grade_level = 12;

-- 5. Display all courses with 1 or more credits.
SELECT *
FROM courses 
WHERE credits >= 1;

-- 6. Display students alphabetically by last name.
SELECT *
FROM students 
order by last_name;

-- 7. Display assignments with a maximum score of at least 100 points.
SELECT *
FROM assignments 
WHERE max_points >= 100;

-- 8. Display all assignments due after September 30, 2026.
SELECT *
FROM assignments 
WHERE due_date > '2026-09-30';

-- 9. Display all students whose first name starts with A.
SELECT *
FROM students 
WHERE first_name LIKE 'A%';

-- 10. Display all enrollments that are currently enrolled.
SELECT *
FROM enrollment 
WHERE status = 'Enrolled';

-- 11. Display each student's full name and the class they are enrolled in.
SELECT 
	s.first_name,
    s.last_name,
    e.class_id,
    c.section
FROM students s
JOIN enrollment e
	ON s.student_id = e.student_id
JOIN classes c
	ON c.class_id = e.class_id
ORDER BY last_name;

-- 12. Display course names alongside their teachers.
SELECT 
	co.course_id,
    co.course_name,
    t.first_name,
    t.last_name
FROM classes c  
JOIN teachers t
	ON c.teacher_id = t.teacher_id
JOIN courses co
	ON c.course_id = co.course_id;
    
-- 13. Display all assignments with their corresponding course names.
SELECT 
	a.assignment_name,
    a.assignment_type,
    co.course_name,
    a.due_date
FROM assignments a
JOIN classes c
	ON a.class_id = c.class_id
JOIN courses co 
	ON c.course_id = co.course_id;
    
-- 14. Display student names, assignment names, and grades.
SELECT 
	s.first_name,
    s.last_name,
    a.assignment_name,
    a.assignment_type,
    g.grade_status,
    g.points_earned
FROM assignments a
JOIN grades g 
	ON a.assignment_id = g.assignment_id
JOIN enrollment e
	ON e.enrollment_id = g.enrollment_id
JOIN students s
	ON s.student_id = e.student_id;

-- 15. Display students with their courses and teachers.
SELECT 
	s.first_name AS student_first_name,
    s.last_name AS student_last_name,
	co.course_id,
    co.course_name,
    t.first_name AS teacher_first_name,
	t.last_name AS teacher_last_name
FROM students s
JOIN enrollment e
	ON s.student_id = e.student_id
JOIN classes c
	ON e.class_id = c.class_id
JOIN teachers t
	ON c.teacher_id = t.teacher_id
JOIN courses co 
	ON c.course_id = co.course_id;

-- 16. Count the total number of students.
SELECT COUNT(*) AS total_students
FROM students;

-- 17. Count how many students are enrolled in each class.
SELECT class_id, COUNT(student_id) AS total_students
FROM enrollment
WHERE status = 'Enrolled'
GROUP BY class_id;

-- 18. Calculate the average points earned for each assignment.
SELECT
    assignment_id,
    AVG(points_earned) AS average_points
FROM grades
WHERE grade_status = 'Graded'
GROUP BY assignment_id;

-- 19. Display the highest grade earned for each assignment. 
SELECT assignment_id, MAX(points_earned) AS highest_grade 
FROM grades 
WHERE grade_status = 'Graded'
GROUP BY assignment_id;

-- 20. Calculate each student's overall average percentage across graded assignments.
SELECT
    s.student_id,
    s.first_name,
    s.last_name,
    ROUND(
        SUM(g.points_earned) /
        NULLIF(SUM(a.max_points), 0) * 100,
        2) AS average_percentage
FROM students s 
JOIN enrollment e 
    ON s.student_id = e.student_id
JOIN grades g
    ON e.enrollment_id = g.enrollment_id
JOIN assignments a
    ON g.assignment_id = a.assignment_id
WHERE g.grade_status = 'Graded'
GROUP BY
    s.student_id,
    s.first_name,
    s.last_name;



