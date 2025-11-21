# Kütüphane Yönetim Sistemi

Bu proje ASP.NET Web Forms kullanarak geliştirilmiş bir kütüphane yönetim sistemidir. Kitap ve üye yönetimi için tam CRUD (Create, Read, Update, Delete) operasyonları içerir.

## Özellikler

### Kitap Yönetimi
- ✅ Kitap ekleme
- ✅ Kitap silme
- ✅ Kitap güncelleme
- ✅ Kitap listesi görüntüleme
- ✅ Müsaitlik durumu yönetimi
- ✅ Kategori bazlı sınıflandırma

### Üye Yönetimi
- ✅ Üye ekleme
- ✅ Üye silme
- ✅ Üye güncelleme
- ✅ Üye listesi görüntüleme
- ✅ Üye durumu yönetimi (Aktif/Pasif/Engelli)
- ✅ Email ve telefon validasyonu

## Veritabanı Tabloları

### Kitaplar Tablosu
- KitapID (Primary Key, Identity)
- KitapAdi (nvarchar(200), NOT NULL)
- Yazar (nvarchar(100), NOT NULL)
- ISBN (nvarchar(20))
- YayinYili (int)
- Kategori (nvarchar(50))
- Musait (bit, DEFAULT 1)
- EklemeTarihi (datetime, DEFAULT GETDATE())

### Üyeler Tablosu
- UyeID (Primary Key, Identity)
- AdSoyad (nvarchar(100), NOT NULL)
- Email (nvarchar(100), NOT NULL)
- Telefon (nvarchar(20))
- Adres (nvarchar(300))
- DogumTarihi (date)
- Durum (nvarchar(20), DEFAULT 'Aktif')
- UyelikTarihi (datetime, DEFAULT GETDATE())

## Kurulum

1. **Veritabanı Kurulumu:**
   - SQL Server veya LocalDB kullanın
   - `CreateDatabase.sql` dosyasını çalıştırarak tabloları oluşturun
   - Web.config dosyasında connection string'i kontrol edin

2. **Proje Kurulumu:**
   - Visual Studio ile projeyi açın
   - NuGet paketlerini geri yükleyin
   - Projeyi derleyin ve çalıştırın

## Kullanım

1. **Ana Sayfa:** Default.aspx
   - Kitap yönetimi ve üye yönetimi sayfalarına erişim

2. **Kitap Yönetimi:** Kitaplar.aspx
   - Yeni kitap ekleme formu
   - Mevcut kitapları listeleme
   - Düzenleme ve silme işlemleri
   - Müsaitlik durumu kontrolü

3. **Üye Yönetimi:** Uyeler.aspx
   - Yeni üye ekleme formu
   - Mevcut üyeleri listeleme
   - Düzenleme ve silme işlemleri
   - Üye durumu değiştirme (Aktif/Pasif/Engelli)

## Teknolojiler

- **Framework:** ASP.NET Web Forms (.NET Framework 4.7.2)
- **Veritabanı:** SQL Server / LocalDB
- **Frontend:** Bootstrap 5, HTML5, CSS3
- **Validation:** ASP.NET Server Controls
- **Data Access:** ADO.NET (SqlConnection, SqlCommand)

## Dosya Yapısı

```
LibraryManagement/
├── Default.aspx                 # Ana sayfa
├── Default.aspx.cs             # Ana sayfa code-behind
├── Kitaplar.aspx               # Kitap yönetimi sayfası
├── Kitaplar.aspx.cs            # Kitap yönetimi code-behind
├── Uyeler.aspx                 # Üye yönetimi sayfası
├── Uyeler.aspx.cs              # Üye yönetimi code-behind
├── Global.asax                 # Uygulama global dosyası
├── Global.asax.cs              # Global code-behind
├── Web.config                  # Konfigürasyon dosyası
├── CreateDatabase.sql          # Veritabanı oluşturma scripti
└── README.md                   # Bu dosya
```

## Güvenlik Özellikleri

- SQL Injection koruması (Parametreli sorgular)
- Input validation (Server-side validation)
- Email format kontrolü
- Silme işlemleri için onay diyalogu

## Geliştirme Notları

Bu proje eğitim amaçlı hazırlanmıştır ve temel CRUD operasyonlarını göstermektedir. Production ortamında kullanım için:

- Authentication ve authorization eklenmeli
- Logging sistemi entegre edilmeli
- Error handling genişletilmeli
- Unit testler yazılmalı
- Performance optimizasyonları yapılmalı