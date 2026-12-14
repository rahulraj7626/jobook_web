import 'package:flutter/material.dart';
import 'package:jobook_web/core/constants/app_colors.dart';
import 'package:jobook_web/core/constants/app_constants.dart';
import 'package:jobook_web/core/constants/app_icons.dart';
import 'package:jobook_web/core/constants/app_radius.dart';
import 'package:jobook_web/core/constants/app_sizes.dart';
import 'package:jobook_web/core/constants/app_spacing.dart';
import 'package:jobook_web/core/constants/app_strings.dart';
import 'package:jobook_web/core/constants/app_text_styles.dart';

/// Displays "Our Vision" and "Our Mission" cards for the Why Jobook document.
class LegalVisionMissionSection extends StatelessWidget {
  const LegalVisionMissionSection({this.vision, this.mission, super.key});

  final String? vision;
  final String? mission;

  @override
  Widget build(BuildContext context) {
    final hasVision = vision != null && vision!.isNotEmpty;
    final hasMission = mission != null && mission!.isNotEmpty;
    if (!hasVision && !hasMission) {
      return const SizedBox.shrink();
    }

    final isCompact =
        MediaQuery.sizeOf(context).width < AppConstants.mobileBreakpoint;

    if (isCompact || !(hasVision && hasMission)) {
      return Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          if (hasVision)
            _StatementCard(
              icon: AppIcons.vision,
              title: AppStrings.ourVisionTitle,
              body: vision!,
              accentColor: AppColors.brandBlueMid,
              iconBackground: AppColors.surfaceTint,
            ),
          if (hasVision && hasMission) const SizedBox(height: AppSpacing.md),
          if (hasMission)
            _StatementCard(
              icon: AppIcons.mission,
              title: AppStrings.ourMissionTitle,
              body: mission!,
              accentColor: AppColors.accentCoral,
              iconBackground: AppColors.badgeBackground,
            ),
        ],
      );
    }

    return IntrinsicHeight(
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Expanded(
            child: _StatementCard(
              icon: AppIcons.vision,
              title: AppStrings.ourVisionTitle,
              body: vision!,
              accentColor: AppColors.brandBlueMid,
              iconBackground: AppColors.surfaceTint,
            ),
          ),
          const SizedBox(width: AppSpacing.md),
          Expanded(
            child: _StatementCard(
              icon: AppIcons.mission,
              title: AppStrings.ourMissionTitle,
              body: mission!,
              accentColor: AppColors.accentCoral,
              iconBackground: AppColors.badgeBackground,
            ),
          ),
        ],
      ),
    );
  }
}

class _StatementCard extends StatelessWidget {
  const _StatementCard({
    required this.icon,
    required this.title,
    required this.body,
    required this.accentColor,
    required this.iconBackground,
  });

  final IconData icon;
  final String title;
  final String body;
  final Color accentColor;
  final Color iconBackground;

  @override
  Widget build(BuildContext context) {
    final isCompact =
        MediaQuery.sizeOf(context).width < AppConstants.mobileBreakpoint;

    return Container(
      padding: EdgeInsets.all(isCompact ? AppSpacing.md : AppSpacing.lg),
      decoration: BoxDecoration(
        color: AppColors.surfaceWhite,
        borderRadius: AppRadius.sectionBorderRadius,
        border: Border.all(
          color: AppColors.borderAccent,
          width: AppSizes.borderWidth,
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Container(
                width: AppSizes.iconLg,
                height: AppSizes.iconLg,
                decoration: BoxDecoration(
                  color: iconBackground,
                  borderRadius: AppRadius.buttonBorderRadius,
                ),
                child: Icon(icon, size: AppSizes.iconMd, color: accentColor),
              ),
              const SizedBox(width: AppSpacing.sm),
              Expanded(child: Text(title, style: AppTextStyles.sectionTitle)),
            ],
          ),
          const SizedBox(height: AppSpacing.sm),
          Text(body, style: AppTextStyles.bodyMedium),
        ],
      ),
    );
  }
}
