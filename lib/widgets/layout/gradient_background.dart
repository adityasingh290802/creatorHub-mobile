import 'package:flutter/material.dart';

import '../../core/theme/app_colors.dart';

class GradientBackground extends StatelessWidget {
  final Widget child;

  const GradientBackground({
    super.key,
    required this.child,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      body: Stack(
        children: [

          /// Background Gradient
          Container(
            decoration: const BoxDecoration(
              gradient: AppColors.backgroundGradient,
            ),
          ),

          /// Top Left Glow
          Positioned(
            top: -120,
            left: -90,
            child: Container(
              width: 260,
              height: 260,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: AppColors.primary.withOpacity(.25),
              ),
            ),
          ),

          /// Top Right Glow
          Positioned(
            top: 120,
            right: -80,
            child: Container(
              width: 180,
              height: 180,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: AppColors.secondary.withOpacity(.18),
              ),
            ),
          ),

          /// Bottom Left Glow
          Positioned(
            bottom: -70,
            left: -50,
            child: Container(
              width: 220,
              height: 220,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: AppColors.accent.withOpacity(.16),
              ),
            ),
          ),

          /// Bottom Right Glow
          Positioned(
            bottom: -120,
            right: -80,
            child: Container(
              width: 260,
              height: 260,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: AppColors.primary.withOpacity(.10),
              ),
            ),
          ),

          /// Decorative Ring
          Positioned(
            top: 90,
            left: 40,
            child: Container(
              width: 70,
              height: 70,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                border: Border.all(
                  color: Colors.white.withOpacity(.08),
                  width: 2,
                ),
              ),
            ),
          ),

          /// Decorative Ring
          Positioned(
            bottom: 120,
            right: 40,
            child: Container(
              width: 45,
              height: 45,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                border: Border.all(
                  color: Colors.white.withOpacity(.08),
                  width: 2,
                ),
              ),
            ),
          ),

          /// Screen Content
          SafeArea(
            child: child,
          ),
        ],
      ),
    );
  }
}