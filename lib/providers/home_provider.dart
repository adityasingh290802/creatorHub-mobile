import 'package:flutter/material.dart';

import '../core/services/home_service.dart';
import '../models/video_model.dart';
import '../models/pagination_model.dart';

class HomeProvider extends ChangeNotifier {
  final HomeService _homeService = HomeService();

  //=============================
  // HOME FEED
  //=============================

  final List<VideoModel> _homeFeed = [];

  final List<VideoModel> _trendingFeed = [];

  PaginationModel? _pagination;

  bool _isLoading = false;

  bool _isLoadingMore = false;

  bool _hasMore = true;

  int _currentPage = 1;

  String? _error;

  //=============================
  // GETTERS
  //=============================

  List<VideoModel> get homeFeed => _homeFeed;

  List<VideoModel> get trendingFeed => _trendingFeed;

  bool get isLoading => _isLoading;

  bool get isLoadingMore => _isLoadingMore;

  bool get hasMore => _hasMore;

  String? get error => _error;

  PaginationModel? get pagination => _pagination;

  //=============================
  // LOAD HOME FEED
  //=============================

  Future<void> loadHomeFeed({
    bool refresh = false,
  }) async {
    try {
      if (_isLoading || _isLoadingMore) return;

      if (refresh) {
        _currentPage = 1;
        _hasMore = true;
        _homeFeed.clear();
      }

      if (!_hasMore) return;

      if (_currentPage == 1) {
        _isLoading = true;
      } else {
        _isLoadingMore = true;
      }

      _error = null;

      notifyListeners();

      final result = await _homeService.getHomeFeed(
        page: _currentPage,
      );

      final List<VideoModel> videos =
          result["videos"] as List<VideoModel>;

      _pagination = PaginationModel.fromJson(
        result["pagination"],
      );

      _homeFeed.addAll(videos);

      _hasMore = _pagination!.hasMore;

      if (_hasMore) {
        _currentPage++;
      }

      _isLoading = false;
      _isLoadingMore = false;

      notifyListeners();
    } catch (e) {
      _isLoading = false;
      _isLoadingMore = false;

      _error = e.toString();

      notifyListeners();
    }
  }

  //=============================
  // TRENDING
  //=============================

  Future<void> loadTrendingFeed() async {
  try {
    _isLoading = true;
    _error = null;

    notifyListeners();

    final videos =
        await _homeService.getTrendingFeed();

    _trendingFeed.clear();
    _trendingFeed.addAll(videos);

    _isLoading = false;

    notifyListeners();
  } catch (e) {
    _isLoading = false;
    _error = e.toString();

    notifyListeners();
  }
}
  //=============================
  // REFRESH
  //=============================

  Future<void> refresh() async {
    await loadHomeFeed(
      refresh: true,
    );
  }

  //=============================
  // CLEAR ERROR
  //=============================

  void clearError() {
    _error = null;

    notifyListeners();
  }
}