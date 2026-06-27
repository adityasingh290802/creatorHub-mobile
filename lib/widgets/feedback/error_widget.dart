import 'package:flutter/material.dart';

import '../../core/theme/app_colors.dart';
import '../../core/theme/app_spacing.dart';
import '../../core/theme/app_text_styles.dart';
import '../buttons/primary_button.dart';

class ErrorWidget extends StatelessWidget {
  final String message;
  final VoidCallback? onRetry;

  const ErrorWidget({
    super.key,
    this.message =
        "Something went wrong.\nPlease try again.",
    this.onRetry,
  });

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Padding(
        padding:
            const EdgeInsets.symmetric(horizontal: 32),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [

            const Icon(
              Icons.error_outline_rounded,
              color: AppColors.error,
              size: 80,
            ),

            AppSpacing.h20,

            Text(
              "Oops!",
              style: AppTextStyles.heading1,
            ),

            AppSpacing.h8,

            Text(
              message,
              textAlign: TextAlign.center,
              style: AppTextStyles.bodySmall,
            ),

            if (onRetry != null) ...[

              AppSpacing.h24,

              PrimaryButton(
                text: "Retry",
                onPressed: onRetry,
                width: 180,
              ),
            ],
          ],
        ),
      ),
    );
  }
}