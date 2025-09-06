SELECT
    s.Name,
    (SELECT AVG(grade) FROM "Exams") as "Grade Average"
FROM
    "Students" s