SELECT
    s.Name,
    (SELECT MAX(e."grade") FROM "Exams" e WHERE e."studentid" = s."id")
FROM
    "Students" s

/*
Please note, the database is designed in a way where each student is only meant to have one exam. 
Each exam has a composite primary key of studentId and programId, so the student can only have one exam per program. 
Each student is also only connected directly to one program using the programId foreign key.
So if a student can only have one program, and only one exam per program, they are also only meant to have one exam, and thus only one grade.
If this is the case, it doesn't make sense to find the "highest grade", as there is only one.
It does however seem that it's possible to add an exam for a student, in a program they aren't a part of, but it doesn't seem like the database is meant for that.
*/