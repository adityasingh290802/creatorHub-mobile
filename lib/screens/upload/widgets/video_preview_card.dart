import 'dart:io';

import 'package:flutter/material.dart';
import 'package:video_player/video_player.dart';

import '../../../core/theme/app_colors.dart';
import '../../../core/theme/app_radius.dart';

class VideoPreviewCard extends StatelessWidget {
  final VideoPlayerController? controller;
  final File? file;

  final VoidCallback onPickVideo;
  final VoidCallback onRemoveVideo;

  const VideoPreviewCard({
    super.key,
    required this.controller,
    required this.file,
    required this.onPickVideo,
    required this.onRemoveVideo,
  });

  @override
  Widget build(BuildContext context) {
    if (file == null) {
      return InkWell(
        onTap: onPickVideo,
        borderRadius: BorderRadius.circular(
          AppRadius.xl,
        ),
        child: Container(
          height: 260,
          decoration: BoxDecoration(
            color: AppColors.inputFill,
            borderRadius: BorderRadius.circular(
              AppRadius.xl,
            ),
          ),
          child: const Column(
            mainAxisAlignment:
                MainAxisAlignment.center,
            children: [
              Icon(
                Icons.video_library_rounded,
                size: 70,
              ),
              SizedBox(height: 16),
              Text(
                "Tap to Select Video",
              ),
            ],
          ),
        ),
      );
    }

    if (controller == null ||
        !controller!.value.isInitialized) {
      return Container(
        height: 260,
        decoration: BoxDecoration(
          color: AppColors.inputFill,
          borderRadius: BorderRadius.circular(
            AppRadius.xl,
          ),
        ),
        child: const Center(
          child: CircularProgressIndicator(),
        ),
      );
    }

    return ClipRRect(
      borderRadius:
          BorderRadius.circular(
        AppRadius.xl,
      ),
      child: SizedBox(
        height: 260,
        child: Stack(
          fit: StackFit.expand,
          children: [

            FittedBox(
              fit: BoxFit.cover,
              child: SizedBox(
                width: controller!
                    .value
                    .size
                    .width,
                height: controller!
                    .value
                    .size
                    .height,
                child: VideoPlayer(
                  controller!,
                ),
              ),
            ),

            Positioned(
              top: 12,
              right: 12,
              child: InkWell(
                onTap: onRemoveVideo,
                child: Container(
                  padding:
                      const EdgeInsets.all(8),
                  decoration:
                      const BoxDecoration(
                    color: Colors.black54,
                    shape: BoxShape.circle,
                  ),
                  child: const Icon(
                    Icons.close,
                    color: Colors.white,
                  ),
                ),
              ),
            ),

            Align(
              alignment: Alignment.center,
              child: InkWell(
                onTap: () {
                  if (controller!
                      .value
                      .isPlaying) {
                    controller!.pause();
                  } else {
                    controller!.play();
                  }
                },
                child: AnimatedBuilder(
                  animation: controller!,
                  builder: (context, child) {
                    return Container(
                      width: 70,
                      height: 70,
                      decoration:
                          BoxDecoration(
                        color:
                            Colors.black45,
                        shape:
                            BoxShape.circle,
                      ),
                      child: Icon(
                        controller!
                                .value
                                .isPlaying
                            ? Icons.pause
                            : Icons.play_arrow,
                        color:
                            Colors.white,
                        size: 40,
                      ),
                    );
                  },
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}