USE [DboTicariOtomasyon];
GO

IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'tbl_kodlar')
BEGIN
    CREATE TABLE [dbo].[tbl_kodlar] (
        [ID] INT IDENTITY(1,1) NOT NULL PRIMARY KEY,
        [FirmaKod1] VARCHAR(50) NULL,
        [FirmaKod2] VARCHAR(50) NULL,
        [FirmaKod3] VARCHAR(50) NULL
    );
    -- Insert dummy data
    INSERT INTO [dbo].[tbl_kodlar] (FirmaKod1, FirmaKod2, FirmaKod3) VALUES ('Yerli', 'Yabancı', 'Bayi');
END
GO
