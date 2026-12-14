import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:jobook_web/core/constants/app_colors.dart';
import 'package:jobook_web/core/constants/app_constants.dart';
import 'package:jobook_web/core/constants/app_icons.dart';
import 'package:jobook_web/core/constants/app_sizes.dart';
import 'package:jobook_web/core/constants/app_spacing.dart';
import 'package:jobook_web/core/constants/app_strings.dart';
import 'package:jobook_web/core/constants/app_text_styles.dart';
import 'package:jobook_web/core/router/app_router.gr.dart';
import 'package:url_launcher/url_launcher.dart';

/// Shared footer displaying copyright, support contact, and legal links.
class LegalFooter extends StatelessWidget {
  const LegalFooter({this.showLegalLinks = true, super.key});

  final bool showLegalLinks;

  Future<void> _launchSupportEmail() async {
    final uri = Uri(
      scheme: AppConstants.mailtoScheme,
      path: AppConstants.supportEmail,
    );
    await launchUrl(uri);
  }

  @override
  Widget build(BuildContext context) {
    const copyrightText =
        '${AppStrings.copyrightPrefix}${AppConstants.copyrightYear}${AppStrings.allRightsReserved}';

    return Padding(
      padding: const EdgeInsets.symmetric(vertical: AppSpacing.lg),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          if (showLegalLinks) ...[
            Wrap(
              alignment: WrapAlignment.center,
              spacing: AppSpacing.lg,
              runSpacing: AppSpacing.xs,
              children: [
                TextButton(
                  onPressed: () =>
                      context.router.navigate(const WhyJobookRoute()),
                  child: const Text(
                    AppStrings.whyJobookTitle,
                    style: AppTextStyles.linkText,
                  ),
                ),
                TextButton(
                  onPressed: () =>
                      context.router.navigate(const PrivacyPolicyRoute()),
                  child: const Text(
                    AppStrings.privacyPolicyLabel,
                    style: AppTextStyles.linkText,
                  ),
                ),
                TextButton(
                  onPressed: () =>
                      context.router.navigate(const TermsConditionsRoute()),
                  child: const Text(
                    AppStrings.termsAndConditionsLabel,
                    style: AppTextStyles.linkText,
                  ),
                ),
              ],
            ),
            const SizedBox(height: AppSpacing.xs),
          ],
          Wrap(
            alignment: WrapAlignment.center,
            crossAxisAlignment: WrapCrossAlignment.center,
            spacing: AppSpacing.md,
            runSpacing: AppSpacing.xxs,
            children: [
              const Text(copyrightText, style: AppTextStyles.bodySmall),
              InkWell(
                onTap: _launchSupportEmail,
                borderRadius: BorderRadius.circular(AppSpacing.xs),
                child: const Padding(
                  padding: EdgeInsets.symmetric(
                    horizontal: AppSpacing.xs,
                    vertical: AppSpacing.xxs,
                  ),
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Icon(
                        AppIcons.email,
                        size: AppSizes.iconXs,
                        color: AppColors.brandBlueMid,
                      ),
                      SizedBox(width: AppSpacing.xs),
                      Flexible(
                        child: Text(
                          AppStrings.contactSupport,
                          style: AppTextStyles.linkText,
                          overflow: TextOverflow.ellipsis,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
