import 'package:bloc_test/bloc_test.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:jobook_web/core/constants/app_strings.dart';
import 'package:jobook_web/features/legal/domain/entities/legal_document_entity.dart';
import 'package:jobook_web/features/legal/domain/entities/legal_document_type.dart';
import 'package:jobook_web/features/legal/domain/entities/legal_section_entity.dart';
import 'package:jobook_web/features/legal/presentation/bloc/legal_bloc.dart';
import 'package:jobook_web/features/legal/presentation/bloc/legal_event.dart';
import 'package:jobook_web/features/legal/presentation/bloc/legal_state.dart';
import 'package:jobook_web/features/legal/presentation/pages/legal_document_view.dart';
import 'package:mocktail/mocktail.dart';

class _MockLegalBloc extends MockBloc<LegalEvent, LegalState>
    implements LegalBloc {}

void main() {
  late _MockLegalBloc mockBloc;

  setUpAll(() {
    registerFallbackValue(
      const LegalDocumentRequested(LegalDocumentType.privacyPolicy),
    );
  });

  setUp(() {
    mockBloc = _MockLegalBloc();
  });

  Widget buildTestable(LegalDocumentType type) {
    return MaterialApp(
      home: BlocProvider<LegalBloc>.value(
        value: mockBloc,
        child: LegalDocumentView(documentType: type),
      ),
    );
  }

  testWidgets('renders loading state', (tester) async {
    when(() => mockBloc.state).thenReturn(
      const LegalState(
        status: LegalStatus.loading,
        documentType: LegalDocumentType.privacyPolicy,
      ),
    );

    await tester.pumpWidget(buildTestable(LegalDocumentType.privacyPolicy));

    expect(find.byType(CircularProgressIndicator), findsOneWidget);
    expect(find.text(AppStrings.loadingLegalDocument), findsOneWidget);
  });

  testWidgets('renders empty state', (tester) async {
    when(() => mockBloc.state).thenReturn(
      const LegalState(
        status: LegalStatus.empty,
        documentType: LegalDocumentType.privacyPolicy,
      ),
    );

    await tester.pumpWidget(buildTestable(LegalDocumentType.privacyPolicy));

    expect(find.text(AppStrings.emptyLegalDocument), findsOneWidget);
  });

  testWidgets('renders error state and dispatches retry event', (tester) async {
    when(() => mockBloc.state).thenReturn(
      const LegalState(
        status: LegalStatus.error,
        documentType: LegalDocumentType.privacyPolicy,
        errorMessage: 'Custom failure',
      ),
    );

    await tester.pumpWidget(buildTestable(LegalDocumentType.privacyPolicy));

    expect(find.text('Custom failure'), findsOneWidget);
    await tester.tap(find.text(AppStrings.retry));
    verify(
      () => mockBloc.add(
        const LegalDocumentRequested(LegalDocumentType.privacyPolicy),
      ),
    ).called(1);
  });

  testWidgets(
    'renders Why Jobook header, vision, mission, and sections cleanly',
    (tester) async {
      const whyJobookDoc = LegalDocumentEntity(
        document: 'Why Jobook?',
        caption: 'Where Skills Meet Opportunity',
        vision: 'Empower every skilled worker.',
        mission: 'Connect skills with opportunity.',
        sections: [
          LegalSectionEntity(
            id: 'quick',
            title: '1. Quick and Simple Service',
            description: 'Fast search tools.',
            points: ['Direct search'],
          ),
        ],
      );

      when(() => mockBloc.state).thenReturn(
        const LegalState(
          status: LegalStatus.loaded,
          documentType: LegalDocumentType.whyJobook,
          document: whyJobookDoc,
        ),
      );

      await tester.pumpWidget(buildTestable(LegalDocumentType.whyJobook));

      expect(find.text('Why Jobook?'), findsWidgets);
      expect(find.text('Where Skills Meet Opportunity'), findsOneWidget);
      expect(find.text(AppStrings.ourVisionTitle), findsOneWidget);
      expect(find.text('Empower every skilled worker.'), findsOneWidget);
      expect(find.text(AppStrings.ourMissionTitle), findsOneWidget);
      expect(find.text('Connect skills with opportunity.'), findsOneWidget);
      expect(find.text('1. Quick and Simple Service'), findsOneWidget);
      expect(find.textContaining(AppStrings.versionPrefix), findsNothing);
    },
  );
}
