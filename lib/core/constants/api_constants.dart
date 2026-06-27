class ApiConstants {
  ApiConstants._();

  static const String defaultBaseUrl = "http://192.168.1.7:8000/api";
  static const String baseUrl = String.fromEnvironment(
    'API_BASE_URL',
    defaultValue: defaultBaseUrl,
  );

  // AUTH
  static const String register = "$baseUrl/register";
  static const String login = "$baseUrl/login";
  static const String logout = "$baseUrl/logout";
  static const String me = "$baseUrl/me";

  // PROFILE
  
  static const String profile = "$baseUrl/profile";
  static const String updateProfile = "$baseUrl/profile/update";

  // VIDEO
  
  static const String uploadVideo = "$baseUrl/video/upload";
  static const String homeFeed = "$baseUrl/feed/home";
  static const String trendingFeed = "$baseUrl/feed/trending";
  static const String followingFeed = "$baseUrl/feed/following";

  // SOCIAL
  
  static const String follow = "$baseUrl/follow";
  static const String unfollow = "$baseUrl/unfollow";

  static const String like = "$baseUrl/like";
  static const String unlike = "$baseUrl/unlike";

  static const String comment = "$baseUrl/comment";


  // SEARCH

  static const String search = "$baseUrl/search";

  // NOTIFICATION

  static const String notifications = "$baseUrl/notifications";
}