import 'dart:ui';

import 'package:flutter/material.dart';
import '../../core/theme/app_radius.dart';
import '../../core/theme/app_shadows.dart';

class GlassCard extends StatelessWidget {
  final Widget child;

  final EdgeInsetsGeometry? padding;

  final EdgeInsetsGeometry? margin;

  final double borderRadius;

  final double blur;

  final double opacity;

  final Color? borderColor;

  final VoidCallback? onTap;

  const GlassCard({
    super.key,
    required this.child,
    this.padding,
    this.margin,
    this.borderRadius = AppRadius.xl,
    this.blur = 20,
    this.opacity = .12,
    this.borderColor,
    this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    Widget card = ClipRRect(
      borderRadius: BorderRadius.circular(borderRadius),
      child: BackdropFilter(
        filter: ImageFilter.blur(
          sigmaX: blur,
          sigmaY: blur,
        ),
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 250),
          margin: margin,
          padding: padding ??
              const EdgeInsets.symmetric(
                horizontal: 24,
                vertical: 24,
              ),
          decoration: BoxDecoration(
            color: Colors.white.withOpacity(opacity),
            borderRadius:
                BorderRadius.circular(borderRadius),
            border: Border.all(
              color: borderColor ??
                  Colors.white.withOpacity(.15),
              width: 1,
            ),
            boxShadow: AppShadows.medium,
          ),
          child: child,
        ),
      ),
    );

    if (onTap != null) {
      return Material(
        color: Colors.transparent,
        child: InkWell(
          borderRadius:
              BorderRadius.circular(borderRadius),
          onTap: onTap,
          child: card,
        ),
      );
    }

    return card;
  }
}