import 'package:flutter/material.dart';
import 'package:jobook_web/core/constants/app_colors.dart';
import 'package:jobook_web/core/constants/app_icons.dart';
import 'package:jobook_web/core/constants/app_radius.dart';
import 'package:jobook_web/core/constants/app_sizes.dart';
import 'package:jobook_web/core/constants/app_spacing.dart';
import 'package:jobook_web/core/constants/app_text_styles.dart';

/// Interactive option card used on the home page for legal document routes.
class HomeActionButton extends StatelessWidget {
  const HomeActionButton({
    required this.icon,
    required this.title,
    required this.subtitle,
    required this.onTap,
    super.key,
  });

  final IconData icon;
  final String title;
  final String subtitle;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return Material(
      color: AppColors.surfaceWhite,
      borderRadius: AppRadius.sectionBorderRadius,
      child: InkWell(
        onTap: onTap,
        borderRadius: AppRadius.sectionBorderRadius,
        hoverColor: AppColors.surfaceTint,
        splashColor: AppColors.surfaceTint,
        child: Container(
          padding: const EdgeInsets.all(AppSpacing.md),
          decoration: BoxDecoration(
            borderRadius: AppRadius.sectionBorderRadius,
            border: Border.all(
              color: AppColors.borderSubtle,
              width: AppSizes.borderWidth,
            ),
          ),
          child: Row(
            children: [
              Container(
                width: AppSizes.iconLg,
                height: AppSizes.iconLg,
                decoration: BoxDecoration(
                  color: AppColors.surfaceTint,
                  borderRadius: AppRadius.buttonBorderRadius,
                ),
                child: Icon(
                  icon,
                  size: AppSizes.iconMd,
                  color: AppColors.brandBlueMid,
                ),
              ),
              const SizedBox(width: AppSpacing.md),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Text(title, style: AppTextStyles.buttonTitle),
                    const SizedBox(height: AppSpacing.xxs),
                    Text(subtitle, style: AppTextStyles.buttonSubtitle),
                  ],
                ),
              ),
              const SizedBox(width: AppSpacing.sm),
              const Icon(
                AppIcons.arrowForward,
                size: AppSizes.iconSm,
                color: AppColors.brandBlueMid,
              ),
            ],
          ),
        ),
      ),
    );
  }
}
