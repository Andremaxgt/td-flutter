import 'dart:convert';
import 'package:http/http.dart' as http;
import '../models/product.dart';

class ProductApi {
  ProductApi({http.Client? client}) : _client = client ?? http.Client();
  final http.Client _client;
  static final _url = Uri.parse('https://fakestoreapi.com/products');
  static const _delai = Duration(seconds: 10);

  Future<List<Product>> fetchAll() async {
    final r = await _client.get(_url).timeout(_delai);
    if (r.statusCode != 200) throw Exception('Erreur ${r.statusCode}');
    return (jsonDecode(r.body) as List)
        .map((j) => Product.fromJson(j as Map<String, dynamic>))
        .toList();
  }

  Future<void> create(Product p) async {
    final r = await _client
        .post(_url,
            headers: {'Content-Type': 'application/json'},
            body: jsonEncode(p.toJson()))
        .timeout(_delai);
    if (r.statusCode != 200 && r.statusCode != 201) {
      throw Exception('Erreur ${r.statusCode}');
    }
  }
}
