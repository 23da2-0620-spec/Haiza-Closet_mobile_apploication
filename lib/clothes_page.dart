import 'package:flutter/material.dart';
import 'product_collection_page.dart';

class ClothesPage extends StatelessWidget {
  const ClothesPage({super.key});

  @override
  Widget build(BuildContext context) {
    return const ProductCollectionPage(
      title: 'All Clothes',
      category: 'all',
    );
  }
}
