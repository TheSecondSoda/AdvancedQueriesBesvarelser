CREATE OR REPLACE PROCEDURE update_student_program(student_id INT, new_program_id INT)
LANGUAGE plpgsql
AS $$
    BEGIN
    UPDATE "Students" S SET programid = new_program_id WHERE s.id = student_id;
    COMMIT;
    END;
$$;