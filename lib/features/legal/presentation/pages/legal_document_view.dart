import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:jobook_web/core/constants/app_spacing.dart';
import 'package:jobook_web/core/constants/app_strings.dart';
import 'package:jobook_web/core/router/app_router.gr.dart';
import 'package:jobook_web/core/widgets/brand_logo_header.dart';
import 'package:jobook_web/core/widgets/legal_footer.dart';
import 'package:jobook_web/core/widgets/responsive_container.dart';
import 'package:jobook_web/features/legal/domain/entities/legal_document_type.dart';
import 'package:jobook_web/features/legal/presentation/bloc/legal_bloc.dart';
import 'package:jobook_web/features/legal/presentation/bloc/legal_event.dart';
import 'package:jobook_web/features/legal/presentation/bloc/legal_state.dart';
import 'package:jobook_web/features/legal/presentation/widgets/legal_document_header.dart';
import 'package:jobook_web/features/legal/presentation/widgets/legal_empty_view.dart';
import 'package:jobook_web/features/legal/presentation/widgets/legal_error_view.dart';
import 'package:jobook_web/features/legal/presentation/widgets/legal_loading_view.dart';
import 'package:jobook_web/features/legal/presentation/widgets/legal_section_card.dart';
import 'package:jobook_web/features/legal/presentation/widgets/legal_vision_mission_section.dart';

/// Shared page layout for displaying a document driven by [LegalBloc].
class LegalDocumentView extends StatelessWidget {
  const LegalDocumentView({required this.documentType, super.key});

  final LegalDocumentType documentType;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Column(
        children: [
          BrandLogoHeader(activeDocument: documentType),
          Expanded(
            child: SingleChildScrollView(
              child: ResponsiveContainer(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    const SizedBox(height: AppSpacing.xl),
                    BlocBuilder<LegalBloc, LegalState>(
                      buildWhen: (previous, current) => previous != current,
                      builder: (context, state) {
                        switch (state.status) {
                          case LegalStatus.initial:
                          case LegalStatus.loading:
                            return const LegalLoadingView();
                          case LegalStatus.empty:
                            return LegalEmptyView(
                              onBackToHome: () =>
                                  context.router.navigate(const HomeRoute()),
                            );
                          case LegalStatus.error:
                            return LegalErrorView(
                              message:
                                  state.errorMessage ??
                                  AppStrings.errorLoadingLegalDocument,
                              onRetry: () => context.read<LegalBloc>().add(
                                LegalDocumentRequested(documentType),
                              ),
                              onBackToHome: () =>
                                  context.router.navigate(const HomeRoute()),
                            );
                          case LegalStatus.loaded:
                            final document = state.document;
                            if (document == null) {
                              return LegalEmptyView(
                                onBackToHome: () =>
                                    context.router.navigate(const HomeRoute()),
                              );
                            }
                            final hasVisionOrMission =
                                (document.vision?.isNotEmpty ?? false) ||
                                (document.mission?.isNotEmpty ?? false);
                            return SelectionArea(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.stretch,
                                children: [
                                  LegalDocumentHeader(document: document),
                                  if (hasVisionOrMission) ...[
                                    const SizedBox(height: AppSpacing.lg),
                                    LegalVisionMissionSection(
                                      vision: document.vision,
                                      mission: document.mission,
                                    ),
                                  ],
                                  const SizedBox(height: AppSpacing.lg),
                                  for (final section in document.sections) ...[
                                    LegalSectionCard(section: section),
                                    const SizedBox(height: AppSpacing.md),
                                  ],
                                ],
                              ),
                            );
                        }
                      },
                    ),
                    const LegalFooter(showLegalLinks: true),
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
