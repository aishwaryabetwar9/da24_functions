CREATE TABLE students (
    student_id SERIAL PRIMARY KEY,
    student_name VARCHAR(100) NOT NULL,
    score INT CHECK (score >= 0 AND score <= 100)
);

select * from students;
INSERT INTO students (student_name, score)
VALUES 
('Emma', 88),
('Frank', 55),
('Grace', 73),
('Henry', 99);
------------------------------------------------
--Example: 1 grade

CREATE OR REPLACE FUNCTION get_grade(score INT)
RETURNS TEXT AS $$
BEGIN
    IF score >= 90 THEN
        RETURN 'A';
    ELSIF score >= 75 THEN
        RETURN 'B';
    ELSIF score >= 60 THEN
        RETURN 'C';
    ELSE
        RETURN 'F';
    END IF;
END;
$$ LANGUAGE plpgsql;


SELECT get_grade(92);  
SELECT get_grade(78); 
SELECT get_grade(65); 
SELECT get_grade(40);  

select student_id,student_name,score,get_grade(score) from students

alter table students add column get_grade varchar
select * from students;

update students set get_grade = get_grade(score)
-----------------------------------------------------
--Example:2 status
CREATE OR REPLACE FUNCTION check_status(score INT)
RETURNS TEXT AS $$
BEGIN
    IF score >= 60 THEN
        RETURN 'Pass';
    ELSE
        RETURN 'Fail';
    END IF;
END;
$$ LANGUAGE plpgsql;

select check_status (80);
select check_status (78);
select check_status (50);

SELECT student_id, student_name, score, get_grade(score) AS grade, check_status(score) AS status
FROM students;





