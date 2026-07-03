import 'dart:io';

import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:video_player/video_player.dart';

import '../../core/theme/app_colors.dart';
import '../../core/theme/app_radius.dart';
import '../../core/theme/app_spacing.dart';
import '../../core/theme/app_text_styles.dart';

import '../../providers/home_provider.dart';
import '../../providers/upload_provider.dart';

import 'widgets/upload_info_card.dart';
import 'widgets/video_preview_card.dart';

class UploadScreen extends StatefulWidget {
  const UploadScreen({super.key});

  @override
  State<UploadScreen> createState() =>
      _UploadScreenState();
}

class _UploadScreenState
    extends State<UploadScreen> {

  final _titleController =
      TextEditingController();

  final _descriptionController =
      TextEditingController();

  VideoPlayerController?
      _videoController;

  String? _currentVideoPath;

  @override
  void dispose() {
    _titleController.dispose();

    _descriptionController.dispose();

    _videoController?.dispose();

    super.dispose();
  }

  Future<void> _initializeVideo(
      File file) async {

    if (_currentVideoPath ==
        file.path) {
      return;
    }

    _currentVideoPath = file.path;

    await _videoController?.dispose();

    _videoController =
        VideoPlayerController.file(file);

    await _videoController!
        .initialize();

    await _videoController!
        .setLooping(true);

    await _videoController!
        .play();

    if (mounted) {
      setState(() {});
    }
  }

  @override
  Widget build(BuildContext context) {

    return Consumer<UploadProvider>(
      builder:
          (context, provider, child) {

        if (provider.selectedVideo !=
                null &&
            _currentVideoPath !=
                provider
                    .selectedVideo!
                    .path) {

          WidgetsBinding.instance
              .addPostFrameCallback(
            (_) {

              _initializeVideo(
                provider.selectedVideo!,
              );

            },
          );
        }

        return Scaffold(
          appBar: AppBar(
            centerTitle: true,
            title: const Text(
              "Upload Video",
            ),
          ),

          body:
              SingleChildScrollView(
            padding:
                const EdgeInsets.all(
              AppSpacing.xl,
            ),

            child: Column(
              crossAxisAlignment:
                  CrossAxisAlignment
                      .stretch,

              children: [

                VideoPreviewCard(

                  controller:
                      _videoController,

                  file: provider
                      .selectedVideo,

                  onPickVideo:
                      () async {

                    await provider
                        .pickVideo();

                  },

                  onRemoveVideo: () {

                    provider
                        .removeVideo();

                    _videoController
                        ?.dispose();

                    _videoController =
                        null;

                    _currentVideoPath =
                        null;

                    setState(() {});

                  },

                ),

                AppSpacing.h20,

                if (provider
                        .selectedVideo !=
                    null)

                  UploadInfoCard(
                    file: provider
                        .selectedVideo!,
                  ),

                AppSpacing.h24,

                Text(
                  "Title",
                  style: AppTextStyles
                      .heading3,
                ),

                AppSpacing.h12,

                TextField(

                  controller:
                      _titleController,

                  decoration:
                      InputDecoration(

                    hintText:
                        "Enter title",

                    filled: true,

                    fillColor:
                        AppColors.inputFill,

                    border:
                        OutlineInputBorder(

                      borderRadius:
                          BorderRadius.circular(
                        AppRadius.lg,
                      ),

                      borderSide:
                          BorderSide.none,

                    ),

                  ),

                ),
                                AppSpacing.h24,

                Text(
                  "Description",
                  style: AppTextStyles.heading3,
                ),

                AppSpacing.h12,

                TextField(
                  controller: _descriptionController,
                  maxLines: 4,
                  decoration: InputDecoration(
                    hintText:
                        "Write something about your video...",
                    filled: true,
                    fillColor: AppColors.inputFill,
                    border: OutlineInputBorder(
                      borderRadius:
                          BorderRadius.circular(
                        AppRadius.lg,
                      ),
                      borderSide: BorderSide.none,
                    ),
                  ),
                ),

                AppSpacing.h20,

                if (provider.error != null)
                  Padding(
                    padding:
                        const EdgeInsets.only(
                      bottom: 12,
                    ),
                    child: Text(
                      provider.error!,
                      style: const TextStyle(
                        color: Colors.red,
                      ),
                    ),
                  ),

                SizedBox(
                  height: 55,
                  child: ElevatedButton.icon(
                    icon: provider.isUploading
                        ? const SizedBox(
                            width: 22,
                            height: 22,
                            child:
                                CircularProgressIndicator(
                              strokeWidth: 2,
                              color: Colors.white,
                            ),
                          )
                        : const Icon(
                            Icons.cloud_upload,
                          ),
                    label: Text(
                      provider.isUploading
                          ? "Uploading..."
                          : "Upload Video",
                    ),
                    onPressed:
                        provider.isUploading
                            ? null
                            : () async {

                                final success =
                                    await provider
                                        .uploadVideo(
                                  title:
                                      _titleController
                                          .text
                                          .trim(),
                                  description:
                                      _descriptionController
                                          .text
                                          .trim(),
                                );

                                if (!mounted) {
                                  return;
                                }

                                if (success) {

                                  context
                                      .read<
                                          HomeProvider>()
                                      .refresh();

                                  provider.reset();

                                  _titleController
                                      .clear();

                                  _descriptionController
                                      .clear();

                                  _videoController
                                      ?.dispose();

                                  _videoController =
                                      null;

                                  _currentVideoPath =
                                      null;

                                  ScaffoldMessenger.of(
                                    context,
                                  ).showSnackBar(
                                    const SnackBar(
                                      content: Text(
                                        "Video uploaded successfully",
                                      ),
                                    ),
                                  );

                                  Navigator.pop(
                                    context,
                                  );
                                }
                              },
                  ),
                ),

                const SizedBox(
                  height: 40,
                ),
                              ],
            ),
          ),
        );
      },
    );
  }
}