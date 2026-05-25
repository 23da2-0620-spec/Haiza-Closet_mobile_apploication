import 'package:flutter/material.dart';
import 'firestore_service.dart';
import 'summary_page.dart';

class CardPaymentPage extends StatelessWidget {
  const CardPaymentPage({super.key});

  Future<void> _confirmOrder(BuildContext context) async {
    showDialog(
      context: context,
      barrierDismissible: false,
      builder: (context) => const Center(child: CircularProgressIndicator()),
    );

    try {
      final orderData = await FirestoreService.placeOrder();

      if (context.mounted) {
        Navigator.pop(context);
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
        title: const Text('Add Card', style: TextStyle(fontWeight: FontWeight.w900)),
        elevation: 0,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(24),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(24),
              decoration: BoxDecoration(
                gradient: const LinearGradient(
                  colors: [Color(0xFFE8A0A0), Color(0xFFC78E8E)],
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                ),
                borderRadius: BorderRadius.circular(20),
              ),
              child: const Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Icon(Icons.credit_card, color: Colors.white, size: 32),
                  SizedBox(height: 32),
                  Text('**** **** **** ****', style: TextStyle(color: Colors.white, fontSize: 24, letterSpacing: 4)),
                  SizedBox(height: 32),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text('CARD HOLDER', style: TextStyle(color: Colors.white70, fontSize: 10)),
                      Text('EXPIRES', style: TextStyle(color: Colors.white70, fontSize: 10)),
                    ],
                  ),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text('YOUR NAME', style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold)),
                      Text('MM/YY', style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold)),
                    ],
                  ),
                ],
              ),
            ),
            const SizedBox(height: 40),
            _buildTextField('Card Number', '1234 5678 9123 4567'),
            const SizedBox(height: 20),
            _buildTextField('Card Holder Name', 'Jane Doe'),
            const SizedBox(height: 20),
            Row(
              children: [
                Expanded(child: _buildTextField('Expiry Date', 'MM/YY')),
                const SizedBox(width: 20),
                Expanded(child: _buildTextField('CVV', '***')),
              ],
            ),
            const SizedBox(height: 40),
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
                child: const Text('Save Card & Pay', style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildTextField(String label, String hint) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(label, style: const TextStyle(fontSize: 14, fontWeight: FontWeight.bold, color: Colors.grey)),
        const SizedBox(height: 8),
        TextField(
          decoration: InputDecoration(
            hintText: hint,
            filled: true,
            fillColor: Colors.grey.withOpacity(0.05),
            border: OutlineInputBorder(borderRadius: BorderRadius.circular(12), borderSide: BorderSide.none),
            contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 16),
          ),
        ),
      ],
    );
  }
}
