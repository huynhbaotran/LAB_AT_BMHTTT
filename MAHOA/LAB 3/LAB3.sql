-- BAI 3 - CO SO DU LIEU SQL SERVER CHO NHAT KY THAO TAC -- Chay bang tai khoan co quyen tao database trong SQL Server Management Studio. 
USE master; 
GO 
IF DB_ID(N'LAB3_MaHoaKhoaCongKhai') IS NULL 
BEGIN 
    CREATE DATABASE LAB3_MaHoaKhoaCongKhai; 
END; 
GO 
USE LAB3_MaHoaKhoaCongKhai; 
GO 
IF OBJECT_ID(N'dbo.History', N'U') IS NULL 
BEGIN 
    CREATE TABLE dbo.History 
    ( 
        Id BIGINT IDENTITY(1,1) NOT NULL PRIMARY KEY, 
        Algorithm NVARCHAR(30) NOT NULL, 
        Operation NVARCHAR(12) NOT NULL, 
        InputLength INT NOT NULL, 
        Success BIT NOT NULL, 
        CreatedAt DATETIME2(0) NOT NULL 
            CONSTRAINT DF_Lab3_History_CreatedAt DEFAULT SYSDATETIME(), 
        CONSTRAINT CK_Lab3_InputLength CHECK (InputLength >= 0), 
        CONSTRAINT CK_Lab3_Operation CHECK (Operation IN 
            (N'ENCRYPT', N'DECRYPT', N'SIGN', N'VERIFY')) 
    ); 
END; 
GO 
SELECT DB_NAME() AS DatabaseName; 
SELECT TOP (10) * FROM dbo.History ORDER BY Id DESC; 
GO 

-- BAI 3 - TAO SQL LOGIN CHI DUOC INSERT/SELECT LICH SU -- Mật khẩu lab: LabUser@2026 - chỉ dùng trên máy cá nhân; nếu đổi thì gõ đúng mật khẩu mới trên form kết nối. -- SQL Server phai bat SQL Server and Windows Authentication mode (Mixed mode). 
USE master; 
GO 
IF SUSER_ID(N'lab3_user') IS NULL 
BEGIN 
    CREATE LOGIN lab3_user WITH PASSWORD = 'LabUser@2026', CHECK_POLICY = ON; 
END; 
GO 
USE LAB3_MaHoaKhoaCongKhai; 
GO 
IF DATABASE_PRINCIPAL_ID(N'lab3_user') IS NULL 
BEGIN 
    CREATE USER lab3_user FOR LOGIN lab3_user; 
END; 
GO 
GRANT SELECT, INSERT ON OBJECT::dbo.History TO lab3_user; 
GO 