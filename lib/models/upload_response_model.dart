import 'video_model.dart';

class UploadResponseModel {
  final bool success;
  final String message;
  final VideoModel? video;

  UploadResponseModel({
    required this.success,
    required this.message,
    this.video,
  });

  factory UploadResponseModel.fromJson(
    Map<String, dynamic> json,
  ) {
    return UploadResponseModel(
      success: json["success"] ?? false,
      message: json["message"] ?? "",
      video: json["video"] != null
          ? VideoModel.fromJson(json["video"])
          : null,
    );
  }
}