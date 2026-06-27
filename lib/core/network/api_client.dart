import 'dart:developer';

import 'package:dio/dio.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';

import '../constants/api_constants.dart';

class ApiClient {
  ApiClient._internal();

  static final ApiClient _instance = ApiClient._internal();

  factory ApiClient() => _instance;

  final FlutterSecureStorage _storage = const FlutterSecureStorage();

  late final Dio dio = Dio(
    BaseOptions(
      baseUrl: ApiConstants.baseUrl,
      connectTimeout: const Duration(seconds: 30),
      receiveTimeout: const Duration(seconds: 30),
      sendTimeout: const Duration(seconds: 30),
      headers: {
        "Accept": "application/json",
        "Content-Type": "application/json",
      },
    ),
  )..interceptors.add(
      InterceptorsWrapper(
        onRequest: (options, handler) async {
          final token = await _storage.read(key: "token");

          if (token != null && token.isNotEmpty) {
            options.headers["Authorization"] = "Bearer $token";
          }

          log("REQUEST => ${options.method} ${options.uri}");
          log("BODY => ${options.data}");

          handler.next(options);
        },

        onResponse: (response, handler) {
          log("RESPONSE => ${response.statusCode}");
          log(response.data.toString());

          handler.next(response);
        },

        onError: (DioException e, handler) {
          log("STATUS => ${e.response?.statusCode}");
          log("ERROR DATA => ${e.response?.data}");
          log("ERROR => ${e.message}");

          handler.next(e);
        },
      ),
    );

  Future<Response> get(
    String endpoint, {
    Map<String, dynamic>? queryParameters,
  }) async {
    return await dio.get(
      endpoint,
      queryParameters: queryParameters,
    );
  }

  Future<Response> post(
    String endpoint, {
    dynamic data,
  }) async {
    return await dio.post(
      endpoint,
      data: data,
    );
  }

  Future<Response> put(
    String endpoint, {
    dynamic data,
  }) async {
    return await dio.put(
      endpoint,
      data: data,
    );
  }

  Future<Response> delete(
    String endpoint,
  ) async {
    return await dio.delete(endpoint);
  }
}