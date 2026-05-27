USE UniversityDB;

DELIMITER //

CREATE TRIGGER CheckGrade
BEFORE INSERT ON Grades
FOR EACH ROW
BEGIN
    IF NEW.grade < 0 OR NEW.grade > 100 THEN
        SIGNAL SQLSTATE '45000'
        SET MESSAGE_TEXT = 'Некоректна оцінка';
    END IF;
END //

CREATE TRIGGER ScholarshipUpdate
BEFORE UPDATE ON Grades
FOR EACH ROW
BEGIN
    IF NEW.grade >= 90 THEN
        UPDATE Students
        SET scholarship = 2500
        WHERE student_id = NEW.student_id;
    END IF;
END //

CREATE TRIGGER prevent_assistant_lectures
BEFORE INSERT ON Workload
FOR EACH ROW
BEGIN
    DECLARE teacher_category VARCHAR(50);

    SELECT category INTO teacher_category
    FROM Teachers
    WHERE teacher_id = NEW.teacher_id;

    IF teacher_category = 'Асистент' AND NEW.hours >= 60 THEN
        SIGNAL SQLSTATE '45000'
        SET MESSAGE_TEXT = 'Асистент не може мати лекційне навантаження';
    END IF;
END //

CREATE TRIGGER log_grade_update
AFTER UPDATE ON Grades
FOR EACH ROW
BEGIN
    IF OLD.grade <> NEW.grade THEN
        INSERT INTO Grades_Audit (grade_id, old_grade, new_grade)
        VALUES (NEW.grade_id, OLD.grade, NEW.grade);
    END IF;
END //

DELIMITER ;
