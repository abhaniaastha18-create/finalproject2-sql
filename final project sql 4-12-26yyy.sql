CREATE DATABASE College;
USE College;

CREATE TABLE Students (
    StudentID INT PRIMARY KEY,
    FirstName VARCHAR(50),
    LastName VARCHAR(50),
    Email VARCHAR(100),
    BirthDate DATE,
    EnrollmentDate DATE
);
INSERT INTO Students
(StudentID, FirstName, LastName, Email, BirthDate, EnrollmentDate)
VALUES
(1, 'John', 'Doe', 'john.doe@email.com', '2000-01-15', '2022-08-01'),
(2, 'Jane', 'Smith', 'jane.smith@email.com', '1999-05-25', '2021-08-01');
select * from students
CREATE TABLE Courses (
    CourseID INT PRIMARY KEY,
    CourseName VARCHAR(100),
    DepartmentID INT,
    Credits INT
);
INSERT INTO Courses
(CourseID, CourseName, DepartmentID, Credits)
VALUES
(101, 'Introduction to SQL', 1, 3),
(102, 'Data Structures', 2, 4);
select * from courses 
CREATE TABLE Instructors (
    InstructorID INT PRIMARY KEY,
    FirstName VARCHAR(50),
    LastName VARCHAR(50),
    Email VARCHAR(100),
    DepartmentID INT
);
INSERT INTO Instructors
(InstructorID, FirstName, LastName, Email, DepartmentID)
VALUES
(1, 'Alice', 'Johnson', 'alice.johnson@univ.com', 1),
(2, 'Bob', 'Lee', 'bob.lee@univ.com', 2);
select *from instructors
CREATE TABLE Enrollment (
    EnrollmentID INT PRIMARY KEY,
    StudentID INT,
    CourseID INT,
    EnrollmentDate DATE,
    FOREIGN KEY (StudentID) REFERENCES Students(StudentID),
    FOREIGN KEY (CourseID) REFERENCES Courses(CourseID)
);
INSERT INTO Enrollment
(EnrollmentID, StudentID, CourseID, EnrollmentDate)
VALUES
(1, 1, 101, '2022-08-01'),
(2, 2, 102, '2021-08-01');
SELECT * FROM Enrollment;
CREATE TABLE Departments (
    DepartmentID INT PRIMARY KEY,
    DepartmentName VARCHAR(100)
);
INSERT INTO Departments
(DepartmentID, DepartmentName)
VALUES
(1, 'Computer Science'),
(2, 'Mathematics');
SELECT * FROM Departments;

INSERT INTO Students VALUES
(3, 'Rahul', 'Sharma', 'rahul@gmail.com',
 '2002-05-15', '2023-08-01');
SELECT * FROM Students;
UPDATE Students
SET Email = 'rahul123@gmail.com'
WHERE StudentID = 3;
DELETE FROM Students
WHERE StudentID = 3;

INSERT INTO Courses VALUES
(103, 'Python', 1, 4);
SELECT * FROM Courses;
UPDATE Courses
SET Credits = 5
WHERE CourseID = 103;
DELETE FROM Courses
WHERE CourseID = 103;
INSERT INTO Instructors VALUES
(3, 'David', 'Smith', 'david@univ.com', 1);
SELECT * FROM Instructors;
UPDATE Instructors
SET Email = 'david123@univ.com'
WHERE InstructorID = 3;
DELETE FROM Instructors
WHERE InstructorID = 3;

INSERT INTO Departments VALUES
(3, 'Information Technology');
SELECT * FROM Departments;
UPDATE Departments
SET DepartmentName = 'IT'
WHERE DepartmentID = 3;
DELETE FROM Departments
WHERE DepartmentID = 3;

INSERT INTO Enrollment VALUES
(3, 1, 101, '2023-08-01');
SELECT * FROM Enrollment;
UPDATE Enrollment
SET EnrollmentDate = '2024-08-01'
WHERE EnrollmentID = 3;
DELETE FROM Enrollment
WHERE EnrollmentID = 3;
select
students.studentsid,
students.firstname,
students.lastname,
students.enrollmentdate
from students
join enrollment
on students.studentsid=enrollment.studentsid
where enrollment.enrollmentdate  > '2022-12-31';
select
courses.courseid,
courses.coursesname,
department.departmentname
from courses
join courses
on courses.coursesid=department.departmentname
where department.departmentname="maths"
limit 5;
select
 courses.courseid,
 courses.coursename,
 count(distinct enrollment.student.id)as students
 from courses
 join enrollment
 on courses.coursesid=enrollment.courseid
 group by courses.courses.id,courses.coursename	
 having count (distinct enrollment.student.id)>5;
 SELECT
    Students.StudentID,
    Students.FirstName,
    Students.LastName
FROM Students
JOIN Enrollment
ON Students.StudentID = Enrollment.StudentID
JOIN Courses
ON Enrollment.CourseID = Courses.CourseID
WHERE Courses.CourseName IN
('Introduction to SQL', 'Data Structures')
GROUP BY
    Students.StudentID,
    Students.FirstName,
    Students.LastName
HAVING COUNT(DISTINCT Courses.CourseName) = 2;
SELECT DISTINCT
    Students.StudentID,
    Students.FirstName,
    Students.LastName,
    Courses.CourseName
FROM Students
JOIN Enrollment
ON Students.StudentID = Enrollment.StudentID
JOIN Courses
ON Enrollment.CourseID = Courses.CourseID
WHERE Courses.CourseName IN
('Introduction to SQL', 'Data Structures');
SELECT AVG(Credits) AS AverageCredits
FROM Courses;
ALTER TABLE Instructors
ADD Salary DECIMAL(10,2);
SELECT
    Departments.DepartmentName,
    COUNT(DISTINCT Enrollment.StudentID) AS TotalStudents
FROM Departments
JOIN Courses
ON Departments.DepartmentID = Courses.DepartmentID
JOIN Enrollment
ON Courses.CourseID = Enrollment.CourseID
GROUP BY Departments.DepartmentID, Departments.DepartmentName;
SELECT
    Students.StudentID,
    Students.FirstName,
    Students.LastName,
    Courses.CourseName
FROM Students
INNER JOIN Enrollment
ON Students.StudentID = Enrollment.StudentID
INNER JOIN Courses
ON Enrollment.CourseID = Courses.CourseID;
SELECT
    Students.StudentID,
    Students.FirstName,
    Students.LastName,
    Courses.CourseName
FROM Students
LEFT JOIN Enrollment
ON Students.StudentID = Enrollment.StudentID
LEFT JOIN Courses
ON Enrollment.CourseID = Courses.CourseID;
SELECT
    StudentID,
    FirstName,
    LastName
FROM Students
WHERE StudentID IN (
    SELECT StudentID
    FROM Enrollment
    WHERE CourseID IN (
        SELECT CourseID
        FROM Enrollment
        GROUP BY CourseID
        HAVING COUNT(DISTINCT StudentID) > 10
    )
);
SELECT
    StudentID,
    EnrollmentDate,
    YEAR(EnrollmentDate) AS EnrollmentYear
FROM Enrollment;
SELECT
    InstructorID,
    CONCAT(FirstName, ' ', LastName) AS FullName
FROM Instructors;
SELECT
    EnrollmentID,
    StudentID,
    CourseID,
    COUNT(*) OVER (
        ORDER BY EnrollmentID
    ) AS RunningTotal
FROM Enrollment;
SELECT
    Students.StudentID,
    Students.FirstName,
    Students.LastName,
    Enrollment.EnrollmentDate,
    CASE
        WHEN Enrollment.EnrollmentDate <
             DATE_SUB(CURDATE(), INTERVAL 4 YEAR)
        THEN 'Senior'
        ELSE 'Junior'
    END AS StudentStatus
FROM Students
JOIN Enrollment
ON Students.StudentID = Enrollment.StudentID;
 
video link ---https://drive.google.com/file/d/1IXHV_PrsOIRjfY0Sq8iu41mtYmvR6BW0/view?usp=sharing

