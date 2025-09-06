SELECT name
FROM "Students"
WHERE programid IN (
    SELECT "id" FROM "Programs"
    WHERE name = 'Multimediedesigner'
);

-- Does this actually do what the task asks us to? The courses are never even mentioned. How about this:

/*
SELECT DISTINCT s.name
FROM "Students" s
WHERE s.id IN (
    SELECT DISTINCT e.studentId
    FROM "Enrollments" e
    INNER JOIN "Courses" c ON e.courseId = c.id
    INNER JOIN "Programs" p ON c.programId = p.id
    WHERE p.name = 'Multimediedesigner'
);
*/