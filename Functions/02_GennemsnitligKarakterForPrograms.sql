CREATE FUNCTION get_avg_grade(integer) RETURNS integer
AS 'SELECT AVG(grade) as "Grade Average" FROM "Exams" WHERE programId = $1'
    LANGUAGE SQL
    RETURNS NULL ON NULL INPUT;