import 'package:flutter/material.dart';

class AdminTagsPageWithBottomBar extends StatefulWidget {
  const AdminTagsPageWithBottomBar({Key? key}) : super(key: key);
  @override
  State<AdminTagsPageWithBottomBar> createState() => _AdminTagsPageWithBottomBarState();
}

class _AdminTagsPageWithBottomBarState extends State<AdminTagsPageWithBottomBar> {
  int _selectedIndex = 0;
  final List<Widget> _pages = [
    Center(child: Text('Tags List', style: TextStyle(fontSize: 22))),
    Center(child: Text('Orders', style: TextStyle(fontSize: 22))),
    Center(child: Text('Users', style: TextStyle(fontSize: 22))),
    Center(child: Text('Profile', style: TextStyle(fontSize: 22))),
  ];
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Tags')),
      body: _pages[_selectedIndex],
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: _selectedIndex,
        onTap: (i) => setState(() => _selectedIndex = i),
        items: const [
          BottomNavigationBarItem(icon: Icon(Icons.label), label: 'Tags'),
          BottomNavigationBarItem(icon: Icon(Icons.receipt_long), label: 'Orders'),
          BottomNavigationBarItem(icon: Icon(Icons.person), label: 'Users'),
          BottomNavigationBarItem(icon: Icon(Icons.account_circle), label: 'Profile'),
        ],
      ),
    );
  }
}

