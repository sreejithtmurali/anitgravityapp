import 'dart:convert';
import 'package:http/http.dart' as http;
import '../models/product.dart';
import '../models/order_model.dart';

class ApiService {
  static const String baseUrl = 'https://sumayya-ecom-be-601301135282.us-central1.run.app';

  Future<List<Product>> fetchProducts() async {
    try {
      final response = await http.get(Uri.parse('$baseUrl/api/products'));
        print(response.body); print(response.statusCode);

      if (response.statusCode == 200|| response.statusCode==201) {
        final List data = json.decode(response.body) as List;
        return data.map((json) => Product.fromJson(json)).toList();
      } else {
        throw Exception('Failed to load products. Status Code: ${response.statusCode}');
      }
    } catch (e) {
      throw Exception('Error fetching products: $e');
    }
  }

  Future<bool> placeOrder(Order order) async {
    try {
      final response = await http.post(
        Uri.parse('$baseUrl/api/orders'),
        headers: {
          'Content-Type': 'application/json',
        },
        body: json.encode(order.toJson()),
      );

      if (response.statusCode == 200 || response.statusCode == 201) {
        // Success response handled
        return true;
      } else {
        final errorBody = json.decode(response.body);
        throw Exception(errorBody['message'] ?? 'Failed to place order. Status Code: \${response.statusCode}');
      }
    } catch (e) {
      throw Exception('Error placing order: $e');
    }
  }
}
