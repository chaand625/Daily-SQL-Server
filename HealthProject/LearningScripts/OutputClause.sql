-- OUTPUT returns rows affected by an INSERT, UPDATE, or DELETE statement.
-- INSERTED contains the new values; DELETED contains the old values.

-- Save the new Id so the next examples affect only this sample row.
DECLARE @InsertedPatients TABLE (Id INT PRIMARY KEY);

-- BEGIN TRANSACTION;

INSERT INTO dbo.Patient (Name, Age)
OUTPUT INSERTED.Id INTO @InsertedPatients (Id)
-- OUTPUT INSERTED.Id 
VALUES (N'Output Example', 30);

SELECT *
FROM @InsertedPatients;

-- UPDATE can return both the old and new values.
UPDATE dbo.Patient
SET Age = Age + 1
OUTPUT DELETED.Id, DELETED.Age AS OldAge, INSERTED.Age AS NewAge
WHERE Id IN (SELECT Id FROM @InsertedPatients);

-- DELETE returns the values of the removed row.
DELETE FROM dbo.Patient
OUTPUT DELETED.Id, DELETED.Name, DELETED.Age
WHERE Id IN (SELECT Id FROM @InsertedPatients);

-- Keep the example from changing the Patient table permanently.
-- ROLLBACK TRANSACTION;

DECLARE @SavedRows TABLE (Id INT, Name NVARCHAR(100));

INSERT INTO dbo.Patient (Name, Age)
OUTPUT INSERTED.Id, INSERTED.Name
    INTO @SavedRows (Id, Name)       -- save a copy here
OUTPUT INSERTED.Id, INSERTED.Name   -- show the caller
-- OUTPUT INSERTED.Id AS Id, INSERTED.Name AS Name   -- show the caller
VALUES (N'Sample Patient', 30);