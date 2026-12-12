import 'dart:convert';

import 'package:http/http.dart' as http;

import '../models/product_model.dart';
import 'api_config.dart';

class ProductService {
  ProductService._();

  /// Ürün listesini API'den çeker ve ProductModel içindeki `data` listesini döner.
  static Future<List<Data>> fetchProducts() async {
    final response = await http
        .get(Uri.parse(ApiConfig.productsUrl))
        .timeout(const Duration(seconds: 15));

    if (response.statusCode != 200) {
      throw Exception('Sunucu hatası (${response.statusCode})');
    }

    // Türkçe karakterler bozulmasın diye bodyBytes -> utf8 çözümü
    final json = jsonDecode(utf8.decode(response.bodyBytes));
    final model = ProductModel.fromJson(json as Map<String, dynamic>);
    return model.data ?? [];
  }
}
