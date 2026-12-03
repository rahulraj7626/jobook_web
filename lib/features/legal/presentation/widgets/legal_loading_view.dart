import 'package:flutter/material.dart';
import 'package:jobook_web/core/constants/app_colors.dart';
import 'package:jobook_web/core/constants/app_spacing.dart';
import 'package:jobook_web/core/constants/app_strings.dart';
import 'package:jobook_web/core/constants/app_text_styles.dart';

/// Loading indicator shown while a legal document JSON is being parsed.
class LegalLoadingView extends StatelessWidget {
  const LegalLoadingView({super.key});

  @override
  Widget build(BuildContext context) {
    return const Center(
      child: Padding(
        padding: EdgeInsets.symmetric(vertical: AppSpacing.xxxl),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            CircularProgressIndicator(color: AppColors.brandBlueMid),
            SizedBox(height: AppSpacing.md),
            Text(
              AppStrings.loadingLegalDocument,
              style: AppTextStyles.bodyMedium,
            ),
          ],
        ),
      ),
    );
  }
}
