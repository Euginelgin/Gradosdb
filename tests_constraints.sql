DELIMITER //
CREATE OR REPLACE PROCEDURE ejemplo_variables_locales()
BEGIN
	DECLARE V_contador INT DEFAULT 0;
	DECLARE v_nombre VARCHAR(100)
	DECLARE v_promedio DECIMAL(4,2);
	
	
	SET v_contador=10;
	SELECT first_name INTO v_nombre FROM people WHERE person_id =1;
	
	
	SELECT v_contador,v_nombre



END //
CREATE OR REPLACE PROCEDURE p_delete_student_grades(
    IN p_student_dni CHAR(9)
)
BEGIN
    DECLARE v_student_id INT;

    -- El DNI está en people; el id del alumno es el de la persona (herencia)
    SELECT student_id INTO v_student_id
    FROM people p
    JOIN students s ON s.student_id = p.person_id
    WHERE p.dni = p_student_dni;

    DELETE FROM grades WHERE student_id = v_student_id;
END //
CREATE OR REPLACE PROCEDURE p_delete_all_data()
BEGIN
	DELETE FROM grades;
	DELETE FROM teaching_loads;
	DELETE FROM students_groups;
	DELETE FROM students_subjects;
	DELETE FROM groups;
	DELETE FROM subjects;
	DELETE FROM students;
	DELETE FROM professors;
	DELETE FROM degrees;
	DELETE FROM people;
END //
CREATE OR REPLACE p_student_average(
	IN p_student_id INT,
	OUT p_average DECIMAL(4,2)
)
BEGIN
	SELECT AVG(grade_value) INTO p_average 
	FROM grades
	WHERE student_id = p_student_id;
END //

DELIMITER ;

