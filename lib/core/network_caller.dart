import 'dart:convert';
import 'package:http/http.dart' as http;
import 'package:shared_preferences/shared_preferences.dart';

class NetworkCaller {
  static Future<http.Response> get(String url) async {
    final prefs = await SharedPreferences.getInstance();
    final token = prefs.getString('token');

    return http.get(
      Uri.parse(url),
      headers: {"token": token ?? ""},
    );
  }

  static Future<http.Response> post(
      String url, Map<String, dynamic> body) async {
    final prefs = await SharedPreferences.getInstance();
    final token = prefs.getString('token');

    return http.post(
      Uri.parse(url),
      headers: {
        "Content-Type": "application/json",
        "token": token ?? "",
      },
      body: jsonEncode(body),
    );
  }
}
