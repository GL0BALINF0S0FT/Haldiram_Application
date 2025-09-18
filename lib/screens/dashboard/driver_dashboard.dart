import 'package:flutter/material.dart';
import '../../utils/theme.dart';
import 'driver/driver_dashboard_drawer.dart';
import 'driver/driver_home_page.dart';
import 'driver/driver_orders_page.dart';
import 'driver/driver_product_page.dart';
import 'driver/driver_profile_page.dart';

class DriverDashboard extends StatefulWidget {
  @override
  State<DriverDashboard> createState() => _DriverDashboardState();
}

class _DriverDashboardState extends State<DriverDashboard> {
  int _selectedIndex = 0;

  void _onItemTapped(int index) {
    setState(() {
      _selectedIndex = index;
    });
  }

  final GlobalKey<ScaffoldState> _scaffoldKey = GlobalKey<ScaffoldState>();

  @override
  Widget build(BuildContext context) {
    final String avatarUrl = 'https://randomuser.me/api/portraits/men/21.jpg';
    final List<Widget> pages = [
      DriverHomePage(avatarUrl: avatarUrl),
      DriverOrdersPage(avatarUrl: avatarUrl),
      DriverProductPage(avatarUrl: avatarUrl),
      DriverProfilePage(avatarUrl: avatarUrl),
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
        title: Text('Driver Dashboard', style: TextStyle(color: Colors.black)),
        centerTitle: true,
      ),
      drawer: DriverDashboardDrawer(
        avatarUrl: avatarUrl,
        userName: 'Driver',
      ),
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
