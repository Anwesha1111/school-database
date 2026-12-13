SELECT * FROM school.class;
#the total number of students in the class
SELECT COUNT(roll_number) AS total_students
FROM school.class;

#calculate the average marks for the entire school
SELECT AVG(marks) AS avgerage_school_marks
FROM school.class;

#list of every class teacher and the highest percentage found in their class
SELECT class_teacher, MAX(percentage) AS highest_percentages_per_teacher
FROM school.class
GROUP BY class_teacher
ORDER BY highest_percentages_per_teacher DESC;
#but I made a mistake of writing count instead of max function

#find min and max marks for each teacher's class but those who have more than 1 students
SELECT MAX(marks) AS highest_marks, MIN(marks) AS lowest_marks, COUNT(roll_number) AS total_students, class_teacher
FROM school.class
GROUP BY class_teacher
HAVING total_students > 1
ORDER BY highest_marks DESC;
# it took a lot of time to figure out this query and i could not write lowest_marks because i was adding it in the order by clause. but that was not necessary. it was throwing an error

#list the class teacher & their avg % but only show teachersd whose avg% is 80 or higher 80
SELECT class_teacher, ROUND(AVG(percentage),2) AS avg_per
FROM school.class
GROUP BY class_teacher
HAVING AVG(percentage) >= 80;
#round function i knew and used only round(avg(per)) this i wrote this but instead i had to write round(avg(per),2)

#difference between highest and lowest for each teach's class,then show the teacher who has the student with the highest mark
SELECT class_teacher, MAX(marks) - MIN(marks) AS mark_spread
FROM school.class
GROUP BY class_teacher
ORDER BY mark_spread DESC;

#difference between highest and lowest for each teach's class,then show the top 5 teachers who have the student with the highest mark
SELECT class_teacher, MAX(marks) - MIN(marks) AS mark_spread
FROM school.class
GROUP BY class_teacher
ORDER BY mark_spread DESC
LIMIT 5;

#teacher performance
SELECT AVG(marks) AS avg_score, class_teacher 
FROM school.class
WHERE grade = 'A'
GROUP BY class_teacher
HAVING  AVG(marks) >= 80
ORDER BY avg_score DESC;
#it ws right for high grade students but if i just to go throuh the entire class i do not need to use where clause which is making it more advanced, so the final query down below
 
#teacher performance
SELECT AVG(marks) AS avg_score, class_teacher 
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
SELECT student_name, marks,
Rank() OVER(PARTITION BY class_teacher) AS each_marks
FROM school.class
ORDER BY each_marks DESC;
#faulty code

#group by column grade column and count the occurrence
SELECT grade, COUNT(grade) AS total_grade, class_teacher
FROM school.class
GROUP BY grade, class_teacher
ORDER BY grade;
#correct logic

#show the student_name, class_teeacher & marks
SELECT student_name,
RANK() OVER(PARTITION BY class_teacher ORDER BY marks DESC) AS STU_rank
FROM school.class;
#highperformance students whose marks are > 90
WITH high_performance AS(SELECT student_name, class_teacher
						 FROM school.class
                         WHERE marks > 90)
SELECT *
FROM  high_performance;

#avg for whole school, and compare them to the average(e.g. marks, school_avg)
WITH school_avg AS (SELECT ROUND(AVG(marks),2) AS avgr,
					student_name,
                    marks,
                    class_teacher
                    FROM school.class
                    GROUP BY student_name, marks, class_teacher)
SELECT student_name,
AVG(marks) AS total_avg
FROM school_avg
GROUP BY student_name;

#list of every students, marks, and running total of marks for entire school
WITH school_total AS(SELECT student_name,
                      marks,
                      SUM(marks) OVER(ORDER BY roll_number DESC) AS running_total
                      FROM school.class)
SELECT running_total,
marks
FROM  school_total
WHERE running_total > marks;

#PERCENTAGE OF TOTAL:show each student nam, marks, in next column ahow avg marks of their specific class
WITH school_class_avg AS(SELECT student_name,
                          marks,
                          AVG(marks) OVER(PARTITION BY class_teacher) AS ave_marks
						 FROM school.class)
SELECT ave_marks
FROM  school_class_avg;

#a coloumn that shows the avg marks for that specific teacher's class, difference between students individual marks and their class average
WITH school_avg AS(SELECT student_name,
                   class_teacher,
                   marks,
                   AVG(marks) OVER(PARTITION BY class_teacher) AS avg_per_classteacher
                   FROM school.class)
SELECT marks - avg_per_classteacher AS math
FROM school_avg;
#note the students with positive numbers are performing their class average and negative number are trailing behind their class averages (it can stocks or employee for different DataBase)

#the toppers list: rank every student with their own class, then show students who are the rank topper for their respective teacher
 WITH cte AS(SELECT student_name,
		     class_teacher, RANK() OVER(PARTITION BY class_teacher ORDER BY  marks DESC) AS topper
             FROM school.class)
SELECT topper, student_name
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

#avobe average:calculate the ave marks,student_name, marks, show only the students whose marks are greater than their class avg
WITH school_avg AS(SELECT student_name,
                   class_teacher,
                   marks,
                   AVG(marks) OVER(PARTITION BY class_teacher) AS avg_per_classteacher
                   FROM school.class)
SELECT student_name, marks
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

#ranking inside erach teacher(or it could be ranking under each manager as well)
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
SELECT marks, total_class_average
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

#The new challenge(level expert)
WITH Rolling_avg AS(SELECT student_name,
			marks,
			class_teacher,
            AVG(marks) OVER(PARTITION BY class_teacher ORDER BY roll_number) AS rolling_class_avg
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

-- same question answer using window function
SELECT subjects, SUM(salary) OVER(ORDER BY subjects) AS overpaid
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
WHERE salary > 50000 AND marks >80;

-- salary and subject audit(the school management system)
SELECT name, subjects, salary
FROM school.teacher
WHERE YEAR(joining_date) BETWEEN 2016 AND 2020;

-- high performance class teacher search
SELECT sc.student_name, sc.marks, st.ranking, st.joining_date
FROM school.class AS sc
INNER JOIN school.teacher AS st ON sc.class_teacher = st.name
WHERE sc.marks >= 90;

-- department head view
SELECT st.subjects, st.name, COUNT(sc.student_name) AS student_count
FROM school.teacher st 
INNER JOIN school.class sc ON st.name = sc.class_teacher
GROUP BY  st.subjects, st.name;

-- the comparative analysis
SELECT sc.student_name, sc.marks, st.name, st.salary
FROM school.teacher st 
INNER JOIN school.class sc ON st.name = sc.class_teacher
GROUP BY sc.student_name, sc.marks, st.name, st.salary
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
SELECT st.name AS teacher_room, COALESCE(sc.student_name, 'non_assigned') AS statuses
FROM school.teacher st 
LEFT JOIN school.class sc ON st.name = sc.class_teacher
WHERE sc.student_name IS NULL;

-- mastering data comperison and losing rows
WITH rnk AS(SELECT student_name, class_teacher, marks,
			RANK() OVER(PARTITION BY marks ORDER BY grade) AS rank_of_student
			FROM school.class)
SELECT student_name, marks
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

-- Salary deviation
WITH sal_dev AS(SELECT name, salary, AVG(salary) OVER() AS avg_salary_of_the_school
                FROM school.teacher
                WHERE salary IS NOT NULL)
SELECT salary - avg_salary_of_the_school AS deviation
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
SELECT ROUND(salary / school_budget * 100, 2) AS total_burn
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

-- the ACADEMIC safety net
WITH cte AS(SELECT student_name, marks,
            AVG(marks) OVER(PARTITION BY class_teacher) AS class_average, #as i dont have any class segregation, i used eacg class teacher as a class
            AVG(marks) OVER() AS total_avg_marks
			FROM school.teacher st 
			INNER JOIN school.class sc ON st.name = sc.class_teacher)
SELECT *
FROM cte
WHERE marks > total_avg_marks AND marks < class_average;
 #not right morew insight is needed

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
WHERE  joining_date >= (SELECT FROM_DAYS(AVG(TO_DAYS(joining_date))) AS joining_standard_date FROM school.teacher WHERE LOWER(ranking) = 'senior teacher');
-- I could also use----> SELECT UNIXTIME(AVG(UNIX_TIMESTAMP(joining_date))) AS joining_standard_date FROM school.teacher)

-- the salary burn
WITH cte AS(SELECT SUM(CASE WHEN LOWER(subjects) = 'math' THEN salary END) AS total_math_salary,
            SUM(CASE WHEN LOWER(subjects) = 'science' THEN salary
                 WHEN LOWER(subjects) = 'pysics' THEN salary END) AS total_science_salary
                 FROM school.teacher)
SELECT ROUND(SUM(total_math_salary / total_science_salary) * 100, 2)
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
SELECT CASE WHEN total_absent_students > 5 THEN 'Needs Review' ELSE 'Attendance Healthy' END AS report_card
FROM report;
-- THE multi table audit
SELECT sf.subject_name, ss.head_of_department, st.name, SUM(sf.actual_spent) OVER() AS tot_spent
FROM school.teacher st
INNER JOIN school.subjects ss ON st.subjects = ss.subject_name
INNER JOIN school.finances sf ON ss.subject_name = sf.subject_name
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
FROM percentile; -- no need to use any group by(date column) because it'll have provided a complete different result, But as I's looking for the entire table(I'll do granularity)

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
-- to catch all at once instead of hardcoding each room number, how to make it dynamic to fetch all the room number from 101 to 199 so on & so forth (as follows)
SELECT subject_name, 
CASE WHEN LOWER(room_number) LIKE 'room 1%' THEN 'Ground Floor'
     WHEN LOWER(room_number) LIKE 'room 2%' THEN 'First Floor'
     ELSE 'Lab Wing' END AS wing_location
FROM school.subjects;