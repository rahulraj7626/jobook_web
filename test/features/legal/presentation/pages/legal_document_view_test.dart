import 'package:bloc_test/bloc_test.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:jobook_web/core/constants/app_strings.dart';
import 'package:jobook_web/features/legal/domain/entities/legal_document_type.dart';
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
}
