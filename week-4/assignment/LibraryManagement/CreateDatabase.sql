-- Kütüphane Yönetim Sistemi Veritabanı Tabloları

-- Kitaplar tablosu
CREATE TABLE Kitaplar (
    KitapID int IDENTITY(1,1) PRIMARY KEY,
    KitapAdi nvarchar(200) NOT NULL,
    Yazar nvarchar(100) NOT NULL,
    ISBN nvarchar(20),
    YayinYili int,
    Kategori nvarchar(50),
    Musait bit NOT NULL DEFAULT 1,
    EklemeTarihi datetime NOT NULL DEFAULT GETDATE()
);

-- Üyeler tablosu
CREATE TABLE Uyeler (
    UyeID int IDENTITY(1,1) PRIMARY KEY,
    AdSoyad nvarchar(100) NOT NULL,
    Email nvarchar(100) NOT NULL,
    Telefon nvarchar(20),
    Adres nvarchar(300),
    DogumTarihi date,
    Durum nvarchar(20) NOT NULL DEFAULT 'Aktif', -- Aktif, Pasif, Engelli
    UyelikTarihi datetime NOT NULL DEFAULT GETDATE()
);

-- Örnek veri ekleme
INSERT INTO Kitaplar (KitapAdi, Yazar, ISBN, YayinYili, Kategori, Musait) VALUES
('Suç ve Ceza', 'Dostoyevski', '9789750738562', 1866, 'Roman', 1),
('1984', 'George Orwell', '9789750738579', 1949, 'Roman', 1),
('Sapiens', 'Yuval Noah Harari', '9789750738586', 2011, 'Bilim', 1),
('Nutuk', 'Mustafa Kemal Atatürk', '9789750738593', 1927, 'Tarih', 0),
('Küçük Prens', 'Antoine de Saint-Exupéry', '9789750738609', 1943, 'Çocuk', 1);

INSERT INTO Uyeler (AdSoyad, Email, Telefon, Adres, DogumTarihi, Durum) VALUES
('Ahmet Yılmaz', 'ahmet@email.com', '0532 123 45 67', 'İstanbul', '1990-01-15', 'Aktif'),
('Ayşe Kaya', 'ayse@email.com', '0533 234 56 78', 'Ankara', '1985-05-20', 'Aktif'),
('Mehmet Demir', 'mehmet@email.com', '0534 345 67 89', 'İzmir', '1992-03-10', 'Pasif'),
('Fatma Şahin', 'fatma@email.com', '0535 456 78 90', 'Bursa', '1988-07-25', 'Engelli'),
('Ali Çelik', 'ali@email.com', '0536 567 89 01', 'Antalya', '1995-12-05', 'Aktif');