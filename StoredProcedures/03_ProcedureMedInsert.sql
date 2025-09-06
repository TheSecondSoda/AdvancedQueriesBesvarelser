CREATE OR REPLACE PROCEDURE add_new_student(p_name VARCHAR, program_id INT)
LANGUAGE plpgsql
AS $$
    BEGIN
    INSERT INTO "Students"(name, programId) VALUES(p_name, program_id);
    END;
$$;