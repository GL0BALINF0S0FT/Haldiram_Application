import 'package:flutter/material.dart';

class MasterAdminHomePage extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Center(child: Text('Admin Home', style: TextStyle(fontSize: 22)));
  }
}

// Compare this snippet from admin_users_page.dart:
// import 'package:flutter/material.dart';
//
// class AdminUsersPage extends StatelessWidget {
//   @override
//   Widget build(BuildContext context) {
//     return Center(child: Text('Admin Users'));
//   }
// }
