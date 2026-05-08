CREATE DATABASE md_ss05_ex1;
USE md_ss05_ex1;
CREATE TABLE students(
	student_id  VARCHAR(15) PRIMARY KEY NOT NULL,
    full_name VARCHAR(150) NOT NULL,
    birth_year YEAR NOT NULL,
    gender VARCHAR(15) NOT NULL,
    score  DECIMAL(4, 3)
);

SELECT student_id, UPPER(full_name) AS chu_hoa  FROM students;
SELECT full_name, YEAR(CURDATE()) - birth_year AS tuoi  FROM students;
SELECT ROUND(AVG(score), 1) AS diem_trung_binh  FROM students ;
SELECT  COUNT(*) AS tong_sinh_vien ,
		MAX(score) AS diem_cao_nhat,
        MIN(score) AS diem_thap_nhat
FROM students ;