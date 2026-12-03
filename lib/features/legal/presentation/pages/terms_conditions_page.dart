import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:jobook_web/core/constants/app_colors.dart';
import 'package:jobook_web/core/constants/route_constants.dart';
import 'package:jobook_web/core/di/injection.dart';
import 'package:jobook_web/features/legal/domain/entities/legal_document_type.dart';
import 'package:jobook_web/features/legal/presentation/bloc/legal_bloc.dart';
import 'package:jobook_web/features/legal/presentation/bloc/legal_event.dart';
import 'package:jobook_web/features/legal/presentation/pages/legal_document_view.dart';

/// Routed page for `/terms` displaying Jobook's Terms and Conditions.
@RoutePage()
class TermsConditionsPage extends StatelessWidget {
  const TermsConditionsPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Title(
      title: RouteConstants.termsPageTitle,
      color: AppColors.brandBlueMid,
      child: BlocProvider<LegalBloc>(
        create: (_) => getIt<LegalBloc>()
          ..add(
            const LegalDocumentRequested(LegalDocumentType.termsAndConditions),
          ),
        child: const LegalDocumentView(
          documentType: LegalDocumentType.termsAndConditions,
        ),
      ),
    );
  }
}
