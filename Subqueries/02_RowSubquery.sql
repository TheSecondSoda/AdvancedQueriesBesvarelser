SELECT s.name
FROM "Students" s
WHERE (s.id, s."programid") =
      (SELECT e."studentid", e."programid"
       FROM "Exams" e
       ORDER BY e.grade DESC
       LIMIT 1);