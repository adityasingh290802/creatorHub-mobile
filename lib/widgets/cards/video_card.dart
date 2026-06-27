import 'package:flutter/material.dart';

import '../../core/theme/app_colors.dart';
import '../../core/theme/app_radius.dart';
import '../../core/theme/app_spacing.dart';
import '../../core/theme/app_text_styles.dart';
import 'glass_card.dart';

class VideoCard extends StatelessWidget {
  final String thumbnail;
  final String title;
  final String creatorName;
  final int views;
  final int likes;
  final Duration duration;

  final VoidCallback? onTap;

  const VideoCard({
    super.key,
    required this.thumbnail,
    required this.title,
    required this.creatorName,
    required this.views,
    required this.likes,
    required this.duration,
    this.onTap,
  });

  String get durationText {
    final minutes =
        duration.inMinutes.remainder(60).toString().padLeft(2, '0');

    final seconds =
        duration.inSeconds.remainder(60).toString().padLeft(2, '0');

    return "$minutes:$seconds";
  }

  @override
  Widget build(BuildContext context) {
    return GlassCard(
      onTap: onTap,
      padding: EdgeInsets.zero,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [

          // Thumbnail
          Stack(
            children: [

              ClipRRect(
                borderRadius: const BorderRadius.vertical(
                  top: Radius.circular(AppRadius.xl),
                ),
                child: thumbnail.isNotEmpty
                    ? Image.network(
                        thumbnail,
                        width: double.infinity,
                        height: 200,
                        fit: BoxFit.cover,
                      )
                    : Container(
                        height: 200,
                        width: double.infinity,
                        color: AppColors.inputFill,
                        child: const Icon(
                          Icons.play_circle_fill_rounded,
                          size: 70,
                          color: Colors.white70,
                        ),
                      ),
              ),

              Positioned(
                right: 12,
                bottom: 12,
                child: Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 8,
                    vertical: 4,
                  ),
                  decoration: BoxDecoration(
                    color: Colors.black87,
                    borderRadius:
                        BorderRadius.circular(AppRadius.sm),
                  ),
                  child: Text(
                    durationText,
                    style: AppTextStyles.labelSmall.copyWith(
                      color: Colors.white,
                    ),
                  ),
                ),
              ),
            ],
          ),

          Padding(
            padding: const EdgeInsets.all(AppSpacing.lg),
            child: Column(
              crossAxisAlignment:
                  CrossAxisAlignment.start,
              children: [

                Text(
                  title,
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                  style: AppTextStyles.heading3,
                ),

                AppSpacing.h8,

                Text(
                  creatorName,
                  style: AppTextStyles.bodySmall,
                ),

                AppSpacing.h16,

                Row(
                  children: [

                    const Icon(
                      Icons.visibility_outlined,
                      size: 18,
                      color: AppColors.textSecondary,
                    ),

                    AppSpacing.w8,

                    Text(
                      "$views",
                      style: AppTextStyles.caption,
                    ),

                    const Spacer(),

                    const Icon(
                      Icons.favorite_border_rounded,
                      size: 18,
                      color: AppColors.textSecondary,
                    ),

                    AppSpacing.w8,

                    Text(
                      "$likes",
                      style: AppTextStyles.caption,
                    ),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}