USE [master];
GO

IF EXISTS(SELECT * FROM sys.databases WHERE name = 'DboTicariOtomasyon')
BEGIN
    ALTER DATABASE [DboTicariOtomasyon] SET SINGLE_USER WITH ROLLBACK IMMEDIATE;
    DROP DATABASE [DboTicariOtomasyon];
END
GO

CREATE DATABASE [DboTicariOtomasyon];
GO

USE [DboTicariOtomasyon];
GO

-- =============================================
-- 1. Base Tables (Independent)
-- =============================================

CREATE TABLE [dbo].[tbl_admin] (
    [ID] INT IDENTITY(1,1) NOT NULL PRIMARY KEY,
    [KullaniciAd] VARCHAR(50) NOT NULL,
    [Sifre] VARCHAR(50) NOT NULL
);
INSERT INTO [dbo].[tbl_admin] (KullaniciAd, Sifre) VALUES ('admin', 'admin');

CREATE TABLE [dbo].[tbl_Iller] (
    [ID] INT IDENTITY(1,1) NOT NULL PRIMARY KEY,
    [Sehir] VARCHAR(50) NOT NULL
);

CREATE TABLE [dbo].[Tbl_Urunler] (
    [ID] INT IDENTITY(1,1) NOT NULL PRIMARY KEY,
    [UrunAd] VARCHAR(50) NULL,
    [Marka] VARCHAR(50) NULL,
    [Model] VARCHAR(50) NULL,
    [Yil] VARCHAR(4) NULL,
    [Adet] INT NULL,
    [AlisFiyat] DECIMAL(18,2) NULL,
    [SatisFiyat] DECIMAL(18,2) NULL,
    [Detay] VARCHAR(500) NULL
);

CREATE TABLE [dbo].[Tbl_Giderler] (
    [ID] INT IDENTITY(1,1) NOT NULL PRIMARY KEY,
    [Ay] VARCHAR(20) NULL,
    [Yil] VARCHAR(4) NULL,
    [Elektrik] DECIMAL(18,2) NULL,
    [Su] DECIMAL(18,2) NULL,
    [DogalGaz] DECIMAL(18,2) NULL,
    [Internet] DECIMAL(18,2) NULL,
    [Maaslar] DECIMAL(18,2) NULL,
    [Ekstra] DECIMAL(18,2) NULL,
    [Notlar] VARCHAR(500) NULL
);

CREATE TABLE [dbo].[Tbl_Personeller] (
    [ID] SMALLINT IDENTITY(1,1) NOT NULL PRIMARY KEY,
    [Ad] VARCHAR(30) NULL,
    [Soyad] VARCHAR(30) NULL,
    [Telefon] VARCHAR(15) NULL,
    [TC] VARCHAR(11) NULL,
    [Mail] VARCHAR(50) NULL,
    [Il] VARCHAR(20) NULL,
    [Ilce] VARCHAR(30) NULL,
    [Adres] VARCHAR(100) NULL,
    [Gorev] VARCHAR(50) NULL
);

CREATE TABLE [dbo].[tbl_notlar] (
    [ID] INT IDENTITY(1,1) NOT NULL PRIMARY KEY,
    [Tarih] VARCHAR(20) NULL,
    [Saat] VARCHAR(10) NULL,
    [Baslik] VARCHAR(50) NULL,
    [Detay] VARCHAR(500) NULL,
    [Olusturan] VARCHAR(50) NULL,
    [Hitap] VARCHAR(50) NULL
);

CREATE TABLE [dbo].[Tbl_Firmalar] (
    [ID] SMALLINT IDENTITY(1,1) NOT NULL PRIMARY KEY,
    [Ad] VARCHAR(50) NULL,
    [YetkiliStatu] VARCHAR(30) NULL,
    [YetkiliAdSoyad] VARCHAR(50) NULL,
    [YetkiliTc] VARCHAR(11) NULL,
    [Sektor] VARCHAR(30) NULL,
    [Telefon1] VARCHAR(15) NULL,
    [Telefon2] VARCHAR(15) NULL,
    [Telefon3] VARCHAR(15) NULL,
    [Mail] VARCHAR(50) NULL,
    [Faks] VARCHAR(15) NULL,
    [Il] VARCHAR(20) NULL,
    [Ilce] VARCHAR(30) NULL,
    [VergiDaire] VARCHAR(50) NULL,
    [Adres] VARCHAR(100) NULL,
    [OzelKod1] VARCHAR(10) NULL,
    [OzelKod2] VARCHAR(10) NULL,
    [OzelKod3] VARCHAR(10) NULL
);

CREATE TABLE [dbo].[Tbl_Musteriler] (
    [ID] INT IDENTITY(1,1) NOT NULL PRIMARY KEY,
    [Ad] VARCHAR(30) NULL,
    [Soyad] VARCHAR(30) NULL,
    [Telefon] VARCHAR(15) NULL,
    [Telefon2] VARCHAR(15) NULL,
    [TC] VARCHAR(11) NULL,
    [Mail] VARCHAR(50) NULL,
    [Il] VARCHAR(20) NULL,
    [Ilce] VARCHAR(30) NULL,
    [Adres] VARCHAR(100) NULL,
    [VergiDaire] VARCHAR(50) NULL
);

CREATE TABLE [dbo].[tbl_faturabilgi] (
    [FaturaBilgiID] INT IDENTITY(1,1) NOT NULL PRIMARY KEY,
    [Seri] VARCHAR(50) NULL,
    [SiraNo] VARCHAR(50) NULL,
    [Tarih] VARCHAR(20) NULL,
    [Saat] VARCHAR(10) NULL,
    [VergiDaire] VARCHAR(50) NULL,
    [Alici] VARCHAR(50) NULL,
    [TeslimEden] VARCHAR(50) NULL,
    [TeslimAlan] VARCHAR(50) NULL
);

-- =============================================
-- 2. Tables with Foreign Keys
-- =============================================

CREATE TABLE [dbo].[tbl_Ilceler] (
    [ID] INT IDENTITY(1,1) NOT NULL PRIMARY KEY,
    [Ilce] VARCHAR(50) NULL,
    [Sehir] INT NOT NULL,
    CONSTRAINT [FK_tbl_Ilceler_tbl_Iller] FOREIGN KEY ([Sehir]) REFERENCES [dbo].[tbl_Iller] ([ID])
);

CREATE TABLE [dbo].[tbl_bankalar] (
    [ID] INT IDENTITY(1,1) NOT NULL PRIMARY KEY,
    [BankaAd] VARCHAR(50) NULL,
    [Il] VARCHAR(20) NULL,
    [Ilce] VARCHAR(30) NULL,
    [Sube] VARCHAR(50) NULL,
    [Iban] VARCHAR(50) NULL,
    [HesapNo] VARCHAR(50) NULL,
    [Yetkili] VARCHAR(50) NULL,
    [Telefon] VARCHAR(15) NULL,
    [Tarih] VARCHAR(20) NULL,
    [HesapTuru] VARCHAR(20) NULL,
    [FirmaID] SMALLINT NULL,
    CONSTRAINT [FK_tbl_bankalar_Tbl_Firmalar] FOREIGN KEY ([FirmaID]) REFERENCES [dbo].[Tbl_Firmalar] ([ID]) ON DELETE SET NULL
);

CREATE TABLE [dbo].[tbl_faturadetay] (
    [FaturaUrunID] INT IDENTITY(1,1) NOT NULL PRIMARY KEY,
    [Urun] VARCHAR(50) NULL,
    [Miktar] INT NULL,
    [Fiyat] DECIMAL(18,2) NULL,
    [Tutar] DECIMAL(18,2) NULL,
    [FaturaID] INT NULL,
    CONSTRAINT [FK_tbl_faturadetay_tbl_faturabilgi] FOREIGN KEY ([FaturaID]) REFERENCES [dbo].[tbl_faturabilgi] ([FaturaBilgiID]) ON DELETE CASCADE
);

CREATE TABLE [dbo].[tbl_firmahareketler] (
    [HareketID] INT IDENTITY(1,1) NOT NULL PRIMARY KEY,
    [UrunID] INT NULL,
    [Adet] INT NULL,
    [Personel] SMALLINT NULL,
    [Firma] SMALLINT NULL,
    [Fiyat] DECIMAL(18,2) NULL,
    [Toplam] DECIMAL(18,2) NULL,
    [FaturaID] INT NULL,
    [Tarih] VARCHAR(20) NULL,
    CONSTRAINT [FK_tbl_firmahareketler_Tbl_Urunler] FOREIGN KEY ([UrunID]) REFERENCES [dbo].[Tbl_Urunler] ([ID]),
    CONSTRAINT [FK_tbl_firmahareketler_Tbl_Firmalar] FOREIGN KEY ([Firma]) REFERENCES [dbo].[Tbl_Firmalar] ([ID]),
    CONSTRAINT [FK_tbl_firmahareketler_Tbl_Personeller] FOREIGN KEY ([Personel]) REFERENCES [dbo].[Tbl_Personeller] ([ID]),
    CONSTRAINT [FK_tbl_firmahareketler_tbl_faturabilgi] FOREIGN KEY ([FaturaID]) REFERENCES [dbo].[tbl_faturabilgi] ([FaturaBilgiID])
);

CREATE TABLE [dbo].[tbl_musterihareketler] (
    [HareketID] INT IDENTITY(1,1) NOT NULL PRIMARY KEY,
    [UrunID] INT NULL,
    [Adet] INT NULL,
    [Personel] SMALLINT NULL,
    [Musteri] INT NULL,
    [Fiyat] DECIMAL(18,2) NULL,
    [Toplam] DECIMAL(18,2) NULL,
    [FaturaID] INT NULL,
    [Tarih] VARCHAR(20) NULL,
    CONSTRAINT [FK_tbl_musterihareketler_Tbl_Urunler] FOREIGN KEY ([UrunID]) REFERENCES [dbo].[Tbl_Urunler] ([ID]),
    CONSTRAINT [FK_tbl_musterihareketler_Tbl_Musteriler] FOREIGN KEY ([Musteri]) REFERENCES [dbo].[Tbl_Musteriler] ([ID]),
    CONSTRAINT [FK_tbl_musterihareketler_Tbl_Personeller] FOREIGN KEY ([Personel]) REFERENCES [dbo].[Tbl_Personeller] ([ID]),
    CONSTRAINT [FK_tbl_musterihareketler_tbl_faturabilgi] FOREIGN KEY ([FaturaID]) REFERENCES [dbo].[tbl_faturabilgi] ([FaturaBilgiID])
);

-- =============================================
-- 3. Stored Procedures
-- =============================================
GO

IF OBJECT_ID('dbo.bankabilgileri', 'P') IS NOT NULL DROP PROCEDURE dbo.bankabilgileri;
GO
CREATE PROCEDURE bankabilgileri
AS
BEGIN
    SELECT 
        tbl_bankalar.ID,
        tbl_bankalar.BankaAd,
        tbl_bankalar.Il,
        tbl_bankalar.Ilce,
        tbl_bankalar.Sube,
        tbl_bankalar.Iban,
        tbl_bankalar.HesapNo,
        tbl_bankalar.Yetkili,
        tbl_bankalar.Telefon,
        tbl_bankalar.Tarih,
        tbl_bankalar.HesapTuru,
        Tbl_Firmalar.Ad AS FirmaAd
    FROM tbl_bankalar
    INNER JOIN Tbl_Firmalar ON tbl_bankalar.FirmaID = Tbl_Firmalar.ID
END
GO

IF OBJECT_ID('dbo.MusteriHareketler', 'P') IS NOT NULL DROP PROCEDURE dbo.MusteriHareketler;
GO
CREATE PROCEDURE MusteriHareketler
AS
BEGIN
    SELECT 
        tbl_musterihareketler.HareketID,
        Tbl_Urunler.UrunAd,
        tbl_musterihareketler.Adet,
        Tbl_Personeller.Ad + ' ' + Tbl_Personeller.Soyad as Personel,
        Tbl_Musteriler.Ad + ' ' + Tbl_Musteriler.Soyad as Musteri,
        tbl_musterihareketler.Fiyat,
        tbl_musterihareketler.Toplam,
        tbl_musterihareketler.FaturaID,
        tbl_musterihareketler.Tarih
    FROM tbl_musterihareketler
    LEFT JOIN Tbl_Urunler ON tbl_musterihareketler.UrunID = Tbl_Urunler.ID
    LEFT JOIN Tbl_Musteriler ON tbl_musterihareketler.Musteri = Tbl_Musteriler.ID
    LEFT JOIN Tbl_Personeller ON tbl_musterihareketler.Personel = Tbl_Personeller.ID
END
GO

IF OBJECT_ID('dbo.FirmaHareketler', 'P') IS NOT NULL DROP PROCEDURE dbo.FirmaHareketler;
GO
CREATE PROCEDURE FirmaHareketler
AS
BEGIN
    SELECT 
        tbl_firmahareketler.HareketID,
        Tbl_Urunler.UrunAd,
        tbl_firmahareketler.Adet,
        Tbl_Personeller.Ad + ' ' + Tbl_Personeller.Soyad as Personel,
        Tbl_Firmalar.Ad as Firma,
        tbl_firmahareketler.Fiyat,
        tbl_firmahareketler.Toplam,
        tbl_firmahareketler.FaturaID,
        tbl_firmahareketler.Tarih
    FROM tbl_firmahareketler
    LEFT JOIN Tbl_Urunler ON tbl_firmahareketler.UrunID = Tbl_Urunler.ID
    LEFT JOIN Tbl_Firmalar ON tbl_firmahareketler.Firma = Tbl_Firmalar.ID
    LEFT JOIN Tbl_Personeller ON tbl_firmahareketler.Personel = Tbl_Personeller.ID
END
GO
