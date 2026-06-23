#  C# & DevExpress Gelişmiş Ticari Otomasyon Sistemi

> Bu proje, **Murat Yücedağ** hocanın Udemy üzerindeki uygulamalı eğitim serisi takip edilerek geliştirilmiştir. Eğitim mimarisi referans alınarak proje dosyaları optimize edilmiş, kaynak kodlar gereksiz derleme (build) dosyalarından arındırılmış, SQL veritabanı yedekleri (`Veritabani_Yedekleri`) modüler hale getirilmiş ve GitHub standartlarına uygun olarak dökümante edilmiştir.

Modern bir işletmenin stok, cari (müşteri/firma), fatura, personel, gider ve kasa yönetimini tek bir merkezden güvenli ve optimize bir şekilde gerçekleştirebilmesi amacıyla geliştirilmiş **Kurumsal (Enterprise) düzeyde bir masaüstü otomasyon yazılımıdır**.

---

##  Teknolojik Altyapı ve Mimari

* **Programlama Dili:** C# (.NET Framework)
* **Kullanıcı Arayüzü (UI):** DevExpress (Gelişmiş GridView, Ribbon Form, Tabbed MDI Parent, XtraCharts)
* **Veritabanı:** MS SQL Server (İlişkisel Veritabanı Yönetimi)
* **Veri Erişimi:** ADO.NET (Hızlı ve optimize veri listeleme süreçleri için)
* **Raporlama Mimarisi:** DevExpress XtraReports

---

##  Öne Çıkan Modüller ve Fonksiyonel Özellikler

### 1. Ürün ve Stok Yönetimi
* Ürünlerin barkod, marka, model, alış/satış fiyatı ve detaylı stok takibi.
* **Kritik Stok Seviyesi:** Stokta belirli bir adedin altına düşen ürünlerin sistem tarafından otomatik olarak tespit edilmesi ve dinamik uyarı mekanizması.

### 2. Cari (Müşteri & Firma) Yönetimi
* Müşteri ve firma kartlarının detaylı adres (İl/İlçe entegrasyonu), vergi dairesi ve iletişim bilgileriyle takibi.
* Carilerin geçmişe dönük borç/alacak bakiyelerinin dinamik olarak hesaplanması.

### 3. Fatura ve İrsaliye Sistemleri
* Alış ve satış faturalarının serino, sıra no, tarih, saat ve cari bilgileriyle entegre kesilmesi.
* Fatura kalemlerinin (ürün, miktar, fiyat, tutar) dinamik olarak hesaplanması ve ana faturaya bağlanması.

### 4. Kasa ve Finansal Analiz (Dashboard)
* **Anlık Durum Takibi:** Toplam ödemeler, personel maaşları, müşteri sayısı, firma sayısı, şehir sayıları ve aktif stok miktarının tek ekranda özetlenmesi.
* Son aya ait elektrik, su, doğalgaz ve internet gibi giderlerin grafiksel analizi.

### 5. Entegre İletişim Araçları
* **Mail Gönderim Modülü:** Müşteri ve firmalara sistem içerisinden doğrudan SMTP protokolü kullanılarak HTML formatında e-posta gönderimi.
* **Rehber Sistemi:** Carilerin ve personellerin iletişim bilgilerinin hızlı erişilebilir modülü.

---

##  Veritabanı Mimarisi ve Optimizasyon

Projenin veri bütünlüğü ve performansı için MS SQL Server üzerinde şu gelişmiş yapılar kullanılmıştır:
* **Triggers (Tetikleyiciler):** Fatura kalemlerine yeni bir ürün satışı eklendiğinde veya silindiğinde, ilgili ürünün stok miktarının otomatik olarak düşürülmesi veya artırılması (`STOCK_UPDATE` tetikleyicileri).
* **Stored Procedures (Saklı Yordamlar):** Kasa modülündeki karmaşık finansal hesaplamaların ve performans kritik raporlama sorgularının SQL Server tarafında önceden derlenmiş (compiled) olarak çalıştırılması.
* **Veri Bütünlüğü:** Tablolar arası `Foreign Key` ilişkileri ile tam `Cascade` ve veri tutarlılığı kontrolü.

---

## 🔧 Kurulum ve Çalıştırma Talimatı

Projenin yerel bilgisayarınızda çalıştırılabilmesi için aşağıdaki adımları izleyebilirsiniz:

1.  **Depoyu Klonlayın:**
    ```bash
    git clone [https://github.com/60Furkan/TicariOtomasyon.git](https://github.com/60Furkan/TicariOtomasyon.git)
    ```
2.  **Veritabanını Kurun:**
    * SQL Server Management Studio (SSMS) programını açın.
    * `Veritabani_Yedekleri` klasöründe yer alan `.sql` uzantılı script dosyasını çalıştırarak veritabanı şemasını ve örnek verileri (Seed Data) yükleyin.
3.  **Bağlantı Dizesini Güncelleyin:**
    * `Ticari_Otomasyon` klasörü içindeki `App.config` dosyasını açın.
    * `connectionString` alanında yer alan `Data Source` kısmını kendi yerel SQL sunucu adınızla değiştirin.
4.  **Çalıştırın:**
    * `Ticari_Otomasyon.sln` dosyasını Visual Studio ile açın ve `Start` butonuna basarak projeyi derleyin.
