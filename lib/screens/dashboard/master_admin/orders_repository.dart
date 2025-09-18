import 'dart:convert';
import 'package:http/http.dart' as http;

class OrdersRepository {
  final String baseUrl;
  final String? token;
  OrdersRepository({required this.baseUrl, this.token});

  Future<List<dynamic>> fetchOrders({
    int? vendorId,
    String? status,
    String? dateTo,
    int skip = 0,
    int limit = 1000,
  }) async {
    final uri = Uri.parse('$baseUrl/vendor/admin/orders').replace(
      queryParameters: {
        if (vendorId != null) 'vendor_id': vendorId.toString(),
        if (status != null) 'status': status,
        if (dateTo != null) 'date_to': dateTo,
        'skip': skip.toString(),
        'limit': limit.toString(),
      },
    );
    final response = await http.get(
      uri,
      headers: token != null ? {
        'accept': 'application/json',
        'Authorization': 'Bearer $token',
      } : {
        'accept': 'application/json',
      },
    );
    if (response.statusCode == 200) {
      return json.decode(response.body) as List;
    }
    throw Exception('Failed to load orders');
  }
}

