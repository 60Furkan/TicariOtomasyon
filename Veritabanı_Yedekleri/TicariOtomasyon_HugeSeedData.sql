USE [DboTicariOtomasyon];
GO

-- 1. Cities and Districts (Expanded)
SET IDENTITY_INSERT tbl_Iller ON;
INSERT INTO tbl_Iller (ID, Sehir) VALUES 
(1, 'İstanbul'), (2, 'Ankara'), (3, 'İzmir'), (4, 'Bursa'), (5, 'Antalya'), (6, 'Adana'), (7, 'Konya');
SET IDENTITY_INSERT tbl_Iller OFF;

SET IDENTITY_INSERT tbl_Ilceler ON;
INSERT INTO tbl_Ilceler (ID, Ilce, Sehir) VALUES 
(1, 'Kadıköy', 1), (2, 'Beşiktaş', 1), (3, 'Üsküdar', 1), (4, 'Şişli', 1), (5, 'Beyoğlu', 1),
(6, 'Çankaya', 2), (7, 'Keçiören', 2), (8, 'Mamak', 2), (9, 'Yenimahalle', 2),
(10, 'Konak', 3), (11, 'Karşıyaka', 3), (12, 'Bornova', 3), (13, 'Buca', 3),
(14, 'Nilüfer', 4), (15, 'Osmangazi', 4),
(16, 'Muratpaşa', 5), (17, 'Alanya', 5),
(18, 'Seyhan', 6), (19, 'Çukurova', 6),
(20, 'Selçuklu', 7), (21, 'Meram', 7);
SET IDENTITY_INSERT tbl_Ilceler OFF;

-- 2. Products (Expanded)
SET IDENTITY_INSERT Tbl_Urunler ON;
INSERT INTO Tbl_Urunler (ID, UrunAd, Marka, Model, Yil, Adet, AlisFiyat, SatisFiyat, Detay) VALUES
(1, 'Buzdolabı', 'Bosch', 'KGN56', '2024', 20, 15000, 22000, 'No-Frost Çift Kapılı Gümüş'),
(2, 'Çamaşır Makinesi', 'LG', 'F4J5', '2023', 15, 12000, 18000, '9 KG 1200 Devir Buharlı'),
(3, 'Laptop', 'Lenovo', 'Ideapad', '2024', 10, 25000, 32000, 'i7 16GB RAM 512GB SSD'),
(4, 'Televizyon', 'Samsung', 'QLED 55', '2023', 8, 18000, 26000, '4K Smart TV Tizen OS'),
(5, 'Ütü', 'Philips', 'Azur', '2024', 50, 1500, 2500, 'Buharlı Ütü Otomatik Kapanma'),
(6, 'Bulaşık Makinesi', 'Siemens', 'SN23', '2023', 12, 14000, 19500, '5 Programlı'),
(7, 'Fırın', 'Arçelik', '9620', '2024', 18, 10000, 14000, 'Turbo Fırın'),
(8, 'Telefon', 'Apple', 'iPhone 13', '2022', 25, 35000, 42000, '128GB Mavi'),
(9, 'Telefon', 'Samsung', 'S23', '2023', 20, 30000, 38000, '256GB Siyah'),
(10, 'Tablet', 'Huawei', 'MatePad', '2023', 30, 8000, 11000, '10.4 inch'),
(11, 'Klavye', 'Logitech', 'MX Keys', '2024', 40, 3000, 4500, 'Kablosuz Aydınlatmalı'),
(12, 'Mouse', 'Razer', 'DeathAdder', '2023', 45, 1200, 1800, 'Gaming Mouse');
SET IDENTITY_INSERT Tbl_Urunler OFF;

-- 3. Customers (Musteriler) (Expanded)
SET IDENTITY_INSERT Tbl_Musteriler ON;
INSERT INTO Tbl_Musteriler (ID, Ad, Soyad, Telefon, Telefon2, TC, Mail, Il, Ilce, Adres, VergiDaire) VALUES
(1, 'Ahmet', 'Yılmaz', '05321002030', '', '11111111111', 'ahmet@mail.com', 'İstanbul', 'Kadıköy', 'Moda Cad. No:5', 'Kadıköy VD'),
(2, 'Mehmet', 'Kaya', '05442003040', '', '22222222222', 'mehmet@mail.com', 'Ankara', 'Çankaya', 'Atatürk Bulvarı No:10', 'Çankaya VD'),
(3, 'Ayşe', 'Demir', '05553004050', '', '33333333333', 'ayse@mail.com', 'İzmir', 'Konak', 'Kordon Boyu No:2', 'Konak VD'),
(4, 'Fatma', 'Çelik', '05334005060', '', '44444444444', 'fatma@mail.com', 'Bursa', 'Nilüfer', 'FSM Bulvarı No:15', 'Nilüfer VD'),
(5, 'Ali', 'Koç', '05365006070', '', '55555555555', 'ali@mail.com', 'Antalya', 'Muratpaşa', 'Lara Cad. No:8', 'Antalya VD'),
(6, 'Veli', 'Şahin', '05426007080', '', '66666666666', 'veli@mail.com', 'Adana', 'Seyhan', 'Ziyapaşa Blv. No:20', 'Seyhan VD'),
(7, 'Zeynep', 'Öztürk', '05307008090', '', '77777777777', 'zeynep@mail.com', 'Konya', 'Selçuklu', 'Nalçacı Cad. No:12', 'Meram VD');
SET IDENTITY_INSERT Tbl_Musteriler OFF;

-- 4. Firms (Firmalar) (Expanded)
SET IDENTITY_INSERT Tbl_Firmalar ON;
INSERT INTO Tbl_Firmalar (ID, Ad, YetkiliStatu, YetkiliAdSoyad, YetkiliTc, Sektor, Telefon1, Telefon2, Telefon3, Mail, Faks, Il, Ilce, VergiDaire, Adres, OzelKod1, OzelKod2, OzelKod3) VALUES
(1, 'TeknoStore', 'Müdür', 'Ali Veli', '44444444444', 'Elektronik', '02121002030', '', '', 'info@teknostore.com', '', 'İstanbul', 'Beşiktaş', 'Beşiktaş VD', 'Barbaros Bulvarı', 'K1', 'K2', 'K3'),
(2, 'Ev Dizayn', 'Satış Temsilcisi', 'Zeynep Gül', '55555555555', 'Mobilya', '03122003040', '', '', 'contact@evdizayn.com', '', 'Ankara', 'Keçiören', 'Ulus VD', 'Etlik Cad.', '', '', ''),
(3, 'Soft Yazılım', 'CEO', 'Murat Bey', '66666666666', 'Yazılım', '02123004050', '', '', 'info@softyazilim.com', '', 'İstanbul', 'Şişli', 'Zincirlikuyu VD', 'Büyükdere Cad.', '', '', ''),
(4, 'Gıda Toptan', 'Müdür Yrd', 'Selin Hanım', '77777777777', 'Gıda', '03124005060', '', '', 'satis@gidatoptan.com', '', 'Ankara', 'Mamak', 'Yeğenbey VD', 'Samsun Yolu', '', '', ''),
(5, 'Oto Yedek', 'Sahibi', 'Kemal Usta', '88888888888', 'Otomotiv', '02325006070', '', '', 'kemal@oto.com', '', 'İzmir', 'Bornova', 'Bornova VD', 'Sanayi Sitesi', '', '', '');
SET IDENTITY_INSERT Tbl_Firmalar OFF;

-- 5. Staff (Personeller) (Expanded)
SET IDENTITY_INSERT Tbl_Personeller ON;
INSERT INTO Tbl_Personeller (ID, Ad, Soyad, Telefon, TC, Mail, Il, Ilce, Adres, Gorev) VALUES
(1, 'Hasan', 'Yıldız', '05051234567', '10000000001', 'hasan@sirket.com', 'İstanbul', 'Üsküdar', 'Çamlıca Mah.', 'Satış Müdürü'),
(2, 'Elif', 'Aksoy', '05069876543', '10000000002', 'elif@sirket.com', 'İstanbul', 'Kadıköy', 'Fenerbahçe Mah.', 'Muhasebe'),
(3, 'Murat', 'Kara', '05076543210', '10000000003', 'murat@sirket.com', 'Ankara', 'Çankaya', 'Balgat Mah.', 'Pazarlama'),
(4, 'Seda', 'Yılmaz', '05081112233', '10000000004', 'seda@sirket.com', 'İzmir', 'Konak', 'Alsancak Mah.', 'Stajyer'),
(5, 'Can', 'Demir', '05094445566', '10000000005', 'can@sirket.com', 'Bursa', 'Nilüfer', 'Beşevler Mah.', 'Teknik Servis');
SET IDENTITY_INSERT Tbl_Personeller OFF;

-- 6. Expenses (Giderler) (Expanded)
SET IDENTITY_INSERT Tbl_Giderler ON;
INSERT INTO Tbl_Giderler (ID, Ay, Yil, Elektrik, Su, DogalGaz, Internet, Maaslar, Ekstra, Notlar) VALUES
(1, 'Ocak', '2024', 500, 200, 1500, 300, 25000, 500, 'Kış dönemi faturaları'),
(2, 'Şubat', '2024', 450, 180, 1200, 300, 25000, 200, ''),
(3, 'Mart', '2024', 400, 190, 800, 300, 25000, 300, ''),
(4, 'Nisan', '2024', 350, 200, 400, 300, 28000, 600, 'Maaş zammı yapıldı'),
(5, 'Mayıs', '2024', 300, 210, 200, 300, 28000, 1000, 'Ofis tadilatı'),
(6, 'Haziran', '2024', 600, 250, 100, 350, 28000, 400, 'Klima kullanımı arttı');
SET IDENTITY_INSERT Tbl_Giderler OFF;

-- 7. Notes (Notlar) (Expanded)
SET IDENTITY_INSERT tbl_notlar ON;
INSERT INTO tbl_notlar (ID, Tarih, Saat, Baslik, Detay, Olusturan, Hitap) VALUES
(1, '23.12.2025', '10:30', 'Toplantı', 'Yıllık bütçe toplantısı yapılacak.', 'Admin', 'Herkese'),
(2, '24.12.2025', '14:00', 'Sipariş', 'TeknoStore siparişleri geçilecek.', 'Hasan', 'Depo'),
(3, '25.12.2025', '09:00', 'Randevu', 'Müşteri ziyareti: Ali Koç.', 'Murat', 'Pazarlama'),
(4, '26.12.2025', '16:00', 'Bakım', 'Sunucu bakımı yapılacak.', 'Can', 'IT'),
(5, '27.12.2025', '11:00', 'Eğitim', 'Yeni ürün eğitimi.', 'Elif', 'Satış Ekibi');
SET IDENTITY_INSERT tbl_notlar OFF;

-- 8. Banks (Bankalar) (Expanded)
SET IDENTITY_INSERT tbl_bankalar ON;
INSERT INTO tbl_bankalar (ID, BankaAd, Il, Ilce, Sube, Iban, HesapNo, Yetkili, Telefon, Tarih, HesapTuru, FirmaID) VALUES
(1, 'Ziraat Bankası', 'İstanbul', 'Kadıköy', 'Merkez', 'TR123456789012345678901234', '12345678', 'Müdür', '02161112233', '20.12.2024', 'Vadesiz', 1),
(2, 'Garanti', 'Ankara', 'Kızılay', 'Şube 1', 'TR987654321098765432109876', '87654321', 'Temsilci', '03124445566', '15.12.2024', 'Vadeli', 2),
(3, 'İş Bankası', 'İstanbul', 'Şişli', 'Plaza', 'TR112233445566778899001122', '11223344', 'Yönetici', '02125556677', '10.12.2024', 'Vadesiz', 3),
(4, 'Akbank', 'İzmir', 'Konak', 'Sahil', 'TR554433221100998877665544', '55443322', 'Operasyon', '02328889900', '01.01.2025', 'Kredi', 5),
(5, 'Vakıfbank', 'Ankara', 'Ulus', 'Heykel', 'TR998877665544332211001122', '99887766', 'Gişe', '03121234567', '05.01.2025', 'Vadesiz', 4);
SET IDENTITY_INSERT tbl_bankalar OFF;

-- 9. Invoices & Details & Movements (Fatura Bilgi & Detay & Hareketler) (Expanded)

-- Invoice 1: Customer (Ahmet Yılmaz) buys Fridge
SET IDENTITY_INSERT tbl_faturabilgi ON;
INSERT INTO tbl_faturabilgi (FaturaBilgiID, Seri, SiraNo, Tarih, Saat, VergiDaire, Alici, TeslimEden, TeslimAlan) VALUES
(1, 'A', '1001', '01.01.2024', '10:00', 'Kadıköy VD', 'Ahmet Yılmaz', 'Hasan Yıldız', 'Ahmet Yılmaz'),
(2, 'A', '1002', '05.01.2024', '14:30', 'Beşiktaş VD', 'TeknoStore', 'Elif Aksoy', 'Ali Veli'),
(3, 'B', '2001', '10.01.2024', '09:15', 'Çankaya VD', 'Mehmet Kaya', 'Murat Kara', 'Mehmet Kaya'),
(4, 'B', '2002', '12.01.2024', '11:45', 'Nilüfer VD', 'Fatma Çelik', 'Can Demir', 'Fatma Çelik'),
(5, 'C', '3001', '15.01.2024', '16:20', 'Antalya VD', 'Ali Koç', 'Hasan Yıldız', 'Ali Koç');
SET IDENTITY_INSERT tbl_faturabilgi OFF;

SET IDENTITY_INSERT tbl_faturadetay ON;
INSERT INTO tbl_faturadetay (FaturaUrunID, Urun, Miktar, Fiyat, Tutar, FaturaID) VALUES
(1, 'Buzdolabı', 1, 22000, 22000, 1),
(2, 'Laptop', 2, 32000, 64000, 2),
(3, 'Televizyon', 1, 26000, 26000, 3),
(4, 'Çamaşır Makinesi', 1, 18000, 18000, 4),
(5, 'iPhone 13', 2, 42000, 84000, 5);
SET IDENTITY_INSERT tbl_faturadetay OFF;

-- Customer Movements
SET IDENTITY_INSERT tbl_musterihareketler ON;
INSERT INTO tbl_musterihareketler (HareketID, UrunID, Adet, Personel, Musteri, Fiyat, Toplam, FaturaID, Tarih) VALUES
(1, 1, 1, 1, 1, 22000, 22000, 1, '01.01.2024'),
(2, 4, 1, 3, 2, 26000, 26000, 3, '10.01.2024'),
(3, 2, 1, 5, 4, 18000, 18000, 4, '12.01.2024'),
(4, 8, 2, 1, 5, 42000, 84000, 5, '15.01.2024');
SET IDENTITY_INSERT tbl_musterihareketler OFF;

-- Firm Movements
SET IDENTITY_INSERT tbl_firmahareketler ON;
INSERT INTO tbl_firmahareketler (HareketID, UrunID, Adet, Personel, Firma, Fiyat, Toplam, FaturaID, Tarih) VALUES
(1, 3, 2, 2, 1, 32000, 64000, 2, '05.01.2024');
SET IDENTITY_INSERT tbl_firmahareketler OFF;
