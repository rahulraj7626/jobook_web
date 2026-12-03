import 'package:flutter/material.dart';
import 'package:jobook_web/core/constants/app_colors.dart';
import 'package:jobook_web/core/constants/app_constants.dart';
import 'package:jobook_web/core/constants/app_icons.dart';
import 'package:jobook_web/core/constants/app_radius.dart';
import 'package:jobook_web/core/constants/app_sizes.dart';
import 'package:jobook_web/core/constants/app_spacing.dart';
import 'package:jobook_web/core/constants/app_strings.dart';
import 'package:jobook_web/core/constants/app_text_styles.dart';
import 'package:jobook_web/features/legal/domain/entities/legal_document_entity.dart';
import 'package:url_launcher/url_launcher.dart';

/// Header card summarizing legal document title, version, last updated date,
/// and support contact email.
class LegalDocumentHeader extends StatelessWidget {
  const LegalDocumentHeader({required this.document, super.key});

  final LegalDocumentEntity document;

  Future<void> _launchEmail(String email) async {
    final uri = Uri(scheme: AppConstants.mailtoScheme, path: email);
    await launchUrl(uri);
  }

  @override
  Widget build(BuildContext context) {
    final isCompact =
        MediaQuery.sizeOf(context).width < AppConstants.mobileBreakpoint;

    return Container(
      width: double.infinity,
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
            blurRadius: AppSpacing.lg,
            offset: Offset(0, AppSpacing.xs),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            document.document,
            style: isCompact
                ? AppTextStyles.displayTitleMobile
                : AppTextStyles.pageTitle,
          ),
          const SizedBox(height: AppSpacing.md),
          Wrap(
            spacing: AppSpacing.sm,
            runSpacing: AppSpacing.sm,
            children: [
              _MetaChip(
                icon: AppIcons.verified,
                label: '${AppStrings.versionPrefix}${document.version}',
              ),
              _MetaChip(
                icon: AppIcons.schedule,
                label: '${AppStrings.lastUpdatedPrefix}${document.lastUpdated}',
              ),
              InkWell(
                onTap: () => _launchEmail(document.supportEmail),
                borderRadius: AppRadius.badgeBorderRadius,
                child: _MetaChip(
                  icon: AppIcons.email,
                  label: '${AppStrings.supportLabel}${document.supportEmail}',
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class _MetaChip extends StatelessWidget {
  const _MetaChip({required this.icon, required this.label});

  final IconData icon;
  final String label;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(
        horizontal: AppSpacing.sm,
        vertical: AppSpacing.xs,
      ),
      decoration: BoxDecoration(
        color: AppColors.surfaceTint,
        borderRadius: AppRadius.badgeBorderRadius,
        border: Border.all(
          color: AppColors.borderAccent,
          width: AppSizes.borderWidth,
        ),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(icon, size: AppSizes.iconXs, color: AppColors.brandBlueMid),
          const SizedBox(width: AppSpacing.xs),
          Flexible(
            child: Text(
              label,
              style: AppTextStyles.metaChipText,
              overflow: TextOverflow.ellipsis,
            ),
          ),
        ],
      ),
    );
  }
}
