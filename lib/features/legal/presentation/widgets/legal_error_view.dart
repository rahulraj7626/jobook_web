import 'package:flutter/material.dart';
import 'package:jobook_web/core/constants/app_colors.dart';
import 'package:jobook_web/core/constants/app_icons.dart';
import 'package:jobook_web/core/constants/app_radius.dart';
import 'package:jobook_web/core/constants/app_sizes.dart';
import 'package:jobook_web/core/constants/app_spacing.dart';
import 'package:jobook_web/core/constants/app_strings.dart';
import 'package:jobook_web/core/constants/app_text_styles.dart';

/// Error state displayed when loading a legal document fails.
class LegalErrorView extends StatelessWidget {
  const LegalErrorView({
    required this.message,
    required this.onRetry,
    required this.onBackToHome,
    super.key,
  });

  final String message;
  final VoidCallback onRetry;
  final VoidCallback onBackToHome;

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Padding(
        padding: const EdgeInsets.symmetric(vertical: AppSpacing.xxxl),
        child: Container(
          padding: const EdgeInsets.all(AppSpacing.xl),
          decoration: BoxDecoration(
            color: AppColors.errorSurface,
            borderRadius: AppRadius.sectionBorderRadius,
            border: Border.all(
              color: AppColors.errorRed.withValues(alpha: 0.25),
              width: AppSizes.borderWidth,
            ),
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              const Icon(
                AppIcons.errorOutline,
                size: AppSizes.iconLg,
                color: AppColors.errorRed,
              ),
              const SizedBox(height: AppSpacing.md),
              Text(
                message,
                textAlign: TextAlign.center,
                style: AppTextStyles.bodyLarge,
              ),
              const SizedBox(height: AppSpacing.lg),
              Wrap(
                spacing: AppSpacing.sm,
                runSpacing: AppSpacing.sm,
                alignment: WrapAlignment.center,
                children: [
                  FilledButton.icon(
                    onPressed: onRetry,
                    icon: const Icon(AppIcons.refresh, size: AppSizes.iconSm),
                    label: const Text(AppStrings.retry),
                  ),
                  OutlinedButton.icon(
                    onPressed: onBackToHome,
                    icon: const Icon(AppIcons.arrowBack, size: AppSizes.iconSm),
                    label: const Text(AppStrings.backToHome),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}
