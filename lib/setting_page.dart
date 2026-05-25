import 'package:flutter/material.dart';
import 'main.dart';
import 'firestore_seeder.dart';

class SettingPage extends StatefulWidget {
  const SettingPage({super.key});

  @override
  State<SettingPage> createState() => _SettingPageState();
}

class _SettingPageState extends State<SettingPage> {
  bool _isSeeding = false;

  @override
  Widget build(BuildContext context) {
    return ValueListenableBuilder<ThemeMode>(
      valueListenable: themeNotifier,
      builder: (context, currentMode, child) {
        final isDark = currentMode == ThemeMode.dark;
        
        return Scaffold(
          appBar: AppBar(
            title: const Text('Settings', style: TextStyle(fontWeight: FontWeight.w900)),
            elevation: 0,
          ),
          body: SingleChildScrollView(
            padding: const EdgeInsets.all(16),
            child: Column(
              children: [
                _buildSettingItem(Icons.notifications_none, 'Notifications', true, false, (v) {}),
                _buildSettingItem(Icons.lock_outline, 'Privacy Policy', false, false, (v) {}),
                _buildSettingItem(Icons.description_outlined, 'Terms of Service', false, false, (v) {}),
                _buildSettingItem(Icons.language_outlined, 'Language', false, false, (v) {}, trailingText: 'English'),
                _buildSettingItem(Icons.dark_mode_outlined, 'Dark Mode', true, isDark, (v) {
                  themeNotifier.value = v ? ThemeMode.dark : ThemeMode.light;
                }),
                const SizedBox(height: 30),
                if (!_isSeeding)
                  SizedBox(
                    width: double.infinity,
                    height: 50,
                    child: ElevatedButton(
                      onPressed: () async {
                        setState(() => _isSeeding = true);
                        await FirestoreSeeder.seedInitialData();
                        setState(() => _isSeeding = false);
                        if (mounted) {
                          ScaffoldMessenger.of(context).showSnackBar(
                            const SnackBar(content: Text('Database populated successfully!')),
                          );
                        }
                      },
                      style: ElevatedButton.styleFrom(
                        backgroundColor: const Color(0xFFE8A0A0),
                        foregroundColor: Colors.white,
                        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                      ),
                      child: const Text('Admin: Seed Initial Data'),
                    ),
                  ),
                const SizedBox(height: 12),
                TextButton(
                  onPressed: () {},
                  child: const Text(
                    'Delete Account',
                    style: TextStyle(color: Colors.red, fontWeight: FontWeight.bold),
                  ),
                ),
              ],
            ),
          ),
        );
      },
    );
  }

  Widget _buildSettingItem(IconData icon, String title, bool isSwitch, bool switchValue, Function(bool) onToggle, {String? trailingText}) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    
    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      decoration: BoxDecoration(
        color: isDark ? const Color(0xFF1E1E1E) : Colors.white,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: isDark ? Colors.white10 : const Color(0xFFEEEEEE)),
      ),
      child: ListTile(
        leading: Icon(icon, color: isDark ? Colors.white70 : const Color(0xFF2D2E32)),
        title: Text(title, style: const TextStyle(fontWeight: FontWeight.w600)),
        trailing: isSwitch
            ? Switch(
                value: switchValue,
                onChanged: onToggle,
                activeColor: const Color(0xFFE8A0A0),
              )
            : Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  if (trailingText != null)
                    Text(trailingText, style: const TextStyle(color: Colors.grey)),
                  const Icon(Icons.arrow_forward_ios, size: 14, color: Colors.grey),
                ],
              ),
      ),
    );
  }
}
