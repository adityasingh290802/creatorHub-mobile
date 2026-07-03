import 'package:flutter/material.dart';

import '../../core/theme/app_colors.dart';
import '../../core/theme/app_radius.dart';
import '../../core/theme/app_shadows.dart';
import '../../core/theme/app_text_styles.dart';

class PrimaryButton extends StatelessWidget {
  final String text;

  final VoidCallback? onPressed;

  final bool isLoading;

  final bool enabled;

  final IconData? icon;

  final double width;

  final double height;

  final List<Color>? gradient;

  final Color textColor;

  const PrimaryButton({
    super.key,
    required this.text,
    required this.onPressed,
    this.isLoading = false,
    this.enabled = true,
    this.icon,
    this.width = double.infinity,
    this.height = 58,
    this.gradient,
    this.textColor = Colors.white,
  });

  @override
  Widget build(BuildContext context) {
    final bool canPress =
        enabled && !isLoading && onPressed != null;

    return IgnorePointer(
      ignoring: !canPress,
      child: AnimatedOpacity(
        duration: const Duration(milliseconds: 250),
        opacity: enabled ? 1 : .65,
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 250),
          width: width,
          height: height,
          decoration: BoxDecoration(
            gradient: LinearGradient(
              colors: gradient ??
                  const [
                    AppColors.primary,
                    AppColors.secondary,
                  ],
            ),
            borderRadius:
                BorderRadius.circular(AppRadius.lg),
            boxShadow: AppShadows.glow,
          ),
          child: Material(
            color: Colors.transparent,
            child: InkWell(
              borderRadius:
                  BorderRadius.circular(AppRadius.lg),
              onTap: canPress ? onPressed : null,
              child: Center(
                child: AnimatedSwitcher(
                  duration:
                      const Duration(milliseconds: 250),
                  transitionBuilder:
                      (child, animation) {
                    return ScaleTransition(
                      scale: animation,
                      child: child,
                    );
                  },
                  child: isLoading
                      ? const SizedBox(
                          key: ValueKey("loading"),
                          height: 24,
                          width: 24,
                          child:
                              CircularProgressIndicator(
                            color: Colors.white,
                            strokeWidth: 2.6,
                          ),
                        )
                      : Row(
                          key: const ValueKey("text"),
                          mainAxisSize:
                              MainAxisSize.min,
                          children: [
                            if (icon != null) ...[
                              Icon(
                                icon,
                                color: Colors.white,
                                size: 20,
                              ),
                              const SizedBox(width: 10),
                            ],
                            Text(
                              text,
                              style: AppTextStyles.button.copyWith(
                                      color: textColor,
                            ),
                            )
                          ],
                        ),
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}