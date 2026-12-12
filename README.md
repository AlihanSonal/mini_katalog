# Mini Katalog

Flutter ile geliştirilmiş, ürünleri bir API'den çekip listeleyen basit bir mobil katalog uygulaması. Flutter eğitimi kapsamında; widget yapısı, sayfa geçişleri, API'den veri okuma, model sınıfları ve temel state güncellemesini göstermek amacıyla hazırlanmıştır.

> Kullanılan veri kaynakları eğitim ve demo amaçlıdır, gerçek bir e-ticaret altyapısını temsil etmez.

## Özellikler

- Ürünleri API'den çekip `GridView` ile kart tabanlı listeleme
- Arama çubuğu ile ürünleri filtreleme (Türkçe karakter duyarsız arama)
- Aşağı çekerek listeyi yenileme (pull-to-refresh)
- Sabit duran arama çubuğu ve banner alanı
- Ürün detay sayfası (açıklama ve özellikler)
- Sayfalar arası geçişte `Navigator` ve route arguments kullanımı
- Sepete ekleme, adet artırma/azaltma ve toplam fiyat hesaplama
- Yükleme, hata ve boş sonuç durumları

## Kullanılan Flutter Sürümü

- **Flutter:** 3.27.0 veya üzeri (stable)
- **Dart:** 3.6.0 veya üzeri

> Kendi sürümünüzü `flutter --version` komutuyla görebilirsiniz.

## Kullanılan Paketler

| Paket | Amaç |
|---|---|
| [`http`](https://pub.dev/packages/http) | API isteklerini yapmak |

## Veri Kaynakları

- Ürün verileri: `https://wantapi.com/products.php`
- Banner görseli: `https://wantapi.com/assets/banner.png`

API adresleri `lib/services/api_config.dart` dosyasında tutulur.

## Proje Yapısı

```
lib/
├── main.dart
├── core/          # Route isimleri, tema, yardımcı fonksiyonlar
├── models/        # Ürün modeli, sepet modeli
├── services/      # API adresleri ve API çağrıları
├── views/         # Ekranlar (ürün listesi, ürün detayı, sepet)
└── components/    # Tekrar kullanılabilir widget'lar (kart, arama kutusu, banner vb.)
```

## Çalıştırma Adımları

1. **Flutter SDK'yı kurun** ve kurulumu kontrol edin:
   ```bash
   flutter doctor
   ```
2. **Repoyu klonlayın:**
   ```bash
   git clone <REPOSITORY_URL>
   cd <PROJE_KLASORU>
   ```
3. **Bağımlılıkları indirin:**
   ```bash
   flutter pub get
   ```
4. **Bir emülatör başlatın veya telefonunuzu bağlayın**, cihazın göründüğünü kontrol edin:
   ```bash
   flutter devices
   ```
5. **Uygulamayı çalıştırın:**
   ```bash
   flutter run
   ```

## Notlar

- Uygulama internetten veri çektiği için cihazın internet bağlantısı olmalıdır.
- Release APK almak için `android/app/src/main/AndroidManifest.xml` dosyasında şu izin bulunmalıdır:
  ```xml
  <uses-permission android:name="android.permission.INTERNET"/>
  ```
- Emülatörde Türkçe karakter girmek için emülatörün fiziksel klavye düzenini Türkçe olarak ayarlayın.

## Geliştirici

- Ad Soyad: Alihan SÖNAL
