import 'dart:convert';
import 'package:http/http.dart' as http;

import '../config/api_config.dart';
import '../models/product.dart';

class ApiService {
  static Future<Map<String, dynamic>> register({
    required String name,
    required String email,
    required String password,
  }) async {
    final url = Uri.parse("${ApiConfig.baseUrl}/register.php");

    final res = await http.post(
      url,
      headers: {"Content-Type": "application/json"},
      body: jsonEncode({"name": name, "email": email, "password": password}),
    );

    final data = _safeJson(res.body);
    if (res.statusCode >= 200 && res.statusCode < 300) return data;

    return {"success": false, "message": data["message"] ?? "Register failed"};
  }

  static Future<Map<String, dynamic>> login({
    required String email,
    required String password,
  }) async {
    final url = Uri.parse("${ApiConfig.baseUrl}/login.php");

    final res = await http.post(
      url,
      headers: {"Content-Type": "application/json"},
      body: jsonEncode({"email": email, "password": password}),
    );

    final data = _safeJson(res.body);
    if (res.statusCode >= 200 && res.statusCode < 300) return data;

    return {"success": false, "message": data["message"] ?? "Login failed"};
  }

  static Future<Map<String, dynamic>> getProductByBarcode(String barcode) async {
    final url = Uri.parse("${ApiConfig.baseUrl}/get_product.php?barcode=$barcode");
    final res = await http.get(url);

    final data = _safeJson(res.body);

    if (res.statusCode >= 200 && res.statusCode < 300) {
      if (data["found"] == true && data["product"] != null) {
        final product = Product.fromJson(Map<String, dynamic>.from(data["product"]));
        return {"found": true, "product": product};
      }
      return {"found": false, "message": data["message"] ?? "Not found"};
    }

    return {"found": false, "message": "Server error"};
  }

  static Map<String, dynamic> _safeJson(String body) {
    try {
      final decoded = jsonDecode(body);
      if (decoded is Map<String, dynamic>) return decoded;
      return {};
    } catch (_) {
      return {};
    }
  }
  
}
