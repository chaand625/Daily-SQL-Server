CREATE TABLE dbo.Patient (
    Id INT IDENTITY(1,1) PRIMARY KEY,
    Name NVARCHAR(100) NOT NULL,
    Age INT NOT NULL
);

INSERT INTO dbo.Patient (Name, Age)
VALUES
    (N'Aarav Sharma', 32),
    (N'Priya Patel', 28);
