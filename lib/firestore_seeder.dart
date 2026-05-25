import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';

class FirestoreSeeder {
  static Future<void> seedInitialData() async {
    final db = FirebaseFirestore.instance;
    final auth = FirebaseAuth.instance;
    final user = auth.currentUser;

    print('Starting fresh seed. Purging old products...');
    await _clearCollection(db, 'products');
    print('Old products purged successfully.');

    // 1. Comprehensive Product Catalog (12 items per category)
    final Map<String, List<String>> categoryItems = {
      'men': [
        'Classic White Shirt', 'Navy Blue Blazer', 'Casual Denim Jacket',
        'Slim Fit Chinos', 'Cotton Polo T-Shirt', 'Formal Black Trousers',
        'Oxford Button Down', 'Sporty Windbreaker', 'V-Neck Wool Sweater',
        'Cargo Utility Pants', 'Graphic Print Tee', 'Tailored Grey Suit'
      ],
      'women': [
        'Elegant Silk Dress', 'Floral Summer Top', 'High-Waist Jeans',
        'Boho Maxi Skirt', 'Cashmere Sweater', 'Professional Blazer',
        'Cocktail Party Dress', 'Linen Wide-Leg Pants', 'Cropped Cardigan',
        'Leather Pencil Skirt', 'Wrap Front Blouse', 'Evening Velvet Gown'
      ],
      'kids': [
        'Cartoon Print T-Shirt', 'Denim Overalls', 'Soft Cotton Pajamas',
        'Striped Hoodie', 'Party Wear Dress', 'Casual Shorts',
        'Dinosaur Motif Tee', 'Fleece Lined Jacket', 'Polka Dot Leggings',
        'Active Mesh Shorts', 'Velcro Sneakers', 'Cozy Knit Hat'
      ],
      'tops': [
        'Linen Button-Down', 'Graphic Tee', 'Knitted Cardigan',
        'Off-Shoulder Blouse', 'V-Neck Pullover', 'Sleeveless Cami',
        'Peplum Hem Top', 'Henley Shirt', 'Turtleneck Base Layer',
        'Ruffled Sleeve Blouse', 'Plaid Flannel', 'Silk Camisole'
      ],
      'dresses': [
        'Evening Gown', 'Cocktail Dress', 'Sundress',
        'Midi Wrap Dress', 'Shift Dress', 'A-Line Dress',
        'Mini Bodycon Dress', 'Maxi Tiered Skirt', 'Fit and Flare Dress',
        'Shirt Dress', 'Halter Neck Dress', 'Pinafore Dress'
      ],
      'bottoms': [
        'Cargo Pants', 'Chino Shorts', 'Leggings',
        'Straight Leg Trousers', 'Pencil Skirt', 'Joggers',
        'Wide Leg Culottes', 'Distressed Denim', 'High Rise Shorts',
        'Palazzo Pants', 'Bermuda Shorts', 'Corduroy Trousers'
      ],
      'all': [
        'Trendsetter Collection', 'Urban Style Set', 'Modern Classic Wear',
        'Luxury Essentials', 'Vibrant Series', 'Minimalist Choice',
        'Avant-Garde Piece', 'Heritage Series', 'Future Tech Wear',
        'Artisan Crafted Item', 'Seasonal Must-Have', 'Timeless Icon'
      ],
      'clothes': [
        'Casual Daywear', 'Evening Elegance', 'Sporty Activewear',
        'Winter Warmth', 'Summer Breeze', 'Professional Chic',
        'Weekend Relaxed Fit', 'Jetsetter Outfit', 'Street Style Set',
        'Athleisure Gear', 'Vintage Inspired', 'Modern Utility'
      ],
      'home': [
        'Summer Banner', 'Casual Men Wear', 'Silk Women Collection',
        'Premium Home Decor', 'Modern Interior Set', 'Cozy Living Piece',
        'Abstract Wall Art', 'Textured Throw Pillow', 'Minimalist Vase',
        'Velvet Armchair', 'Marble Coffee Table', 'Floating Shelf Set'
      ],
    };

    final products = <Map<String, dynamic>>[];

    categoryItems.forEach((category, names) {
      for (int i = 1; i <= names.length; i++) {
        // Cycle through available images (assuming 6 images per category folder)
        int imgIndex = ((i - 1) % 6) + 1;
        products.add({
          'name': names[i - 1],
          'category': category,
          'price': (i * 150 + 1200), // Dynamic pricing
          'imageAsset': 'assets/images/$category/download_$imgIndex.jpg',
          'seededAt': FieldValue.serverTimestamp(),
        });
      }
    });

    // 1.5 Special Collections (Single Images)
    final specialItems = [
      {'name': 'Welcome Banner', 'cat': 'first page', 'img': 'assets/images/first page/download_1.webp', 'price': 0},
      {'name': 'Linen Shirt', 'cat': 'product', 'img': 'assets/images/product/download_1.jpg', 'price': 1499},
      {'name': 'User Avatar', 'cat': 'profile', 'img': 'assets/images/profile/download_1.jpg', 'price': 0},
    ];

    for (var item in specialItems) {
      products.add({
        'name': item['name'],
        'category': item['cat'],
        'price': item['price'],
        'imageAsset': item['img'],
        'seededAt': FieldValue.serverTimestamp(),
      });
    }

    print('Bulk adding ${products.length} products to Firestore...');
    for (var product in products) {
      await db.collection('products').add(product);
    }

    // 2. Initial Order and Profile (Same as before)
    if (user != null) {
      await db.collection('orders').add({
        'userId': user.uid,
        'orderId': 'HS${DateTime.now().millisecondsSinceEpoch.toString().substring(7)}',
        'status': 'Delivered',
        'createdAt': FieldValue.serverTimestamp(),
        'deliveryDetails': {
          'address': '789 Fashion Ave, Suite 101',
          'city': 'Style City',
          'name': user.displayName ?? 'Haiza User',
          'phone': '0777123456'
        },
        'items': [
          {
            'id': 'ITEM_INIT_1',
            'name': 'Elegant Silk Dress',
            'price': 2999,
            'qty': 1,
            'image': 'assets/images/women/download_1.jpg',
            'addedAt': DateTime.now(),
          }
        ]
      });

      await db.collection('users').doc(user.uid).set({
        'name': user.displayName ?? 'Haiza User',
        'email': user.email,
        'phone': '0777123456',
        'addresses': [
          {'type': 'Home', 'address': '789 Fashion Ave, Suite 101'}
        ],
        'lastActive': FieldValue.serverTimestamp(),
      }, SetOptions(merge: true));
    }

    print('Firestore seeding complete: ${products.length} products added successfully!');

    // 4. Mark as Seeded so it never runs again
    await db.collection('system').doc('seeding').set({
      'seeded': true,
      'lastSeed': FieldValue.serverTimestamp(),
    });
  }

  static Future<void> _clearCollection(FirebaseFirestore db, String path) async {
    final snapshots = await db.collection(path).get();
    for (var doc in snapshots.docs) {
      await doc.reference.delete();
    }
  }
}
