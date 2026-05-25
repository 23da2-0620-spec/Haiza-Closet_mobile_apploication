import 'package:flutter/material.dart';
import 'product_collection_page.dart';

class WomenPage extends StatelessWidget {
  const WomenPage({super.key});

  @override
  Widget build(BuildContext context) {
    // We use the reusable ProductCollectionPage to provide 16 images and premium UI
    return const ProductCollectionPage(
      title: 'Women Collection',
      assetPath: 'assets/images/women/',
      itemCount: 16,
    );
  }
}
