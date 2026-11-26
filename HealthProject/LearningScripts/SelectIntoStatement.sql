SELECT *
FROM dbo.Patient;

-- so SELECT INTO is a non standard SQL statment, which creates a new table and populates it with the result set of the SELECT statement. In this case, we are creating a new table called PatientNames and inserting the Name column from the Patient table into it.
SELECT Name
INTO dbo.PatientNames   
FROM dbo.Patient

SELECT *
FROM dbo.PatientNames;