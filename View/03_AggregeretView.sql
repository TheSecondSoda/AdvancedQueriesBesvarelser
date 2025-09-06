CREATE OR REPLACE VIEW program_avg_grades AS
SELECT p."name" AS programName, (SELECT AVG(e."grade") FROM "Exams" e WHERE e."programid" = p."id") AS averageGrade
FROM "Programs" p;

-- Alternativ med GROUP BY:

/*
CREATE VIEW program_avg_grades AS
SELECT 
    p.name AS program_name,
    AVG(e.grade) AS average_grade
FROM "Programs" p
INNER JOIN "Exams" e ON p.id = e.programId
GROUP BY p.id, p.name;
*/