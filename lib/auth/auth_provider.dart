// ignore_for_file: unused_field

import 'package:flutter/material.dart';
import 'auth_service.dart';

class AuthProvider extends ChangeNotifier {
  final AuthService _authService = AuthService();
  bool _isAuthenticated = false;
  String _token = '';
  final String _tokenKey = "#token";
  final String _userDataKey = "#userdata";
  bool _isLogged = false;
  final bool _notification = false;

  bool get isAuthenticated => _isAuthenticated;

  String get token => _token;

  set token(String tokenString) {
    _token = tokenString;
    if (_token.isEmpty)
      // ignore: curly_braces_in_flow_control_structures
      _isLogged = false;
    else {
      _isLogged = true;
      // setAuthTokenInStorage(_token);
    }
    notifyListeners();
  }

  Future logout() async {
    _token = '';
    _isLogged = false;
    // final SharedPreferences prefs = await SharedPreferences.getInstance();
    // prefs.remove(_tokenKey);
    notifyListeners();
    return;
  }

  Future<void> login(String username, String password) async {
    try {
      final response = await _authService.post(
        'https://api.example.com/login',
        {'username': username, 'password': password},
      );

      if (response.statusCode == 200) {
        _isAuthenticated = true;
        notifyListeners();
      }
    } catch (e) {
      throw Exception('Login failed: $e');
    }
  }
}
