import 'dart:convert';
import 'dart:io';
import 'package:flutter/foundation.dart';
import 'package:http/http.dart' as http;

class ApiService {
  static String get baseUrl {
    if (kIsWeb) {
      return 'http://127.0.0.1:8000/api';
    } else if (Platform.isAndroid) {
      return 'http://10.0.2.2:8000/api';
    } else {
      return 'http://127.0.0.1:8000/api';
    }
  }

  static Map<String, String> headers({String? token}) {
    return {
      'Content-Type': 'application/json',
      'Accept': 'application/json',
      if (token != null) 'Authorization': 'Bearer $token',
    };
  }

  static dynamic _handleResponse(http.Response res) {
    final data = jsonDecode(res.body);

    if (res.statusCode >= 200 && res.statusCode < 300) {
      return data;
    } else {
      throw Exception(data['message'] ?? 'Server error: ${res.statusCode}');
    }
  }

  // AUTH
  static Future<Map<String, dynamic>> register({
    required String name,
    required String email,
    required String password,
  }) async {
    final res = await http
        .post(
          Uri.parse('$baseUrl/register'),
          headers: headers(),
          body: jsonEncode({
            'name': name,
            'email': email,
            'password': password,
            'password_confirmation': password,
          }),
        )
        .timeout(const Duration(seconds: 15));

    return _handleResponse(res);
  }

  static Future<Map<String, dynamic>> login({
    required String email,
    required String password,
  }) async {
    final res = await http
        .post(
          Uri.parse('$baseUrl/login'),
          headers: headers(),
          body: jsonEncode({'email': email, 'password': password}),
        )
        .timeout(const Duration(seconds: 15));

    return _handleResponse(res);
  }

  static Future<void> logout(String token) async {
    final res = await http
        .post(Uri.parse('$baseUrl/logout'), headers: headers(token: token))
        .timeout(const Duration(seconds: 15));

    _handleResponse(res);
  }

  // NOTES
  static Future<List<dynamic>> getNotes(String token) async {
    final res = await http
        .get(Uri.parse('$baseUrl/notes'), headers: headers(token: token))
        .timeout(const Duration(seconds: 15));

    return _handleResponse(res);
  }

  static Future<Map<String, dynamic>> createNote({
    required String token,
    required String title,
    String? body,
  }) async {
    final res = await http
        .post(
          Uri.parse('$baseUrl/notes'),
          headers: headers(token: token),
          body: jsonEncode({'title': title, 'body': body}),
        )
        .timeout(const Duration(seconds: 15));

    return _handleResponse(res);
  }

  static Future<Map<String, dynamic>> updateNote({
    required String token,
    required int id,
    required String title,
    String? body,
  }) async {
    final res = await http
        .put(
          Uri.parse('$baseUrl/notes/$id'),
          headers: headers(token: token),
          body: jsonEncode({'title': title, 'body': body}),
        )
        .timeout(const Duration(seconds: 15));

    return _handleResponse(res);
  }

  static Future<void> deleteNote({
    required String token,
    required int id,
  }) async {
    final res = await http
        .delete(Uri.parse('$baseUrl/notes/$id'), headers: headers(token: token))
        .timeout(const Duration(seconds: 15));

    _handleResponse(res);
  }
}
