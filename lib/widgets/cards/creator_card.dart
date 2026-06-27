import 'package:flutter/material.dart';

import '../../core/theme/app_colors.dart';
//import '../../core/theme/app_radius.dart';
import '../../core/theme/app_spacing.dart';
import '../../core/theme/app_text_styles.dart';
import '../buttons/primary_button.dart';
import 'glass_card.dart';

class CreatorCard extends StatelessWidget {
  final String name;
  final String username;
  final String imageUrl;
  final int followers;
  final bool isFollowing;
  final VoidCallback? onFollow;
  final VoidCallback? onTap;

  const CreatorCard({
    super.key,
    required this.name,
    required this.username,
    required this.imageUrl,
    required this.followers,
    this.isFollowing = false,
    this.onFollow,
    this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GlassCard(
      onTap: onTap,
      child: Row(
        children: [

          CircleAvatar(
            radius: 32,
            backgroundColor: AppColors.primary,
            backgroundImage:
                imageUrl.isNotEmpty ? NetworkImage(imageUrl) : null,
            child: imageUrl.isEmpty
                ? const Icon(
                    Icons.person,
                    color: Colors.white,
                    size: 32,
                  )
                : null,
          ),

          AppSpacing.w16,

          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [

                Text(
                  name,
                  style: AppTextStyles.heading3,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                ),

                AppSpacing.h4,

                Text(
                  "@$username",
                  style: AppTextStyles.bodySmall,
                ),

                AppSpacing.h8,

                Text(
                  "$followers Followers",
                  style: AppTextStyles.caption,
                ),
              ],
            ),
          ),

          SizedBox(
            width: 110,
            child: PrimaryButton(
              text: isFollowing ? "Following" : "Follow",
              onPressed: onFollow,
              height: 42,
            ),
          ),
        ],
      ),
    );
  }
}