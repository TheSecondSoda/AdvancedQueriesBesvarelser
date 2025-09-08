CREATE OR REPLACE PROCEDURE Enroll_many_on_course(courseId INT, studentIds INT[])
LANGUAGE plpgsql
AS $$
    DECLARE
    studentId INT;
    inserted_count INT := 0;
    
    BEGIN

    FOREACH studentId IN ARRAY studentIds LOOP
        
        INSERT INTO "Enrollments" (studentid, courseid) VALUES 
            (studentid, courseId);
        
        inserted_count := inserted_count + 1; 
    END LOOP;

EXCEPTION 
    WHEN unique_violation THEN
        RAISE EXCEPTION 'Student % is already enrolled in course %', studentId, courseId;

    COMMIT;
    
    RAISE NOTICE 'Successfully inserted % students', inserted_count;
END;
$$;