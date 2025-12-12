import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../network/network_helper.dart';
import '../models/user_model.dart';

class AuthProvider with ChangeNotifier {
  User? _user;
  bool _isLoading = false;

  User? get user => _user;
  bool get isLoading => _isLoading;
  bool get isAuthenticated => _user != null;

  Future<bool> login(String username, String password) async {
    _isLoading = true;
    notifyListeners();

    try {
      final response = await NetworkHelper.post('/auth/login', {
        'username': username,
        'password': password,
      });

      _user = User.fromJson(response);

      // Save Token
      final prefs = await SharedPreferences.getInstance();
      await prefs.setString('token', _user!.token);
      await prefs.setString('role', _user!.role);
      await prefs.setString('userId', _user!.id);

      _isLoading = false;
      notifyListeners();
      return true;
    } catch (e) {
      print('Login Error: $e');
      _isLoading = false;
      notifyListeners();
      rethrow;
    }
  }

  Future<void> logout() async {
    _user = null;
    final prefs = await SharedPreferences.getInstance();
    await prefs.clear();
    notifyListeners();
  }

  Future<void> tryAutoLogin() async {
    final prefs = await SharedPreferences.getInstance();
    if (!prefs.containsKey('token')) return;

    // In a real app, validate token with backend or store user details locally
    // For now, redirect to login to be safe (Single Session Logic)
    // Or we can assume valid if token exists, but let's force login for security demo
  }
}
