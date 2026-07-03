import 'dart:io';

import 'package:flutter/material.dart';

import '../../../core/theme/app_colors.dart';
import '../../../core/theme/app_radius.dart';
import '../../../core/theme/app_spacing.dart';
import '../../../core/theme/app_text_styles.dart';

class UploadInfoCard extends StatelessWidget {
  final File file;

  const UploadInfoCard({
    super.key,
    required this.file,
  });

  String get fileSize {
    final bytes = file.lengthSync();

    if (bytes < 1024 * 1024) {
      return "${(bytes / 1024).toStringAsFixed(1)} KB";
    }

    return "${(bytes / (1024 * 1024)).toStringAsFixed(2)} MB";
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(
        AppSpacing.lg,
      ),
      decoration: BoxDecoration(
        color: AppColors.inputFill,
        borderRadius: BorderRadius.circular(
          AppRadius.lg,
        ),
      ),
      child: Column(
        children: [

          Row(
            children: [

              const Icon(
                Icons.video_file_rounded,
              ),

              const SizedBox(width: 12),

              Expanded(
                child: Text(
                  file.path.split('/').last,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style:
                      AppTextStyles.bodyMedium,
                ),
              ),
            ],
          ),

          AppSpacing.h16,

          Row(
            children: [

              const Icon(
                Icons.storage_rounded,
                size: 20,
              ),

              const SizedBox(width: 10),

              Text(
                fileSize,
                style:
                    AppTextStyles.bodySmall,
              ),
            ],
          ),
        ],
      ),
    );
  }
}