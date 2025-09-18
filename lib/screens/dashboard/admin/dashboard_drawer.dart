import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../../login_screen.dart';
import '../../../utils/theme.dart';

class AdminDashboardDrawer extends StatelessWidget {
  final String? userName;
  final String? avatarUrl;
  final List<Widget> customTiles;
  final void Function(int)? onMenuTap;

  const AdminDashboardDrawer({Key? key, this.userName, this.avatarUrl, this.customTiles = const [], this.onMenuTap}) : super(key: key);

  Future<void> _logout(BuildContext context) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.remove('access_token');
    Navigator.of(context).pushAndRemoveUntil(
      MaterialPageRoute(builder: (_) => LoginScreen()),
      (route) => false,
    );
  }

  @override
  Widget build(BuildContext context) {
    return Drawer(
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.only(
          topRight: Radius.circular(32),
          bottomRight: Radius.circular(32),
        ),
      ),
      child: SafeArea(
        child: Column(
          children: [
            const SizedBox(height: 32),
            CircleAvatar(
              radius: 44,
              backgroundColor: AppColors.lighterGray,
              backgroundImage: avatarUrl != null ? NetworkImage(avatarUrl!) : null,
              child: avatarUrl == null ? const Icon(Icons.person, size: 44, color: Colors.grey) : null,
            ),
            const SizedBox(height: 16),
            Text(
              'Welcome',
              style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                    color: Colors.black54,
                    fontWeight: FontWeight.w500,
                  ),
            ),
            Text(
              userName ?? 'Admin',
              style: Theme.of(context).textTheme.titleMedium?.copyWith(
                    color: Colors.black,
                    fontWeight: FontWeight.bold,
                  ),
            ),
            const SizedBox(height: 24),
            // Menu Items
            Expanded(
              child: ListView(
                padding: EdgeInsets.zero,
                children: [
                  ListTile(
                    leading: Icon(Icons.home, color: Colors.black54),
                    title: Text('Home', style: Theme.of(context).textTheme.bodyLarge?.copyWith(fontWeight: FontWeight.w500)),
                    onTap: () => onMenuTap?.call(0),
                  ),
                  ListTile(
                    leading: Icon(Icons.shopping_bag, color: Colors.black54),
                    title: Text('Products', style: Theme.of(context).textTheme.bodyLarge?.copyWith(fontWeight: FontWeight.w500)),
                    onTap: () => onMenuTap?.call(1),
                  ),
                  ListTile(
                    leading: Icon(Icons.category, color: Colors.black54),
                    title: Text('Categories', style: Theme.of(context).textTheme.bodyLarge?.copyWith(fontWeight: FontWeight.w500)),
                    onTap: () => onMenuTap?.call(2),
                  ),
                  ListTile(
                    leading: Icon(Icons.label, color: Colors.black54),
                    title: Text('Tags', style: Theme.of(context).textTheme.bodyLarge?.copyWith(fontWeight: FontWeight.w500)),
                    onTap: () => onMenuTap?.call(3),
                  ),
                  ListTile(
                    leading: Icon(Icons.person, color: Colors.black54),
                    title: Text('Users', style: Theme.of(context).textTheme.bodyLarge?.copyWith(fontWeight: FontWeight.w500)),
                    onTap: () => onMenuTap?.call(4),
                  ),
                  ListTile(
                    leading: Icon(Icons.receipt_long, color: Colors.black54),
                    title: Text('Orders', style: Theme.of(context).textTheme.bodyLarge?.copyWith(fontWeight: FontWeight.w500)),
                    onTap: () => onMenuTap?.call(5),
                  ),
                  ListTile(
                    leading: Icon(Icons.account_circle, color: Colors.black54),
                    title: Text('Profile', style: Theme.of(context).textTheme.bodyLarge?.copyWith(fontWeight: FontWeight.w500)),
                    onTap: () => onMenuTap?.call(6),
                  ),
                  ...customTiles,
                ],
              ),
            ),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 8.0),
              child: ElevatedButton.icon(
                style: ElevatedButton.styleFrom(
                  backgroundColor: AppColors.neonYellow,
                  foregroundColor: Colors.black,
                  minimumSize: const Size.fromHeight(48),
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                ),
                icon: const Icon(Icons.logout),
                label: const Text('Logout'),
                onPressed: () => _logout(context),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
