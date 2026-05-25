import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'cart_page.dart';
import 'order_page.dart';

class FirestoreService {
  static final FirebaseFirestore _db = FirebaseFirestore.instance;
  static final FirebaseAuth _auth = FirebaseAuth.instance;

  static String? get userId => _auth.currentUser?.uid;

  // Save Order — returns the placed order data for SummaryPage
  static Future<Map<String, dynamic>> placeOrder() async {
    if (userId == null || globalCart.isEmpty) return {};

    final orderId = 'HS${DateTime.now().millisecondsSinceEpoch.toString().substring(7)}';
    final orderRef = _db.collection('orders').doc();

    final List<Map<String, dynamic>> orderItems = globalCart.map((item) => {
      'id': 'ITEM${DateTime.now().millisecondsSinceEpoch}',
      'name': item.name,
      'price': item.price,
      'qty': item.quantity,
      'image': item.imagePath,
      'addedAt': DateTime.now(),
    }).toList();

    await orderRef.set({
      'userId': userId,
      'orderId': orderId,
      'deliveryDetails': {
        'name': _auth.currentUser?.displayName ?? 'User',
        'address': 'Default Address',
        'city': 'Default City',
        'phone': '0000000000',
      },
      'items': orderItems,
      'status': 'Processing',
      'createdAt': FieldValue.serverTimestamp(),
    });

    final double total = globalCart.fold(0, (sum, item) => sum + item.price * item.quantity);
    globalCart.clear();

    return {
      'orderId': orderId,
      'items': orderItems,
      'status': 'Processing',
      'total': total,
    };
  }

  // Update User Profile
  static Future<void> updateUserProfile({String? name, String? address, String? phone}) async {
    if (userId == null) return;
    
    Map<String, dynamic> data = {};
    if (name != null) data['name'] = name;
    if (address != null) data['address'] = address;
    if (phone != null) data['phone'] = phone;

    await _db.collection('users').doc(userId).update(data);
  }

  // ── Wishlist Management ────────────────────────────────────────────────────
  static Future<void> addToWishlist(Map<String, dynamic> product) async {
    final user = _auth.currentUser;
    if (user == null) return;

    await _db
        .collection('users')
        .doc(user.uid)
        .collection('wishlist')
        .doc(product['name'].toString().hashCode.toString())
        .set({
      ...product,
      'addedAt': FieldValue.serverTimestamp(),
    });
  }

  static Future<void> removeFromWishlist(String productId) async {
    final user = _auth.currentUser;
    if (user == null) return;

    await _db
        .collection('users')
        .doc(user.uid)
        .collection('wishlist')
        .doc(productId)
        .delete();
  }

  static Stream<QuerySnapshot> getWishlistStream() {
    final user = _auth.currentUser;
    if (user == null) return const Stream.empty();

    return _db
        .collection('users')
        .doc(user.uid)
        .collection('wishlist')
        .orderBy('addedAt', descending: true)
        .snapshots();
  }
}
