USE [master];
GO

RESTORE DATABASE [AdventureWorksLT2025]
FROM DISK = N'C:\Program Files\Microsoft SQL Server\MSSQL17.MSSQLSERVER\MSSQL\Backup\AdventureWorksLT2025.bak'
WITH
    FILE = 1,
    NOUNLOAD,
    STATS = 5;
GO