import 'package:dio/dio.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';

import '../../models/user_model.dart';
import '../constants/api_constants.dart';
import '../network/api_client.dart';

class AuthService {
  AuthService._();

  static final AuthService _instance = AuthService._();

  factory AuthService() => _instance;

  final ApiClient _apiClient = ApiClient();

  final FlutterSecureStorage _storage =
      const FlutterSecureStorage();

  //========================================
  // REGISTER
  //========================================
  // No token is issued here — registering only
  // creates the account. The user must log in
  // separately afterwards.

  Future<void> register({
    required String name,
    required String username,
    required String email,
    required String password,
  }) async {
    try {
      await _apiClient.post(
        ApiConstants.register,
        data: {
          "name": name,
          "username": username,
          "email": email,
          "password": password,
        },
      );
    } on DioException catch (e) {
      print("================================");
      print("STATUS CODE: ${e.response?.statusCode}");
      print("RESPONSE: ${e.response?.data}");
      print("MESSAGE: ${e.message}");
      print("================================");

      throw Exception(
        e.response?.data["message"] ??
            "Registration Failed",
      );
    }
  }

  //========================================
  // LOGIN
  //========================================

  Future<UserModel> login({
    required String email,
    required String password,
  }) async {
    try {
      final Response response =
          await _apiClient.post(
        ApiConstants.login,
        data: {
          "email": email,
          "password": password,
        },
      );

      final token = response.data["token"];

      await _storage.write(
        key: "token",
        value: token,
      );

      return UserModel.fromJson(
        response.data["user"],
      );
    } on DioException catch (e) {
      print("================================");
      print("STATUS CODE: ${e.response?.statusCode}");
      print("RESPONSE: ${e.response?.data}");
      print("MESSAGE: ${e.message}");
      print("================================");

      throw Exception(
        e.response?.data["message"] ??
            "Login Failed",
      );
    }
  }

  //========================================
  // GET CURRENT USER
  //========================================

  Future<UserModel> getCurrentUser() async {
    try {
      final Response response =
          await _apiClient.get(
        ApiConstants.me,
      );

      return UserModel.fromJson(
        response.data,
      );
    } on DioException catch (e) {
      throw Exception(
        e.response?.data["message"] ??
            "Unable to Fetch User",
      );
    }
  }

  //========================================
  // LOGOUT
  //========================================

  Future<void> logout() async {
    try {
      await _apiClient.post(
        ApiConstants.logout,
      );
    } catch (_) {}

    await _storage.delete(
      key: "token",
    );
  }

  //========================================
  // TOKEN
  //========================================

  Future<bool> isLoggedIn() async {
    final token = await _storage.read(
      key: "token",
    );

    return token != null;
  }

  Future<String?> getToken() async {
    return await _storage.read(
      key: "token",
    );
  }
}