import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../../login_screen.dart';
import '../../../utils/theme.dart';
import '../admin_product_page.dart';
import '../admin_category_page.dart';
import '../admin_tags_page.dart';
import '../admin_user_page.dart';

class MasterAdminDrawer extends StatelessWidget {
  final String? userName;
  final String? avatarUrl;
  final List<Widget> customTiles;

  const MasterAdminDrawer({Key? key, this.userName, this.avatarUrl, this.customTiles = const []}) : super(key: key);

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
            // Profile Avatar
            CircleAvatar(
              radius: 44,
              backgroundColor: AppColors.lighterGray,
              backgroundImage: avatarUrl != null ? NetworkImage(avatarUrl!) : null,
              child: avatarUrl == null ? const Icon(Icons.person, size: 44, color: Colors.grey) : null,
            ),
            const SizedBox(height: 16),
            // Welcome and Name
            Text(
              'Welcome',
              style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                    color: Colors.black54,
                    fontWeight: FontWeight.w500,
                  ),
            ),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16.0),
              child: Text.rich(
                TextSpan(
                  children: [
                    TextSpan(
                      text: userName != null ? userName!.split(' ').first + ' ' : 'User ',
                      style: Theme.of(context).textTheme.titleLarge?.copyWith(
                            color: AppColors.black,
                            fontWeight: FontWeight.bold,
                            fontSize: 22,
                          ),
                    ),
                    TextSpan(
                      text: userName != null && userName!.split(' ').length > 1 ? userName!.split(' ').sublist(1).join(' ') : '',
                      style: Theme.of(context).textTheme.titleLarge?.copyWith(
                            color: AppColors.neonYellow,
                            fontWeight: FontWeight.bold,
                            fontSize: 22,
                          ),
                    ),
                  ],
                ),
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                textAlign: TextAlign.center,
              ),
            ),
            const SizedBox(height: 32),
            // Menu Items
            Expanded(
              child: ListView(
                padding: EdgeInsets.zero,
                children: [
                  _DrawerMenuItem(
                    icon: Icons.shopping_bag,
                    label: 'Products',
                    onTap: () {
                      Navigator.of(context).push(MaterialPageRoute(
                        builder: (_) => const AdminProductPageWithBottomBar(),
                      ));
                    },
                  ),
                  _DrawerMenuItem(
                    icon: Icons.category,
                    label: 'Categories',
                    onTap: () {
                      Navigator.of(context).push(MaterialPageRoute(
                        builder: (_) => const AdminCategoryPageWithBottomBar(),
                      ));
                    },
                  ),
                  _DrawerMenuItem(
                    icon: Icons.label,
                    label: 'Tags',
                    onTap: () {
                      Navigator.of(context).push(MaterialPageRoute(
                        builder: (_) => const AdminTagsPageWithBottomBar(),
                      ));
                    },
                  ),
                  _DrawerMenuItem(
                    icon: Icons.person,
                    label: 'Users',
                    onTap: () {
                      Navigator.of(context).push(MaterialPageRoute(
                        builder: (_) => const AdminUserPageWithBottomBar(),
                      ));
                    },
                  ),
                  ...customTiles,
                ],
              ),
            ),
            // Logout at the bottom
            Padding(
              padding: const EdgeInsets.only(bottom: 24, left: 16, right: 16, top: 8),
              child: ListTile(
                leading: const Icon(Icons.logout, color: Colors.red),
                title: const Text('Log out', style: TextStyle(color: Colors.red, fontWeight: FontWeight.bold)),
                onTap: () => _logout(context),
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                tileColor: AppColors.lighterGray,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _DrawerMenuItem extends StatelessWidget {
  final IconData icon;
  final String label;
  final VoidCallback onTap;
  const _DrawerMenuItem({required this.icon, required this.label, required this.onTap});
  @override
  Widget build(BuildContext context) {
    return ListTile(
      leading: Icon(icon, color: Colors.black54),
      title: Text(label, style: Theme.of(context).textTheme.bodyLarge?.copyWith(fontWeight: FontWeight.w500)),
      onTap: onTap,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      tileColor: Colors.transparent,
      hoverColor: AppColors.lighterGray,
    );
  }
}
