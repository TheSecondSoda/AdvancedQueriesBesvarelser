CREATE FUNCTION get_student_count() RETURNS integer
AS 'SELECT COUNT(id) FROM "Students"'
    LANGUAGE sql;