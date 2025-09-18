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
import '../utils/theme.dart';

class LoginScreen extends StatefulWidget {
  @override
  _LoginScreenState createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  final _formKey = GlobalKey<FormState>();
  final _emailController = TextEditingController();
  final _passwordController = TextEditingController();
  final _authService = AuthService();
  bool _isLoading = false;

  void _showError(String message) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text(message), backgroundColor: Colors.red),
    );
  }

  void _login() async {
    if (!_formKey.currentState!.validate()) return;
    setState(() => _isLoading = true);
    try {
      final token = await _authService.login(
        _emailController.text.trim(),
        _passwordController.text,
      );
      final prefs = await SharedPreferences.getInstance();
      await prefs.setString('access_token', token);
      final user = await _authService.getUserInfo(token);
      if (!_isValidRole(user.role)) {
        _showError('Invalid role');
        return;
      }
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
          dashboard = RoleDashboard(role: user.role);
      }
      Navigator.of(context).pushReplacement(
        MaterialPageRoute(builder: (_) => dashboard),
      );
    } catch (e) {
      _showError('Invalid email or password');
    } finally {
      setState(() => _isLoading = false);
    }
  }

  bool _isValidRole(String role) {
    return ['admin', 'accountant', 'vendor', 'staff', 'driver', 'master_admin']
        .contains(role);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.white,
      body: SafeArea(
        child: Stack(
          children: [
            // Top ClipPath for style
            Positioned(
              top: 0,
              left: 0,
              right: 0,
              child: ClipPath(
                clipper: TopCurveClipper(),
                child: Container(
                  height: 120,
                  color: AppColors.lighterGray,
                ),
              ),
            ),
            // Main content
            SingleChildScrollView(
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 32),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    // Logo in neon yellow rounded square
                    Container(
                      width: 48,
                      height: 48,
                      decoration: BoxDecoration(
                        color: AppColors.neonYellow,
                        borderRadius: BorderRadius.circular(16),
                      ),
                      child: const Center(
                        child: Icon(Icons.layers, color: AppColors.black, size: 32),
                      ),
                    ),
                    const SizedBox(height: 32),
                    Text(
                      'Create an account',
                      style: Theme.of(context).textTheme.headlineMedium?.copyWith(
                            fontWeight: FontWeight.bold,
                            fontSize: 28,
                          ),
                    ),
                    const SizedBox(height: 8),
                    Text(
                      'Create your account, it takes less than a minute,\nEnter your email and password',
                      style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                            color: Colors.black54,
                            fontSize: 14,
                          ),
                    ),
                    const SizedBox(height: 32),
                    Form(
                      key: _formKey,
                      child: Column(
                        children: [
                          TextFormField(
                            controller: _emailController,
                            decoration: const InputDecoration(
                              labelText: 'Email',
                              prefixIcon: Icon(Icons.email_outlined),
                            ),
                            validator: (v) => (v == null || v.isEmpty) ? 'Enter email' : null,
                          ),
                          const SizedBox(height: 16),
                          TextFormField(
                            controller: _passwordController,
                            obscureText: true,
                            decoration: const InputDecoration(
                              labelText: 'Password',
                              prefixIcon: Icon(Icons.lock_outline),
                            ),
                            validator: (v) => (v == null || v.isEmpty) ? 'Enter password' : null,
                          ),
                          const SizedBox(height: 24),
                          SizedBox(
                            width: double.infinity,
                            height: 48,
                            child: ElevatedButton(
                              style: ElevatedButton.styleFrom(
                                backgroundColor: AppColors.neonYellow,
                                foregroundColor: AppColors.black,
                                textStyle: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
                                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                              ),
                              onPressed: _isLoading ? null : _login,
                              child: _isLoading
                                  ? const CircularProgressIndicator(color: AppColors.black)
                                  : const Text('Create an Account'),
                            ),
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(height: 24),
                    Row(
                      children: [
                        const Expanded(child: Divider(thickness: 1, color: AppColors.lighterGray)),
                        Padding(
                          padding: const EdgeInsets.symmetric(horizontal: 8),
                          child: Text('or', style: TextStyle(color: Colors.black54)),
                        ),
                        const Expanded(child: Divider(thickness: 1, color: AppColors.lighterGray)),
                      ],
                    ),
                    const SizedBox(height: 24),
                    SocialButton(
                      icon: Icons.g_mobiledata,
                      text: 'Continue with Google',
                      onPressed: () {},
                    ),
                    const SizedBox(height: 12),
                    SocialButton(
                      icon: Icons.facebook,
                      text: 'Continue with Facebook',
                      onPressed: () {},
                    ),
                    const SizedBox(height: 12),
                    SocialButton(
                      icon: Icons.apple,
                      text: 'Continue with Apple',
                      onPressed: () {},
                    ),
                    const SizedBox(height: 24),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Text('Already have an account? ', style: TextStyle(color: Colors.black54)),
                        GestureDetector(
                          onTap: () {/* TODO: Navigate to login */},
                          child: Text('Login', style: TextStyle(color: AppColors.neonYellow, fontWeight: FontWeight.bold)),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class SocialButton extends StatelessWidget {
  final IconData icon;
  final String text;
  final VoidCallback onPressed;
  const SocialButton({required this.icon, required this.text, required this.onPressed});

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: double.infinity,
      height: 48,
      child: ElevatedButton(
        style: ElevatedButton.styleFrom(
          backgroundColor: AppColors.black,
          foregroundColor: AppColors.white,
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
          elevation: 0,
        ),
        onPressed: onPressed,
        child: Row(
          mainAxisAlignment: MainAxisAlignment.start,
          children: [
            Icon(icon, color: AppColors.white, size: 24),
            const SizedBox(width: 16),
            Text(text, style: const TextStyle(fontWeight: FontWeight.w600, fontSize: 16)),
          ],
        ),
      ),
    );
  }
}

class TopCurveClipper extends CustomClipper<Path> {
  @override
  Path getClip(Size size) {
    Path path = Path();
    path.lineTo(0, size.height - 40);
    path.quadraticBezierTo(size.width / 2, size.height, size.width, size.height - 40);
    path.lineTo(size.width, 0);
    path.close();
    return path;
  }

  @override
  bool shouldReclip(CustomClipper<Path> oldClipper) => false;
}

class RoleDashboard extends StatelessWidget {
  final String role;
  const RoleDashboard({required this.role});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('$role Dashboard')),
      body: Center(child: Text('Welcome, $role')),
    );
  }
}
