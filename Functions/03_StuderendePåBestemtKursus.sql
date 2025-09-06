CREATE FUNCTION get_students_on_course(integer)
    RETURNS TABLE(student_name varchar)
    RETURNS NULL ON NULL INPUT
    LANGUAGE SQL
AS '
    SELECT s."name"
    FROM "Courses" c
        LEFT JOIN "Enrollments" e ON c.id = e.courseid
        LEFT JOIN "Students" s ON e.studentid = s.id
    WHERE c.id = $1';