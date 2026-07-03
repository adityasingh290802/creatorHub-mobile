import 'package:flutter/material.dart';

import '../../../core/theme/app_colors.dart';
import '../../../core/theme/app_radius.dart';
import '../../../core/theme/app_spacing.dart';
import '../../../core/theme/app_text_styles.dart';
import '../../../widgets/buttons/primary_button.dart';

class FeaturedBanner extends StatelessWidget {
  final String title;
  final String subtitle;
  final String buttonText;
  final VoidCallback? onPressed;

  const FeaturedBanner({
    super.key,
    this.title = "Share Your Creativity",
    this.subtitle =
        "Upload videos, grow your audience and build your creator journey.",
    this.buttonText = "Upload Now",
    this.onPressed,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.symmetric(
        horizontal: AppSpacing.xl,
      ),
      padding: const EdgeInsets.all(AppSpacing.xl),
      decoration: BoxDecoration(
        gradient: AppColors.primaryGradient,
        borderRadius: BorderRadius.circular(
          AppRadius.xl,
        ),
      ),
      child: Row(
        children: [

          Expanded(
            child: Column(
              crossAxisAlignment:
                  CrossAxisAlignment.start,
              children: [

                Text(
                  title,
                  style: AppTextStyles.heading1.copyWith(
                    color: Colors.white,
                  ),
                ),

                AppSpacing.h12,

                Text(
                  subtitle,
                  style:
                      AppTextStyles.bodySmall.copyWith(
                    color: Colors.white70,
                  ),
                ),

                AppSpacing.h20,

                SizedBox(
                  width: 150,
                  child: PrimaryButton(
                    text: buttonText,
                    onPressed: onPressed,
                    textColor: AppColors.primary,
                    gradient: const [
                      Colors.white,
                      Colors.white,
                    ],
                  ),
                ),
              ],
            ),
          ),

          const SizedBox(width: 20),

          const Icon(
            Icons.video_camera_front_rounded,
            color: Colors.white,
            size: 90,
          ),
        ],
      ),
    );
  }
}