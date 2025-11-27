import 'dart:convert';
import 'package:http/http.dart' as http;
import '../models/data_model.dart';

class ApiService {
  final String _baseUrl = 'https://restaurant-api.dicoding.dev';

  // Fetch List Data
  Future<List<Restaurants>> fetchData(String endpoint) async {
    // endpoint 
    final response = await http.get(Uri.parse('$_baseUrl/$endpoint/'));

    if (response.statusCode == 200) {
      final Map<String, dynamic> json = jsonDecode(response.body);
      // Sesuai gambar
      final List<dynamic> results = json['results']; 
      return results.map((e) => Restaurants.fromJson(e)).toList();
    } else {
      throw Exception('Gagal memuat data');
    }
  }

  // Fetch Detail Data 
  Future<Restaurants> fetchDetail(String endpoint, int id) async {
    final response = await http.get(Uri.parse('$_baseUrl/$endpoint/$id/'));

    if (response.statusCode == 200) {
      return Restaurants.fromJson(jsonDecode(response.body));
    } else {
      throw Exception('Gagal memuat detail');
    }
  }
}