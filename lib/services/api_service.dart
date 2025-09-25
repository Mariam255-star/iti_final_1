import 'dart:convert';
import 'package:http/http.dart' as http;

class ApiService {
  static Future<List<dynamic>> searchBooks(String query) async {
    if (query.trim().isEmpty) return [];
    final url = Uri.parse(
      "https://www.googleapis.com/books/v1/volumes?q=$query",
    );
    final res = await http.get(url);
    if (res.statusCode == 200) {
      final data = jsonDecode(res.body);
      return (data["items"] ?? []) as List<dynamic>;
    }
    return [];
  }

  static Future<List<dynamic>> getRecommendedBooks() async {
    final url = Uri.parse(
      "https://www.googleapis.com/books/v1/volumes?q=programming&maxResults=30",
    );
    final res = await http.get(url);
    if (res.statusCode == 200) {
      final data = jsonDecode(res.body);
      return (data["items"] ?? []) as List<dynamic>;
    }
    return [];
  }

  static Future<Map<String, dynamic>> getBookDetails(String id) async {
    final url = Uri.parse("https://www.googleapis.com/books/v1/volumes/$id");
    final res = await http.get(url);
    if (res.statusCode == 200) {
      return jsonDecode(res.body) as Map<String, dynamic>;
    }
    return {};
  }
}
