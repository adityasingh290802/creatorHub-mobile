import 'package:flutter/material.dart';

import '../../core/theme/app_colors.dart';
import '../../core/theme/app_radius.dart';
import '../../core/theme/app_shadows.dart';
import '../../core/theme/app_spacing.dart';
import '../../core/theme/app_text_styles.dart';

class AppLogo extends StatelessWidget {
  final double logoSize;
  final bool showSubtitle;

  const AppLogo({
    super.key,
    this.logoSize = 90,
    this.showSubtitle = true,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [

        Container(
          height: logoSize,
          width: logoSize,
          decoration: BoxDecoration(
            gradient: AppColors.primaryGradient,
            borderRadius: BorderRadius.circular(AppRadius.xl),
            boxShadow: AppShadows.glow,
          ),
          child: Stack(
            alignment: Alignment.center,
            children: [

              Container(
                height: logoSize * .60,
                width: logoSize * .60,
                decoration: BoxDecoration(
                  color: Colors.white.withOpacity(.15),
                  shape: BoxShape.circle,
                ),
              ),

              Icon(
                Icons.play_arrow_rounded,
                color: Colors.white,
                size: logoSize * .42,
              ),
            ],
          ),
        ),

        AppSpacing.h24,

        Text(
          "Creator Hub",
          style: AppTextStyles.displayMedium.copyWith(
            fontWeight: FontWeight.w800,
          ),
        ),

        if (showSubtitle) ...[

          AppSpacing.h8,

          Text(
            "Create • Inspire • Grow",
            style: AppTextStyles.bodySmall.copyWith(
              letterSpacing: 1,
            ),
            textAlign: TextAlign.center,
          ),
        ]
      ],
    );
  }
}