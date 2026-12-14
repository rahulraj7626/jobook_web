import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:jobook_web/app.dart';
import 'package:jobook_web/core/constants/app_strings.dart';
import 'package:jobook_web/core/constants/route_constants.dart';
import 'package:jobook_web/core/di/injection.dart';
import 'package:jobook_web/core/router/app_router.dart';

void main() {
  setUp(() async {
    rootBundle.clear();
    await getIt.reset();
    configureDependencies();
  });

  tearDown(() async {
    rootBundle.clear();
    await getIt.reset();
  });

  testWidgets(
    'renders banner-only home page and navigates to /why-jobook, /privacy, and /terms on desktop',
    (tester) async {
      tester.view.physicalSize = const Size(1280, 900);
      tester.view.devicePixelRatio = 1.0;
      addTearDown(tester.view.resetPhysicalSize);

      await tester.pumpWidget(const JobookApp());
      await tester.pumpAndSettle();

      // Home page shows banner logo only (no app icon)
      expect(find.bySemanticsLabel(AppStrings.jobookLogoAlt), findsOneWidget);
      expect(find.bySemanticsLabel(AppStrings.jobookIconAlt), findsNothing);

      expect(find.text(AppStrings.comingSoonBadge), findsOneWidget);
      expect(find.text(AppStrings.comingSoonHeadline), findsOneWidget);
      expect(find.text(AppStrings.whyJobookTitle), findsOneWidget);
      expect(find.text(AppStrings.privacyPolicyLabel), findsOneWidget);
      expect(find.text(AppStrings.termsAndConditionsLabel), findsOneWidget);
      expect(find.text(AppStrings.contactSupport), findsOneWidget);

      // Navigate to Why Jobook
      await tester.ensureVisible(find.text(AppStrings.whyJobookTitle));
      await tester.pumpAndSettle();
      await tester.tap(find.text(AppStrings.whyJobookTitle));
      await tester.pumpAndSettle();

      final router = getIt<AppRouter>();
      expect(router.currentPath, RouteConstants.whyJobookPath);
      expect(find.text('Where Skills Meet Opportunity'), findsOneWidget);
      expect(find.text(AppStrings.ourVisionTitle), findsOneWidget);
      expect(find.text(AppStrings.ourMissionTitle), findsOneWidget);
      expect(find.text('1. Quick and Simple Service'), findsOneWidget);

      // Return to Home
      await tester.tap(find.text(AppStrings.backToHome));
      await tester.pumpAndSettle();
      expect(router.currentPath, RouteConstants.homePath);

      // Navigate to Privacy Policy
      await tester.ensureVisible(find.text(AppStrings.privacyPolicyLabel));
      await tester.pumpAndSettle();
      await tester.tap(find.text(AppStrings.privacyPolicyLabel));
      await tester.pumpAndSettle();

      expect(router.currentPath, RouteConstants.privacyPath);
      expect(find.text('1. Introduction'), findsOneWidget);
      expect(
        find.textContaining('Razorpay and Google Play Billing'),
        findsOneWidget,
      );

      // Return to Home
      await tester.tap(find.text(AppStrings.backToHome));
      await tester.pumpAndSettle();
      expect(router.currentPath, RouteConstants.homePath);

      // Navigate to Terms and Conditions
      await tester.tap(find.text(AppStrings.termsAndConditionsLabel));
      await tester.pumpAndSettle();
      expect(router.currentPath, RouteConstants.termsPath);
      expect(find.text('1. Acceptance of Terms'), findsOneWidget);
      expect(find.text('16. Contact Us & Support'), findsOneWidget);
    },
  );

  testWidgets(
    'renders home and Why Jobook cleanly on mobile viewport without overflow',
    (tester) async {
      tester.view.physicalSize = const Size(375, 667);
      tester.view.devicePixelRatio = 1.0;
      addTearDown(tester.view.resetPhysicalSize);

      await tester.pumpWidget(const JobookApp());
      await tester.pumpAndSettle();

      expect(find.bySemanticsLabel(AppStrings.jobookLogoAlt), findsOneWidget);
      expect(find.bySemanticsLabel(AppStrings.jobookIconAlt), findsNothing);
      expect(find.text(AppStrings.comingSoonBadge), findsOneWidget);
      expect(find.text(AppStrings.whyJobookTitle), findsOneWidget);
      expect(find.text(AppStrings.privacyPolicyLabel), findsOneWidget);
      expect(find.text(AppStrings.termsAndConditionsLabel), findsOneWidget);

      await tester.ensureVisible(find.text(AppStrings.whyJobookTitle));
      await tester.pumpAndSettle();
      await tester.tap(find.text(AppStrings.whyJobookTitle));
      await tester.pumpAndSettle();
      expect(find.text(AppStrings.ourVisionTitle), findsOneWidget);
      expect(find.text(AppStrings.ourMissionTitle), findsOneWidget);
      expect(find.text('1. Quick and Simple Service'), findsOneWidget);
      expect(tester.takeException(), isNull);
    },
  );

  testWidgets(
    'supports direct deep linking for /why-jobook, /privacy, /terms, and fallback',
    (tester) async {
      tester.view.physicalSize = const Size(1280, 900);
      tester.view.devicePixelRatio = 1.0;
      addTearDown(tester.view.resetPhysicalSize);

      await tester.pumpWidget(const JobookApp());
      await tester.pumpAndSettle();

      final router = getIt<AppRouter>();

      await router.navigatePath(RouteConstants.whyJobookLegacyPath);
      await tester.pumpAndSettle();
      expect(router.currentPath, RouteConstants.whyJobookPath);
      expect(find.text(AppStrings.ourVisionTitle), findsOneWidget);

      await router.navigatePath(RouteConstants.privacyPath);
      await tester.pumpAndSettle();
      expect(router.currentPath, RouteConstants.privacyPath);
      expect(find.text('Privacy Policy'), findsWidgets);

      await router.navigatePath(RouteConstants.termsPath);
      await tester.pumpAndSettle();
      expect(router.currentPath, RouteConstants.termsPath);
      expect(find.text('Terms and Conditions'), findsWidgets);

      await router.navigatePath('/unknown-route');
      await tester.pumpAndSettle();
      expect(router.currentPath, RouteConstants.homePath);
      expect(find.text(AppStrings.comingSoonBadge), findsOneWidget);
    },
  );
}
