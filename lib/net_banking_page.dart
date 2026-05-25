import 'package:flutter/material.dart';
import 'firestore_service.dart';
import 'order_success_page.dart';

class NetBankingPage extends StatelessWidget {
  const NetBankingPage({super.key});

  Future<void> _confirmOrder(BuildContext context) async {
    showDialog(
      context: context,
      barrierDismissible: false,
      builder: (context) => const Center(child: CircularProgressIndicator()),
    );

    try {
      await FirestoreService.placeOrder();
      
      if (context.mounted) {
        Navigator.pop(context);
        Navigator.pushAndRemoveUntil(
          context,
          MaterialPageRoute(builder: (_) => const OrderSuccessPage()),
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
        title: const Text('Net Banking', style: TextStyle(fontWeight: FontWeight.w900)),
        elevation: 0,
      ),
      body: ListView(
        padding: const EdgeInsets.all(24),
        children: [
          const Text('Select Your Bank', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
          const SizedBox(height: 20),
          _buildBankItem(context, 'HDFC Bank', Icons.account_balance),
          _buildBankItem(context, 'ICICI Bank', Icons.account_balance),
          _buildBankItem(context, 'SBI', Icons.account_balance),
          _buildBankItem(context, 'Axis Bank', Icons.account_balance),
          _buildBankItem(context, 'Kotak Bank', Icons.account_balance),
        ],
      ),
    );
  }

  Widget _buildBankItem(BuildContext context, String name, IconData icon) {
    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      decoration: BoxDecoration(
        color: Theme.of(context).cardColor,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: Colors.grey.withOpacity(0.1)),
      ),
      child: ListTile(
        leading: Icon(icon, color: const Color(0xFFE8A0A0)),
        title: Text(name, style: const TextStyle(fontWeight: FontWeight.w600)),
        trailing: const Icon(Icons.arrow_forward_ios, size: 14),
        onTap: () => _confirmOrder(context),
      ),
    );
  }
}
