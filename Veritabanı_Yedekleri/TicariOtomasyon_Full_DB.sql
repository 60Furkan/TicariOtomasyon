USE [master];
GO

IF NOT EXISTS(SELECT * FROM sys.databases WHERE name = 'DboTicariOtomasyon')
BEGIN
    CREATE DATABASE [DboTicariOtomasyon];
END
GO

USE [DboTicariOtomasyon];
GO

-- =============================================
-- 1. Base Tables (No Foregin Keys Dependencies)
-- =============================================

-- TBL_ADMIN
IF OBJECT_ID('dbo.tbl_admin', 'U') IS NOT NULL DROP TABLE dbo.tbl_admin;
CREATE TABLE [dbo].[tbl_admin] (
    [ID] INT IDENTITY(1,1) NOT NULL PRIMARY KEY,
    [KullaniciAd] VARCHAR(50) NOT NULL,
    [Sifre] VARCHAR(50) NOT NULL
);
INSERT INTO [dbo].[tbl_admin] (KullaniciAd, Sifre) VALUES ('admin', 'admin');

-- TBL_ILLER (Cities Stub)
IF OBJECT_ID('dbo.tbl_Iller', 'U') IS NOT NULL DROP TABLE dbo.tbl_Iller;
CREATE TABLE [dbo].[tbl_Iller] (
    [ID] INT IDENTITY(1,1) NOT NULL PRIMARY KEY,
    [Sehir] VARCHAR(50) NULL
);
-- Optional: Insert a few sample cities if you want
INSERT INTO [dbo].[tbl_Iller] (Sehir) VALUES ('İstanbul'), ('Ankara'), ('İzmir');

-- TBL_ILCELER (Districts Stub)
IF OBJECT_ID('dbo.tbl_Ilceler', 'U') IS NOT NULL DROP TABLE dbo.tbl_Ilceler;
CREATE TABLE [dbo].[tbl_Ilceler] (
    [ID] INT IDENTITY(1,1) NOT NULL PRIMARY KEY,
    [Ilce] VARCHAR(50) NULL,
    [Sehir] INT NULL -- Foreign Key to tbl_Iller logical ID (often distinct from FK constraint in simple apps)
);

-- TBL_URUNLER
IF OBJECT_ID('dbo.Tbl_Urunler', 'U') IS NOT NULL DROP TABLE dbo.Tbl_Urunler;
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

-- TBL_GIDERLER
IF OBJECT_ID('dbo.Tbl_Giderler', 'U') IS NOT NULL DROP TABLE dbo.Tbl_Giderler;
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

-- TBL_PERSONELLER
IF OBJECT_ID('dbo.Tbl_Personeller', 'U') IS NOT NULL DROP TABLE dbo.Tbl_Personeller;
CREATE TABLE [dbo].[Tbl_Personeller] (
    [ID] TINYINT IDENTITY(1,1) NOT NULL PRIMARY KEY, -- TinyInt used in XSD, but usually smallint/int is safer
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

-- TBL_NOTLAR
IF OBJECT_ID('dbo.tbl_notlar', 'U') IS NOT NULL DROP TABLE dbo.tbl_notlar;
CREATE TABLE [dbo].[tbl_notlar] (
    [ID] INT IDENTITY(1,1) NOT NULL PRIMARY KEY,
    [Tarih] VARCHAR(20) NULL,
    [Saat] VARCHAR(10) NULL,
    [Baslik] VARCHAR(50) NULL,
    [Detay] VARCHAR(500) NULL,
    [Olusturan] VARCHAR(50) NULL,
    [Hitap] VARCHAR(50) NULL
);

-- =============================================
-- 2. Entities (Firms, Customers)
-- =============================================

-- TBL_FIRMALAR
IF OBJECT_ID('dbo.Tbl_Firmalar', 'U') IS NOT NULL DROP TABLE dbo.Tbl_Firmalar;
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

-- TBL_MUSTERILER
IF OBJECT_ID('dbo.Tbl_Musteriler', 'U') IS NOT NULL DROP TABLE dbo.Tbl_Musteriler;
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

-- =============================================
-- 3. Transactional Tables (Dependent on Entities)
-- =============================================

-- TBL_BANKALAR
IF OBJECT_ID('dbo.tbl_bankalar', 'U') IS NOT NULL DROP TABLE dbo.tbl_bankalar;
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
    [FirmaID] SMALLINT NULL -- FK to Tbl_Firmalar
);

-- TBL_FATURABILGI (Header)
IF OBJECT_ID('dbo.tbl_faturabilgi', 'U') IS NOT NULL DROP TABLE dbo.tbl_faturabilgi;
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

-- TBL_FATURADETAY (Lines)
IF OBJECT_ID('dbo.tbl_faturadetay', 'U') IS NOT NULL DROP TABLE dbo.tbl_faturadetay;
CREATE TABLE [dbo].[tbl_faturadetay] (
    [FaturaUrunID] INT IDENTITY(1,1) NOT NULL PRIMARY KEY,
    [Urun] VARCHAR(50) NULL,
    [Miktar] INT NULL,
    [Fiyat] DECIMAL(18,2) NULL,
    [Tutar] DECIMAL(18,2) NULL,
    [FaturaID] INT NULL -- FK to tbl_faturabilgi
);

-- TBL_FIRMAHAREKETLER
IF OBJECT_ID('dbo.tbl_firmahareketler', 'U') IS NOT NULL DROP TABLE dbo.tbl_firmahareketler;
CREATE TABLE [dbo].[tbl_firmahareketler] (
    [HareketID] INT IDENTITY(1,1) NOT NULL PRIMARY KEY,
    [UrunID] INT NULL,
    [Adet] INT NULL,
    [Personel] INT NULL, -- Can be ID or Name depending on app logic, keeping INT based on likely intent
    [Firma] INT NULL,
    [Fiyat] DECIMAL(18,2) NULL,
    [Toplam] DECIMAL(18,2) NULL,
    [FaturaID] INT NULL,
    [Tarih] VARCHAR(20) NULL
    -- Notes: 'Personel' might be string in some contexts, but 'txtpersonel.Text' usually implies user input names or ID. 
    -- Given the app style, it often stores the ID if it came from a lookup, but here it might be loose.
);

-- TBL_MUSTERIHAREKETLER
IF OBJECT_ID('dbo.tbl_musterihareketler', 'U') IS NOT NULL DROP TABLE dbo.tbl_musterihareketler;
CREATE TABLE [dbo].[tbl_musterihareketler] (
    [HareketID] INT IDENTITY(1,1) NOT NULL PRIMARY KEY,
    [UrunID] INT NULL,
    [Adet] INT NULL,
    [Personel] INT NULL,
    [Musteri] INT NULL,
    [Fiyat] DECIMAL(18,2) NULL,
    [Toplam] DECIMAL(18,2) NULL,
    [FaturaID] INT NULL,
    [Tarih] VARCHAR(20) NULL
);

-- =============================================
-- 4. Stored Procedures
-- =============================================
GO

-- PROC: BankaBilgileri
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

-- PROC: MusteriHareketler
IF OBJECT_ID('dbo.MusteriHareketler', 'P') IS NOT NULL DROP PROCEDURE dbo.MusteriHareketler;
GO
CREATE PROCEDURE MusteriHareketler
AS
BEGIN
    -- Generic join to make the grid helpful. Adjust columns as needed by the grid in FrmHareketler
    SELECT 
        tbl_musterihareketler.HareketID,
        Tbl_Urunler.UrunAd,
        tbl_musterihareketler.Adet,
        -- tbl_personeller.Ad + ' ' + tbl_personeller.Soyad as Personel, -- Assuming Personel is ID
        tbl_musterihareketler.Personel, -- Falling back to raw value if join fails
        Tbl_Musteriler.Ad + ' ' + Tbl_Musteriler.Soyad as Musteri,
        tbl_musterihareketler.Fiyat,
        tbl_musterihareketler.Toplam,
        tbl_musterihareketler.FaturaID,
        tbl_musterihareketler.Tarih
    FROM tbl_musterihareketler
    LEFT JOIN Tbl_Urunler ON tbl_musterihareketler.UrunID = Tbl_Urunler.ID
    LEFT JOIN Tbl_Musteriler ON tbl_musterihareketler.Musteri = Tbl_Musteriler.ID
    -- LEFT JOIN Tbl_Personeller ON tbl_musterihareketler.Personel = Tbl_Personeller.ID 
END
GO

-- PROC: FirmaHareketler
IF OBJECT_ID('dbo.FirmaHareketler', 'P') IS NOT NULL DROP PROCEDURE dbo.FirmaHareketler;
GO
CREATE PROCEDURE FirmaHareketler
AS
BEGIN
    SELECT 
        tbl_firmahareketler.HareketID,
        Tbl_Urunler.UrunAd,
        tbl_firmahareketler.Adet,
        tbl_firmahareketler.Personel,
        Tbl_Firmalar.Ad as Firma,
        tbl_firmahareketler.Fiyat,
        tbl_firmahareketler.Toplam,
        tbl_firmahareketler.FaturaID,
        tbl_firmahareketler.Tarih
    FROM tbl_firmahareketler
    LEFT JOIN Tbl_Urunler ON tbl_firmahareketler.UrunID = Tbl_Urunler.ID
    LEFT JOIN Tbl_Firmalar ON tbl_firmahareketler.Firma = Tbl_Firmalar.ID
END
GO
