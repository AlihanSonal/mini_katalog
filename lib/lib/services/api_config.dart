/// API adresleri tek yerde tutulur.
class ApiConfig {
  ApiConfig._();

  static const String productsUrl = 'https://wantapi.com/products.php';
  static const String bannerUrl = 'https://wantapi.com/assets/banner.png';

  // Alternatif test API'leri (model alanları farklı olduğu için
  // kullanılırsa ProductModel'in de uyarlanması gerekir):
  // static const String fakeStore = 'https://fakestoreapi.com/products';
  // static const String dummyJson = 'https://dummyjson.com/products';
}
