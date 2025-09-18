// File: `lib/screens/dashboard/master_admin_dashboard.dart`
import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../login_screen.dart';
import '../../utils/theme.dart';
import 'master_admin/master_admin_home_page.dart';
import 'master_admin/master_admin_orders_page.dart';
import 'master_admin/master_admin_product_page.dart';
import 'master_admin/master_admin_profile_page.dart';
import 'master_admin/master_admin_drawer.dart';

class MasterAdminDashboard extends StatefulWidget {
  const MasterAdminDashboard({Key? key}) : super(key: key);

  @override
  State<MasterAdminDashboard> createState() => _MasterAdminDashboardState();
}

class _MasterAdminDashboardState extends State<MasterAdminDashboard> {
  final GlobalKey<ScaffoldState> _scaffoldKey = GlobalKey<ScaffoldState>();
  int selectedCategory = 0;
  int selectedType = 0;
  int selectedSplit = 0;
  double amount = 0.0;
  int selectedPaidBy = 0;
  int currentIndex = 0; // <-- Add this for bottom nav

  // Add a sample profile image URL for the current user (replace with real user image in production)
  final String currentUserAvatar = "https://randomuser.me/api/portraits/men/1.jpg";

  final List<IconData> categories = [
    Icons.directions_car,
    Icons.fastfood,
    Icons.favorite,
    Icons.home,
    Icons.more_horiz,
  ];

  final List<IconData> types = [
    Icons.shopping_cart,
    Icons.receipt_long,
    Icons.verified,
    Icons.add,
  ];

  final List<Map<String, String>> people = [
    {"name": "You", "img": "https://randomuser.me/api/portraits/men/1.jpg"},
    {"name": "Claire", "img": "https://randomuser.me/api/portraits/women/2.jpg"},
    {"name": "Lisa", "img": "https://randomuser.me/api/portraits/women/3.jpg"},
    {"name": "Cindy", "img": "https://randomuser.me/api/portraits/women/4.jpg"},
    {"name": "Paul", "img": "https://randomuser.me/api/portraits/men/5.jpg"},
    {"name": "Denise", "img": "https://randomuser.me/api/portraits/women/6.jpg"},
  ];

  Future<void> _logout(BuildContext context) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.remove('access_token');
    Navigator.of(context).pushAndRemoveUntil(
      MaterialPageRoute(builder: (_) => LoginScreen()),
      (route) => false,
    );
  }

  // Helper to get the correct page
  Widget _getPage(int index) {
    switch (index) {
      case 0:
        return  MasterAdminHomePage();
      case 1:
        return const MasterAdminOrdersPage();
      case 2:
        return const MasterAdminProductPage();
      case 3:
        return MasterAdminProfilePage(avatarUrl: currentUserAvatar);
      default:
        return  MasterAdminHomePage();
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      key: _scaffoldKey,
      appBar: AppBar(
        leading: GestureDetector(
          onTap: () => _scaffoldKey.currentState?.openDrawer(),
          child: Padding(
            padding: const EdgeInsets.only(left: 12, top: 4, bottom: 4),
            child: CircleAvatar(
              radius: 20,
              backgroundImage: NetworkImage(currentUserAvatar),
            ),
          ),
        ),
        title: const Text('Master Admin Dashboard'),
        actions: [
          TextButton.icon(
            style: TextButton.styleFrom(foregroundColor: Colors.white),
            icon: const Icon(Icons.logout),
            label: const Text('Logout'),
            onPressed: () => _logout(context),
          ),
        ],
      ),
      drawer: MasterAdminDrawer(userName: 'Master Admin'),
      body: _getPage(currentIndex),
      bottomNavigationBar: BottomNavigationBar(
        backgroundColor: AppColors.white,
        selectedItemColor: AppColors.neonYellow,
        unselectedItemColor: Colors.black54,
        showSelectedLabels: false,
        showUnselectedLabels: false,
        type: BottomNavigationBarType.fixed,
        currentIndex: currentIndex,
        onTap: (index) => setState(() => currentIndex = index),
        items: [
          const BottomNavigationBarItem(icon: Icon(Icons.home), label: 'Home'),
          const BottomNavigationBarItem(icon: Icon(Icons.shopping_bag), label: 'Orders'),
          const BottomNavigationBarItem(icon: Icon(Icons.inventory_2), label: 'Product'),
          BottomNavigationBarItem(
            icon: CircleAvatar(
              radius: 14,
              backgroundImage: NetworkImage(currentUserAvatar),
            ),
            label: 'User',
          ),
        ],
      ),
    );
  }
}
