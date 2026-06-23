IF NOT EXISTS(SELECT * FROM sys.databases WHERE name = 'DboTicariOtomasyon')
BEGIN
CREATE DATABASE [DboTicariOtomasyon]
END
GO
USE [DboTicariOtomasyon];
GO
IF OBJECT_ID('dbo.Tbl_Firmalar', 'U') IS NOT NULL DROP TABLE dbo.Tbl_Firmalar;
CREATE TABLE [dbo].[Tbl_Firmalar] (
    [ID] SMALLINT IDENTITY(1,1) NOT NULL,
    [Ad] VARCHAR(30) NULL,
    [YetkiliStatu] VARCHAR(30) NULL,
    [YetkiliAdSoyad] VARCHAR(50) NULL,
    [YetkiliTc] VARCHAR(11) NULL,
    [Sektor] VARCHAR(15) NULL,
    [Telefon1] VARCHAR(15) NULL,
    [Telefon2] VARCHAR(15) NULL,
    [Telefon3] VARCHAR(15) NULL,
    [Mail] VARCHAR(40) NULL,
    [Faks] VARCHAR(15) NULL,
    [Il] VARCHAR(13) NULL,
    [Ilce] VARCHAR(20) NULL,
    [VergiDaire] VARCHAR(30) NULL,
    [Adres] VARCHAR(100) NULL,
    [OzelKod1] VARCHAR(10) NULL,
    [OzelKod2] VARCHAR(10) NULL,
    [OzelKod3] VARCHAR(10) NULL,
    CONSTRAINT [PK_Tbl_Firmalar] PRIMARY KEY CLUSTERED ([ID])
);

IF OBJECT_ID('dbo.Tbl_Musteriler', 'U') IS NOT NULL DROP TABLE dbo.Tbl_Musteriler;
CREATE TABLE [dbo].[Tbl_Musteriler] (
    [ID] INT IDENTITY(1,1) NOT NULL,
    [Ad] VARCHAR(20) NULL,
    [Soyad] VARCHAR(30) NULL,
    [Telefon] VARCHAR(15) NULL,
    [Telefon2] VARCHAR(15) NULL,
    [TC] VARCHAR(11) NULL,
    [Mail] VARCHAR(40) NULL,
    [Il] VARCHAR(13) NULL,
    [Ilce] VARCHAR(20) NULL,
    [Adres] VARCHAR(100) NULL,
    [VergiDaire] VARCHAR(30) NULL,
    CONSTRAINT [PK_Tbl_Musteriler] PRIMARY KEY CLUSTERED ([ID])
);

IF OBJECT_ID('dbo.Tbl_Giderler', 'U') IS NOT NULL DROP TABLE dbo.Tbl_Giderler;
CREATE TABLE [dbo].[Tbl_Giderler] (
    [ID] INT IDENTITY(1,1) NOT NULL,
    [Ay] VARCHAR(7) NULL,
    [Yil] VARCHAR(4) NULL,
    [Elektrik] DECIMAL(18,2) NULL,
    [Su] DECIMAL(18,2) NULL,
    [DogalGaz] DECIMAL(18,2) NULL,
    [Internet] DECIMAL(18,2) NULL,
    [Maaslar] DECIMAL(18,2) NULL,
    [Ekstra] DECIMAL(18,2) NULL,
    [Notlar] VARCHAR(350) NULL
);

IF OBJECT_ID('dbo.Tbl_Personeller', 'U') IS NOT NULL DROP TABLE dbo.Tbl_Personeller;
CREATE TABLE [dbo].[Tbl_Personeller] (
    [ID] TINYINT NOT NULL,
    [Ad] VARCHAR(20) NULL,
    [Soyad] VARCHAR(30) NULL,
    [Telefon] VARCHAR(15) NULL,
    [TC] VARCHAR(11) NULL,
    [Mail] VARCHAR(40) NULL,
    [Il] VARCHAR(13) NULL,
    [Ilce] VARCHAR(20) NULL,
    [Adres] VARCHAR(100) NULL,
    [Gorev] VARCHAR(25) NULL,
    CONSTRAINT [PK_Tbl_Personeller] PRIMARY KEY CLUSTERED ([ID])
);

IF OBJECT_ID('dbo.tbl_admin', 'U') IS NOT NULL DROP TABLE dbo.tbl_admin;
CREATE TABLE [dbo].[tbl_admin] (
    [ID] INT IDENTITY(1,1) NOT NULL PRIMARY KEY,
    [KullaniciAd] VARCHAR(50) NOT NULL,
    [Sifre] VARCHAR(50) NOT NULL
);
INSERT INTO [dbo].[tbl_admin] (KullaniciAd, Sifre) VALUES ('admin', 'admin');
