import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:jobook_web/core/constants/app_colors.dart';
import 'package:jobook_web/core/constants/app_constants.dart';
import 'package:jobook_web/core/constants/app_sizes.dart';
import 'package:jobook_web/core/constants/app_spacing.dart';
import 'package:jobook_web/core/constants/route_constants.dart';
import 'package:jobook_web/core/router/app_router.gr.dart';
import 'package:jobook_web/core/widgets/legal_footer.dart';
import 'package:jobook_web/core/widgets/responsive_container.dart';
import 'package:jobook_web/features/home/presentation/widgets/home_hero_card.dart';

/// Landing home page displaying the Jobook logo, Coming Soon banner,
/// and links to Privacy Policy and Terms & Conditions.
@RoutePage()
class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Title(
      title: RouteConstants.homePageTitle,
      color: AppColors.brandBlueMid,
      child: Scaffold(
        body: Stack(
          children: [
            const _HomeBackgroundDecor(),
            LayoutBuilder(
              builder: (context, constraints) {
                return SingleChildScrollView(
                  child: ConstrainedBox(
                    constraints: BoxConstraints(
                      minHeight: constraints.maxHeight,
                    ),
                    child: Center(
                      child: ResponsiveContainer(
                        maxWidth: AppConstants.maxHomeCardWidth,
                        child: Column(
                          mainAxisSize: MainAxisSize.min,
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            const SizedBox(height: AppSpacing.lg),
                            HomeHeroCard(
                              onWhyJobookTap: () => context.router.navigate(
                                const WhyJobookRoute(),
                              ),
                              onPrivacyTap: () => context.router.navigate(
                                const PrivacyPolicyRoute(),
                              ),
                              onTermsTap: () => context.router.navigate(
                                const TermsConditionsRoute(),
                              ),
                            ),
                            const LegalFooter(showLegalLinks: false),
                          ],
                        ),
                      ),
                    ),
                  ),
                );
              },
            ),
          ],
        ),
      ),
    );
  }
}

class _HomeBackgroundDecor extends StatelessWidget {
  const _HomeBackgroundDecor();

  @override
  Widget build(BuildContext context) {
    return Positioned.fill(
      child: IgnorePointer(
        child: Stack(
          children: [
            Positioned(
              top: -AppSpacing.xxxl * 2,
              left: -AppSpacing.xxxl * 2,
              child: Container(
                width: AppSizes.decorativeOrbLarge,
                height: AppSizes.decorativeOrbLarge,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  gradient: RadialGradient(
                    colors: [
                      AppColors.brandBlueLight.withValues(alpha: 0.14),
                      AppColors.brandBlueLight.withValues(alpha: 0.0),
                    ],
                  ),
                ),
              ),
            ),
            Positioned(
              bottom: -AppSpacing.xxxl * 2,
              right: -AppSpacing.xxxl,
              child: Container(
                width: AppSizes.decorativeOrbSmall,
                height: AppSizes.decorativeOrbSmall,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  gradient: RadialGradient(
                    colors: [
                      AppColors.accentOrange.withValues(alpha: 0.12),
                      AppColors.accentOrange.withValues(alpha: 0.0),
                    ],
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
