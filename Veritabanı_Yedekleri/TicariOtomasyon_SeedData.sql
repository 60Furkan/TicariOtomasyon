USE [DboTicariOtomasyon];
GO

-- 1. Cities and Districts
SET IDENTITY_INSERT tbl_Iller ON;
INSERT INTO tbl_Iller (ID, Sehir) VALUES (1, 'İstanbul'), (2, 'Ankara'), (3, 'İzmir');
SET IDENTITY_INSERT tbl_Iller OFF;

SET IDENTITY_INSERT tbl_Ilceler ON;
INSERT INTO tbl_Ilceler (ID, Ilce, Sehir) VALUES 
(1, 'Kadıköy', 1), (2, 'Beşiktaş', 1), (3, 'Üsküdar', 1),
(4, 'Çankaya', 2), (5, 'Keçiören', 2),
(6, 'Konak', 3), (7, 'Karşıyaka', 3);
SET IDENTITY_INSERT tbl_Ilceler OFF;

-- 2. Products
SET IDENTITY_INSERT Tbl_Urunler ON;
INSERT INTO Tbl_Urunler (ID, UrunAd, Marka, Model, Yil, Adet, AlisFiyat, SatisFiyat, Detay) VALUES
(1, 'Buzdolabı', 'Bosch', 'KGN56', '2024', 20, 15000, 22000, 'No-Frost Çift Kapılı'),
(2, 'Çamaşır Makinesi', 'LG', 'F4J5', '2023', 15, 12000, 18000, '9 KG 1200 Devir'),
(3, 'Laptop', 'Lenovo', 'Ideapad', '2024', 10, 25000, 32000, 'i7 16GB RAM'),
(4, 'Televizyon', 'Samsung', 'QLED 55', '2023', 8, 18000, 26000, '4K Smart TV'),
(5, 'Ütü', 'Philips', 'Azur', '2024', 50, 1500, 2500, 'Buharlı Ütü');
SET IDENTITY_INSERT Tbl_Urunler OFF;

-- 3. Customers (Musteriler)
SET IDENTITY_INSERT Tbl_Musteriler ON;
INSERT INTO Tbl_Musteriler (ID, Ad, Soyad, Telefon, Telefon2, TC, Mail, Il, Ilce, Adres, VergiDaire) VALUES
(1, 'Ahmet', 'Yılmaz', '05321002030', '', '11111111111', 'ahmet@mail.com', 'İstanbul', 'Kadıköy', 'Moda Cad. No:5', 'Kadıköy VD'),
(2, 'Mehmet', 'Kaya', '05442003040', '', '22222222222', 'mehmet@mail.com', 'Ankara', 'Çankaya', 'Atatürk Bulvarı No:10', 'Çankaya VD'),
(3, 'Ayşe', 'Demir', '05553004050', '', '33333333333', 'ayse@mail.com', 'İzmir', 'Konak', 'Kordon Boyu No:2', 'Konak VD');
SET IDENTITY_INSERT Tbl_Musteriler OFF;

-- 4. Firms (Firmalar)
SET IDENTITY_INSERT Tbl_Firmalar ON;
INSERT INTO Tbl_Firmalar (ID, Ad, YetkiliStatu, YetkiliAdSoyad, YetkiliTc, Sektor, Telefon1, Telefon2, Telefon3, Mail, Faks, Il, Ilce, VergiDaire, Adres, OzelKod1, OzelKod2, OzelKod3) VALUES
(1, 'TeknoStore', 'Müdür', 'Ali Veli', '44444444444', 'Elektronik', '02121002030', '', '', 'info@teknostore.com', '', 'İstanbul', 'Beşiktaş', 'Beşiktaş VD', 'Barbaros Bulvarı', 'K1', 'K2', 'K3'),
(2, 'Ev Dizayn', 'Satış Temsilcisi', 'Zeynep Gül', '55555555555', 'Mobilya', '03122003040', '', '', 'contact@evdizayn.com', '', 'Ankara', 'Keçiören', 'Ulus VD', 'Etlik Cad.', '', '', '');
SET IDENTITY_INSERT Tbl_Firmalar OFF;

-- 5. Staff (Personeller)
SET IDENTITY_INSERT Tbl_Personeller ON;
INSERT INTO Tbl_Personeller (ID, Ad, Soyad, Telefon, TC, Mail, Il, Ilce, Adres, Gorev) VALUES
(1, 'Hasan', 'Yıldız', '05051234567', '66666666666', 'hasan@sirket.com', 'İstanbul', 'Üsküdar', 'Çamlıca Mah.', 'Satış Müdürü'),
(2, 'Elif', 'Aksoy', '05069876543', '77777777777', 'elif@sirket.com', 'İstanbul', 'Kadıköy', 'Fenerbahçe Mah.', 'Muhasebe');
SET IDENTITY_INSERT Tbl_Personeller OFF;

-- 6. Expenses (Giderler)
SET IDENTITY_INSERT Tbl_Giderler ON;
INSERT INTO Tbl_Giderler (ID, Ay, Yil, Elektrik, Su, DogalGaz, Internet, Maaslar, Ekstra, Notlar) VALUES
(1, 'Ocak', '2024', 500, 200, 1500, 300, 25000, 500, 'Kış dönemi faturaları'),
(2, 'Şubat', '2024', 450, 180, 1200, 300, 25000, 200, '');
SET IDENTITY_INSERT Tbl_Giderler OFF;

-- 7. Notes (Notlar)
SET IDENTITY_INSERT tbl_notlar ON;
INSERT INTO tbl_notlar (ID, Tarih, Saat, Baslik, Detay, Olusturan, Hitap) VALUES
(1, '23.12.2025', '10:30', 'Toplantı', 'Yıllık bütçe toplantısı yapılacak.', 'Admin', 'Herkese'),
(2, '24.12.2025', '14:00', 'Sipariş', 'TeknoStore siparişleri geçilecek.', 'Hasan', 'Depo');
SET IDENTITY_INSERT tbl_notlar OFF;

-- 8. Banks (Bankalar)
SET IDENTITY_INSERT tbl_bankalar ON;
INSERT INTO tbl_bankalar (ID, BankaAd, Il, Ilce, Sube, Iban, HesapNo, Yetkili, Telefon, Tarih, HesapTuru, FirmaID) VALUES
(1, 'Ziraat Bankası', 'İstanbul', 'Kadıköy', 'Merkez', 'TR123456789012345678901234', '12345678', 'Müdür', '02161112233', '20.12.2024', 'Vadesiz', 1),
(2, 'Garanti', 'Ankara', 'Kızılay', 'Şube 1', 'TR987654321098765432109876', '87654321', 'Temsilci', '03124445566', '15.12.2024', 'Vadeli', 2);
SET IDENTITY_INSERT tbl_bankalar OFF;

-- 9. Invoices (Fatura Bilgi & Detay)
SET IDENTITY_INSERT tbl_faturabilgi ON;
INSERT INTO tbl_faturabilgi (FaturaBilgiID, Seri, SiraNo, Tarih, Saat, VergiDaire, Alici, TeslimEden, TeslimAlan) VALUES
(1, 'A', '1001', '01.01.2024', '10:00', 'Kadıköy VD', 'Ahmet Yılmaz', 'Hasan Yıldız', 'Ahmet Yılmaz'),
(2, 'A', '1002', '05.01.2024', '14:30', 'Beşiktaş VD', 'TeknoStore', 'Elif Aksoy', 'Ali Veli');
SET IDENTITY_INSERT tbl_faturabilgi OFF;

SET IDENTITY_INSERT tbl_faturadetay ON;
INSERT INTO tbl_faturadetay (FaturaUrunID, Urun, Miktar, Fiyat, Tutar, FaturaID) VALUES
(1, 'Buzdolabı', 1, 22000, 22000, 1),
(2, 'Laptop', 2, 32000, 64000, 2);
SET IDENTITY_INSERT tbl_faturadetay OFF;

-- 10. Movements (Hareketler)
-- Customer Movement (MusteriHareketler) - Linked to Invoice 1 (Ahmet Yılmaz)
SET IDENTITY_INSERT tbl_musterihareketler ON;
INSERT INTO tbl_musterihareketler (HareketID, UrunID, Adet, Personel, Musteri, Fiyat, Toplam, FaturaID, Tarih) VALUES
(1, 1, 1, 1, 1, 22000, 22000, 1, '01.01.2024'); 
-- UrunID=1 (Buzdolabı), Adet=1, Personel=1 (Hasan), Musteri=1 (Ahmet), FaturaID=1
SET IDENTITY_INSERT tbl_musterihareketler OFF;

-- Firm Movement (FirmaHareketler) - Linked to Invoice 2 (TeknoStore)
SET IDENTITY_INSERT tbl_firmahareketler ON;
INSERT INTO tbl_firmahareketler (HareketID, UrunID, Adet, Personel, Firma, Fiyat, Toplam, FaturaID, Tarih) VALUES
(1, 3, 2, 2, 1, 32000, 64000, 2, '05.01.2024');
-- UrunID=3 (Laptop), Adet=2, Personel=2 (Elif), Firma=1 (TeknoStore), FaturaID=2
SET IDENTITY_INSERT tbl_firmahareketler OFF;
