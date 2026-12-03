import 'package:flutter/material.dart';
import 'package:jobook_web/core/constants/app_assets.dart';
import 'package:jobook_web/core/constants/app_colors.dart';
import 'package:jobook_web/core/constants/app_constants.dart';
import 'package:jobook_web/core/constants/app_icons.dart';
import 'package:jobook_web/core/constants/app_radius.dart';
import 'package:jobook_web/core/constants/app_sizes.dart';
import 'package:jobook_web/core/constants/app_spacing.dart';
import 'package:jobook_web/core/constants/app_strings.dart';
import 'package:jobook_web/core/constants/app_text_styles.dart';
import 'package:jobook_web/features/home/presentation/widgets/coming_soon_badge.dart';
import 'package:jobook_web/features/home/presentation/widgets/home_action_button.dart';

/// Main centered landing card displaying the Jobook logo, Coming Soon notice,
/// and navigation options to Privacy Policy and Terms & Conditions.
class HomeHeroCard extends StatelessWidget {
  const HomeHeroCard({
    required this.onPrivacyTap,
    required this.onTermsTap,
    super.key,
  });

  final VoidCallback onPrivacyTap;
  final VoidCallback onTermsTap;

  @override
  Widget build(BuildContext context) {
    final screenWidth = MediaQuery.sizeOf(context).width;
    final isCompact = screenWidth < AppConstants.mobileBreakpoint;

    return Container(
      padding: EdgeInsets.all(isCompact ? AppSpacing.lg : AppSpacing.xl),
      decoration: BoxDecoration(
        color: AppColors.surfaceWhite,
        borderRadius: AppRadius.cardBorderRadius,
        border: Border.all(
          color: AppColors.borderSubtle,
          width: AppSizes.borderWidth,
        ),
        boxShadow: const [
          BoxShadow(
            color: AppColors.shadowSoft,
            blurRadius: AppSpacing.xl,
            offset: Offset(0, AppSpacing.sm),
          ),
        ],
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Container(
            width: AppSizes.brandIconBadge,
            height: AppSizes.brandIconBadge,
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(AppRadius.lg),
              gradient: const LinearGradient(
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
                colors: [
                  AppColors.brandBlueLight,
                  AppColors.brandBlueMid,
                  AppColors.brandBlueDeep,
                ],
              ),
              boxShadow: const [
                BoxShadow(
                  color: AppColors.shadowBrand,
                  blurRadius: AppSpacing.lg,
                  offset: Offset(0, AppSpacing.xs),
                ),
              ],
            ),
            padding: const EdgeInsets.all(AppSpacing.sm),
            child: Image.asset(
              AppAssets.appIconNoBg,
              width: AppSizes.brandIconInner,
              height: AppSizes.brandIconInner,
              fit: BoxFit.contain,
              semanticLabel: AppStrings.jobookIconAlt,
            ),
          ),
          const SizedBox(height: AppSpacing.lg),
          Image.asset(
            AppAssets.bannerLogoBlue,
            width: isCompact
                ? AppSizes.bannerLogoWidthMobile
                : AppSizes.bannerLogoWidthDesktop,
            fit: BoxFit.contain,
            semanticLabel: AppStrings.jobookLogoAlt,
          ),
          const SizedBox(height: AppSpacing.xl),
          const ComingSoonBadge(),
          const SizedBox(height: AppSpacing.md),
          Text(
            AppStrings.comingSoonHeadline,
            textAlign: TextAlign.center,
            style: isCompact
                ? AppTextStyles.displayTitleMobile
                : AppTextStyles.displayTitle,
          ),
          const SizedBox(height: AppSpacing.sm),
          const Text(
            AppStrings.comingSoonSubheadline,
            textAlign: TextAlign.center,
            style: AppTextStyles.bodyLarge,
          ),
          const SizedBox(height: AppSpacing.xl),
          const Divider(),
          const SizedBox(height: AppSpacing.xl),
          if (isCompact)
            Column(
              children: [
                HomeActionButton(
                  icon: AppIcons.privacy,
                  title: AppStrings.privacyPolicyLabel,
                  subtitle: AppStrings.privacyPolicySubtitle,
                  onTap: onPrivacyTap,
                ),
                const SizedBox(height: AppSpacing.md),
                HomeActionButton(
                  icon: AppIcons.terms,
                  title: AppStrings.termsAndConditionsLabel,
                  subtitle: AppStrings.termsAndConditionsSubtitle,
                  onTap: onTermsTap,
                ),
              ],
            )
          else
            Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Expanded(
                  child: HomeActionButton(
                    icon: AppIcons.privacy,
                    title: AppStrings.privacyPolicyLabel,
                    subtitle: AppStrings.privacyPolicySubtitle,
                    onTap: onPrivacyTap,
                  ),
                ),
                const SizedBox(width: AppSpacing.md),
                Expanded(
                  child: HomeActionButton(
                    icon: AppIcons.terms,
                    title: AppStrings.termsAndConditionsLabel,
                    subtitle: AppStrings.termsAndConditionsSubtitle,
                    onTap: onTermsTap,
                  ),
                ),
              ],
            ),
        ],
      ),
    );
  }
}
