CREATE OR REPLACE VIEW "course_enrollments" AS
SELECT
    c."name" as "Course Name",
    p."name" as "Program Name",
    COUNT(e.studentid) as "Enrollments"
FROM
    "Courses" c
    LEFT JOIN "Programs" p ON c.programid = p.id
    LEFT JOIN "Enrollments" e ON c.id = e.courseid
GROUP BY p."name", c."name";