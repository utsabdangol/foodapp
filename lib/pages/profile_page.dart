import 'package:foodapp/pages/order_history_page.dart';
import 'package:foodapp/pages/personalinfo_page.dart';
import 'package:material_ui/material_ui.dart';

import 'package:foodapp/models/profile.dart';
import 'package:provider/provider.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:foodapp/provider/cart_provider.dart';
import 'package:foodapp/pages/login_page.dart';

UserProfile profile1 = UserProfile(
  name: 'utsab',
  address: 'kathmandu',
  phone: 'assets/images/img3.png',
);

class ProfilePage extends StatelessWidget {
  const ProfilePage({super.key});
  @override
  Widget build(BuildContext context) {
    return ListView(
      padding: const EdgeInsets.all(16),
      children: [
        ListTile(title: Text(profile1.name), subtitle: Text(profile1.address)),
        const Divider(),
        Text('My Account', style: Theme.of(context).textTheme.titleMedium),

        _menuItem(Icons.person_outline, 'Personal info', () {
          Navigator.of(context).push(
            MaterialPageRoute(builder: (context) => const PersonalInfoPage()),
          );
        }),
        _menuItem(Icons.receipt_long_outlined, 'Order History', () {
          Navigator.push(
            context,
            MaterialPageRoute(builder: (context) => const OrderHistoryPage()),
          );
        }),
        _menuItem(Icons.location_on_outlined, 'Shipping Details', () {}),
        _menuItem(Icons.lock_outline, 'Password settings', () {}),
        _menuItem(Icons.logout, 'Logout', () => _logout(context)),

        const Divider(),
        Text('Support', style: Theme.of(context).textTheme.titleMedium),

        _menuItem(Icons.help_outline, 'Help Center', () {}),
        _menuItem(Icons.headset_mic_outlined, 'Contact Us', () {}),
        _menuItem(Icons.description_outlined, 'Terms & Conditions', () {}),
        _menuItem(Icons.privacy_tip_outlined, 'Privacy', () {}),
        const Divider(),
        Text('App Settings', style: Theme.of(context).textTheme.titleMedium),

        _menuItem(Icons.info_outline, 'App Info', () {}),
      ],
    );
  }
}

Widget _menuItem(IconData icon, String title, VoidCallback onTap) {
  return ListTile(
    leading: Icon(icon),
    title: Text(title),
    trailing: const Icon(Icons.chevron_right),
    onTap: onTap,
  );
}

Future<void> _logout(BuildContext context) async {
  final confirm = await showDialog<bool>(
    context: context,
    builder: (dialogContext) => AlertDialog(
      title: const Text('Logout'),
      content: const Text('Are you sure you want to logout?'),
      actions: [
        TextButton(
          onPressed: () => Navigator.pop(dialogContext, false),
          child: const Text('Cancel'),
        ),
        TextButton(
          onPressed: () => Navigator.pop(dialogContext, true),
          child: const Text('Logout'),
        ),
      ],
    ),
  );

  if (confirm != true || !context.mounted) return;

  final cart = context.read<CartProvider>();
  final navigator = Navigator.of(context);

  await SharedPreferencesAsync().setBool('loggedIn', false);
  cart.clear();

  navigator.pushAndRemoveUntil(
    MaterialPageRoute(builder: (_) => const LoginPage()),
    (route) => false, // remove every earlier screen
  );
}
