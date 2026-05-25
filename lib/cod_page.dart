import 'package:flutter/material.dart';
import 'firestore_service.dart';
import 'summary_page.dart';

class CODPage extends StatelessWidget {
  const CODPage({super.key});

  Future<void> _confirmOrder(BuildContext context) async {
    showDialog(
      context: context,
      barrierDismissible: false,
      builder: (context) => const Center(child: CircularProgressIndicator()),
    );

    try {
      final orderData = await FirestoreService.placeOrder();

      if (context.mounted) {
        Navigator.pop(context); // Dismiss loading
        Navigator.pushAndRemoveUntil(
          context,
          MaterialPageRoute(
            builder: (_) => SummaryPage(
              orderId: orderData['orderId'] ?? 'Order',
              items: List<Map<String, dynamic>>.from(orderData['items'] ?? []),
              status: orderData['status'] ?? 'Processing',
              total: (orderData['total'] as double? ?? 0.0),
            ),
          ),
          (route) => false,
        );
      }
    } catch (e) {
      if (context.mounted) {
        Navigator.pop(context);
        ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text('Error: $e')));
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Cash on Delivery', style: TextStyle(fontWeight: FontWeight.w900)),
        elevation: 0,
      ),
      body: Padding(
        padding: const EdgeInsets.all(24),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Container(
              padding: const EdgeInsets.all(32),
              decoration: BoxDecoration(
                color: const Color(0xFFE8A0A0).withOpacity(0.1),
                shape: BoxShape.circle,
              ),
              child: const Icon(Icons.money_outlined, size: 80, color: Color(0xFFE8A0A0)),
            ),
            const SizedBox(height: 40),
            const Text(
              'Cash on Delivery',
              style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 16),
            const Text(
              'You can pay the amount to our delivery partner when your package arrives at your doorstep.',
              textAlign: TextAlign.center,
              style: TextStyle(color: Colors.grey, fontSize: 16),
            ),
            const SizedBox(height: 48),
            SizedBox(
              width: double.infinity,
              height: 56,
              child: ElevatedButton(
                onPressed: () => _confirmOrder(context),
                style: ElevatedButton.styleFrom(
                  backgroundColor: const Color(0xFFE8A0A0),
                  foregroundColor: Colors.white,
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
                  elevation: 0,
                ),
                child: const Text('Confirm Order', style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
