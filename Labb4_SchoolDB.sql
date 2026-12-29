-- Labb 4 - SchoolDB
-- Bygger vidare på databasen från labb 3.
-- Nytt i labb 4:
--   1. Departments: varje anställd hör till en avdelning och har en månadslön.
--   2. Courses har IsActive, som visar om kursen är aktiv.
--   3. Enrollments: vilka kurser en student är registrerad på och om kursen är avslutad.
--   4. Ett betyg hör till en registrering, så att man bara kan få betyg i en kurs man läser.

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

CREATE TABLE Roles (
    RoleId INT IDENTITY PRIMARY KEY,
    Name NVARCHAR(50) NOT NULL
);

CREATE TABLE Departments (
    DepartmentId INT IDENTITY PRIMARY KEY,
    Name NVARCHAR(50) NOT NULL
);

CREATE TABLE Staff (
    StaffId INT IDENTITY PRIMARY KEY,
    FirstName NVARCHAR(50) NOT NULL,
    LastName NVARCHAR(50) NOT NULL,
    Email NVARCHAR(100),
    HireDate DATE NOT NULL,
    MonthlySalary DECIMAL(10,2) NOT NULL,
    RoleId INT NOT NULL FOREIGN KEY REFERENCES Roles(RoleId),
    DepartmentId INT NOT NULL FOREIGN KEY REFERENCES Departments(DepartmentId)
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
    Points INT NOT NULL,
    IsActive BIT NOT NULL
);

-- IsFinished: 0 = pågående, 1 = avslutad
CREATE TABLE Enrollments (
    EnrollmentId INT IDENTITY PRIMARY KEY,
    StudentId INT NOT NULL FOREIGN KEY REFERENCES Students(StudentId),
    CourseId INT NOT NULL FOREIGN KEY REFERENCES Courses(CourseId),
    IsFinished BIT NOT NULL
);

CREATE TABLE Grades (
    GradeId INT IDENTITY PRIMARY KEY,
    Letter CHAR(1) NOT NULL
);

-- UNIQUE gör att en registrering bara kan ha ett betyg
CREATE TABLE StudentGrades (
    StudentGradeId INT IDENTITY PRIMARY KEY,
    EnrollmentId INT NOT NULL UNIQUE FOREIGN KEY REFERENCES Enrollments(EnrollmentId),
    TeacherId INT NOT NULL FOREIGN KEY REFERENCES Staff(StaffId),
    GradeId INT NOT NULL FOREIGN KEY REFERENCES Grades(GradeId),
    GradeDate DATE NOT NULL
);
GO

-- Exempeldata

INSERT INTO Roles (Name) VALUES
('Lärare'),
('Administratör'),
('Rektor'),
('Kurator'),
('Vaktmästare');

INSERT INTO Departments (Name) VALUES
('Naturvetenskap'),
('Språk'),
('Samhällsvetenskap'),
('Administration'),
('Elevhälsa'),
('Service');

INSERT INTO Staff (FirstName, LastName, Email, HireDate, MonthlySalary, RoleId, DepartmentId) VALUES
('Anna', 'Lindqvist', 'anna.lindqvist@skolan.se', '2015-08-15', 42500, 1, 1),
('Karim', 'Saleh', 'karim.saleh@skolan.se', '2019-08-12', 40000, 1, 1),
('Maria', 'Johansson', 'maria.johansson@skolan.se', '2021-01-10', 41000, 1, 2),
('Per', 'Sjöberg', 'per.sjoberg@skolan.se', '2012-06-01', 58000, 3, 4),
('Eva', 'Holm', 'eva.holm@skolan.se', '2018-03-20', 33000, 2, 4),
('Johan', 'Åkesson', 'johan.akesson@skolan.se', '2022-08-15', 39000, 1, 3),
('Sofia', 'Ek', 'sofia.ek@skolan.se', '2020-02-03', 40500, 4, 5),
('Lars', 'Nyberg', 'lars.nyberg@skolan.se', '2016-10-17', 31000, 5, 6),
('Elin', 'Dahl', 'elin.dahl@skolan.se', '2024-08-12', 38000, 1, 2),
('Omar', 'Farah', 'omar.farah@skolan.se', '2023-01-09', 32500, 2, 1);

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

INSERT INTO Courses (CourseCode, Name, Points, IsActive) VALUES
('MATMAT01c', 'Matematik 1c', 100, 1),
('SVESVE01', 'Svenska 1', 100, 1),
('ENGENG05', 'Engelska 5', 100, 1),
('FYSFYS01a', 'Fysik 1a', 150, 1),
('HISHIS01b', 'Historia 1b', 100, 1),
('KEMKEM01', 'Kemi 1', 100, 0);

INSERT INTO Enrollments (StudentId, CourseId, IsFinished) VALUES
(1, 1, 1),
(2, 4, 1),
(5, 1, 1),
(3, 2, 1),
(4, 3, 1),
(1, 2, 1),
(6, 1, 1),
(7, 3, 1),
(8, 4, 1),
(9, 3, 1),
(10, 2, 1),
(8, 1, 0),
(1, 5, 0),
(2, 5, 0),
(3, 1, 0),
(4, 2, 0),
(5, 3, 0),
(6, 5, 0),
(7, 2, 0),
(10, 6, 1);

INSERT INTO Grades (Letter) VALUES
('A'), ('B'), ('C'), ('D'), ('E'), ('F');

-- GradeId: 1 = A, 2 = B, 3 = C, 4 = D, 5 = E, 6 = F
INSERT INTO StudentGrades (EnrollmentId, TeacherId, GradeId, GradeDate) VALUES
(1, 1, 1, '2026-12-07'),
(2, 2, 3, '2026-12-01'),
(3, 1, 5, '2026-11-25'),
(4, 3, 2, '2026-10-02'),
(5, 3, 4, '2026-08-28'),
(6, 3, 2, '2026-10-02'),
(7, 1, 3, '2026-12-07'),
(8, 3, 1, '2026-08-28'),
(9, 2, 6, '2026-12-01'),
(10, 3, 3, '2026-08-28'),
(11, 3, 5, '2026-10-02'),
(12, 1, 4, '2026-11-25');
GO

-- Frågor

-- 1. All personal med befattning, avdelning och antal år som anställd
SELECT s.FirstName + ' ' + s.LastName AS Name,
       r.Name AS Role,
       d.Name AS Department,
       CAST(DATEDIFF(DAY, s.HireDate, GETDATE()) / 365.25 AS DECIMAL(4,1)) AS YearsEmployed
FROM Staff s
JOIN Roles r ON s.RoleId = r.RoleId
JOIN Departments d ON s.DepartmentId = d.DepartmentId
ORDER BY s.LastName;

-- 2. Studenter på en pågående kurs som inte har fått betyg ännu
-- LEFT JOIN ger NULL när det inte finns något betyg
SELECT s.FirstName + ' ' + s.LastName AS Student,
       cl.Name AS Class,
       c.Name AS Course
FROM Enrollments e
JOIN Students s ON e.StudentId = s.StudentId
JOIN Classes cl ON s.ClassId = cl.ClassId
JOIN Courses c ON e.CourseId = c.CourseId
LEFT JOIN StudentGrades sg ON sg.EnrollmentId = e.EnrollmentId
WHERE e.IsFinished = 0 AND sg.StudentGradeId IS NULL
ORDER BY s.LastName;

-- 3. Varje avdelnings totala lönekostnad per månad, medellön och antal anställda
SELECT d.Name AS Department,
       SUM(s.MonthlySalary) AS TotalSalary,
       CAST(AVG(s.MonthlySalary) AS DECIMAL(10,2)) AS AverageSalary,
       COUNT(s.StaffId) AS NumberOfStaff
FROM Departments d
LEFT JOIN Staff s ON s.DepartmentId = d.DepartmentId
GROUP BY d.DepartmentId, d.Name
ORDER BY d.Name;

-- 4. Alla lärare och hur många betyg de har satt
-- LEFT JOIN gör att lärare utan satta betyg också visas (med 0)
SELECT s.FirstName + ' ' + s.LastName AS Teacher,
       COUNT(sg.StudentGradeId) AS NumberOfGrades
FROM Staff s
JOIN Roles r ON s.RoleId = r.RoleId
LEFT JOIN StudentGrades sg ON sg.TeacherId = s.StaffId
WHERE r.Name = 'Lärare'
GROUP BY s.StaffId, s.FirstName, s.LastName
ORDER BY NumberOfGrades DESC;
