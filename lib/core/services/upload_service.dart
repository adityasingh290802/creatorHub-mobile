import 'dart:io';

import 'package:dio/dio.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';

import '../../models/upload_response_model.dart';
import '../constants/api_constants.dart';

class UploadService {
  final Dio _dio = Dio();

  final FlutterSecureStorage _storage =
      const FlutterSecureStorage();

  Future<UploadResponseModel> uploadVideo({
    required File videoFile,
    required String title,
    required String description,
  }) async {
    final token =
        await _storage.read(key: "token");

    final formData = FormData.fromMap({
      "title": title,
      "description": description,

      "video": await MultipartFile.fromFile(
        videoFile.path,
        filename:
            videoFile.path.split("/").last,
      ),
    });

    final response = await _dio.post(
      "${ApiConstants.baseUrl}/video/upload",

      data: formData,

      options: Options(
        headers: {
          "Authorization":
              "Bearer $token",
          "Accept":
              "application/json",
        },
      ),
    );

    return UploadResponseModel.fromJson(
      response.data,
    );
  }
}