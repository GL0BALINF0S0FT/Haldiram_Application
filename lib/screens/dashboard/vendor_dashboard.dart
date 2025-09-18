import 'package:flutter/material.dart';
import '../../utils/theme.dart';
import 'vendor/vendor_dashboard_drawer.dart';
import 'vendor/vendor_home_page.dart';
import 'vendor/vendor_orders_page.dart';
import 'vendor/vendor_product_page.dart';
import 'vendor/vendor_profile_page.dart';

class VendorDashboard extends StatefulWidget {
  @override
  State<VendorDashboard> createState() => _VendorDashboardState();
}

class _VendorDashboardState extends State<VendorDashboard> {
  int _selectedIndex = 0;

  void _onItemTapped(int index) {
    setState(() {
      _selectedIndex = index;
    });
  }

  final GlobalKey<ScaffoldState> _scaffoldKey = GlobalKey<ScaffoldState>();

  @override
  Widget build(BuildContext context) {
    final String avatarUrl = 'https://randomuser.me/api/portraits/men/41.jpg';
    final List<Widget> pages = [
      VendorHomePage(avatarUrl: avatarUrl),
      VendorOrdersPage(avatarUrl: avatarUrl),
      VendorProductPage(avatarUrl: avatarUrl),
      VendorProfilePage(avatarUrl: avatarUrl),
    ];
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
        title: Text('Vendor Dashboard', style: TextStyle(color: Colors.black)),
        centerTitle: true,
      ),
      drawer: VendorDashboardDrawer(),
      body: pages[_selectedIndex],
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: _selectedIndex,
        onTap: _onItemTapped,
        selectedItemColor: AppColors.neonYellow,
        unselectedItemColor: Colors.grey,
        items: const [
          BottomNavigationBarItem(icon: Icon(Icons.home), label: 'Home'),
          BottomNavigationBarItem(icon: Icon(Icons.list_alt), label: 'Orders'),
          BottomNavigationBarItem(icon: Icon(Icons.shopping_bag), label: 'Product'),
          BottomNavigationBarItem(icon: Icon(Icons.person), label: 'User'),
        ],
      ),
    );
  }
}
