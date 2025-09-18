import 'package:flutter/material.dart';
import '../../utils/theme.dart';
import 'admin/dashboard_drawer.dart';
import 'admin/admin_home_page.dart';
import 'admin/admin_orders_page.dart';
import 'admin/admin_product_page.dart';
import 'admin/admin_profile_page.dart';
import 'admin/admin_category_page.dart';
import 'admin/admin_tags_page.dart';
import 'admin/admin_user_page.dart';
import 'master_admin/master_admin_home_page.dart';

class AdminDashboard extends StatefulWidget {
  @override
  State<AdminDashboard> createState() => _AdminDashboardState();
}

class _AdminDashboardState extends State<AdminDashboard> {
  int _selectedIndex = 0;

  final List<Widget> _pages = [
    MasterAdminHomePage(),
    AdminProductPage(),
    AdminCategoryPage(),
    AdminTagsPage(),
    AdminUserPage(),
    AdminOrdersPage(),
    AdminProfilePage(),
  ];

  void _onItemTapped(int index) {
    setState(() {
      _selectedIndex = index;
    });
  }

  void _onDrawerMenuTap(int index) {
    Navigator.pop(context);
    setState(() {
      _selectedIndex = index;
    });
  }

  final GlobalKey<ScaffoldState> _scaffoldKey = GlobalKey<ScaffoldState>();

  @override
  Widget build(BuildContext context) {
    final String avatarUrl = 'https://randomuser.me/api/portraits/men/11.jpg';
    return Scaffold(
      key: _scaffoldKey,
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        leading: GestureDetector(
          onTap: () => _scaffoldKey.currentState?.openDrawer(),
          child: Padding(
            padding: const EdgeInsets.all(8.0),
            child: CircleAvatar(
              backgroundColor: AppColors.neonYellow,
              backgroundImage: NetworkImage(avatarUrl),
              child: null,
            ),
          ),
        ),
        title: Text('Admin Dashboard', style: TextStyle(color: Colors.black)),
        centerTitle: true,
      ),
      drawer: AdminDashboardDrawer(
        userName: 'Admin',
        avatarUrl: avatarUrl,
        onMenuTap: _onDrawerMenuTap,
      ),
      body: _pages[_selectedIndex],
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: _selectedIndex,
        onTap: _onItemTapped,
        selectedItemColor: AppColors.neonYellow,
        unselectedItemColor: Colors.grey,
        items: const [
          BottomNavigationBarItem(icon: Icon(Icons.home), label: 'Home'),
          BottomNavigationBarItem(icon: Icon(Icons.shopping_bag), label: 'Products'),
          BottomNavigationBarItem(icon: Icon(Icons.category), label: 'Categories'),
          BottomNavigationBarItem(icon: Icon(Icons.label), label: 'Tags'),
          BottomNavigationBarItem(icon: Icon(Icons.person), label: 'Users'),
          BottomNavigationBarItem(icon: Icon(Icons.receipt_long), label: 'Orders'),
          BottomNavigationBarItem(icon: Icon(Icons.account_circle), label: 'Profile'),
        ],
      ),
    );
  }
}
