CREATE DATABASE school;
USE school;

CREATE TABLE school.class(roll_number INT(3) PRIMARY KEY, --int doesnt need (3) its simply writeint withoutt anyy numbers mentioned inside the bracket
 class_teacher VARCHAR(25),
 student_name VARCHAR(25),
 marks INT(3), --int doesnt need (3) its simply writeint withoutt anyy numbers mentioned inside the bracket
 percentage FLOAT(10,2), grade VARCHAR(2)
 );
 SELECT * FROM school.class;
 
 DROP TABLE IF EXISTS school.class;
 
 CREATE TABLE school.class(roll_number INT PRIMARY KEY,
 class_teacher VARCHAR(25),
 student_name VARCHAR(25),
 marks INT,
 percentage FLOAT(10,2), --float doesnt need (3) its simply writefloat withoutt anyy numbers mentioned inside the bracket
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
  (103, 'Mrs. Aditi Banerjee Sharkhel', 'Ayushman Abhi Mukherjee', 65, 65.67, 'D'), --too big namecharacters forname section its 28bigger than25 that was specified
  (104, 'Mrs. Anwesha Misra Joarder', 'Shriya Joarder', ,90, 82, 82.12, 'B'),
  (105, 'Mrs. Sarada Devi', 'Agradeep Misra', 98, 98.50, 'A+'),
  (101,  'Mr. Saroj Misra' 'Suvankar Joarder' 98, 98.56, 'A+'); --101same numbers usedfor the primarykey
  
  ALTER TABLE school.class MODIFY COLUMN class_teacher VARCHAR(100);
   ALTER TABLE school.class MODIFY COLUMN student_name   VARCHAR(100);
   
   INSERT INTO school.class (roll_number, class_teacher, student_name, marks, percentage, grade)
VALUES 
(101, 'Mrs. Rupa Sharkhel Misra', 'Anwesha Mishra', 86, 86.14, 'B'),
(102, 'Mr. Ashutosh Misra', 'Ayushmika Dey', 75, 75.12, 'C'),
(103, 'Mrs. Aditi Banerjee Sharkhel', 'Ayushman Abhi Mukherjee', 65, 65.67, 'D'),
(104, 'Mrs. Anwesha Misra Joarder', 'Shriya Joarder', 82, 82.12, 'B'),
(105, 'Mrs. Sarada Devi', 'Agradeep Misra', 98, 98.50, 'A+'),
(106, 'Mr. Saroj Misra', 'Suvankar Joarder', 98, 98.56, 'A+');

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
COUNT(roll_number) AS total_student
FROM school.class
GROUP BY student_name, marks;
SELECT COUNT(roll_number) AS total_student FROM school.class; 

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

ALTER TABLE school.class
ADD CONSTRAINT fk_teacher_name
FOREIGN KEY (class_teacher)
REFERENCES school.teacher(name);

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



SELECT * FROM school.teacher;
SELECT COUNT(name) AS total_teacher FROM school.teacher;
SELECT DISTINCT subjects,
SUM(salary) OVER(PARTITION BY subjects) AS overpaid
FROM school.teacher;

-- or using cte
WITH overpaid AS(SELECT subjects,
                 SUM(salary) OVER(PARTITION BY subjects) AS high_salary
                 FROM school.teacher)
SELECT DISTINCT subjects, high_salary
FROM overpaid;

INSERT INTO school.teacher(name, teacher_id, subjects, age, salary, joining_date, ranking)
VALUES('Mrs. piu Sarkar', 131, 'math', 58, NULL, '2099-06-14', 'senior teacher'),
('Mr. Debosmit Banik', 132, 'math', 64, NULL, '1996-06-14', 'senior teacher'),
('Mrs. Rupanajana Lahiri', 133, 'physical_education', 77, NULL, '1998-06-14', 'senior teacher');