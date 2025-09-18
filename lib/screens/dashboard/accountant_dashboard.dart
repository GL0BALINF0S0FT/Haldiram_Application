import 'package:flutter/material.dart';
import '../../utils/theme.dart';
import 'accountant/accountant_dashboard_drawer.dart';
import 'accountant/accountant_home_page.dart';
import 'accountant/accountant_orders_page.dart';
import 'accountant/accountant_product_page.dart';
import 'accountant/accountant_profile_page.dart';

class AccountantDashboard extends StatefulWidget {
  @override
  State<AccountantDashboard> createState() => _AccountantDashboardState();
}

class _AccountantDashboardState extends State<AccountantDashboard> {
  int _selectedIndex = 0;
  final List<Widget> _pages = [
    AccountantHomePage(),
    AccountantOrdersPage(),
    AccountantProductPage(),
    AccountantProfilePage(),
  ];

  void _onItemTapped(int index) {
    setState(() {
      _selectedIndex = index;
    });
  }

  final GlobalKey<ScaffoldState> _scaffoldKey = GlobalKey<ScaffoldState>();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      key: _scaffoldKey,
      drawer: AccountantDashboardDrawer(),
      body: _pages[_selectedIndex],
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
