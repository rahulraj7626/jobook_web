import 'package:auto_route/auto_route.dart';
import 'package:jobook_web/core/constants/app_constants.dart';
import 'package:jobook_web/core/constants/route_constants.dart';
import 'package:jobook_web/core/router/app_router.gr.dart';

/// Central declarative router configuration for Jobook Web.
@AutoRouterConfig(replaceInRouteName: 'Page,Route')
class AppRouter extends RootStackRouter {
  @override
  RouteType get defaultRouteType => RouteType.custom(
    transitionsBuilder: TransitionsBuilders.fadeIn,
    duration: const Duration(
      milliseconds: AppConstants.routeTransitionMilliseconds,
    ),
  );

  @override
  List<AutoRoute> get routes => [
    AutoRoute(
      page: HomeRoute.page,
      path: RouteConstants.homePath,
      initial: true,
    ),
    AutoRoute(page: WhyJobookRoute.page, path: RouteConstants.whyJobookPath),
    RedirectRoute(
      path: RouteConstants.whyJobookLegacyPath,
      redirectTo: RouteConstants.whyJobookPath,
    ),
    AutoRoute(page: PrivacyPolicyRoute.page, path: RouteConstants.privacyPath),
    AutoRoute(page: TermsConditionsRoute.page, path: RouteConstants.termsPath),
    RedirectRoute(
      path: RouteConstants.wildcardPath,
      redirectTo: RouteConstants.homePath,
    ),
  ];
}
