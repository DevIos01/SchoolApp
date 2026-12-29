-- Labb 3 - SchoolDB
-- Bygger vidare på databasen från labb 2.
-- Ändrat efter feedback på labb 2:
--   1. Alla tabeller och kolumner har engelska namn.
--   2. Bokstavsbetygen ligger i en egen tabell (Grades) som StudentGrades pekar på.

USE master;
GO
DROP DATABASE IF EXISTS SchoolDB;
GO
-- Svensk sortering, så att Å, Ä och Ö hamnar sist i alfabetet
CREATE DATABASE SchoolDB COLLATE Finnish_Swedish_CI_AS;
GO
USE SchoolDB;
GO

-- Tabeller
-- IDENTITY gör att databasen själv sätter nästa id när programmet lägger till en rad

CREATE TABLE Roles (
    RoleId INT IDENTITY PRIMARY KEY,
    Name NVARCHAR(50) NOT NULL
);

CREATE TABLE Staff (
    StaffId INT IDENTITY PRIMARY KEY,
    FirstName NVARCHAR(50) NOT NULL,
    LastName NVARCHAR(50) NOT NULL,
    Email NVARCHAR(100),
    HireDate DATE NOT NULL,
    RoleId INT NOT NULL FOREIGN KEY REFERENCES Roles(RoleId)
);

CREATE TABLE Classes (
    ClassId INT IDENTITY PRIMARY KEY,
    Name NVARCHAR(10) NOT NULL,
    StartYear INT NOT NULL,
    TeacherId INT NOT NULL FOREIGN KEY REFERENCES Staff(StaffId)
);

CREATE TABLE Students (
    StudentId INT IDENTITY PRIMARY KEY,
    FirstName NVARCHAR(50) NOT NULL,
    LastName NVARCHAR(50) NOT NULL,
    PersonalNumber NVARCHAR(13) NOT NULL UNIQUE,
    Email NVARCHAR(100),
    ClassId INT NOT NULL FOREIGN KEY REFERENCES Classes(ClassId)
);

CREATE TABLE Courses (
    CourseId INT IDENTITY PRIMARY KEY,
    CourseCode NVARCHAR(20) NOT NULL,
    Name NVARCHAR(100) NOT NULL,
    Points INT NOT NULL
);

-- Ny tabell: alla betyg som går att sätta
CREATE TABLE Grades (
    GradeId INT IDENTITY PRIMARY KEY,
    Letter CHAR(1) NOT NULL
);

CREATE TABLE StudentGrades (
    StudentGradeId INT IDENTITY PRIMARY KEY,
    StudentId INT NOT NULL FOREIGN KEY REFERENCES Students(StudentId),
    CourseId INT NOT NULL FOREIGN KEY REFERENCES Courses(CourseId),
    TeacherId INT NOT NULL FOREIGN KEY REFERENCES Staff(StaffId),
    GradeId INT NOT NULL FOREIGN KEY REFERENCES Grades(GradeId),
    GradeDate DATE NOT NULL
);
GO

-- Exempeldata (mer än i labb 2)

INSERT INTO Roles (Name) VALUES
('Lärare'),
('Administratör'),
('Rektor'),
('Kurator'),
('Vaktmästare');

INSERT INTO Staff (FirstName, LastName, Email, HireDate, RoleId) VALUES
('Anna', 'Lindqvist', 'anna.lindqvist@skolan.se', '2015-08-15', 1),
('Karim', 'Saleh', 'karim.saleh@skolan.se', '2019-08-12', 1),
('Maria', 'Johansson', 'maria.johansson@skolan.se', '2021-01-10', 1),
('Per', 'Sjöberg', 'per.sjoberg@skolan.se', '2012-06-01', 3),
('Eva', 'Holm', 'eva.holm@skolan.se', '2018-03-20', 2),
('Johan', 'Åkesson', 'johan.akesson@skolan.se', '2022-08-15', 1),
('Sofia', 'Ek', 'sofia.ek@skolan.se', '2020-02-03', 4),
('Lars', 'Nyberg', 'lars.nyberg@skolan.se', '2016-10-17', 5);

INSERT INTO Classes (Name, StartYear, TeacherId) VALUES
('NA24a', 2024, 1),
('TE24b', 2024, 2),
('SA23a', 2023, 3),
('EK25a', 2025, 6);

INSERT INTO Students (FirstName, LastName, PersonalNumber, Email, ClassId) VALUES
('Ella', 'Berg', '20080312-1234', 'ella.berg@elev.skolan.se', 1),
('Noah', 'Svensson', '20080521-2345', 'noah.svensson@elev.skolan.se', 2),
('Maja', 'Karlsson', '20081104-3456', 'maja.karlsson@elev.skolan.se', 1),
('Liam', 'Ahmed', '20070917-4567', 'liam.ahmed@elev.skolan.se', 3),
('Alva', 'Nordin', '20080130-5678', 'alva.nordin@elev.skolan.se', 2),
('Oscar', 'Öberg', '20080708-6789', 'oscar.oberg@elev.skolan.se', 1),
('Wilma', 'Åström', '20070225-7890', 'wilma.astrom@elev.skolan.se', 3),
('Hugo', 'Lindgren', '20080914-8901', 'hugo.lindgren@elev.skolan.se', 2),
('Sara', 'Hassan', '20071201-9012', 'sara.hassan@elev.skolan.se', 3),
('Leo', 'Eriksson', '20080419-1122', 'leo.eriksson@elev.skolan.se', 1);

INSERT INTO Courses (CourseCode, Name, Points) VALUES
('MATMAT01c', 'Matematik 1c', 100),
('SVESVE01', 'Svenska 1', 100),
('ENGENG05', 'Engelska 5', 100),
('FYSFYS01a', 'Fysik 1a', 150),
('HISHIS01b', 'Historia 1b', 100);

INSERT INTO Grades (Letter) VALUES
('A'), ('B'), ('C'), ('D'), ('E'), ('F');

-- GradeId: 1 = A, 2 = B, 3 = C, 4 = D, 5 = E, 6 = F
INSERT INTO StudentGrades (StudentId, CourseId, TeacherId, GradeId, GradeDate) VALUES
(1, 1, 1, 1, '2026-12-07'),
(2, 4, 2, 3, '2026-12-01'),
(5, 1, 1, 5, '2026-11-25'),
(3, 2, 3, 2, '2026-10-02'),
(4, 3, 3, 4, '2026-08-28'),
(1, 2, 3, 2, '2026-10-02'),
(6, 1, 1, 3, '2026-12-07'),
(7, 3, 3, 1, '2026-08-28'),
(8, 4, 2, 6, '2026-12-01'),
(9, 3, 3, 3, '2026-08-28'),
(10, 2, 3, 5, '2026-10-02'),
(8, 1, 1, 4, '2026-11-25');
GO

-- Frågor

-- 1. Alla klasser med antal studenter och ansvarig lärare
-- LEFT JOIN gör att en klass utan studenter också visas (med 0)
SELECT c.Name AS Class,
       COUNT(s.StudentId) AS NumberOfStudents,
       t.FirstName + ' ' + t.LastName AS ResponsibleTeacher
FROM Classes c
JOIN Staff t ON c.TeacherId = t.StaffId
LEFT JOIN Students s ON s.ClassId = c.ClassId
GROUP BY c.ClassId, c.Name, t.FirstName, t.LastName
ORDER BY c.Name;

-- 2. Alla kurser med snittbetyg, högsta och lägsta betyg
-- Den inre frågan gör om bokstäverna till siffror, den yttre räknar på dem
SELECT Course,
       CAST(AVG(GradeValue) AS DECIMAL(4,2)) AS AverageGrade,
       MAX(GradeValue) AS HighestGrade,
       MIN(GradeValue) AS LowestGrade
FROM (
    SELECT c.CourseId, c.Name AS Course,
           CASE g.Letter
               WHEN 'A' THEN 20.0
               WHEN 'B' THEN 17.5
               WHEN 'C' THEN 15.0
               WHEN 'D' THEN 12.5
               WHEN 'E' THEN 10.0
               WHEN 'F' THEN 0.0
           END AS GradeValue
    FROM Courses c
    LEFT JOIN StudentGrades sg ON sg.CourseId = c.CourseId
    LEFT JOIN Grades g ON g.GradeId = sg.GradeId
) AS CourseGrades
GROUP BY CourseId, Course
ORDER BY Course;
