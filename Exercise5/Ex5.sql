CREATE DATABASE md_ss05_ex5;
USE md_ss05_ex5;

CREATE TABLE scores   (
	id INT PRIMARY KEY AUTO_INCREMENT,
	student_id  INT NOT NULL,
    sco_subject   VARCHAR(150) NOT NULL,
    score  DECIMAL(4,2)
);

SELECT student_id,AVG(score) AS diem_trung_binh FROM scores
GROUP BY student_id;

SELECT student_id,AVG(score) AS diem_trung_binh FROM scores
GROUP BY student_id
HAVING AVG(score)>=7.0;

SELECT student_id,AVG(score) AS diem_trung_binh FROM scores
GROUP BY student_id
HAVING AVG(score) = (
    SELECT MAX(AvgScore)
    FROM (
        SELECT AVG(score) AS AvgScore
        FROM scores
        GROUP BY student_id
    ) AS SubTable
);
SELECT student_id,AVG(score) AS diem_trung_binh FROM scores
GROUP BY student_id
HAVING AVG(score) > (
    SELECT AVG(AvgScore)
    FROM (
        SELECT AVG(score) AS AvgScore
        FROM scores
        GROUP BY student_id
    ) AS SubTable
);