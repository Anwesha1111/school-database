CREATE DATABASE school;
USE school;

CREATE TABLE school.class(roll_number INT(3) PRIMARY KEY, -- int doesnt need (3) its simply write int without any numbers mentioned inside the bracket
 class_teacher VARCHAR(25),
 student_name VARCHAR(25),
 marks INT, -- int doesnt need (3) -- its simply write int withoutt any numbers mentioned inside the bracket
 percentage FLOAT(10,2), grade VARCHAR(2)
 );
 SELECT * FROM school.class;
 
 DROP TABLE IF EXISTS school.class;
 
 CREATE TABLE school.class(roll_number INT PRIMARY KEY,
 class_teacher VARCHAR(25),
 student_name VARCHAR(25),
 marks INT,
 percentage FLOAT(10,2), -- float doesnt need (3) its simply writefloat withoutt any numbers mentioned inside the bracket
 grade VARCHAR(2)
 );
 SELECT * FROM school.class;
 
DROP TABLE IF EXISTS school.class;
  
CREATE TABLE school.class(roll_number INT PRIMARY KEY,
 class_teacher VARCHAR(25),
 student_name VARCHAR(25),
 marks INT,
 percentage FLOAT, grade VARCHAR(2)
 );
  SELECT * FROM school.class;
  INSERT INTO school.class( roll_number, class_teacher, student_name, marks, percentage, grade)
  VALUES 
  (101, 'Mrs. Rupa Sharkhel Misra', 'Anwesha Mishra', 86,86.14, 'B'),
  (102, 'Mr. Ashutosh Misra', 'Ayushmika Dey',75, 75.12,'C'),
  (103, 'Mrs. Aditi Banerjee Sharkhel', 'Ayushman Abhi Mukherjee', 65, 65.67, 'D'), -- too big namecharacters forname section its 28bigger than25 that was specified
  (104, 'Mrs. Anwesha Misra Joarder', 'Shriya Joarder',90, 82.12, 'B'),
  (105, 'Mrs. Sarada Devi', 'Agradeep Misra', 98, 98.50, 'A+'),
  (101,  'Mr. Saroj Misra' 'Suvankar Joarder', 98, 98.56, 'A+'); -- 101 same numbers used for the primary key
  -- 
  
ALTER TABLE school.class MODIFY COLUMN class_teacher VARCHAR(100);
ALTER TABLE school.class MODIFY COLUMN student_name  VARCHAR(100);
SET FOREIGN_KEY_CHECKS = 0;
UPDATE school.class
SET class_teacher = "MRS. RUPU BANERJEE"
WHERE class_teacher  = "Mrs. Rupa Sharkhel Misra";
UPDATE school.class
SET class_teacher = "MR. ASHU BHARADWAJ"
WHERE class_teacher  = 'Mr. Ashutosh Misra';
UPDATE school.class
SET class_teacher = "MR. SURIYAMA CHAKRABORTY"
WHERE class_teacher  = 'Mrs. Aditi Banerjee Sharkhel';
UPDATE school.class
SET student_name = "SONA BABIN"
WHERE student_name  = 'Anwesha Mishra';
UPDATE school.class
SET class_teacher = "MRs. SUDHA MISHRA"
WHERE class_teacher  = "MR. SUDHA MISHRA";
UPDATE school.class
SET class_teacher = "MR. SUNIL CHHETRI"
WHERE class_teacher  = 'Mr. Saroj Misra';
UPDATE school.class
SET student_name = "SUNUMA SONAI"
WHERE student_name  = 'Shriya Joarder';
UPDATE school.class
SET student_name = "SHIV PANDE"
WHERE student_name  = 'Suvankar Joarder';
UPDATE school.class
SET student_name = "DEEP LIMBU"
WHERE student_name  = 'Agradeep Misra';
SET FOREIGN_KEY_CHECKS = 1;

SHOW CREATE TABLE school.class;
INSERT INTO school.class (roll_number, class_teacher, student_name, marks, percentage, grade)
VALUES 
(101, 'Mrs. Rupa Sharkhel Misra', 'Anwesha Mishra', 86, 86.14, 'B'),
(102, 'Mr. Ashutosh Misra', 'Ayushmika Dey', 75, 75.12, 'C'),
(103, 'Mrs. Aditi Banerjee Sharkhel', 'Ayushman Abhi Mukherjee', 65, 65.67, 'D'),
(104, 'Mrs. Anwesha Misra Joarder', 'Shriya Joarder', 82, 82.12, 'B'),
(105, 'Mrs. Sarada Devi', 'Agradeep Misra', 98, 98.50, 'A+'),
(106, 'Mr. Saroj Misra', 'Suvankar Joarder', 98, 98.56, 'A+');
-- more values needs to be inserted inside the school.class so that more queries can be practiced

SELECT * FROM school.class;
INSERT INTO school.class (roll_number, class_teacher, student_name, marks, percentage, grade)
VALUES 
(111, 'Mr. Biplab Chatterjee', 'Soumyajit Mukherjee', 88, 88.40, 'A'),
(112, 'Mr. Biplab Chatterjee', 'Priyanka Dasgupta', 92, 92.10, 'A+'),
(113, 'Mr. Debashish Sutradhar', 'Rohan Bose', 55, 55.77, 'D'),
(114, 'Mr. Rabindranath Tagore', 'Sagnik Bhattacharya', 81, 81.25, 'B'),
(115, 'Mr. Aniruddha Roy', 'Rohan Banerjee', 95, 95.00, 'A+'),
(116, 'Mr. Aniruddha Roy', 'Debasmita Sen', 89, 89.90, 'A'),
(117, 'Ms. Tanusree Dutta', 'Ishaan Deshmukh', 68, 68.30, 'C'),
(118, 'Ms. Tanusree Dutta', 'Ananya Ganguly', 93, 93.60, 'A+'),
(119, 'Mr. Somnath Ghosh', 'Subhankar Bose', 77, 77.12, 'B'),
(120, 'Mr. Somnath Ghosh', 'Riya Mazumder', 85, 85.45, 'A'),
(121, 'Mrs. Moushumi Bhowmick', 'Abhishek Chakrabarti', 90, 90.00, 'A+'),
(122, 'Mrs. Moushumi Bhowmick', 'Tiyasha Sadhukhan', 82, 82.50, 'B'),
(123, 'Mr. Prosenjit Paul', 'Vikram Aditya Singh', 71, 71.10, 'C'),
(124, 'Mr. Prosenjit Paul', 'Nilanjana Bagchi', 97, 97.20, 'A+'),
(125, 'Mrs. Anindita Dasgupta', 'Ananya Shil' , 84, 84.80, 'A');


SELECT student_name, marks,
COUNT(roll_number) AS total_student,
SUM(marks) AS total_marks
FROM school.class
GROUP BY student_name, marks
HAVING SUM(marks) >= 95;

CREATE TABLE IF NOT EXISTS school.teacher(name VARCHAR(50) PRIMARY KEY,
teacher_id INT,
subjects VARCHAR(50),
 age INT,
salary FLOAT,
joining_date DATE,
ranking VARCHAR(50)
 );
 DROP TABLE school.teacher;
 
INSERT INTO school.teacher(name, teacher_id, subjects, age, salary, joining_date, ranking)
VALUES('Mrs. Rupa Sharkhel Misra', 101, 'english', 58, 95500.50, '2000-06-14', 'senior teacher'),
('Mr. Ashutosh Misra', 102, 'math', 64, 125500.50, '1994-06-14', 'principal'),
('Mrs. Aditi Banerjee Sharkhel', 103, 'bengali', 77, 125500.50, '1978-06-14', 'senior teacher'),
('Mrs. Anwesha Misra Joarder', 104, 'english', 35, 45500.50, '2015-06-14', 'junior teacher'),
('Mrs. Sarada Devi', 105, 'science', 25, 55500.50, '2016-06-14', 'junior teacher'),
('Mr. Saroj Misra', 106, 'math', 69, 95500.50, '1992-06-14', 'senior teacher'),
('Mr. Biplab Chatterjee', 107, 'physics', 45, 65500.50, '2004-06-14', 'junior teacher'),
('Mr. Debashish Sutradhar', 108, 'geography', 67, 95500.50, '2002-06-14', 'senior teacher'),
('Mr. Rabindranath Tagore', 109, 'art_n_craft', 35, 35500.50, '2022-06-14', 'junior teacher'),
('Mr. Aniruddha Roy', 110, 'philosophy', 35, 45000.50, '2021-06-14', 'junior teacher'),
('Ms. Tanusree Dutta', 111, 'social_science' , 35, 48500.50, '2017-06-14', 'junior teacher'),
('Mr. Somnath Ghosh', 112, 'liabrary' , 31, 47500.50, '2019-06-14', 'junior teacher' ),
('Mrs. Moushumi Bhowmick', 113, 'computer' , 30, 49500.50, '2020-06-14', 'junior teacher'),
('Mr. Prosenjit Paul', 114, 'yoga' , 50, 45000.50, '2018-06-14', 'junior teacher'),
('Mrs. Anindita Dasgupta', 115, 'swimming' , 25, 49500.50, '2006-06-14', 'senior teacher');
SELECT * FROM school.teacher;
ALTER TABLE school.class
ADD CONSTRAINT fk_teacher_name
FOREIGN KEY (class_teacher)
REFERENCES school.teacher(name); -- i need to mention 'ON UPDATE CASCADE" to smooth out future transition

-- to have seemless updates on both tables this tiny change was required
ALTER TABLE school.class
DROP CONSTRAINT fk_teacher_name;
SET FOREIGN_KEY_CHECKS = 0;
ALTER TABLE school.class
ADD CONSTRAINT fk_teacher_name
FOREIGN KEY (class_teacher)
REFERENCES school.teacher(name) ON UPDATE CASCADE;
SET FOREIGN_KEY_CHECKS = 1;
-- to connect the tables (school.class, school.teacher) I have added foreign key

INSERT INTO school.teacher(name, teacher_id, subjects, age, salary, joining_date, ranking)
VALUES('Mrs. Sangita Sharkhel', 116, 'english', 58, 75500.50, '2000-06-14', 'senior teacher'),
('Mr. Ankur Roy', 117, 'math', 64, 75500.50, '1994-06-14', 'senior teacher'),
('Mrs. Aksara Banerjee', 118, 'bengali', 77, 88500.50, '1978-06-14', 'senior teacher'),
('Mrs. Annita Mishra', 119, 'english', 35, 45500.50, '2015-06-14', 'junior teacher'),
('Mrs. Binapani Devi', 120, 'science', 25, 55500.50, '2016-06-14', 'junior teacher'),
('Mr. Subhas Mitra', 121, 'math', 69, 75500.50, '1992-06-14', 'senior teacher'),
('Mr. Som Chatterjee', 122, 'physics', 45, 65500.50, '2004-06-14', 'junior teacher'),
('Mr. Ashish Dhar', 123, 'geography', 67, 95500.50, '2002-06-14', 'senior teacher'),
('Mr. Raman Kumar Sen', 124, 'art_n_craft', 35, 35500.50, '2022-06-14', 'junior teacher'),
('Mr. Anirban Sharma', 125, 'philosophy', 35, 45000.50, '2021-06-14', 'junior teacher'),
('Ms. Bratati Bosu', 126, 'social_science' , 35, 48500.50, '2017-06-14', 'junior teacher'),
('Mr. Ramnath karmakar', 127, 'liabrary' , 31, 47500.50, '2019-06-14', 'junior teacher' ),
('Mrs. Moupiya Bagchi', 128, 'computer' , 30, 49500.50, '2020-06-14', 'junior teacher'),
('Mr. Ranjit Moitro', 129, 'yoga' , 50, 45000.50, '2018-06-14', 'junior teacher'),
('Mrs. Banani Gupta Bhaya', 130, 'swimming' , 25, 49500.50, '2006-06-14', 'senior teacher');


SELECT * FROM school.class;
SELECT * FROM school.teacher;
SELECT COUNT(*) AS total FROM school.class;
-- which teaching subjects have a salary variance
-- (where higest paid earns more than average teacher avg salary)
WITH overpaid AS(SELECT DISTINCT name, subjects, 
				 salary,
				 AVG(salary) OVER(PARTITION BY subjects) AS avg_sal 
                 FROM school.teacher)
SELECT name, subjects, salary, avg_sal
FROM overpaid
WHERE salary > avg_sal;

-- OVERPAID per department by amount
WITH overpiad AS(SELECT name,
				subjects,
                salary,
                ROUND(AVG(salary) OVER(PARTITION BY subjects), 2) AS AVG_sal
				FROM school.teacher)
SELECT DISTINCT name, subjects, salary, AVG_sal,
(salary - AVG_sal) AS overpaid_amount
FROM overpiad
WHERE salary > AVG_sal;

SELECT COUNT(name) AS total_teacher FROM school.teacher;
SELECT COUNT(*) AS total_teacher FROM school.teacher;
SELECT DISTINCT subjects, name,
SUM(salary) OVER(PARTITION BY subjects) AS total_spend
FROM school.teacher;

-- or using cte
WITH total_spend AS(SELECT subjects,
                 SUM(salary) OVER(PARTITION BY subjects) AS high_salary
                 FROM school.teacher)
SELECT DISTINCT subjects, high_salary
FROM total_spend;

INSERT INTO school.teacher(name, teacher_id, subjects, age, salary, joining_date, ranking)
VALUES('Mrs. piu Sarkar', 131, 'math', 58, NULL, '2099-06-14', 'senior teacher'),
('Mr. Debosmit Banik', 132, 'math', 64, NULL, '1996-06-14', 'senior teacher'),
('Mrs. Rupanajana Lahiri', 133, 'physical_education', 77, NULL, '1998-06-14', 'senior teacher');

CREATE TABLE IF NOT EXISTS school.finances(finance_id INT PRIMARY KEY AUTO_INCREMENT,
    subject_name VARCHAR(50),
    fiscal_year INT,
    quarter VARCHAR(2), -- Q1, Q2, Q3, Q4
    allocated_budget DECIMAL(10,2),
    actual_spent DECIMAL(10,2)
);
-- I kept the first column as auto increment to make it facile for later entries

INSERT INTO school.finances(subject_name, fiscal_year, quarter, allocated_budget, actual_spent) VALUES
('Math', 2025, 'Q1', 50000.00, 48000.00),
('Math', 2025, 'Q2', 50000.00, 52000.00),
('Science', 2025, 'Q1', 60000.00, 55000.00),
('Science', 2025, 'Q2', 60000.00, 61000.00),
('History', 2025, 'Q1', 30000.00, 29000.00),
('History', 2025, 'Q2', 30000.00, 32000.00);

SELECT * FROM school.finances;

CREATE TABLE IF NOT EXISTS school.subjects (
    subject_id INT PRIMARY KEY AUTO_INCREMENT,
    subject_name VARCHAR(50) UNIQUE NOT NULL,
    head_of_department VARCHAR(100),
    room_number VARCHAR(10)
);

INSERT INTO school.subjects (subject_name, head_of_department, room_number) VALUES
('Math', 'Dr. Arnab Chatterjee', 'Room 101'),
('Science', 'Mrs. Sunita Rao', 'Lab A'),
('History', 'Mr. David Miller', 'Room 204'),
('English', 'Ms. Priya Sharma', 'Room 105');

ALTER TABLE school.class 
ADD UNIQUE (student_name);
-- This I did after finding some anomaly in my code, I use UNIQUE to avoide duplicate entries

ALTER TABLE school.subjects
ADD CONSTRAINT fk_subject_name
FOREIGN KEY (subject_name)
REFERENCES school.finances(subject_name) ON DELETE CASCADE;
-- I could not perform the connect the school.finance & school.subjects table and adding foreign keys because i got 1822 error(missing index)
-- Therefore as it had no indexing & subjects_name wasn't the primary key, so I need to do 'index' first

ALTER TABLE school.finances ADD INDEX(subject_name); -- Now I can do this foreign key reference perfectly
ALTER TABLE school.subjects
ADD CONSTRAINT fk_subject_name
FOREIGN KEY (subject_name)
REFERENCES school.finances(subject_name) ON DELETE CASCADE;
-- AN error 1452 occured(data consistency wall)--> data doesn't exists both tables or does'nt much, I need to find the orphans(the mismatch)

SELECT * FROM school.subjects;
SELECT * FROM school.finances;

-- Yes I find the orphan(not present in the parent child logic) To keep the referential integrity I need to ADD 'english' in my school.
-- finance table as well. So I need to reverse the parent to child & child to parent
ALTER TABLE school.finances
ADD CONSTRAINT fk_finance_subject
FOREIGN KEY (subject_name)
REFERENCES school.subjects(subject_name) ON DELETE CASCADE;
-- It worked smoothly and fine(a lesson is learned) BUT I have to drop this connection because It will give a challage to begin with

ALTER TABLE school.finances DROP FOREIGN KEY fk_finance_subject; -- I have brought back the data harmony, if that forceful realationship between subjects table,
-- and finances table could have created a lot of problems in the future so I chose to drop it

SHOW CREATE TABLE school.subjects;

CREATE TABLE IF NOT EXISTS school.attendance (
    attendance_id INT PRIMARY KEY AUTO_INCREMENT,
    student_name VARCHAR(100),
    date DATE,
    status ENUM('Present', 'Absent', 'Late') DEFAULT 'Present',
    -- Linking this back to the class table's student_name logic
    CONSTRAINT fk_student_attendance FOREIGN KEY (student_name) 
    REFERENCES school.class(student_name) ON DELETE CASCADE
);

INSERT INTO school.attendance (student_name, date, status) VALUES
('Sagnik Bhattacharya', '2026-03-20', 'Present'),
('Rohan Banerjee', '2026-03-20', 'Absent'),
('Debasmita Sen', '2026-03-20', 'Present'),
('Sagnik Bhattacharya', '2026-03-21', 'Present'),
('Rohan Banerjee', '2026-03-21', 'Late');

SELECT * FROM school.attendance;
 -- while attempting the school audit question I have found that there is a data cleaning required in school.teacher table(career milestone audit
-- WITH teacher_audit AS (SELECT name, joining_date
-- 				FROM school.teacher
--               WHERE LOWER(ranking) LIKE 'senior%'
--                GROUP BY name, joining_date)
-- SELECT *
-- FROM teacher_audit
-- WHERE  joining_date > (SELECT AVG(joining_date) AS joining_standard_date FROM school.teacher);
WITH cte AS (SELECT name, joining_date
             FROM school.teacher
             WHERE LOWER(ranking) LIKE 'senior%'
             GROUP BY name, joining_date)
SELECT *
FROM cte
WHERE  joining_date > (SELECT AVG(joining_date) AS joining_standard_date FROM school.teacher);



SELECT * FROM school.class;
#the total number of students in the class
SELECT COUNT(roll_number) AS total_students
FROM school.class;

#calculate the average marks for the entire school
SELECT ROUND(AVG(marks),2) AS avgerage_school_marks
FROM school.class;

#list of every class teacher and the highest percentage found in their class
SELECT class_teacher, MAX(percentage) AS highest_percentages_per_teacher
FROM school.class
GROUP BY class_teacher
ORDER BY highest_percentages_per_teacher DESC;
#but I made a mistake of writing count instead of max function

#find min and max marks for each teacher's class but those who have more than 1 students
SELECT MAX(marks) AS highest_marks,
MIN(marks) AS lowest_marks,
COUNT(roll_number) AS total_students,
class_teacher
FROM school.class
GROUP BY class_teacher
HAVING total_students > 1
ORDER BY highest_marks DESC;
# it took a lot of time to figure out this query and i could not write lowest_marks because i was adding it in the order by clause. but that was not necessary. it was throwing an error

#list the class teacher & their avg % but only show teachers whose avg% is 80 or higher 80
SELECT class_teacher, ROUND(AVG(percentage),2) AS avg_per
FROM school.class
GROUP BY class_teacher
HAVING AVG(percentage) >= 80;
#round function I knew and used only round(avg(per)) this I wrote this but instead I had to write round(avg(per),2)

#difference between highest and lowest for each teach's class
-- then show the teacher who has the student with the highest mark
SELECT class_teacher, MAX(marks) - MIN(marks) AS mark_spread
FROM school.class
GROUP BY class_teacher
ORDER BY mark_spread DESC;

#difference between highest and lowest for each teach's class
-- then show the top 5 teachers who have the student with the highest mark
SELECT class_teacher, MAX(marks) - MIN(marks) AS mark_spread
FROM school.class
GROUP BY class_teacher
ORDER BY mark_spread DESC
LIMIT 5;

#teacher performance
SELECT ROUND(AVG(marks),2) AS avg_score, class_teacher 
FROM school.class
WHERE grade = 'A'
GROUP BY class_teacher
HAVING  AVG(marks) >= 80
ORDER BY avg_score DESC;
#It was right for high grade students but if I just to go throuh the entire class
-- I do not need to use where clause which is making it more advanced, so the final query down below
 
#teacher performance
SELECT ROUND(AVG(marks),2) AS avg_score, class_teacher 
FROM school.class
GROUP BY class_teacher
HAVING  AVG(marks) >= 80
ORDER BY avg_score DESC;

#group by grade column and count by occurrences
SELECT grade, class_teacher,
MAX(marks) AS highest_marks
FROM school.class
GROUP BY grade,  class_teacher
ORDER BY highest_marks DESC;

#rank each student by teacher
SELECT student_name, grade,
Rank() OVER(PARTITION BY class_teacher) AS total_marks
FROM school.class
ORDER BY total_marks DESC, grade;
#faulty code

#group by column grade column and count the occurrence
SELECT grade, COUNT(grade) AS total_grade, class_teacher
FROM school.class
GROUP BY grade, class_teacher
ORDER BY grade;
#correct logic

#show the student_name, class_teacher & marks
SELECT student_name, class_teacher, marks
FROM  school.class;

-- who is the top performer student(highest rank) in each teacher's class based on their marks
WITH cte AS(SELECT student_name,
RANK() OVER(PARTITION BY class_teacher ORDER BY marks DESC) AS STU_rank
FROM school.class)
SELECT *
FROM cte
WHERE STU_rank = 1;
WITH cte AS(SELECT student_name,
ROW_NUMBER() OVER(PARTITION BY class_teacher ORDER BY marks DESC) AS STU_rank
FROM school.class)
SELECT *
FROM cte
WHERE STU_rank = 1;

#highperformance students whose marks are > 90
WITH high_performance AS(SELECT student_name, class_teacher, marks
						 FROM school.class
                         WHERE marks > 90)
SELECT *
FROM  high_performance;

#avg for whole school, and compare them to the  marks, school_avg
WITH school_avg AS (SELECT ROUND(AVG(marks),2) AS avgr,
					student_name,
                    marks,
                    class_teacher
                    FROM school.class
                    GROUP BY student_name, marks, class_teacher)
SELECT student_name,
AVG(marks) AS total_avg
FROM school_avg
GROUP BY student_name; -- faulty code

WITH cte AS(SELECT ROUND(AVG(marks) OVER(), 2) AS avg_score, 
			marks, student_name, class_teacher
            FROM school.class)
SELECT marks, student_name, class_teacher
FROM cte
WHERE marks > avg_score; -- close but not accurate

WITH cte AS(SELECT ROUND(AVG(marks) OVER(), 2) AS avg_score, 
			marks,
            student_name,
            class_teacher
            FROM school.class)
SELECT marks, student_name, class_teacher,
(marks - avg_score) AS marks_difference,
CASE 
WHEN marks > avg_score THEN "above average"
WHEN marks < avg_score THEN "below average" END AS distribution
FROM cte;



#list of every students, marks, and running total of marks for entire school
WITH school_total AS(SELECT student_name,
                      marks,
                      SUM(marks) OVER(ORDER BY roll_number DESC) AS running_total
                      FROM school.class)
SELECT student_name, marks, running_total
FROM  school_total
WHERE running_total > marks;

#show each student name, marks, in next column show avg marks of their specific class
WITH school_class_avg AS(SELECT student_name,
                          marks,
                          ROUND(AVG(marks) OVER(PARTITION BY class_teacher),2) AS ave_marks
						 FROM school.class)
SELECT student_name, marks,ave_marks
FROM  school_class_avg;

#a coloumn that shows the avg marks for that specific teacher's class,
-- difference between students individual marks and their class average
WITH school_avg AS(SELECT student_name,
                   class_teacher,
                   marks,
                   ROUND(AVG(marks) OVER(PARTITION BY class_teacher),2) AS avg_per_classteacher
                   FROM school.class)
SELECT student_name,
class_teacher, marks,
marks - avg_per_classteacher AS math 
FROM school_avg;
#note the students with positive numbers are performing their class average and negative number are trailing behind their class averages (it can be stocks or employee for different DataBase)

-- the toppers list: rank every student with their own class,
-- then show students who are the rank topper for their respective teacher
 WITH cte AS(SELECT student_name,
		     class_teacher,
             RANK() OVER(PARTITION BY class_teacher ORDER BY  marks DESC) AS topper
             FROM school.class)
SELECT topper, student_name, class_teacher
FROM cte
WHERE topper = 1;
#everything was right except for the where clause, which I have added later.
#without where clause it was showing 1st, 2nd, & 3rd but after where clause its showing only topper (best employee or stock for diff DB)

#Running total per teacher: show running total of marks but the reset for every new teacher
WITH total_numb_per_teacher AS(SELECT student_name,
                               class_teacher,
                               marks,
                               SUM(marks) OVER(PARTITION BY class_teacher ORDER BY roll_number DESC) AS running_total
                               FROM school.class)
SELECT  running_total, class_teacher
FROM total_numb_per_teacher;

-- avobe average: calculate the ave marks, student_name, marks,
-- show only the students whose marks are greater than their class avg
WITH school_avg AS(SELECT student_name,
                   class_teacher,
                   marks,
                   AVG(marks) OVER(PARTITION BY class_teacher) AS avg_per_classteacher
                   FROM school.class)
SELECT student_name, marks, ROUND(avg_per_classteacher, 2) AS avgrg
FROM school_avg
WHERE marks >  avg_per_classteacher;

#student rank by their marks
SELECT student_name, marks,
RANK() OVER(ORDER BY marks DESC) AS rank_with_gaps,
DENSE_RANK() OVER(ORDER BY marks DESC) AS ranks_without_gaps
FROM school.class;

#running total(across the whole whole school)
SELECT student_name, marks,
SUM(marks) OVER(ORDER BY roll_number DESC) AS running_total
FROM school.class;

#ranking inside each teacher(or it could be ranking under each manager as well)
SELECT student_name, marks, class_teacher,
DENSE_RANK() OVER(PARTITION BY class_teacher ORDER BY marks DESC) AS rank_within_class
FROM school.class;

SELECT class_teacher, COUNT(student_name) AS total_students
FROM school.class
GROUP BY class_teacher
HAVING COUNT(student_name) = 1;
#show each grades andSELECT grade, SUM(student_name) OVER(PARTITION BY class_teacher ORDER BY grade) AS stu_per_grade
SELECT grade, COUNT(student_name) AS total_student
FROM school.class
group by grade;
#avobe average
WITH cte AS(SELECT student_name, marks, class_teacher,
            AVG(marks) OVER(PARTITION BY class_teacher) AS total_class_average
            FROM school.class
            GROUP BY student_name, marks, class_teacher)
SELECT student_name, marks, ROUND(total_class_average,2) AS tot_class_avg
FROM cte
WHERE marks > total_class_average;

#running average of marks
WITH teachers_running_total AS(SELECT student_name,
                               marks,
                               class_teacher,
                               SUM(marks) OVER(PARTITION BY class_teacher ORDER BY student_name) AS running_total
                               FROM school.class)
SELECT running_total, class_teacher
FROM teachers_running_total;

#The rolling average
WITH Rolling_avg AS(SELECT student_name,
			marks,
			class_teacher,
            ROUND(AVG(marks) OVER(PARTITION BY class_teacher ORDER BY roll_number),2) AS rolling_class_avg
            FROM school.class)
SELECT *
FROM Rolling_avg;

#The SCHOOL average
WITH school_average AS(SELECT student_name,
			marks,
			class_teacher,
            AVG(marks) OVER() AS schl_avg,
			COUNT(student_name) OVER(PARTITION BY class_teacher ORDER BY student_name) AS stu_count
            FROM school.class
            )
SELECT *
FROM school_average
WHERE marks > schl_avg;
-- I didn't know that I can use [OVER() AS schl_avg] OVER CLAUSE with empty window after AVG(marks), 
-- that will serve the same purpose of an aggregation without making errors, 
-- here 1)no groupby was needed(because you can't mix window func with groupby), 
-- 2) when you need to write another window function inside the same cte i.e. count(student_name) in this case.

-- the senior teacher's student list
SELECT sc.student_name,
sc.class_teacher,
st.ranking
FROM school.class sc
INNER JOIN school.teacher st ON sc.class_teacher = st.name
WHERE ranking = 'senior teacher'
ORDER BY name ASC;

-- the 'overpaid' subject analysis
WITH overpaid AS(SELECT subjects, SUM(salary) AS total_salary
                 FROM school.teacher
				GROUP BY subjects
                ORDER BY total_salary DESC
				LIMIT 5)
SELECT *
FROM overpaid
WHERE total_salary > 100000; 

-- same question answer without using window function
SELECT DISTINCT subjects, SUM(salary) OVER(PARTITION BY subjects) AS overpaid
FROM school.teacher
ORDER BY overpaid DESC
LIMIT 5;

-- the Veteran's teacher student
SELECT st.name, st.joining_date, sc.student_name
FROM school.teacher st
INNER JOIN school.class sc ON st.name =sc.class_teacher
WHERE YEAR(st.joining_date) < 2018;

-- the Elite scholarship
WITH city AS(SELECT sc.student_name,
             sc.marks,
             st.salary,
             st.name
             FROM school.teacher st
             INNER JOIN school.class sc ON st.name = sc.class_teacher
             GROUP BY  sc.student_name, sc.marks, st.salary, st.name)
SELECT *
FROM city
WHERE salary > 50000 AND marks > 80;

-- salary and subject audit(the school management system)
SELECT name, subjects, salary
FROM school.teacher
WHERE YEAR(joining_date) BETWEEN 2016 AND 2020
ORDER BY subjects DESC;

-- high performance class teacher search
SELECT sc.student_name, sc.marks, st.ranking, st.joining_date
FROM school.class AS sc
INNER JOIN school.teacher AS st ON sc.class_teacher = st.name
WHERE sc.marks >= 90;

-- department head view
SELECT st.subjects, st.name, COUNT(sc.student_name) AS student_count
FROM school.teacher st 
INNER JOIN school.class sc ON st.name = sc.class_teacher
GROUP BY  st.subjects, st.name; -- i think wrong

-- the comparative analysis
SELECT sc.student_name, sc.marks, st.name, st.salary
FROM school.teacher st 
INNER JOIN school.class sc ON st.name = sc.class_teacher
HAVING sc.marks > (SELECT AVG(marks) AS avg_marks FROM school.class);

-- basic filtering and string manipulation
SELECT st.name, sc.student_name
FROM school.teacher st 
INNER JOIN school.class sc ON st.name = sc.class_teacher
WHERE LOWER(st.name) LIKE 'Mr.%' AND LOWER(sc.student_name) LIKE '%a';

-- the multitable bridge (GOAL: understanding "missing" data)
SELECT st.name, sc.student_name
FROM school.teacher st 
LEFT JOIN school.class sc ON st.name = sc.class_teacher
WHERE st.subjects IS NOT NULL;

# this query runs perfectly but it shows combination of null values as well as not null values
-- the correct one I discovered after running the code. so the answer of this problem is as follows
SELECT st.name, sc.student_name
FROM school.teacher st 
LEFT JOIN school.class sc ON st.name = sc.class_teacher
WHERE sc.student_name IS NULL;

SELECT COUNT(DISTINCT class_teacher) AS unique_teacher
FROM school.class;

-- What if I do not need to see the NULL values in the answer grid only 0 instead of null
SELECT st.name, COALESCE(sc.student_name, 0) AS missing_student_status
FROM school.teacher st 
LEFT JOIN school.class sc ON st.name = sc.class_teacher
WHERE sc.student_name IS NULL;

-- THE GHOST CLASS HUNT (missing)
SELECT st.name AS teacher_room, COALESCE(sc.student_name, 'non_assigned') AS status_of_student
FROM school.teacher st 
LEFT JOIN school.class sc ON st.name = sc.class_teacher
WHERE sc.student_name IS NULL;

-- mastering data comparison and losing rows
WITH rnk AS(SELECT student_name, class_teacher, marks,
			RANK() OVER(PARTITION BY grade ORDER BY marks DESC) AS rank_of_student
			FROM school.class)
SELECT student_name, marks, class_teacher
FROM rnk
WHERE marks > (SELECT  AVG(marks) AS avg_marks FROM rnk);

-- The Architect
WITH city AS (SELECT class_teacher, student_name, marks, grade
              FROM school.class
              GROUP BY class_teacher, student_name, marks, grade)
SELECT *
FROM city
WHERE grade LIKE 'A%' AND marks >= 95
ORDER BY marks DESC, grade DESC
LIMIT 3;

SELECT class_teacher, student_name, marks, grade,
DENSE_RANK() OVER(PARTITION BY student_name ORDER BY marks DESC, grade DESC) AS real_rank
FROM school.class
WHERE grade LIKE 'A%' AND marks >= 95;

-- Salary deviation
WITH sal_dev AS(SELECT name, salary, AVG(salary) OVER() AS avg_salary_of_the_school
                FROM school.teacher
                WHERE salary IS NOT NULL)
SELECT name, salary - ROUND(avg_salary_of_the_school, 2)  AS deviation
FROM sal_dev;

-- the class ranker(the student ranking)
WITH highest_marks AS(SELECT student_name, class_teacher, marks,
                      RANK() OVER(PARTITION BY class_teacher) AS ranking
                      FROM school.class)
SELECT *
FROM highest_marks;

-- The salary Gap(deviation)
WITH sal_gap AS (SELECT st.salary, st.name, sc.student_name, sc.marks,
                AVG(st.salary) OVER() AS avg_salary_school
                FROM school.teacher st 
                INNER JOIN school.class sc ON st.name = sc.class_teacher)
SELECT ROUND(salary -  avg_salary_school, 2) AS gap
FROM sal_gap;

-- UNIQUE subjects by senior teacher : the dense subject list
SELECT DISTINCT  name, salary, subjects,
DENSE_RANK() OVER(PARTITION BY subjects ORDER BY salary DESC) AS dense_subject_list
FROM school.teacher;

-- the subject average gap
with avg_gap AS(SELECT student_name, marks,
			   AVG(marks) OVER() AS avg_marks
			   FROM school.class)
SElECT marks - avg_marks AS deviation
FROM avg_gap;

-- the "New Blood" student list
WITH new_blood AS (SELECT sc.student_name, st.name, st.joining_date
                FROM school.teacher st 
                INNER JOIN school.class sc ON st.name = sc.class_teacher)
SELECT *
FROM new_blood
WHERE YEAR(joining_date) > 2020;

-- the department "salary burn"
WITH salary_burn AS(SELECT subjects, salary,
                    SUM(salary) OVER() AS school_budget
                    FROM school.teacher)
SELECT ROUND(salary / school_budget * 100, 2) AS total_burn
FROM salary_burn;
# this is an inccorect, altough it shows nearby results in the result grid & in the output it shows green tick mark
# but it doesnt shoes bt each department (which was the main focus of the query)

-- --  the department "salary burn"( the perfect way by each department will be as follows)
WITH salary_burn AS(SELECT DISTINCT subjects, salary,
                    SUM(salary) AS school_budget
                    FROM school.teacher
                    GROUP BY subjects, salary)
SELECT  subjects, ROUND(salary / school_budget * 100, 2) AS total_burn
FROM salary_burn;

-- the teacher student ratio
WITH teacher_student_ratio AS (SELECT class_teacher, student_name,
                           COUNT(student_name) OVER(PARTITION BY class_teacher) AS students_per_teacher
						   FROM school.class)
SELECT *
FROM teacher_student_ratio;


-- Very Very IMPORTANT
-- the  department efficiency report (student to salary ratio)
WITH teacher_count AS(SELECT st.salary, st.subjects AS sub, sc.student_name, st.name AS teacher_name, 
                      COUNT(sc.student_name) OVER(PARTITION BY st.name) AS student_count
                      FROM school.teacher st 
					  INNER JOIN school.class sc ON st.name = sc.class_teacher)
SELECT DISTINCT
teacher_name, sub,
ROUND(salary / student_count, 2) AS cost_per_student
FROM teacher_count;
-- missing question
WHERE marks > total_avg_marks AND marks < class_average;
 #not right more insight is needed

-- the career milestone audit
WITH teacher_audit AS (SELECT name, joining_date
				FROM school.teacher
                WHERE LOWER(ranking) LIKE 'senior%'
                GROUP BY name, joining_date)
SELECT *
FROM teacher_audit
WHERE  joining_date > (SELECT AVG(joining_date) AS joining_standard_date FROM school.teacher);
#darty data need data cleaning in the main tab pui sarakar with this date 2099-06-14. clean first and query next

-- DATA CLEANING
UPDATE school.teacher
SET joining_date = '2024-03-22'
WHERE name = 'Mrs. piu Sarkar';
UPDATE school.teacher
SET name = 'Mrs. Piu Sarkar'
WHERE name = 'Mrs. piu Sarkar';
UPDATE school.teacher
SET ranking = 'junior teacher'
WHERE name = 'Mrs. Piu Sarkar';
SELECT * FROM school.teacher WHERE name = 'Mrs. Piu Sarkar';
-- the teacher's audit
WITH teacher_audit AS (SELECT name, joining_date
				FROM school.teacher
                WHERE LOWER(ranking) = 'senior teacher')
SELECT *
FROM teacher_audit
WHERE  joining_date >=
(SELECT FROM_DAYS(AVG(TO_DAYS(joining_date))) AS joining_standard_date
FROM school.teacher WHERE LOWER(ranking) = 'senior teacher');
-- I could also use----> SELECT UNIXTIME(AVG(UNIX_TIMESTAMP(joining_date))) AS joining_standard_date FROM school.teacher)

-- the salary burn
WITH cte AS(SELECT SUM(CASE WHEN LOWER(subjects) = 'math' THEN salary END) AS total_math_salary,
            SUM(CASE WHEN LOWER(subjects) = 'science' THEN salary
                 WHEN LOWER(subjects) = 'pysics' THEN salary END) AS total_science_salary
                 FROM school.teacher)
SELECT ROUND(SUM(total_math_salary / total_science_salary) * 100, 2) AS salary_burn
FROM cte;

-- the salary gap
WITH standard_deviation AS(SELECT
                           MAX(actual_spent) OVER() AS highest_salary,
				           MIN(actual_spent) OVER() AS lowest_salary
                           FROM school.finances)
SELECT highest_salary, lowest_salary,
highest_salary - lowest_salary AS differences
FROM standard_deviation;
-- The science department roster (subject+ teacher)
WITH science_depart AS (SELECT *
                        FROM school.subjects ss
                        INNER JOIN school.teacher st ON ss.subject_name = st.subjects
                        WHERE LOWER(st.subjects) = 'science')
SELECT subject_id
FROM science_depart; -- a cte was an absolute unccessary for this particular senario, I could have mentioned the subject_id inside the main query itself.
SELECT *, subject_id
FROM school.subjects ss
INNER JOIN school.teacher st ON ss.subject_name = st.subjects
WHERE LOWER(st.subjects) = 'science';
-- The attendence Threshold report
WITH report AS(SELECT COUNT(CASE WHEN LOWER(status) = 'present' THEN 1 END) AS total_present_students,
			   COUNT(CASE WHEN LOWER(status) = 'absent' THEN 1 END) AS total_absent_students
               FROM school.attendance)
SELECT
CASE
    WHEN total_absent_students > 5 THEN 'Needs Review' ELSE 'Attendance Healthy' END AS report_card
FROM report;
-- THE multi table audit
SELECT sf.subject_name, ss.head_of_department, st.name,
SUM(sf.actual_spent) OVER() AS tot_spent
FROM school.teacher st
INNER JOIN school.subjects ss ON st.subjects = ss.subject_name
INNER JOIN school.finances sf ON ss.subject_name = sf.subject_name;
 -- I did data profiling(to see what is there inside each table) but I made a mistake of using window function here
 
SELECT sf.subject_name, ss.head_of_department, st.name,
SUM(sf.actual_spent) AS tot_spent
FROM school.teacher st
INNER JOIN school.subjects ss ON st.subjects = ss.subject_name
INNER JOIN school.finances sf ON ss.subject_name = sf.subject_name
GROUP BY st.name, sf.subject_name, ss.head_of_department;

-- THE attendance percentile (global lens)
WITH percentile AS(SELECT
                   COUNT(CASE WHEN LOWER(status) ='absent' THEN 1 END) AS tot_abs,
                   COUNT(status) AS total_records
				   FROM school.attendance)
SELECT ROUND((tot_abs / total_records) * 100, 2) AS percentage 
FROM percentile;
-- no need to use any group by(date column) because it'll have provided a complete different result, But as I's looking for the entire table(I'll do granularity)

-- for specific date per attendance percentage (controlling the granularity)
WITH percentile AS(SELECT date,
                   COUNT(CASE WHEN LOWER(status) ='absent' THEN 1 END) AS tot_abs,
                   COUNT(status) AS total_records
				   FROM school.attendance
                   GROUP BY date)
SELECT ROUND((tot_abs / total_records) * 100, 2) AS percentage 
FROM percentile; 

--  ROOM allocation logic
SELECT * FROM school.subjects;
SELECT subject_name, 
CASE WHEN LOWER(room_number) = 'room 101' THEN 'Ground Floor'
     WHEN LOWER(room_number) = 'room 105' THEN 'Ground Floor'
     WHEN LOWER(room_number) = 'room 204' THEN 'First Floor'
     ELSE 'Lab Wing' END AS wing_location
FROM school.subjects;
-- to catch all at once instead of hardcoding each room number,
-- how to make it dynamic to fetch all the room number from 101 to 199 so on & so forth (as follows)
SELECT subject_name, 
CASE WHEN LOWER(room_number) LIKE 'room 1%' THEN 'Ground Floor'
     WHEN LOWER(room_number) LIKE 'room 2%' THEN 'First Floor'
     ELSE 'Lab Wing' END AS wing_location
FROM school.subjects;

-- THE Teacher subject verification (subject table without any assigned teacher)
SELECT * FROM school.subjects ss
LEFT JOIN school.teacher st ON ss.subject_name = st.subjects
WHERE st.name IS NULL;
-- HOD(head_of_department) without any associated teacher(THE MISSING TEACHER GAP) or (HIRING GAP)
SELECT * FROM school.teacher st
LEFT JOIN school.subjects ss ON ss.subject_name = st.subjects
WHERE ss.subject_name IS NULL;
-- Unrecognized subject GAP BUT how about SCALE(how many teachers are there in that orphanated group?)
SELECT st.name, ss.*,
COUNT(st.name) AS tot_teacher
FROM school.teacher st
LEFT JOIN school.subjects ss ON ss.subject_name = st.subjects
WHERE ss.subject_name IS NULL
GROUP BY st.name;
-- but I didn't want bucketing but I want the whole data(data profiling) without GROUP BY(st.name is not useful in the scenario) so I'd rather use a window function to optimize my result
SELECT st.name, COUNT(*) OVER() AS tot_teacher
FROM school.teacher st
LEFT JOIN school.subjects ss ON ss.subject_name = st.subjects
WHERE ss.subject_name IS NULL; -- this is exactly I was looking for clean report

-- the attendance 'PEAK DAY' analysis (How to find which specific date had the higest number of 'ABSENCES")
 SELECT * FROM school.attendance;
SELECT date, COUNT(CASE WHEN LOWER(status) = 'absent' THEN 1 END) AS tot_absent
FROM school.attendance
GROUP BY date;
-- the financial safety net (identify which subjects are spending more than $50,000)
SELECT * FROM school.finances
WHERE actual_spent > 50000; -- data profiling is need here as the DETAILS of those OVER_BUDGETED subjects are required for furture analysis 

-- the cleanup (NULL values to "UNSSAIGNED", even if the the COUNT is 0, I'll treat it as NULL so the math doesn't break)
SELECT ss.subject_name, COALESCE(sf.actual_spent, 0) AS missing_data FROM school.subjects ss
LEFT JOIN school.finances sf ON ss.subject_name = sf.subject_name
WHERE sf.subject_name IS NULL;
SELECT * FROM school.finances;
SELECT * FROM school.subjects;
-- The ROI or EXECUTIVE reports (cost per student) to balance the cost do the company need
WITH report AS (SELECT ss.subject_name,
                COUNT(sf.actual_spent) OVER(PARTITION BY ss.subject_name) AS total_actual_spent,
				COUNT(sc.student_name) OVER(PARTITION BY ss.subject_name) AS total_student_count
				FROM school.subjects ss
				LEFT JOIN school.finances sf ON ss.subject_name = sf.subject_name
                LEFT JOIN school.teacher st ON ss.subject_name = st.subjects
                LEFT JOIN school.class sc ON st.name = sc.class_teacher)
SELECT subject_name, 
ROUND(COALESCE(total_actual_spent / NULLIF(total_student_count, 0), 0), 2) AS cost_per_student
FROM report; -- I was looking for 1(High Cost Subjects), 2(Ghosts subjects: high spending + low/ 0 students) 3(unfunded subjects, like English, history)
SELECT * FROM school.finances;
-- the budget alert(the school board needs risk management of their spending ---> create a report that labels each subject as "OVER BUDGET", "CRITICAL", "UNDER BUDGET")
WITH budget_management AS(SELECT ss.subject_name,
						  COALESCE(SUM(CASE WHEN LOWER(ss.subject_name) = 'english' THEN sf.actual_spent END), 0) AS total_actual_spent_in_English,
                          COALESCE(SUM(CASE WHEN LOWER(ss.subject_name) = 'history' THEN sf.actual_spent END), 0) AS total_acutal_spent_in_History,
                          COALESCE(SUM(CASE WHEN LOWER(ss.subject_name) = 'math' THEN sf.actual_spent END), 0) AS total_actual_spent_in_Math,
                          COALESCE(SUM(CASE WHEN LOWER(ss.subject_name) = 'science' THEN sf.actual_spent END), 0) AS total_actual_spent_in_Science,
                          COALESCE(SUM(CASE WHEN LOWER(ss.subject_name) = 'english' THEN sf.allocated_budget END), 0) AS total_allocated_budget_in_English,
                          COALESCE(SUM(CASE WHEN LOWER(ss.subject_name) = 'history' THEN sf.allocated_budget END), 0) AS total_allocated_budget_in_History,
                          COALESCE(SUM(CASE WHEN LOWER(ss.subject_name) = 'math' THEN sf.allocated_budget END), 0) AS total_allocated_budget_in_Math,
                          COALESCE(SUM(CASE WHEN LOWER(ss.subject_name) = 'science' THEN sf.allocated_budget END), 0) AS total_allocated_budget_in_Science
                          FROM school.subjects ss 
                          LEFT JOIN school.finances sf ON ss.subject_name = sf.subject_name
                          GROUP BY ss.subject_name)
SELECT DISTINCT
CASE WHEN total_actual_spent_in_English = 0 THEN 'no data'
			WHEN total_actual_spent_in_English > total_allocated_budget_in_English THEN "OVER BUDGET"
			WHEN total_actual_spent_in_English >= (total_allocated_budget_in_English * 0.90) THEN "CRITICAL" 
            ELSE "UNDER BUDGET" END AS English_final_budget_report,
CASE WHEN total_actual_spent_in_Math > total_allocated_budget_in_Math THEN "OVER BUDGET"
			WHEN total_actual_spent_in_Math >= (total_allocated_budget_in_Math * 0.90) THEN "CRITICAL" 
            ELSE "UNDER BUDGET" END AS Math_final_budget_report,
CASE WHEN total_actual_spent_in_Science > total_allocated_budget_in_Science THEN "OVER BUDGET"
	 WHEN total_actual_spent_in_Science >= (total_allocated_budget_in_Science * 0.90) THEN "CRITICAL"
     ELSE "UNDER BUDGET" END AS Science_final_budget_report,  
CASE WHEN total_acutal_spent_in_History > total_allocated_budget_in_History THEN "OVER BUDGET"
			WHEN total_acutal_spent_in_History >= (total_allocated_budget_in_History * 0.90) THEN "CRITICAL" 
            ELSE "UNDER BUDGET" END AS History_final_budget_report
FROM budget_management;
-- but the result is not satisfactory, prewviouly I was getting 4 rows in the result grid but noe there're 2 rows in the result even after using DISTINCT!

-- To remove duplicate I need to remove the bucketing it seems, let's see what happens
WITH budget_management AS(SELECT
						  COALESCE(SUM(CASE WHEN LOWER(ss.subject_name) = 'english' THEN sf.actual_spent END), 0) AS total_actual_spent_in_English,
                          COALESCE(SUM(CASE WHEN LOWER(ss.subject_name) = 'history' THEN sf.actual_spent END), 0) AS total_acutal_spent_in_History,
                          COALESCE(SUM(CASE WHEN LOWER(ss.subject_name) = 'math' THEN sf.actual_spent END), 0) AS total_actual_spent_in_Math,
                          COALESCE(SUM(CASE WHEN LOWER(ss.subject_name) = 'science' THEN sf.actual_spent END), 0) AS total_actual_spent_in_Science,
                          COALESCE(SUM(CASE WHEN LOWER(ss.subject_name) = 'english' THEN sf.allocated_budget END), 0) AS total_allocated_budget_in_English,
                          COALESCE(SUM(CASE WHEN LOWER(ss.subject_name) = 'history' THEN sf.allocated_budget END), 0) AS total_allocated_budget_in_History,
                          COALESCE(SUM(CASE WHEN LOWER(ss.subject_name) = 'math' THEN sf.allocated_budget END), 0) AS total_allocated_budget_in_Math,
                          COALESCE(SUM(CASE WHEN LOWER(ss.subject_name) = 'science' THEN sf.allocated_budget END), 0) AS total_allocated_budget_in_Science
                          FROM school.subjects ss 
                          LEFT JOIN school.finances sf ON ss.subject_name = sf.subject_name)
SELECT DISTINCT
CASE WHEN total_actual_spent_in_English = 0 THEN 'no data'
			WHEN total_actual_spent_in_English > total_allocated_budget_in_English THEN "OVER BUDGET"
			WHEN total_actual_spent_in_English >= (total_allocated_budget_in_English * 0.90) THEN "CRITICAL" 
            ELSE "UNDER BUDGET" END AS English_final_budget_report,
CASE WHEN total_actual_spent_in_Math > total_allocated_budget_in_Math THEN "OVER BUDGET"
			WHEN total_actual_spent_in_Math >= (total_allocated_budget_in_Math * 0.90) THEN "CRITICAL" 
            ELSE "UNDER BUDGET" END AS Math_final_budget_report,
CASE WHEN total_actual_spent_in_Science > total_allocated_budget_in_Science THEN "OVER BUDGET"
	 WHEN total_actual_spent_in_Science >= (total_allocated_budget_in_Science * 0.90) THEN "CRITICAL"
     ELSE "UNDER BUDGET" END AS Science_final_budget_report,  
CASE WHEN total_acutal_spent_in_History > total_allocated_budget_in_History THEN "OVER BUDGET"
			WHEN total_acutal_spent_in_History >= (total_allocated_budget_in_History * 0.90) THEN "CRITICAL" 
            ELSE "UNDER BUDGET" END AS History_final_budget_report
FROM budget_management; -- duplicates are finnaly removed by adding Distinct and removing group by clause

-- How I can make it dynamic and avoid redundency? WHAT CAN MAKE IT EASY like a piece of a CAKE

 SELECT * FROM school.finances;
SELECT * FROM school.subjects;
SELECT subject_name, allocated_budget, actual_spent
FROM school.finances
WHERE allocated_budget <= actual_spent;

SELECT ss.subject_name,
 COALESCE(SUM(sf.allocated_budget), 0) AS total_budget,
 COALESCE(SUM(sf.actual_spent), 0) AS total_spent,
CASE
   WHEN COALESCE(SUM(sf.allocated_budget), 0) = 0 THEN 'NO BUDGET ALLOCATED'
   WHEN SUM(sf.actual_spent) > SUM(sf.allocated_budget) THEN 'OVER BUDGET'
   WHEN SUM(sf.actual_spent) >= (SUM(sf.allocated_budget) * 0.90)  THEN 'CRITICAL'
   ELSE 'UNDER BUDGET'
END AS budget_status
FROM school.subjects ss
LEFT JOIN school.finances sf ON ss.subject_name = sf.subject_name
GROUP BY ss.subject_name;

-- The 'Elite versus Struggling' efficiency Ratio
SELECT * FROM school.finances;
SELECT * FROM school.class;
SELECT * FROM school.teacher;
WITH efficiency_report AS(SELECT st.name,
                       SUM(sf.actual_spent)AS total_spent,
                       COUNT(DISTINCT sc.roll_number) AS total_students
					   FROM school.finances sf
					   INNER JOIN school.teacher st ON st.subjects = sf.subject_name
			           INNER JOIN school.class sc ON sc.class_teacher = st.name 
					   GROUP BY st.name)
SELECT name, total_spent, total_students,
	CASE
		WHEN total_spent/ NULLIF(total_students, 0) > 500 THEN "High Investment"
        WHEN total_spent/ NULLIF(total_students, 0) BETWEEN 200 AND 500 THEN "Standard"
        WHEN total_spent/ NULLIF(total_students, 0) < 200 THEN "Budget Efficient"
	END AS Elite_versus_struggling
FROM efficiency_report;

-- The ghost department Audit
SELECT * FROM school.subjects;
SELECT * FROM school.finances;
SELECT * FROM school.class;
SELECT * FROM school.teacher;
WITH ghost_dept AS(SELECT ss.subject_name,
				COALESCE(SUM(sf.allocated_budget), 0) AS total_budget,
                COUNT(sc.roll_number) AS total_students
				FROM school.subjects ss
			    LEFT JOIN school.finances sf ON ss.subject_name = sf.subject_name
                LEFT JOIN school.teacher st ON st.subjects = sf.subject_name
                LEFT JOIN school.class sc ON sc.class_teacher = st.name
                GROUP BY ss.subject_name)
SELECT subject_name,
CASE
    WHEN total_budget = 0 AND total_students = 0 THEN 'Ghost dept'
    ELSE 'Active' END AS department_analysis
FROM ghost_dept;

-- the 'OVER ALLOCATED' warming
WITH over_allocated AS (SELECT ss.subject_name,
                       COALESCE(SUM(sf.allocated_budget), 0) AS total_budget,
                       COALESCE(SUM(sf.actual_spent), 0) AS total_spent
                       FROM school.subjects ss
                       LEFT JOIN school.finances sf ON ss.subject_name = sf.subject_name
                       GROUP BY ss.subject_name)
SELECT *, (total_spent -  total_budget) AS Surplus
FROM over_allocated
WHERE total_budget > (2 * total_spent);

-- Peer Benchmarking ("subject vs peer" benchmark):
WITH benchmarks AS(SELECT subject_name,
                  COALESCE(SUM(actual_spent) OVER(PARTITION BY subject_name),0) AS total_spendidng_per_dept
                  FROM school.finances),
    benchmarking AS(SELECT subject_name, total_spendidng_per_dept,
                    ROUND(AVG(actual_spent) OVER(PARTITION BY total_spendidng_per_dept), 2) AS school_wide_average
                    FROM benchmarks)
SELECT  DISTINCT subject_name, total_spendidng_per_dept, school_wide_average
FROM benchmarking; -- wrong code

-- Peer Benchmarking ("subject vs peer" benchmark):
WITH department_spending AS(SELECT ss.subject_name,
							COALESCE(SUM(sf.actual_spent), 0) AS actual_spent_per_department
                            FROM school.subjects ss
                            LEFT JOIN school.finances sf ON ss.subject_name = sf.subject_name
                            GROUP BY ss.subject_name),
 school_averages AS(SELECT subject_name, actual_spent_per_department,
                    (SELECT AVG(actual_spent_per_department)  FROM department_spending) AS school_wide_average
                    FROM department_spending)
SELECT subject_name, actual_spent_per_department,
ROUND(school_wide_average, 2) AS school_wide_average,
CASE
    WHEN actual_spent_per_department > school_wide_average
    THEN ROUND(actual_spent_per_department - school_wide_average, 2)
ELSE 0
END AS OVER_SPENDING,
CASE
    WHEN actual_spent_per_department < school_wide_average
    THEN ROUND(actual_spent_per_department - school_wide_average, 2)
    ELSE 0
END AS UNDER_SPENDING
FROM school_averages;
SHOW DATABASES;
USE school;
SHOW TABLES FROM school;
-- cost per student
 WITH spend AS (
    SELECT subject_name, SUM(actual_spent) AS total_spent
    FROM school.finances
    GROUP BY subject_name
),
students AS (
    SELECT st.subjects AS subject_name,
           COUNT(DISTINCT sc.roll_number) AS total_students
    FROM school.teacher st
    INNER JOIN school.class sc ON sc.class_teacher = st.name
    GROUP BY st.subjects
)
SELECT ss.subject_name,
       COALESCE(sp.total_spent, 0)   AS total_spent,
       COALESCE(sd.total_students, 0) AS total_students,
       ROUND(COALESCE(sp.total_spent / NULLIF(sd.total_students, 0), 0), 2) AS cost_per_student
FROM school.subjects ss
LEFT JOIN spend sp    ON sp.subject_name = ss.subject_name
LEFT JOIN students sd ON sd.subject_name = ss.subject_name;
SET SQL_SAFE_UPDATES = 0;
UPDATE school.teacher SET subjects = 'library' WHERE subjects = 'liabrary';

UPDATE school.teacher SET joining_date = NULL WHERE teacher_id = 131;
SET SQL_SAFE_UPDATES = 1;