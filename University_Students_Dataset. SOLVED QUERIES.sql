-- UNIVERSITY STUDENTS DATASET SOLVED SHEET

select *from university_students_dataset;

-- Q1:Display the names and majors of all students whose GPA is above 3.5 and age is less than 22.

SELECT Name ,Major 
FROM university_students_dataset
WHERE GPA > 3.5 AND Age < 22;
-- This SQL query retrieves the names and majors of students who meet two conditions: they must have a GPA higher than 3.5 and be younger than 22 years old. It filters the data in the university_students_dataset table to show only students who are both academically strong and relatively young.

-- Q2:List all students ordered by GPA in descending order, and for students with the same GPA, order them by age ascending.

SELECT Name ,GPA ,Age
FROM university_students_dataset
ORDER BY GPA desc ,Age asc;
-- This SQL query lists all students sorted primarily by their GPA in descending order, so students with higher GPAs appear first. If two or more students have the same GPA, they are then ordered by age in ascending order, showing the younger student first.

-- Q3:Find the average GPA of students in each major.
SELECT Major ,avg(GPA)
FROM university_students_dataset
GROUP BY Major;
-- This SQL query calculates the average GPA for students in each major. It groups the records by the Major field and then uses the AVG() function to determine the mean GPA for students within each group.

-- Q4:Find the average GPA and number of students for each major, but only include majors where more than 5 students are enrolled.
SELECT Major ,avg(GPA) ,COUNT(StudentID)
FROM university_students_dataset
GROUP BY Major
HAVING COUNT(StudentID) > 5;
-- This SQL query calculates both the average GPA and the total number of students for each major. It groups records by the major and only includes majors that have more than five students enrolled.

-- Q5:List all students who enrolled before 2022-01-01 and have a GPA greater than the average GPA of all students. 
SELECT Name, Major, GPA, EnrollmentDate
FROM university_students_dataset
WHERE EnrollmentDate < '2022-01-01'
AND GPA > (SELECT AVG(GPA) FROM university_students_dataset);
-- This query lists students who enrolled before January 1, 2022, and whose GPA is higher than the overall average GPA of all students. It uses a subquery to compare each student's GPA with the average GPA in the dataset

-- Q6:Group students by gender and show total students, average GPA, and maximum GPA per gender.Only include genders where average GPA > 3.0.
SELECT Gender ,COUNT(*) ,avg(GPA) ,max(GPA)
FROM university_students_dataset
GROUP BY Gender
HAVING avg(GPA) > 3.0;
-- This SQL query groups students based on gender and calculates the total number of students, the average GPA, and the highest GPA within each gender group. The HAVING clause filters the results to include only those gender groups whose average GPA is greater than 3.0

-- Q7:Find all students whose GPA is higher than the average GPA of their major.
SELECT Name, Major, GPA
FROM university_students_dataset AS s
WHERE GPA > (
    SELECT AVG(GPA)
    FROM university_students_dataset
    WHERE Major = s.Major
    );
-- This query retrieves students whose GPA is above the average GPA of other students in the same major. It uses a subquery to calculate the average GPA for each major and compares each student's GPA against that major-specific average.

-- Q8:Find the top 3 majors with the highest number of students, sorted by count descending.
SELECT Major, COUNT(StudentID) AS StudentCount
FROM university_students_dataset
GROUP BY Major
ORDER BY StudentCount DESC
LIMIT 3;
-- This query identifies the three majors with the highest number of enrolled students. It groups students by major, counts how many students are in each major, sorts the results in descending order based on the count, and returns only the top three.


-- Q9:Display the 5 most recently enrolled students (based on enrollment_date) along with their names, majors, and GPAs.
SELECT Name, Major, GPA, EnrollmentDate
FROM university_students_dataset
ORDER BY EnrollmentDate DESC
LIMIT 5;
-- This query retrieves the five most recently enrolled students by sorting the records in descending order based on the enrollment date. It displays each student's name, major, GPA, and enrollment date.

-- Q10:Find the youngest student in each major and display their name, age, and major.
SELECT Name, Age, Major
FROM university_students_dataset
WHERE (Major, Age) IN (
    SELECT Major, MIN(Age)
    FROM university_students_dataset
    GROUP BY Major
);
-- This query finds the youngest student in each major by grouping students by major and selecting the minimum age for each group. It then displays the name, age, and major of those youngest students.


-- Q11:Group by major and show majors where the maximum GPA - minimum GPA > 1.5 (indicating high variation).
SELECT Major, 
MAX(GPA) AS MaxGPA, 
MIN(GPA) AS MinGPA,
(MAX(GPA) - MIN(GPA)) AS GPA_Variation
FROM university_students_dataset
GROUP BY Major
HAVING (MAX(GPA) - MIN(GPA)) > 1.5;
-- This query groups students by major and calculates the difference between the highest and lowest GPA within each major. It displays only those majors where the GPA variation is greater than 1.5, indicating a wide academic performance range among students in that major.

-- Q12:For each major, display:total number of students,average GPA,earliest enrollment date,Then order the result by average GPA descending.
SELECT Major,
COUNT(StudentID) AS Total_Students,
AVG(GPA) AS Average_GPA,
MIN(EnrollmentDate) AS Earliest_Enrollment
FROM university_students_dataset
GROUP BY Major
ORDER BY Average_GPA DESC;
-- This query groups students by their major and calculates the total number of students, the average GPA, and the earliest enrollment date for each major. It then sorts the results in descending order based on the average GPA.



