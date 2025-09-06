CREATE OR REPLACE VIEW student_overview AS
SELECT s."name" AS studentName, p."name" as ProgramName, p."level"
FROM "Students" s
JOIN "Programs" p ON p.id = s.Programid;