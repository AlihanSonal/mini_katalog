import 'package:flutter/material.dart';
import 'package:flutter_application_1/lib/components/banner_header.dart';
import 'package:flutter_application_1/lib/services/api_config.dart';

import '../components/app_search_field.dart';
import '../components/cart_button.dart';
import '../components/product_card.dart';
import '../components/state_message.dart';
import '../models/product_model.dart';
import '../services/product_service.dart';


class ProductListView extends StatefulWidget {
  const ProductListView({super.key});

  @override
  State<ProductListView> createState() => _ProductListViewState();
}

class _ProductListViewState extends State<ProductListView> {
  final TextEditingController _searchController = TextEditingController();

  List<Data> _all = [];
  bool _loading = true;
  String? _error;
  String _query = '';

  @override
  void initState() {
    super.initState();
    _load();
  }

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  /// Hem ilk yükleme hem de aşağı çekerek yenileme (pull-to-refresh) için.
  Future<void> _load() async {
    try {
      final data = await ProductService.fetchProducts();
      if (!mounted) return;
      setState(() {
        _all = data;
        _error = null;
        _loading = false;
      });
    } catch (e) {
      if (!mounted) return;
      if (_all.isNotEmpty) {
        // Yenileme başarısız oldu ama eski liste duruyor, sadece uyar.
        setState(() => _loading = false);
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('Yenilenemedi, bağlantınızı kontrol edin')),
        );
      } else {
        setState(() {
          _error = e.toString();
          _loading = false;
        });
      }
    }
  }

  void _retry() {
    setState(() => _loading = true);
    _load();
  }

  List<Data> get _filtered {
    final q = _query.trim().toLowerCase();
    if (q.isEmpty) return _all;
    return _all.where((p) {
      return (p.name ?? '').toLowerCase().contains(q) ||
          (p.tagline ?? '').toLowerCase().contains(q) ||
          (p.description ?? '').toLowerCase().contains(q);
    }).toList();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Ürünler'),
        actions: const [CartButton()],
      ),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.fromLTRB(12, 12, 12, 4),
            child: AppSearchField(
              controller: _searchController,
              onChanged: (v) => setState(() => _query = v),
            ),
          ),
           const Padding(
      padding: EdgeInsets.fromLTRB(12, 0, 12, 8),
      child: BannerHeader(url: ApiConfig.bannerUrl, maxHeight: 140),
    ),Expanded(child: _buildBody()),  
        ],
      ),
    );
  }

  Widget _buildBody() {
    if (_loading) {
      return const Center(child: CircularProgressIndicator());
    }

    final products = _filtered;

    // Hata ve boş durumlarında da aşağı çekip yenilenebilsin diye ListView
    if (_error != null && _all.isEmpty) {
      return RefreshIndicator(
        onRefresh: _load,
        child: ListView(
          physics: const AlwaysScrollableScrollPhysics(),
          padding: const EdgeInsets.only(top: 80),
          children: [
            StateMessage(
              icon: Icons.wifi_off,
              message: 'Veri alınamadı:\n$_error',
              actionLabel: 'Tekrar Dene',
              onAction: _retry,
            ),
          ],
        ),
      );
    }

    if (products.isEmpty) {
      return RefreshIndicator(
        onRefresh: _load,
        child: ListView(
          physics: const AlwaysScrollableScrollPhysics(),
          padding: const EdgeInsets.only(top: 80),
          children: const [
            StateMessage(
              icon: Icons.search_off,
              message: 'Aramanızla eşleşen ürün bulunamadı',
            ),
          ],
        ),
      );
    }

    return RefreshIndicator(
      onRefresh: _load,
      child: GridView.builder(
        physics: const AlwaysScrollableScrollPhysics(),
        keyboardDismissBehavior: ScrollViewKeyboardDismissBehavior.onDrag,
        padding: const EdgeInsets.all(12),
        // Ekran genişliğine göre sütun sayısı otomatik ayarlanır
        gridDelegate: const SliverGridDelegateWithMaxCrossAxisExtent(
          maxCrossAxisExtent: 220,
          mainAxisSpacing: 12,
          crossAxisSpacing: 12,
          childAspectRatio: 0.66,
        ),
        itemCount: products.length,
        itemBuilder: (context, i) => ProductCard(product: products[i]),
      ),
    );
  }
}
