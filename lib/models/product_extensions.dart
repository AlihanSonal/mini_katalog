import 'product_model.dart';

/// Model dosyasına dokunmadan, nullable alanları ekranda güvenle kullanmak için
/// yardımcı getter'lar.
extension DataX on Data {
  /// Sepette ürünü ayırt etmek için benzersiz anahtar.
  int get uid => id ?? (name ?? '').hashCode;

  String get title => name ?? 'İsimsiz ürün';

  /// Fiyat String geldiği için hesaplamalarda kullanılacak sayısal değer.
  double get priceValue {
    var s = (price ?? '').replaceAll(RegExp(r'[^0-9.,]'), '');
    if (s.contains(',') && s.contains('.')) {
      if (s.lastIndexOf(',') > s.lastIndexOf('.')) {
        s = s.replaceAll('.', '').replaceAll(',', '.'); // 1.299,90
      } else {
        s = s.replaceAll(',', ''); // 1,299.90
      }
    } else if (s.contains(',')) {
      s = s.replaceAll(',', '.');
    }
    return double.tryParse(s) ?? 0;
  }

  String get priceText => formatMoney(priceValue, currency);

  /// Görsel adresi göreli gelirse tam adrese çevirir.
  String get imageUrl {
    final img = image ?? '';
    if (img.isEmpty || img.startsWith('http')) return img;
    return 'https://wantapi.com/${img.startsWith('/') ? img.substring(1) : img}';
  }
}

String formatMoney(double value, String? currency) =>
    '${value.toStringAsFixed(2)} ${currency ?? ''}'.trim();
