class VideoModel {
  static const String baseUrl =
      "http://192.168.1.7:8000"; 

  final int id;
  final int userId;

  final String title;
  final String description;

  final String videoUrl;
  final String thumbnailUrl;

  final String creatorName;
  final String creatorAvatar;

  final int views;
  final int likes;
  final int comments;

  final DateTime createdAt;

  const VideoModel({
    required this.id,
    required this.userId,
    required this.title,
    required this.description,
    required this.videoUrl,
    required this.thumbnailUrl,
    required this.creatorName,
    required this.creatorAvatar,
    required this.views,
    required this.likes,
    required this.comments,
    required this.createdAt,
  });

  factory VideoModel.fromJson(Map<String, dynamic> json) {
    return VideoModel(
      id: json["id"] ?? 0,

      userId: json["user_id"] ?? 0,

      title: json["title"] ?? "",

      description: json["description"] ?? "",

      videoUrl: json["video_url"] == null
          ? ""
          : "$baseUrl${json["video_url"]}",

      thumbnailUrl: json["thumbnail_url"] == null
          ? ""
          : "$baseUrl${json["thumbnail_url"]}",

      creatorName: json["user"]?["name"] ?? "",

      creatorAvatar: json["user"]?["profile"]?["avatar"] == null
          ? ""
          : "$baseUrl${json["user"]["profile"]["avatar"]}",

      views: json["views"] ?? 0,

      likes: json["likes"] ?? 0,

      comments: json["comments"] ?? 0,

      createdAt: DateTime.tryParse(
            json["created_at"] ?? "",
          ) ??
          DateTime.now(),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      "id": id,
      "user_id": userId,
      "title": title,
      "description": description,
      "video_url": videoUrl,
      "thumbnail_url": thumbnailUrl,
      "creator_name": creatorName,
      "creator_avatar": creatorAvatar,
      "views": views,
      "likes": likes,
      "comments": comments,
      "created_at": createdAt.toIso8601String(),
    };
  }

  VideoModel copyWith({
    int? id,
    int? userId,
    String? title,
    String? description,
    String? videoUrl,
    String? thumbnailUrl,
    String? creatorName,
    String? creatorAvatar,
    int? views,
    int? likes,
    int? comments,
    DateTime? createdAt,
  }) {
    return VideoModel(
      id: id ?? this.id,
      userId: userId ?? this.userId,
      title: title ?? this.title,
      description: description ?? this.description,
      videoUrl: videoUrl ?? this.videoUrl,
      thumbnailUrl: thumbnailUrl ?? this.thumbnailUrl,
      creatorName: creatorName ?? this.creatorName,
      creatorAvatar: creatorAvatar ?? this.creatorAvatar,
      views: views ?? this.views,
      likes: likes ?? this.likes,
      comments: comments ?? this.comments,
      createdAt: createdAt ?? this.createdAt,
    );
  }
}