import 'dart:convert';
import 'package:http/http.dart' as http;
import '../models/promotion.dart';

class ApiService {
  // 🔹 Ganti langsung pake URL ngrok
  static const String baseUrl = "https://0175b9291e0b.ngrok-free.app/api";

  // LOGIN
  static Future<Map<String, dynamic>> login(String email, String password) async {
    final response = await http.post(
      Uri.parse("$baseUrl/login"),
      headers: {"Accept": "application/json"},
      body: {
        "email": email,
        "password": password,
      },
    );

    final data = json.decode(response.body);

    if (response.statusCode == 200) {
      return data; // sukses -> dapet token & user
    } else {
      return {
        "error": true,
        "message": data["message"] ?? "Login gagal",
      };
    }
  }

  // REGISTER
  static Future<Map<String, dynamic>> register(
    String name,
    String email,
    String password,
    String passwordConfirmation,
  ) async {
    final response = await http.post(
      Uri.parse("$baseUrl/register"),
      headers: {"Accept": "application/json"},
      body: {
        "name": name,
        "email": email,
        "password": password,
        "password_confirmation": passwordConfirmation,
      },
    );

    final data = json.decode(response.body);

    if (response.statusCode == 200 || response.statusCode == 201) {
      return data; // sukses
    } else {
      return {
        "error": true,
        "message": data["message"] ?? "Register gagal",
      };
    }
  }

  // PROMOTIONS
  static Future<List<Promotion>> fetchPromotions(String token) async {
    final response = await http.get(
      Uri.parse("$baseUrl/promotions"),
      headers: {
        "Authorization": "Bearer $token",
        "Accept": "application/json",
      },
    );

    if (response.statusCode == 200) {
      final data = jsonDecode(response.body);
      return (data['promotions'] as List)
          .map((json) => Promotion.fromJson(json))
          .toList();
    } else {
      throw Exception("Failed to load promotions: ${response.statusCode}");
    }
  }
}
