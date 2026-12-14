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

/// Main centered landing card displaying the Jobook banner logo, Coming Soon
/// notice, and navigation options for Why Jobook, Privacy Policy, and Terms.
class HomeHeroCard extends StatelessWidget {
  const HomeHeroCard({
    required this.onWhyJobookTap,
    required this.onPrivacyTap,
    required this.onTermsTap,
    super.key,
  });

  final VoidCallback onWhyJobookTap;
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
          HomeActionButton(
            icon: AppIcons.whyJobook,
            title: AppStrings.whyJobookTitle,
            subtitle: AppStrings.whyJobookSubtitle,
            onTap: onWhyJobookTap,
          ),
          const SizedBox(height: AppSpacing.md),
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
