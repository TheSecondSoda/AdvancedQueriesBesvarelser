CREATE OR REPLACE VIEW active_students AS 
SELECT
    s.Id,
    s."name" as "StudentName"
FROM
    "Students" s
WHERE 
    (SELECT 
         COUNT(e.studentid) 
         FROM "Exams" e 
         WHERE e.studentid = s.id AND
               e.grade >= 2) >= 1;

UPDATE active_students SET "StudentName" = 'Jonas' WHERE id = 1;

/*
De generelle betingelser for opdateringer via views:
Simple views baseret på kun en tabel
Views uden DISTINCT, GROUP BY, HAVING, UNION
Views uden aggregatfunktioner (COUNT, SUM, AVG, etc.)
Views hvor alle NOT NULL kolonner i den underliggende tabel er tilgængelige
Views uden subqueries i SELECT-delen
Views uden beregnet kolonner (beregnede felter)

Og ja, denne liste kommer fra internettet
*/