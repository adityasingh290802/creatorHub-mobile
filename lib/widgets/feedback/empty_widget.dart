import 'package:flutter/material.dart';

import '../../core/theme/app_colors.dart';
import '../../core/theme/app_spacing.dart';
import '../../core/theme/app_text_styles.dart';

class EmptyWidget extends StatelessWidget {
  final IconData icon;
  final String title;
  final String subtitle;

  const EmptyWidget({
    super.key,
    this.icon = Icons.inbox_outlined,
    this.title = "Nothing Here",
    this.subtitle =
        "There is currently no content to display.",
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

            Icon(
              icon,
              size: 80,
              color: AppColors.textHint,
            ),

            AppSpacing.h20,

            Text(
              title,
              style: AppTextStyles.heading2,
              textAlign: TextAlign.center,
            ),

            AppSpacing.h8,

            Text(
              subtitle,
              style: AppTextStyles.bodySmall,
              textAlign: TextAlign.center,
            ),
          ],
        ),
      ),
    );
  }
}