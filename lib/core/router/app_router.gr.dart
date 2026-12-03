// dart format width=80
// GENERATED CODE - DO NOT MODIFY BY HAND

// **************************************************************************
// AutoRouterGenerator
// **************************************************************************

// ignore_for_file: type=lint
// coverage:ignore-file

// ignore_for_file: no_leading_underscores_for_library_prefixes

import 'package:auto_route/auto_route.dart' as _i4;
import 'package:jobook_web/features/home/presentation/pages/home_page.dart'
    as _i1;
import 'package:jobook_web/features/legal/presentation/pages/privacy_policy_page.dart'
    as _i2;
import 'package:jobook_web/features/legal/presentation/pages/terms_conditions_page.dart'
    as _i3;

/// generated route for
/// [_i1.HomePage]
class HomeRoute extends _i4.PageRouteInfo<void> {
  const HomeRoute({List<_i4.PageRouteInfo>? children})
    : super(HomeRoute.name, initialChildren: children);

  static const String name = 'HomeRoute';

  static _i4.PageInfo page = _i4.PageInfo(
    name,
    builder: (data) {
      return const _i1.HomePage();
    },
  );
}

/// generated route for
/// [_i2.PrivacyPolicyPage]
class PrivacyPolicyRoute extends _i4.PageRouteInfo<void> {
  const PrivacyPolicyRoute({List<_i4.PageRouteInfo>? children})
    : super(PrivacyPolicyRoute.name, initialChildren: children);

  static const String name = 'PrivacyPolicyRoute';

  static _i4.PageInfo page = _i4.PageInfo(
    name,
    builder: (data) {
      return const _i2.PrivacyPolicyPage();
    },
  );
}

/// generated route for
/// [_i3.TermsConditionsPage]
class TermsConditionsRoute extends _i4.PageRouteInfo<void> {
  const TermsConditionsRoute({List<_i4.PageRouteInfo>? children})
    : super(TermsConditionsRoute.name, initialChildren: children);

  static const String name = 'TermsConditionsRoute';

  static _i4.PageInfo page = _i4.PageInfo(
    name,
    builder: (data) {
      return const _i3.TermsConditionsPage();
    },
  );
}
