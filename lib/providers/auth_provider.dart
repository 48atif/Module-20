import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../core/api_urls.dart';
import '../core/network_caller.dart';

class AuthProvider extends ChangeNotifier {
  bool isLoading = false;

  Future<bool> login(String email, String password) async {
    isLoading = true;
    notifyListeners();

    final response = await NetworkCaller.post(
      ApiUrls.login,
      {"email": email, "password": password},
    );

    isLoading = false;
    notifyListeners();

    if (response.statusCode == 200) {
      final data = jsonDecode(response.body);
      final prefs = await SharedPreferences.getInstance();
      prefs.setString("token", data['token']);
      return true;
    }
    return false;
  }
}
