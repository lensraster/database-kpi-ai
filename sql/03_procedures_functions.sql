USE UniversityDB;

DELIMITER //

CREATE PROCEDURE AddStudent(
    IN p_surname VARCHAR(50),
    IN p_name VARCHAR(50),
    IN p_group_id INT
)
BEGIN
    INSERT INTO Students(surname, name, group_id)
    VALUES(p_surname, p_name, p_group_id);
END //

CREATE PROCEDURE GetStudentsByCourse(IN p_course INT)
BEGIN
    SELECT s.student_id, s.surname, s.name, g.group_name, g.course
    FROM Students s
    JOIN GroupsTable g ON s.group_id = g.group_id
    WHERE g.course = p_course
    ORDER BY g.group_name, s.surname;
END //

CREATE FUNCTION StudentCount(g_id INT)
RETURNS INT
DETERMINISTIC
BEGIN
    DECLARE total INT;

    SELECT COUNT(*)
    INTO total
    FROM Students
    WHERE group_id = g_id;

    RETURN total;
END //

CREATE FUNCTION GetInstructorTotalWorkload(p_teacher_id INT, p_academic_year VARCHAR(20))
RETURNS INT
DETERMINISTIC
BEGIN
    DECLARE total INT;

    SELECT COALESCE(SUM(hours), 0)
    INTO total
    FROM Workload
    WHERE teacher_id = p_teacher_id
      AND academic_year = p_academic_year;

    RETURN total;
END //

DELIMITER ;
