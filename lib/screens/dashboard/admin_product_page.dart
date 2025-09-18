import 'package:flutter/material.dart';

class AdminProductPageWithBottomBar extends StatefulWidget {
  const AdminProductPageWithBottomBar({Key? key}) : super(key: key);
  @override
  State<AdminProductPageWithBottomBar> createState() => _AdminProductPageWithBottomBarState();
}

class _AdminProductPageWithBottomBarState extends State<AdminProductPageWithBottomBar> {
  int _selectedIndex = 0;
  final List<Widget> _pages = [
    Center(child: Text('Products List', style: TextStyle(fontSize: 22))),
    Center(child: Text('Orders', style: TextStyle(fontSize: 22))),
    Center(child: Text('Users', style: TextStyle(fontSize: 22))),
    Center(child: Text('Profile', style: TextStyle(fontSize: 22))),
  ];
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Products')),
      body: _pages[_selectedIndex],
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: _selectedIndex,
        onTap: (i) => setState(() => _selectedIndex = i),
        items: const [
          BottomNavigationBarItem(icon: Icon(Icons.shopping_bag), label: 'Products'),
          BottomNavigationBarItem(icon: Icon(Icons.receipt_long), label: 'Orders'),
          BottomNavigationBarItem(icon: Icon(Icons.person), label: 'Users'),
          BottomNavigationBarItem(icon: Icon(Icons.account_circle), label: 'Profile'),
        ],
      ),
    );
  }
}

