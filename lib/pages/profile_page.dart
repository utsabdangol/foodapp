import 'package:foodapp/pages/personalinfo_page.dart';
import 'package:material_ui/material_ui.dart';

import 'package:foodapp/models/profile.dart';

Profile profile1 = Profile(
  id: 1,
  name: 'utsab',
  address: 'kathmandu',
  imgpath: 'assets/images/img3.png',
);

class ProfilePage extends StatelessWidget {
  const ProfilePage({super.key});
  @override
  Widget build(BuildContext context) {
    return ListView(
      padding: const EdgeInsets.all(16),
      children: [
        ListTile(
          leading: CircleAvatar(
            radius: 30,
            backgroundImage: AssetImage(profile1.imgpath),
          ),
          title: Text(profile1.name),
          subtitle: Text(profile1.address),
        ),
        const Divider(),
        Text('My Account', style: Theme.of(context).textTheme.titleMedium),

        _menuItem(Icons.person_outline, 'Personal info', () {
          Navigator.of(context).push(
            MaterialPageRoute(builder: (context) => const PersonalInfoPage()),
          );
        }),
        _menuItem(Icons.receipt_long_outlined, 'Order History', () {}),
        _menuItem(Icons.location_on_outlined, 'Shipping Details', () {}),
        _menuItem(Icons.lock_outline, 'Password settings', () {}),
        _menuItem(Icons.logout, 'Logout', () {}),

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
