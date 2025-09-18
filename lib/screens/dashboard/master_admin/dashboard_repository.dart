import 'dart:convert';
import 'package:http/http.dart' as http;

class DashboardRepository {
  final String baseUrl;
  final String? token;
  DashboardRepository({required this.baseUrl, this.token});

  Future<int> fetchUserCount() async {
    final response = await http.get(
      Uri.parse('$baseUrl/users/'),
      headers: token != null ? {
        'accept': 'application/json',
        'Authorization': 'Bearer $token',
      } : {
        'accept': 'application/json',
      },
    );
    if (response.statusCode == 200) {
      final List users = json.decode(response.body);
      return users.length;
    }
    throw Exception('Failed to load users');
  }

  Future<int> fetchProductCount() async {
    final response = await http.get(
      Uri.parse('$baseUrl/products/'),
      headers: token != null ? {
        'accept': 'application/json',
        'Authorization': 'Bearer $token',
      } : {
        'accept': 'application/json',
      },
    );
    if (response.statusCode == 200) {
      final List products = json.decode(response.body);
      return products.length;
    }
    throw Exception('Failed to load products');
  }

  Future<int> fetchCategoryCount() async {
    final response = await http.get(
      Uri.parse('$baseUrl/categories/'),
      headers: token != null ? {
        'accept': 'application/json',
        'Authorization': 'Bearer $token',
      } : {
        'accept': 'application/json',
      },
    );
    if (response.statusCode == 200) {
      final List categories = json.decode(response.body);
      return categories.length;
    }
    throw Exception('Failed to load categories');
  }
}
