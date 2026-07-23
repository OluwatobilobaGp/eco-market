import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../providers/providers.dart';
import '../auth/welcome_screen.dart';

class SettingsScreen extends ConsumerWidget {
  const SettingsScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return Scaffold(
      appBar: AppBar(title: const Text('Settings'), automaticallyImplyLeading: false),
      body: ListView(
        children: [
          _tile(icon: Icons.notifications_outlined, title: 'Notifications', onTap: () {}),
          _tile(icon: Icons.location_on_outlined, title: 'Delivery Addresses', onTap: () {}),
          _tile(icon: Icons.payment_outlined, title: 'Payment Methods', onTap: () {}),
          _tile(icon: Icons.help_outline, title: 'Help & Support', onTap: () {}),
          _tile(icon: Icons.info_outline, title: 'About', onTap: () {}),
          const Divider(height: 32),
          _tile(
            icon: Icons.logout,
            title: 'Log Out',
            color: Colors.redAccent,
            onTap: () {
              ref.read(authViewModelProvider.notifier).logout();
              Navigator.pushAndRemoveUntil(
                context,
                MaterialPageRoute(builder: (_) => const WelcomeScreen()),
                (route) => false,
              );
            },
          ),
        ],
      ),
    );
  }

  Widget _tile({
    required IconData icon,
    required String title,
    required VoidCallback onTap,
    Color? color,
  }) {
    return ListTile(
      leading: Icon(icon, color: color ?? Colors.black87),
      title: Text(title, style: TextStyle(color: color)),
      trailing: const Icon(Icons.chevron_right, size: 20, color: Colors.black38),
      onTap: onTap,
    );
  }
}
