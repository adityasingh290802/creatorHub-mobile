import 'package:flutter/material.dart';

import '../core/services/auth_service.dart';
import '../models/user_model.dart';

class AuthProvider extends ChangeNotifier {
  final AuthService _authService = AuthService();

  UserModel? _user;
  String? _error;

  bool _isLoading = false;

  //==========================
  // Getters
  //==========================

  UserModel? get user => _user;

  String? get error => _error;

  bool get isLoading => _isLoading;

  bool get isAuthenticated => _user != null;

  //==========================
  // Login
  //==========================

  Future<bool> login({
    required String email,
    required String password,
  }) async {
    try {
      _isLoading = true;
      _error = null;
      notifyListeners();

      _user = await _authService.login(
        email: email,
        password: password,
      );

      _isLoading = false;
      notifyListeners();

      return true;
    } catch (e) {
      _isLoading = false;
      _error = e.toString();
      notifyListeners();

      return false;
    }
  }

  //==========================
  // Register
  //==========================
  // Does NOT set _user / log the user in.
  // Registering only creates the account —
  // the screen should send them to Login next.

  Future<bool> register({
    required String name,
    required String username,
    required String email,
    required String password,
  }) async {
    try {
      _isLoading = true;
      _error = null;
      notifyListeners();

      await _authService.register(
        name: name,
        username: username,
        email: email,
        password: password,
      );

      _isLoading = false;
      notifyListeners();

      return true;
    } catch (e) {
      _isLoading = false;
      _error = e.toString();
      notifyListeners();

      return false;
    }
  }

  //==========================
  // Load Current User
  //==========================

  Future<void> loadUser() async {
    try {
      _user = await _authService.getCurrentUser();
    } catch (_) {
      _user = null;
    }

    notifyListeners();
  }

  //==========================
  // Logout
  //==========================

  Future<void> logout() async {
    _isLoading = true;
    notifyListeners();

    await _authService.logout();

    _user = null;

    _isLoading = false;
    notifyListeners();
  }

  //==========================
  // Check Login
  //==========================

  Future<bool> isLoggedIn() async {
    return await _authService.isLoggedIn();
  }

  //==========================
  // Clear Error
  //==========================

  void clearError() {
    _error = null;
    notifyListeners();
  }
}