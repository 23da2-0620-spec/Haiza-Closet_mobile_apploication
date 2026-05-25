import 'package:flutter/material.dart';
import 'product_collection_page.dart';
import 'home_page.dart';
import 'cart_page.dart';
import 'profile_page.dart';
import 'wishlist_page.dart';

class CategoriesPage extends StatelessWidget {
  const CategoriesPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Categories', style: TextStyle(fontWeight: FontWeight.w900)),
        elevation: 0,
        actions: [
          IconButton(
            icon: const Icon(Icons.favorite_border),
            onPressed: () => Navigator.push(context, MaterialPageRoute(builder: (_) => const WishlistPage())),
          ),
          IconButton(
            icon: const Icon(Icons.shopping_cart_outlined),
            onPressed: () => Navigator.push(context, MaterialPageRoute(builder: (_) => const CartPage())),
          ),
        ],
      ),
      body: ListView(
        padding: const EdgeInsets.all(20),
        children: [
          _buildCategoryItem(
            context,
            'All Collection',
            'all',
            Icons.grid_view_rounded,
          ),
          _buildCategoryItem(
            context,
            'Men Collection',
            'men',
            Icons.man_rounded,
          ),
          _buildCategoryItem(
            context,
            'Women Collection',
            'women',
            Icons.woman_rounded,
          ),
          _buildCategoryItem(
            context,
            'Kids Collection',
            'kids',
            Icons.child_care_rounded,
          ),
          _buildCategoryItem(
            context,
            'Tops',
            'tops',
            Icons.checkroom_rounded,
          ),
          _buildCategoryItem(
            context,
            'Dresses',
            'dresses',
            Icons.dry_cleaning_rounded,
          ),
          _buildCategoryItem(
            context,
            'Bottoms',
            'bottoms',
            Icons.accessibility_new_rounded,
          ),
        ],
      ),
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: 1,
        type: BottomNavigationBarType.fixed,
        selectedItemColor: const Color(0xFFE8A0A0),
        unselectedItemColor: Colors.grey.withOpacity(0.6),
        backgroundColor: Theme.of(context).cardColor,
        onTap: (index) {
          if (index == 0) {
            Navigator.pushReplacement(context, MaterialPageRoute(builder: (_) => HomePage()));
          } else if (index == 2) {
            Navigator.push(context, MaterialPageRoute(builder: (_) => const WishlistPage()));
          } else if (index == 3) {
            Navigator.push(context, MaterialPageRoute(builder: (_) => const ProfilePage()));
          } else if (index == 4) {
            Navigator.push(context, MaterialPageRoute(builder: (_) => const CartPage()));
          }
        },
        items: const [
          BottomNavigationBarItem(icon: Icon(Icons.home_outlined), activeIcon: Icon(Icons.home), label: 'Home'),
          BottomNavigationBarItem(icon: Icon(Icons.grid_view_outlined), activeIcon: Icon(Icons.grid_view), label: 'Categories'),
          BottomNavigationBarItem(icon: Icon(Icons.favorite_border), activeIcon: Icon(Icons.favorite), label: 'Wishlist'),
          BottomNavigationBarItem(icon: Icon(Icons.person_outline), activeIcon: Icon(Icons.person), label: 'Profile'),
          BottomNavigationBarItem(icon: Icon(Icons.shopping_cart_outlined), activeIcon: Icon(Icons.shopping_cart), label: 'Cart'),
        ],
      ),
    );
  }

  Widget _buildCategoryItem(BuildContext context, String title, String category, IconData icon) {
    return Container(
      margin: const EdgeInsets.only(bottom: 20),
      height: 120,
      child: InkWell(
        onTap: () {
          Navigator.push(
            context,
            MaterialPageRoute(
              builder: (_) => ProductCollectionPage(title: title, category: category),
            ),
          );
        },
        borderRadius: BorderRadius.circular(24),
        child: Container(
          padding: const EdgeInsets.all(24),
          decoration: BoxDecoration(
            color: Theme.of(context).cardColor,
            borderRadius: BorderRadius.circular(24),
            boxShadow: [
              BoxShadow(
                color: Colors.black.withOpacity(0.03),
                blurRadius: 10,
                offset: const Offset(0, 4),
              ),
            ],
          ),
          child: Row(
            children: [
              Container(
                padding: const EdgeInsets.all(12),
                decoration: BoxDecoration(
                  color: const Color(0xFFE8A0A0).withOpacity(0.1),
                  shape: BoxShape.circle,
                ),
                child: Icon(icon, color: const Color(0xFFE8A0A0), size: 30),
              ),
              const SizedBox(width: 20),
              Text(
                title,
                style: const TextStyle(fontSize: 20, fontWeight: FontWeight.w800),
              ),
              const Spacer(),
              const Icon(Icons.arrow_forward_ios, size: 16, color: Colors.grey),
            ],
          ),
        ),
      ),
    );
  }
}
