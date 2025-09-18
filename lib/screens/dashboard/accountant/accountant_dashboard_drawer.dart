import 'package:flutter/material.dart';
import '../../../utils/theme.dart';

class AccountantDashboardDrawer extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Drawer(
      child: ListView(
        padding: EdgeInsets.zero,
        children: [
          UserAccountsDrawerHeader(
            accountName: Text('Accountant'),
            accountEmail: Text('accountant@email.com'),
            currentAccountPicture: CircleAvatar(
              backgroundColor: AppColors.neonYellow,
              child: Icon(Icons.person, color: Colors.black),
            ),
            decoration: BoxDecoration(
              color: AppColors.neonYellow,
            ),
          ),
          ListTile(
            leading: Icon(Icons.home),
            title: Text('Home'),
            onTap: () => Navigator.pop(context),
          ),
          ListTile(
            leading: Icon(Icons.list_alt),
            title: Text('Orders'),
            onTap: () => Navigator.pop(context),
          ),
          ListTile(
            leading: Icon(Icons.shopping_bag),
            title: Text('Product'),
            onTap: () => Navigator.pop(context),
          ),
          ListTile(
            leading: Icon(Icons.person),
            title: Text('User'),
            onTap: () => Navigator.pop(context),
          ),
          Divider(),
          ListTile(
            leading: Icon(Icons.logout),
            title: Text('Logout'),
            onTap: () {
              Navigator.pop(context);
              // Add logout logic here
            },
          ),
        ],
      ),
    );
  }
}
