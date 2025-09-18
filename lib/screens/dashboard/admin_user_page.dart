import 'package:flutter/material.dart';

class AdminUserPageWithBottomBar extends StatefulWidget {
  const AdminUserPageWithBottomBar({Key? key}) : super(key: key);
  @override
  State<AdminUserPageWithBottomBar> createState() => _AdminUserPageWithBottomBarState();
}

class _AdminUserPageWithBottomBarState extends State<AdminUserPageWithBottomBar> {
  int _selectedIndex = 0;
  final List<Widget> _pages = [
    Center(child: Text('Users List', style: TextStyle(fontSize: 22))),
    Center(child: Text('Orders', style: TextStyle(fontSize: 22))),
    Center(child: Text('Products', style: TextStyle(fontSize: 22))),
    Center(child: Text('Profile', style: TextStyle(fontSize: 22))),
  ];
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Users')),
      body: _pages[_selectedIndex],
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: _selectedIndex,
        onTap: (i) => setState(() => _selectedIndex = i),
        items: const [
          BottomNavigationBarItem(icon: Icon(Icons.person), label: 'Users'),
          BottomNavigationBarItem(icon: Icon(Icons.receipt_long), label: 'Orders'),
          BottomNavigationBarItem(icon: Icon(Icons.shopping_bag), label: 'Products'),
          BottomNavigationBarItem(icon: Icon(Icons.account_circle), label: 'Profile'),
        ],
      ),
    );
  }
}

