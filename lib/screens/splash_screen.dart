import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../services/auth_service.dart';
import '../models/user_model.dart';
import 'dashboard/admin_dashboard.dart';
import 'dashboard/accountant_dashboard.dart';
import 'dashboard/vendor_dashboard.dart';
import 'dashboard/staff_dashboard.dart';
import 'dashboard/driver_dashboard.dart';
import 'dashboard/master_admin_dashboard.dart';
import 'login_screen.dart';

class SplashScreen extends StatefulWidget {
  @override
  _SplashScreenState createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  @override
  void initState() {
    super.initState();
    _checkLoginStatus();
  }

  Future<void> _checkLoginStatus() async {
    final prefs = await SharedPreferences.getInstance();
    final token = prefs.getString('access_token');
    if (token != null && token.isNotEmpty) {
      try {
        final user = await AuthService().getUserInfo(token);
        Widget dashboard;
        switch (user.role) {
          case 'admin':
            dashboard = AdminDashboard();
            break;
          case 'accountant':
            dashboard = AccountantDashboard();
            break;
          case 'vendor':
            dashboard = VendorDashboard();
            break;
          case 'staff':
            dashboard = StaffDashboard();
            break;
          case 'driver':
            dashboard = DriverDashboard();
            break;
          case 'master_admin':
            dashboard = MasterAdminDashboard();
            break;
          default:
            dashboard = LoginScreen();
        }
        Navigator.of(context).pushReplacement(
          MaterialPageRoute(builder: (_) => dashboard),
        );
        return;
      } catch (e) {
        // Token invalid or user fetch failed
      }
    }
    // No token or error, go to login
    Navigator.of(context).pushReplacement(
      MaterialPageRoute(builder: (_) => LoginScreen()),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF000000),
      body: Center(
        child: Container(
          width: 120,
          height: 120,
          decoration: BoxDecoration(
            color: const Color(0xFFD8FD33),
            borderRadius: BorderRadius.circular(32),
          ),
          child: const Center(
            child: Icon(
              Icons.layers,
              color: Colors.black,
              size: 64,
            ),
          ),
        ),
      ),
    );
  }
}
