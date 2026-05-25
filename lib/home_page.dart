import 'package:flutter/material.dart';
import 'product_collection_page.dart';
import 'profile_page.dart';
import 'cart_page.dart';
import 'wishlist_page.dart';
import 'categories_page.dart';
import 'search_page.dart';
import 'clothes_page.dart';
import 'product_page.dart';
import 'firestore_seeder.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  int _selectedIndex = 0;

  // Home image assets
  static const String _bannerImg = 'assets/images/home/download_1.jpg';
  static const String _menImg    = 'assets/images/home/download_2.jpg';
  static const String _womenImg  = 'assets/images/home/download_3.jpg';
  static const String _kidsImg   = 'assets/images/home/download_4.jpg';
  static const String _feat1Img  = 'assets/images/home/download_5.jpg';
  static const String _feat2Img  = 'assets/images/home/download_6.jpg';

  void _navToCollection(BuildContext context, String title, String category) {
    Navigator.push(
      context,
      MaterialPageRoute(builder: (_) => ProductCollectionPage(title: title, category: category)),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        elevation: 0,
        title: const Text(
          'Haiza Closet',
          style: TextStyle(
            fontWeight: FontWeight.w900,
            fontSize: 22,
            letterSpacing: 1.5,
          ),
        ),
        centerTitle: true,
        actions: [
          IconButton(
            icon: const Icon(Icons.favorite_border),
            onPressed: () => Navigator.push(context, MaterialPageRoute(builder: (_) => const WishlistPage())),
          ),
        ],
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.only(bottom: 20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // ── Search bar ──────────────────────────────────────────────────
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
              child: InkWell(
                onTap: () => Navigator.push(context, MaterialPageRoute(builder: (_) => const SearchPage())),
                borderRadius: BorderRadius.circular(16),
                child: Container(
                  height: 54,
                  padding: const EdgeInsets.symmetric(horizontal: 16),
                  decoration: BoxDecoration(
                    color: Theme.of(context).cardColor,
                    borderRadius: BorderRadius.circular(16),
                    border: Border.all(color: Colors.grey.withOpacity(0.1)),
                  ),
                  child: const Row(
                    children: [
                      Icon(Icons.search, color: Colors.grey),
                      SizedBox(width: 12),
                      Text(
                        'Search for clothes, brands...',
                        style: TextStyle(color: Colors.grey, fontSize: 15),
                      ),
                    ],
                  ),
                ),
              ),
            ),

            // ── Banner ──────────────────────────────────────────────────────
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
              child: ClipRRect(
                borderRadius: BorderRadius.circular(20),
                child: SizedBox(
                  height: 180,
                  width: double.infinity,
                  child: Stack(
                    fit: StackFit.expand,
                    children: [
                      Image.asset(_bannerImg, fit: BoxFit.cover),
                      Container(
                        decoration: BoxDecoration(
                          gradient: LinearGradient(
                            begin: Alignment.centerLeft,
                            colors: [
                              Colors.white.withOpacity(0.9),
                              Colors.white.withOpacity(0.4),
                              Colors.transparent,
                            ],
                          ),
                        ),
                      ),
                      Padding(
                        padding: const EdgeInsets.all(24.0),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            const Text(
                              'NEW SEASON',
                              style: TextStyle(fontSize: 12, fontWeight: FontWeight.bold, letterSpacing: 1.2),
                            ),
                            const SizedBox(height: 4),
                            const Text(
                              'Summer\nSale 2026',
                              style: TextStyle(fontSize: 26, fontWeight: FontWeight.w900, height: 1.1),
                            ),
                            const SizedBox(height: 16),
                            ElevatedButton(
                              style: ElevatedButton.styleFrom(
                                backgroundColor: const Color(0xFF2D2E32),
                                foregroundColor: Colors.white,
                                elevation: 5,
                                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                              ),
                              onPressed: () => Navigator.push(context, MaterialPageRoute(builder: (_) => const CartPage())),
                              child: const Text('Shop Now', style: TextStyle(fontWeight: FontWeight.bold)),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),

            // ── Collections header ───────────────────────────────────────────
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 15),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  const Text(
                    'Collections',
                    style: TextStyle(fontSize: 18, fontWeight: FontWeight.w900),
                  ),
                  GestureDetector(
                    onTap: () => _navToCollection(context, 'All Collection', 'all'),
                    child: const Text(
                      'View All',
                      style: TextStyle(color: Color(0xFFE8A0A0), fontWeight: FontWeight.bold),
                    ),
                  ),
                ],
              ),
            ),

            // ── Category circles ────────────────────────────────────────────
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceAround,
                children: [
                  _CategoryItem(
                    label: 'Men',
                    imagePath: _menImg,
                    onTap: () => _navToCollection(context, 'Men Collection', 'men'),
                  ),
                  _CategoryItem(
                    label: 'Women',
                    imagePath: _womenImg,
                    onTap: () => _navToCollection(context, 'Women Collection', 'women'),
                  ),
                  _CategoryItem(
                    label: 'Kids',
                    imagePath: _kidsImg,
                    onTap: () => _navToCollection(context, 'Kids Collection', 'kids'),
                  ),
                ],
              ),
            ),

            // ── Featured Products header ────────────────────────────────────
            const Padding(
              padding: EdgeInsets.symmetric(horizontal: 24, vertical: 20),
              child: Text(
                'Featured Items',
                style: TextStyle(fontSize: 18, fontWeight: FontWeight.w900),
              ),
            ),

            // ── Featured Products row ───────────────────────────────────────
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20),
              child: Row(
                children: [
                  Expanded(
                    child: _ProductCard(
                      imagePath: _feat1Img,
                      name: 'Linen Shirt',
                      price: 'Rs. 1,499',
                    ),
                  ),
                  const SizedBox(width: 16),
                  Expanded(
                    child: _ProductCard(
                      imagePath: _feat2Img,
                      name: 'Silk Dress',
                      price: 'Rs. 2,999',
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),

      // ── Bottom Navigation Bar ───────────────────────────────────────────
      bottomNavigationBar: Container(
        decoration: BoxDecoration(
          boxShadow: [BoxShadow(color: Colors.black.withOpacity(0.05), blurRadius: 10)],
        ),
        child: BottomNavigationBar(
          currentIndex: _selectedIndex,
          type: BottomNavigationBarType.fixed,
          selectedItemColor: const Color(0xFFE8A0A0),
          unselectedItemColor: Colors.grey.withOpacity(0.6),
          backgroundColor: Theme.of(context).cardColor,
          onTap: (index) {
            setState(() => _selectedIndex = index);
            if (index == 1) {
              Navigator.push(context, MaterialPageRoute(builder: (_) => CategoriesPage()));
            } else if (index == 2) {
              Navigator.push(context, MaterialPageRoute(builder: (_) => WishlistPage()));
            } else if (index == 3) {
              Navigator.push(context, MaterialPageRoute(builder: (_) => ProfilePage()));
            } else if (index == 4) {
              Navigator.push(context, MaterialPageRoute(builder: (_) => CartPage()));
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
      ),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: () async {
          ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('Starting Cloud Sync...')));
          await FirestoreSeeder.seedInitialData();
          ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('Sync Complete! Refreshing...')));
          if (mounted) setState(() {});
        },
        label: const Text('Admin Sync'),
        icon: const Icon(Icons.cloud_sync),
        backgroundColor: const Color(0xFFE8A0A0),
      ),
    );
  }
}

class _CategoryItem extends StatelessWidget {
  final String label;
  final String imagePath;
  final VoidCallback onTap;

  const _CategoryItem({required this.label, required this.imagePath, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Column(
        children: [
          Container(
            padding: const EdgeInsets.all(3),
            decoration: BoxDecoration(
              border: Border.all(color: const Color(0xFFE8A0A0), width: 2),
              shape: BoxShape.circle,
            ),
            child: CircleAvatar(
              radius: 38,
              backgroundImage: AssetImage(imagePath),
            ),
          ),
          const SizedBox(height: 10),
          Text(label, style: const TextStyle(fontWeight: FontWeight.bold, color: Color(0xFF2D2E32))),
        ],
      ),
    );
  }
}

class _ProductCard extends StatelessWidget {
  final String imagePath;
  final String name;
  final String price;

  const _ProductCard({required this.imagePath, required this.name, required this.price});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () => Navigator.push(
        context,
        MaterialPageRoute(
          builder: (_) => ProductPage(
            name: name,
            price: price,
            imageUrl: imagePath,
          ),
        ),
      ),
      child: Container(
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(20),
          boxShadow: [BoxShadow(color: Colors.black.withOpacity(0.05), blurRadius: 10)],
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Stack(
              children: [
                ClipRRect(
                  borderRadius: const BorderRadius.vertical(top: Radius.circular(20)),
                  child: Image.asset(imagePath, height: 160, width: double.infinity, fit: BoxFit.cover),
                ),
                Positioned(
                  top: 8,
                  right: 8,
                  child: GestureDetector(
                    onTap: () {
                      globalWishlist.add(WishlistItem(
                        name: name,
                        price: price,
                        imageUrl: imagePath,
                      ));
                      ScaffoldMessenger.of(context).showSnackBar(
                        const SnackBar(content: Text('Added to Wishlist!'), duration: Duration(seconds: 1)),
                      );
                      Navigator.push(context, MaterialPageRoute(builder: (_) => const WishlistPage()));
                    },
                    child: Container(
                      padding: const EdgeInsets.all(5),
                      decoration: const BoxDecoration(
                        color: Colors.white,
                        shape: BoxShape.circle,
                      ),
                      child: const Icon(Icons.favorite, size: 16, color: Colors.red),
                    ),
                  ),
                ),
              ],
            ),
            Padding(
              padding: const EdgeInsets.all(12),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(name, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 14)),
                  const SizedBox(height: 4),
                  Text(price, style: const TextStyle(color: Color(0xFFE8A0A0), fontWeight: FontWeight.w900)),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
