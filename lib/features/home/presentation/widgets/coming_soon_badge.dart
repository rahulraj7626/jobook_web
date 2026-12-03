import 'package:flutter/material.dart';
import 'package:jobook_web/core/constants/app_colors.dart';
import 'package:jobook_web/core/constants/app_icons.dart';
import 'package:jobook_web/core/constants/app_radius.dart';
import 'package:jobook_web/core/constants/app_sizes.dart';
import 'package:jobook_web/core/constants/app_spacing.dart';
import 'package:jobook_web/core/constants/app_strings.dart';
import 'package:jobook_web/core/constants/app_text_styles.dart';

/// Pill badge communicating the upcoming launch status on the home page.
class ComingSoonBadge extends StatelessWidget {
  const ComingSoonBadge({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(
        horizontal: AppSpacing.md,
        vertical: AppSpacing.xs,
      ),
      decoration: BoxDecoration(
        color: AppColors.badgeBackground,
        borderRadius: AppRadius.badgeBorderRadius,
        border: Border.all(
          color: AppColors.accentOrange.withValues(alpha: 0.35),
          width: AppSizes.borderWidth,
        ),
      ),
      child: const Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(
            AppIcons.rocketLaunch,
            size: AppSizes.iconXs,
            color: AppColors.accentCoral,
          ),
          SizedBox(width: AppSpacing.xs),
          Text(AppStrings.comingSoonBadge, style: AppTextStyles.badgeText),
        ],
      ),
    );
  }
}
