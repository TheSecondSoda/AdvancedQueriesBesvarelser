CREATE OR REPLACE VIEW failed_exams AS
SELECT s."name", e."grade"
FROM "Students" s
JOIN "Exams" e ON e.studentId = s.id
WHERE e."grade" < 02;