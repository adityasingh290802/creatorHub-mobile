import 'dart:io';

import 'package:image_picker/image_picker.dart';
import 'package:flutter/material.dart';

import '../core/services/upload_service.dart';
import '../models/upload_response_model.dart';

class UploadProvider extends ChangeNotifier {
  final UploadService _uploadService =
      UploadService();
  final ImagePicker _picker = ImagePicker();
  File? _selectedVideo;
  
  bool _isUploading = false;

  String? _error;

  UploadResponseModel? _response;

  //=========================
  // GETTERS
  //=========================

  File? get selectedVideo =>
      _selectedVideo;

  bool get isUploading =>
      _isUploading;

  String? get error => _error;

  UploadResponseModel? get response =>
      _response;

  //=========================
  // PICK VIDEO
  //=========================

  Future<void> pickVideo() async {
  try {
    _error = null;

    final XFile? pickedFile =
        await _picker.pickVideo(
      source: ImageSource.gallery,
    );

    if (pickedFile == null) {
      return;
    }

    _selectedVideo = File(
      pickedFile.path,
    );

    notifyListeners();
  } catch (e) {
    _error = e.toString();
    notifyListeners();
  }
}

  //=========================
  // REMOVE VIDEO
  //=========================

  void removeVideo() {
    _selectedVideo = null;

    notifyListeners();
  }

  //=========================
  // UPLOAD
  //=========================

  Future<bool> uploadVideo({
    required String title,
    required String description,
  }) async {
    try {
      if (_selectedVideo == null) {
        _error = "Please select a video.";

        notifyListeners();

        return false;
      }

      _isUploading = true;

      _error = null;

      notifyListeners();

      _response =
          await _uploadService.uploadVideo(
        videoFile: _selectedVideo!,
        title: title,
        description: description,
      );

      _isUploading = false;

      notifyListeners();

      return _response!.success;
    } catch (e) {
      _isUploading = false;

      _error = e.toString();

      notifyListeners();

      return false;
    }
  }

  //=========================
  // RESET
  //=========================

  void reset() {
    _selectedVideo = null;

    _response = null;

    _error = null;

    _isUploading = false;

    notifyListeners();
  }
}