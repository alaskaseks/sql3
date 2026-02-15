CREATE TABLE Groups(
	[Id] INT IDENTITY(1,1) PRIMARY KEY,
	[Name] NVARCHAR(10) NOT NULL UNIQUE,
	[Rating] INT NOT NULL CHECK([Rating] >= 0 AND [Rating] <= 5),
	[Course] INT NOT NULL CHECK([Course] >= 1 AND [Course] <= 5)
);

CREATE TABLE Departments(
	[Id] INT IDENTITY(1,1) PRIMARY KEY,
	[Financing] MONEY NOT NULL DEFAULT 0 CHECK([Financing] >= 0),
	[Name] NVARCHAR(100) NOT NULL UNIQUE
);

CREATE TABLE Faculties(
	[Id] INT IDENTITY(1,1) PRIMARY KEY,
	[Name] NVARCHAR(100) NOT NULL UNIQUE,
	[Dean] NVARCHAR(100) NOT NULL
);

CREATE TABLE Teachers(
	[Id] INT IDENTITY(1,1) PRIMARY KEY,
	[EmploymentDate] DATE NOT NULL CHECK ([EmploymentDate] >= '1990-01-01'),
	[Name] NVARCHAR(100) NOT NULL,
	[Surname] NVARCHAR(100) NOT NULL,
	[Position] NVARCHAR(50) NOT NULL,
	[IsProfessor] BIT NOT NULL DEFAULT 0,
	[IsAssistant] BIT NOT NULL DEFAULT 0,
	[Premium] MONEY NOT NULL DEFAULT 0 CHECK([Premium] >= 0),
	[Salary] MONEY NOT NULL CHECK([Salary] >= 0)
);

INSERT INTO Groups ([Name], [Rating], [Course]) 
VALUES
('GroupA', 4, 2),
('GroupB', 5, 3),
('GroupC', 3, 1),
('GroupD', 2, 4),
('GroupE', 1, 5);

INSERT INTO Departments([Financing], [Name])
VALUES
(1000000, N'Computer Science'),
(750000, N'Mathematics'),
(500000, N'Physics');

INSERT INTO Faculties ([Name], [Dean])
VALUES
('Faculty of Science', 'Dr. Smith'),
('Faculty of Arts', 'Dr. Brown'),
('Faculty of Engineering', 'Dr. Taylor'),
('Faculty of Medicine', 'Dr. Wilson'),
('Faculty of Business Administration', 'Dr. Johnson');

INSERT INTO Teachers 
([EmploymentDate], [Name], [Surname], [Position], [IsProfessor], [IsAssistant], [Premium], [Salary])
VALUES 
('1995-03-15', N'John', N'Doe', 'Professor', 1, 0, 500, 5000),
('2005-06-10', N'Anna', N'Smith', 'Assistant', 0, 1, 200, 1200),
('2010-09-20', N'Peter', N'Brown', 'Assistant', 0, 1, 150, 1000);

SELECT [Name], [Financing], [Id]
FROM Departments;

SELECT 
    [Name] AS [Group Name], 
    [Rating] AS [Group Rating]
FROM Groups;

SELECT 
    [Surname],
    CASE WHEN Salary = 0 THEN 0 
         ELSE CAST(Premium * 100 / Salary AS INT) 
    END AS PremiumPercent,
    CASE WHEN (Salary + Premium) = 0 THEN 0 
         ELSE CAST(Salary * 100 / (Salary + Premium) AS INT) 
    END AS SalaryPercent
FROM Teachers;

SELECT 
'The dean of faculty ' + Name + ' is ' + Dean + '.' AS FacultyInfo
FROM Faculties;

SELECT [Name]
FROM Teachers
WHERE Salary > 1050 AND IsProfessor = 1;

SELECT [Name] 
FROM Departments 
WHERE [Financing] < 11000 OR [Financing] > 25000;

SELECT [Name] 
FROM Faculties 
WHERE [Name] <> N'Faculty of Computer Science';

SELECT [Name], [Position]
FROM Teachers
WHERE [Position] <> 'Professor';

SELECT [Name], [Position], [Salary], [Premium]
FROM Teachers
WHERE [Position] = 'Assistant' 
AND ([Premium] >= 160 OR [Premium] <= 550);

SELECT [Name], [Salary] 
FROM Teachers
WHERE [Position] = 'Assistant';

SELECT [Surname], [Position]
FROM Teachers
WHERE EmploymentDate < '2000-01-01';

SELECT Name AS [Name of Department]
FROM Departments
WHERE Name < 'Software Development'
ORDER BY Name;

SELECT [Surname]
FROM Teachers
WHERE Position = 'Assistant'
AND (Salary + Premium) <= 1200;

SELECT [Name]
FROM Groups
WHERE [Course] = 5
AND Rating BETWEEN 2 AND 4;

SELECT [Surname]
FROM Teachers
WHERE IsAssistant = 1
AND (Salary < 550 OR Premium < 200);
