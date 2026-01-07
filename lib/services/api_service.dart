import 'dart:convert';
import 'package:http/http.dart' as http;
import '../models/product.dart';

class ApiService {
  static Future<List<Product>> getProducts() async {
    final res = await http.get(
      Uri.parse('https://fakestoreapi.com/products'),
    );

    final List data = jsonDecode(res.body);
    return data.map((e) => Product.fromJson(e)).toList();
  }
}
