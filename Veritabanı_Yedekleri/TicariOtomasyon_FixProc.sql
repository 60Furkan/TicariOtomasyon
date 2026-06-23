USE [DboTicariOtomasyon];
GO

IF OBJECT_ID('dbo.FirmaHareketler2', 'P') IS NOT NULL DROP PROCEDURE dbo.FirmaHareketler2;
GO

CREATE PROCEDURE FirmaHareketler2
AS
BEGIN
    SELECT TOP 10
        tbl_firmahareketler.HareketID,
        Tbl_Urunler.UrunAd,
        tbl_firmahareketler.Adet,
        Tbl_Personeller.Ad + ' ' + Tbl_Personeller.Soyad as Personel,
        Tbl_Firmalar.Ad as Firma,
        tbl_firmahareketler.Fiyat,
        tbl_firmahareketler.Toplam,
        tbl_firmahareketler.Tarih
    FROM tbl_firmahareketler
    INNER JOIN Tbl_Urunler ON tbl_firmahareketler.UrunID = Tbl_Urunler.ID
    INNER JOIN Tbl_Firmalar ON tbl_firmahareketler.Firma = Tbl_Firmalar.ID
    INNER JOIN Tbl_Personeller ON tbl_firmahareketler.Personel = Tbl_Personeller.ID
    ORDER BY tbl_firmahareketler.HareketID DESC
END
GO
