import 'package:dio/dio.dart';

import '../../models/video_model.dart';
import '../constants/api_constants.dart';
import '../network/api_client.dart';

class HomeService {
  HomeService._();

  static final HomeService _instance = HomeService._();

  factory HomeService() => _instance;

  final ApiClient _apiClient = ApiClient();

  //========================================
  // HOME FEED
  //========================================

  Future<Map<String, dynamic>> getHomeFeed({
  int page = 1,
}) async {
  try {
    final Response response = await _apiClient.get(
      ApiConstants.homeFeed,
      queryParameters: {
        "page": page,
      },
    );

    final List data = response.data["videos"] ?? [];

    final videos = data
        .map(
          (e) => VideoModel.fromJson(e),
        )
        .toList();

    return {
      "videos": videos,
      "pagination": response.data["pagination"],
    };
  } on DioException catch (e) {
    throw Exception(
      e.response?.data["message"] ??
          "Unable to load Home Feed",
    );
  }
}

  //========================================
  // TRENDING
  //========================================

  Future<List<VideoModel>> getTrendingFeed() async {
    try {
      final Response response = await _apiClient.get(
        ApiConstants.trendingFeed,
      );

      final List data = response.data["videos"] ?? [];

      return data
          .map(
            (video) => VideoModel.fromJson(video),
          )
          .toList();
    } on DioException catch (e) {
      throw Exception(
        e.response?.data["message"] ??
            "Unable to load Trending Feed",
      );
    }
  }
}