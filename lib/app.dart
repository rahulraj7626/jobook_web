import 'package:flutter/material.dart';
import 'package:jobook_web/core/constants/app_strings.dart';
import 'package:jobook_web/core/di/injection.dart';
import 'package:jobook_web/core/router/app_router.dart';
import 'package:jobook_web/core/theme/app_theme.dart';

/// Root application widget wiring theme and AutoRoute configuration.
class JobookApp extends StatelessWidget {
  const JobookApp({super.key});

  @override
  Widget build(BuildContext context) {
    final appRouter = getIt<AppRouter>();

    return MaterialApp.router(
      title: AppStrings.appTitle,
      debugShowCheckedModeBanner: false,
      theme: AppTheme.lightTheme,
      routerConfig: appRouter.config(),
    );
  }
}
