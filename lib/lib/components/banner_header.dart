import 'package:flutter/material.dart';

/// Ana sayfa banner'ı.
/// BoxFit.contain + maxHeight sayesinde görsel dikey ve yatay modda
/// KIRPILMADAN, tamamı görünür şekilde gösterilir.
class BannerHeader extends StatelessWidget {
  final String url;
  final double maxHeight;
  const BannerHeader({super.key, required this.url, this.maxHeight = 220});

  @override
  Widget build(BuildContext context) {
    final bg = Theme.of(context).colorScheme.surfaceContainerHighest;

    return ClipRRect(
      borderRadius: BorderRadius.circular(16),
      child: ColoredBox(
        color: bg,
        child: ConstrainedBox(
          constraints:  BoxConstraints(maxHeight: maxHeight),
          child: Image.network(
            url,
            width: double.infinity,
            fit: BoxFit.contain,
            errorBuilder: (context, error, stack) => const SizedBox(
              height: 160,
              child: Center(child: Icon(Icons.storefront, size: 64)),
            ),
            loadingBuilder: (context, child, progress) => progress == null
                ? child
                : const SizedBox(
                    height: 160,
                    child: Center(child: CircularProgressIndicator()),
                  ),
          ),
        ),
      ),
    );
  }
}
