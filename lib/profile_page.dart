import 'package:flutter/material.dart';
import 'home_page.dart';
import 'first_page.dart';
import 'summary_page.dart';
import 'cart_page.dart';
import 'wishlist_page.dart';
import 'address_page.dart';
import 'payment_page.dart';
import 'setting_page.dart';
import 'help_page.dart';
import 'categories_page.dart';
import 'package:firebase_auth/firebase_auth.dart';

class ProfilePage extends StatelessWidget {
  const ProfilePage({super.key});

  @override
  Widget build(BuildContext context) {
    final user = FirebaseAuth.instance.currentUser;
    final userName = user?.displayName ?? 'Jane Doe';
    final userEmail = user?.email ?? 'jane.doe@example.com';
    final userPhoto = user?.photoURL;

    return Scaffold(
      body: Column(
        children: [
          // Upper profile section
          Container(
            width: double.infinity,
            padding: const EdgeInsets.only(top: 60, bottom: 40),
            decoration: BoxDecoration(
              gradient: LinearGradient(
                colors: Theme.of(context).brightness == Brightness.dark 
                  ? [const Color(0xFF1E1E1E), const Color(0xFF121212)]
                  : [const Color(0xFFF7CECE), const Color(0xFFFBF9F9)],
                begin: Alignment.topCenter,
                end: Alignment.bottomCenter,
              ),
              borderRadius: const BorderRadius.only(
                bottomLeft: Radius.circular(40),
                bottomRight: Radius.circular(40),
              ),
            ),
            child: Column(
              children: [
                Stack(
                  alignment: Alignment.bottomRight,
                  children: [
                    Container(
                      padding: const EdgeInsets.all(4),
                      decoration: BoxDecoration(
                        color: Theme.of(context).cardColor,
                        shape: BoxShape.circle,
                      ),
                      child: CircleAvatar(
                        radius: 50,
                        backgroundColor: const Color(0xFFEEEEEE),
                        backgroundImage: userPhoto != null ? NetworkImage(userPhoto) : null,
                        child: userPhoto == null ? const Icon(Icons.person, size: 50, color: Colors.grey) : null,
                      ),
                    ),
                    Container(
                      padding: const EdgeInsets.all(8),
                      decoration: const BoxDecoration(
                        color: Color(0xFFE8A0A0),
                        shape: BoxShape.circle,
                      ),
                      child: const Icon(Icons.edit, size: 16, color: Colors.white),
                    )
                  ],
                ),
                const SizedBox(height: 16),
                Text(
                  userName,
                  style: const TextStyle(
                    fontSize: 26,
                    fontWeight: FontWeight.w900,
                  ),
                ),
                Text(
                  userEmail,
                  style: const TextStyle(
                    fontSize: 14,
                    color: Colors.grey,
                    fontWeight: FontWeight.w500,
                  ),
                ),
              ],
            ),
          ),
          
          Expanded(
            child: SingleChildScrollView(
              padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 20),
              child: Column(
                children: [
                  _ProfileMenuItem(
                    icon: Icons.receipt_long_outlined,
                    title: 'My Orders',
                    onTap: () => Navigator.push(context, MaterialPageRoute(builder: (_) => const SummaryPage())),
                  ),
                  _ProfileMenuItem(
                    icon: Icons.favorite_border_rounded,
                    title: 'Wishlist',
                    onTap: () => Navigator.push(context, MaterialPageRoute(builder: (_) => const WishlistPage())),
                  ),
                  _ProfileMenuItem(
                    icon: Icons.location_on_outlined,
                    title: 'Addresses',
                    onTap: () => Navigator.push(context, MaterialPageRoute(builder: (_) => const AddressPage())),
                  ),
                  _ProfileMenuItem(
                    icon: Icons.payment_outlined,
                    title: 'Payment Methods',
                    onTap: () => Navigator.push(context, MaterialPageRoute(builder: (_) => const PaymentPage())),
                  ),
                  _ProfileMenuItem(
                    icon: Icons.settings_outlined,
                    title: 'Settings',
                    onTap: () => Navigator.push(context, MaterialPageRoute(builder: (_) => const SettingPage())),
                  ),
                  _ProfileMenuItem(
                    icon: Icons.help_outline_rounded,
                    title: 'Help & Support',
                    onTap: () => Navigator.push(context, MaterialPageRoute(builder: (_) => const HelpPage())),
                  ),
                  const SizedBox(height: 30),
                  _ProfileMenuItem(
                    icon: Icons.logout_rounded,
                    title: 'Logout',
                    textColor: Colors.redAccent,
                    iconColor: Colors.redAccent,
                    showArrow: false,
                    onTap: () {
                      Navigator.pushAndRemoveUntil(
                          context,
                          MaterialPageRoute(builder: (_) => const FirstPage()),
                          (route) => false);
                    },
                  ),
                  const SizedBox(height: 20),
                ],
              ),
            ),
          ),
        ],
      ),
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: 3,
        type: BottomNavigationBarType.fixed,
        selectedItemColor: const Color(0xFFE8A0A0),
        unselectedItemColor: Colors.grey.withOpacity(0.6),
        backgroundColor: Theme.of(context).cardColor,
        onTap: (index) {
          if (index == 0) {
            Navigator.pushReplacement(context, MaterialPageRoute(builder: (_) => HomePage()));
          } else if (index == 1) {
            Navigator.push(context, MaterialPageRoute(builder: (_) => CategoriesPage()));
          } else if (index == 2) {
            Navigator.push(context, MaterialPageRoute(builder: (_) => const WishlistPage()));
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
}

class _ProfileMenuItem extends StatelessWidget {
  final IconData icon;
  final String title;
  final VoidCallback onTap;
  final Color? textColor;
  final Color? iconColor;
  final bool showArrow;

  const _ProfileMenuItem({
    required this.icon,
    required this.title,
    required this.onTap,
    this.textColor,
    this.iconColor,
    this.showArrow = true,
  });

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    
    return Container(
      margin: const EdgeInsets.only(bottom: 14),
      decoration: BoxDecoration(
        color: Theme.of(context).cardColor,
        borderRadius: BorderRadius.circular(18),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.03),
            blurRadius: 10,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: ListTile(
        contentPadding: const EdgeInsets.symmetric(horizontal: 20, vertical: 4),
        leading: Container(
          padding: const EdgeInsets.all(10),
          decoration: BoxDecoration(
            color: (iconColor ?? (isDark ? Colors.white70 : const Color(0xFF2D2E32))).withOpacity(0.05),
            shape: BoxShape.circle,
          ),
          child: Icon(icon, color: iconColor ?? (isDark ? Colors.white70 : const Color(0xFF2D2E32)), size: 22),
        ),
        title: Text(
          title,
          style: TextStyle(
            color: textColor ?? (isDark ? Colors.white : const Color(0xFF2D2E32)),
            fontSize: 16,
            fontWeight: FontWeight.w700,
          ),
        ),
        trailing: showArrow 
          ? const Icon(Icons.arrow_forward_ios_rounded, size: 14, color: Colors.grey)
          : null,
        onTap: onTap,
      ),
    );
  }
}
