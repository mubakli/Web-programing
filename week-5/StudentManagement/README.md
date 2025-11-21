# Öğrenci Yönetim Sistemi

Bu proje 4. haftadaki gibi basit, tek tablo kullanılarak hazırlanmış web tabanlı bir öğrenci yönetim sistemidir. HTML, CSS ve JavaScript kullanılarak geliştirilmiştir ve tam CRUD (Create, Read, Update, Delete) operasyonları içerir.

## Özellikler

### ✅ CRUD İşlemleri
- **CREATE (Ekle):** Yeni öğrenci kaydı oluşturma
- **READ (Oku/Listele):** Tüm öğrencileri listeleme ve görüntüleme
- **UPDATE (Güncelle):** Mevcut öğrenci bilgilerini düzenleme
- **DELETE (Sil):** Öğrenci kaydını silme

### 📋 Temel Özellikler
- Öğrenci numarası, ad, soyad, email (zorunlu alanlar)
- Telefon, bölüm, kayıt tarihi (opsiyonel)
- Aktif/Pasif durum yönetimi
- Form validasyonu (email format, benzersizlik kontrolleri)

### 🔍 Gelişmiş Özellikler
- Canlı arama (ad, soyad, öğrenci no, email)
- Bölüm ve durum bazlı filtreleme
- Öğrenci durumu hızlı değiştirme
- Responsive tasarım (mobil uyumlu)
- Toast bildirimleri
- LocalStorage ile veri kalıcılığı

## Teknolojiler

- **HTML5:** Sayfa yapısı ve form elemanları
- **CSS3:** Responsive tasarım, animasyonlar, gradient renkler
- **JavaScript (ES6+):** CRUD işlemleri, DOM manipülasyonu, event handling
- **Bootstrap 5:** UI framework, responsive grid sistemi
- **Font Awesome:** İkonlar
- **LocalStorage:** Basit veri depolama (veritabanı simülasyonu)

## Dosya Yapısı

```
StudentManagement/
├── index.html          # Ana sayfa (UI ve form yapısı)
├── styles.css          # CSS stilleri ve animasyonlar
├── script.js           # JavaScript CRUD işlemleri
└── README.md           # Proje dokümantasyonu
```

## Kullanım

1. **Projeyi Açın:**
   - `index.html` dosyasını web tarayıcınızda açın

2. **Öğrenci Ekleme:**
   - Formdaki zorunlu alanları doldurun (öğrenci no, ad, soyad, email)
   - "Kaydet" butonuna tıklayın

3. **Öğrenci Düzenleme:**
   - Listeden düzenlemek istediğiniz öğrencinin "Düzenle" butonuna tıklayın
   - Form otomatik doldurulacak, değişiklikleri yapıp "Güncelle" butonuna tıklayın

4. **Öğrenci Silme:**
   - Listeden silmek istediğiniz öğrencinin "Sil" butonuna tıklayın
   - Onay penceresinde "Sil" butonuna tıklayın

5. **Arama ve Filtreleme:**
   - Arama kutusuna öğrenci bilgilerini yazarak canlı arama yapın
   - Bölüm ve durum filtrelerini kullanarak sonuçları daraltın

## Veri Modeli (Tek Tablo)

```javascript
Student = {
    id: number,                    // Benzersiz kimlik
    studentNumber: string,         // Öğrenci numarası (zorunlu, benzersiz)
    firstName: string,             // Ad (zorunlu)
    lastName: string,              // Soyad (zorunlu)
    email: string,                 // Email (zorunlu, benzersiz, format kontrolü)
    phone: string,                 // Telefon (opsiyonel)
    department: string,            // Bölüm (opsiyonel)
    enrollmentDate: string,        // Kayıt tarihi (opsiyonel)
    isActive: boolean              // Aktif/Pasif durum
}
```

## JavaScript Fonksiyonları (IActionResult Benzeri)

### CRUD İşlemleri:
- `addStudent(studentData)` - CREATE işlemi
- `displayStudents(studentsToShow)` - READ işlemi  
- `updateStudent(id, studentData)` - UPDATE işlemi
- `deleteStudent(id)` - DELETE işlemi

### Yardımcı Fonksiyonlar:
- `validateForm()` - Form validasyonu
- `filterStudents()` - Arama ve filtreleme
- `toggleStudentStatus(id)` - Durum değiştirme
- `showToast(message, type)` - Bildirim gösterme

## Form Validasyonu

- **Zorunlu Alanlar:** Öğrenci no, ad, soyad, email
- **Email Format:** RFC standartlarına uygun email kontrolü
- **Benzersizlik:** Öğrenci numarası ve email benzersizlik kontrolü
- **Gerçek Zamanlı Validasyon:** Kullanıcı yazdığında anlık kontrol

## Örnek Veriler

Sistem ilk açıldığında 4 örnek öğrenci verisi ile gelir:
- Ahmet Yılmaz (Bilgisayar Mühendisliği)
- Ayşe Kaya (Endüstri Mühendisliği)  
- Mehmet Demir (İşletme - Pasif)
- Fatma Şahin (Hukuk)

## Responsive Tasarım

- Mobil cihazlarda optimize edilmiş görünüm
- Bootstrap grid sistemi kullanımı
- Responsive tablo yapısı
- Mobil dostu form elemanları

## Browser Uyumluluğu

- Chrome (önerilen)
- Firefox
- Safari
- Edge
- LocalStorage desteği olan tüm modern tarayıcılar

## Geliştirme Notları

Bu proje eğitim amaçlı hazırlanmış olup, gerçek bir veritabanı yerine LocalStorage kullanır. Production kullanımı için:

- Gerçek veritabanı entegrasyonu
- Server-side validation
- Authentication sistemi
- API entegrasyonu
- Veri güvenliği önlemleri

eklenmelidir.