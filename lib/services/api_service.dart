import 'dart:convert';
import 'package:http/http.dart' as http;
import '../models/product.dart';

class ApiService {
  static const String baseUrl = 'http://35.73.30.144:2008/api/v1';

  static Future<List<Product>> getProducts() async {
    final response = await http.get(Uri.parse('$baseUrl/ReadProduct'));
    if (response.statusCode == 200) {
      final data = json.decode(response.body);
      return (data as List).map((e) => Product.fromJson(e)).toList();
    } else {
      throw Exception('Failed to load products');
    }
  }

  static Future<Product> getProductById(String id) async {
    final response = await http.get(Uri.parse('$baseUrl/ReadProductById/$id'));
    if (response.statusCode == 200) {
      final data = json.decode(response.body);
      return Product.fromJson((data as List).first);
    } else {
      throw Exception('Failed to load product');
    }
  }

  static Future<void> createProduct(Product product) async {
    final response = await http.post(
      Uri.parse('$baseUrl/CreateProduct'),
      headers: {'Content-Type': 'application/json'},
      body: json.encode(product.toJson()),
    );
    if (response.statusCode != 200) {
      throw Exception('Failed to create product');
    }
  }

  static Future<void> updateProduct(String id, Product product) async {
    final response = await http.post(
      Uri.parse('$baseUrl/UpdateProduct/$id'),
      headers: {'Content-Type': 'application/json'},
      body: json.encode(product.toJson()),
    );
    if (response.statusCode != 200) {
      throw Exception('Failed to update product');
    }
  }

  static Future<void> deleteProduct(String id) async {
    final response = await http.get(Uri.parse('$baseUrl/DeleteProduct/$id'));
    if (response.statusCode != 200) {
      throw Exception('Failed to delete product');
    }
  }
}
