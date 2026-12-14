import 'package:auto_route/auto_route.dart';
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
import 'package:jobook_web/core/router/app_router.gr.dart';
import 'package:jobook_web/features/legal/domain/entities/legal_document_type.dart';

/// Top navigation bar displayed on secondary pages
/// (Why Jobook?, Privacy Policy, and Terms & Conditions).
class BrandLogoHeader extends StatelessWidget {
  const BrandLogoHeader({required this.activeDocument, super.key});

  final LegalDocumentType activeDocument;

  @override
  Widget build(BuildContext context) {
    final screenWidth = MediaQuery.sizeOf(context).width;
    final isCompact = screenWidth < AppConstants.mobileBreakpoint;
    final showInlineLinks = screenWidth >= AppConstants.tabletBreakpoint;

    final secondaryLinks = <(String, PageRouteInfo)>[
      if (activeDocument != LegalDocumentType.whyJobook)
        (AppStrings.whyJobookTitle, const WhyJobookRoute()),
      if (activeDocument != LegalDocumentType.privacyPolicy)
        (AppStrings.privacyPolicyLabel, const PrivacyPolicyRoute()),
      if (activeDocument != LegalDocumentType.termsAndConditions)
        (AppStrings.termsAndConditionsLabel, const TermsConditionsRoute()),
    ];

    return Container(
      width: double.infinity,
      decoration: const BoxDecoration(
        color: AppColors.surfaceWhite,
        border: Border(
          bottom: BorderSide(
            color: AppColors.borderSubtle,
            width: AppSizes.borderWidth,
          ),
        ),
      ),
      padding: EdgeInsets.symmetric(
        horizontal: isCompact ? AppSpacing.md : AppSpacing.xl,
        vertical: AppSpacing.sm,
      ),
      child: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(
            maxWidth: AppConstants.maxContentWidth,
          ),
          child: Row(
            children: [
              Expanded(
                child: Align(
                  alignment: Alignment.centerLeft,
                  child: InkWell(
                    borderRadius: AppRadius.buttonBorderRadius,
                    onTap: () => context.router.navigate(const HomeRoute()),
                    child: Padding(
                      padding: const EdgeInsets.symmetric(
                        horizontal: AppSpacing.xs,
                        vertical: AppSpacing.xxs,
                      ),
                      child: Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          ClipRRect(
                            borderRadius: BorderRadius.circular(AppRadius.xs),
                            child: Image.asset(
                              AppAssets.appIcon,
                              width: AppSizes.headerBrandIcon,
                              height: AppSizes.headerBrandIcon,
                              semanticLabel: AppStrings.jobookIconAlt,
                            ),
                          ),
                          const SizedBox(width: AppSpacing.sm),
                          Flexible(
                            child: Image.asset(
                              AppAssets.bannerLogoBlue,
                              width: AppSizes.headerBannerWidth,
                              fit: BoxFit.contain,
                              semanticLabel: AppStrings.jobookLogoAlt,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
              ),
              const SizedBox(width: AppSpacing.sm),
              if (showInlineLinks) ...[
                for (final entry in secondaryLinks) ...[
                  _HeaderSwitchLink(
                    label: entry.$1,
                    onTap: () => context.router.navigate(entry.$2),
                  ),
                  const SizedBox(width: AppSpacing.xs),
                ],
              ],
              OutlinedButton.icon(
                onPressed: () => context.router.navigate(const HomeRoute()),
                icon: const Icon(AppIcons.arrowBack, size: AppSizes.iconSm),
                label: const Text(AppStrings.backToHome),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _HeaderSwitchLink extends StatelessWidget {
  const _HeaderSwitchLink({required this.label, required this.onTap});

  final String label;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return TextButton(
      onPressed: onTap,
      style: TextButton.styleFrom(
        foregroundColor: AppColors.textSecondary,
        padding: const EdgeInsets.symmetric(
          horizontal: AppSpacing.md,
          vertical: AppSpacing.sm,
        ),
        shape: RoundedRectangleBorder(
          borderRadius: AppRadius.buttonBorderRadius,
        ),
      ),
      child: Text(label, style: AppTextStyles.linkText),
    );
  }
}
