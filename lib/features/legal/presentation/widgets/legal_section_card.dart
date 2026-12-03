import 'package:flutter/material.dart';
import 'package:jobook_web/core/constants/app_colors.dart';
import 'package:jobook_web/core/constants/app_constants.dart';
import 'package:jobook_web/core/constants/app_radius.dart';
import 'package:jobook_web/core/constants/app_sizes.dart';
import 'package:jobook_web/core/constants/app_spacing.dart';
import 'package:jobook_web/core/constants/app_text_styles.dart';
import 'package:jobook_web/features/legal/domain/entities/legal_section_entity.dart';

/// Card rendering an individual section and bullet points of a legal document.
class LegalSectionCard extends StatelessWidget {
  const LegalSectionCard({required this.section, super.key});

  final LegalSectionEntity section;

  @override
  Widget build(BuildContext context) {
    final isCompact =
        MediaQuery.sizeOf(context).width < AppConstants.mobileBreakpoint;

    return Container(
      width: double.infinity,
      padding: EdgeInsets.all(isCompact ? AppSpacing.md : AppSpacing.lg),
      decoration: BoxDecoration(
        color: AppColors.surfaceWhite,
        borderRadius: AppRadius.sectionBorderRadius,
        border: Border.all(
          color: AppColors.borderSubtle,
          width: AppSizes.borderWidth,
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(section.title, style: AppTextStyles.sectionTitle),
          if (section.description.isNotEmpty) ...[
            const SizedBox(height: AppSpacing.sm),
            Text(section.description, style: AppTextStyles.bodyMedium),
          ],
          if (section.points.isNotEmpty) ...[
            const SizedBox(height: AppSpacing.md),
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: section.points
                  .map(
                    (point) => Padding(
                      padding: const EdgeInsets.only(bottom: AppSpacing.sm),
                      child: Row(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Container(
                            width: AppSizes.bulletSize,
                            height: AppSizes.bulletSize,
                            margin: const EdgeInsets.only(
                              top: AppSizes.bulletTopOffset,
                              right: AppSpacing.sm,
                            ),
                            decoration: const BoxDecoration(
                              color: AppColors.brandBlueLight,
                              shape: BoxShape.circle,
                            ),
                          ),
                          Expanded(
                            child: Text(point, style: AppTextStyles.bodyMedium),
                          ),
                        ],
                      ),
                    ),
                  )
                  .toList(growable: false),
            ),
          ],
        ],
      ),
    );
  }
}
