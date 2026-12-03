import 'package:bloc_test/bloc_test.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:jobook_web/core/constants/app_strings.dart';
import 'package:jobook_web/core/error/app_exception.dart';
import 'package:jobook_web/features/legal/domain/entities/legal_document_entity.dart';
import 'package:jobook_web/features/legal/domain/entities/legal_document_type.dart';
import 'package:jobook_web/features/legal/domain/entities/legal_section_entity.dart';
import 'package:jobook_web/features/legal/domain/usecases/get_legal_document_usecase.dart';
import 'package:jobook_web/features/legal/presentation/bloc/legal_bloc.dart';
import 'package:jobook_web/features/legal/presentation/bloc/legal_event.dart';
import 'package:jobook_web/features/legal/presentation/bloc/legal_state.dart';
import 'package:mocktail/mocktail.dart';

class _MockGetLegalDocumentUseCase extends Mock
    implements GetLegalDocumentUseCase {}

void main() {
  late _MockGetLegalDocumentUseCase mockUseCase;

  const sampleDocument = LegalDocumentEntity(
    document: 'Privacy Policy',
    version: '1.0',
    lastUpdated: '2026-12-02',
    supportEmail: 'jobook.support@gmail.com',
    sections: [
      LegalSectionEntity(
        id: 'intro',
        title: '1. Introduction',
        description: 'Welcome to Jobook.',
        points: [],
      ),
    ],
  );

  const emptyDocument = LegalDocumentEntity(
    document: 'Privacy Policy',
    version: '1.0',
    lastUpdated: '2026-12-02',
    supportEmail: 'jobook.support@gmail.com',
    sections: [],
  );

  setUp(() {
    mockUseCase = _MockGetLegalDocumentUseCase();
  });

  group('LegalBloc', () {
    blocTest<LegalBloc, LegalState>(
      'emits [loading, loaded] when document contains sections',
      build: () {
        when(() => mockUseCase(LegalDocumentType.privacyPolicy))
            .thenAnswer((_) async => sampleDocument);
        return LegalBloc(mockUseCase);
      },
      act: (bloc) => bloc.add(
        const LegalDocumentRequested(LegalDocumentType.privacyPolicy),
      ),
      expect: () => [
        const LegalState(
          status: LegalStatus.loading,
          documentType: LegalDocumentType.privacyPolicy,
        ),
        const LegalState(
          status: LegalStatus.loaded,
          documentType: LegalDocumentType.privacyPolicy,
          document: sampleDocument,
        ),
      ],
    );

    blocTest<LegalBloc, LegalState>(
      'emits [loading, empty] when document has no sections',
      build: () {
        when(() => mockUseCase(LegalDocumentType.termsAndConditions))
            .thenAnswer((_) async => emptyDocument);
        return LegalBloc(mockUseCase);
      },
      act: (bloc) => bloc.add(
        const LegalDocumentRequested(LegalDocumentType.termsAndConditions),
      ),
      expect: () => [
        const LegalState(
          status: LegalStatus.loading,
          documentType: LegalDocumentType.termsAndConditions,
        ),
        const LegalState(
          status: LegalStatus.empty,
          documentType: LegalDocumentType.termsAndConditions,
          document: emptyDocument,
        ),
      ],
    );

    blocTest<LegalBloc, LegalState>(
      'emits [loading, error] when use case throws AppException',
      build: () {
        when(() => mockUseCase(LegalDocumentType.privacyPolicy))
            .thenThrow(const AppException('Failed to read JSON'));
        return LegalBloc(mockUseCase);
      },
      act: (bloc) => bloc.add(
        const LegalDocumentRequested(LegalDocumentType.privacyPolicy),
      ),
      expect: () => [
        const LegalState(
          status: LegalStatus.loading,
          documentType: LegalDocumentType.privacyPolicy,
        ),
        const LegalState(
          status: LegalStatus.error,
          documentType: LegalDocumentType.privacyPolicy,
          errorMessage: 'Failed to read JSON',
        ),
      ],
    );

    blocTest<LegalBloc, LegalState>(
      'emits [loading, error] with default message on unexpected exception',
      build: () {
        when(() => mockUseCase(LegalDocumentType.privacyPolicy))
            .thenThrow(Exception('boom'));
        return LegalBloc(mockUseCase);
      },
      act: (bloc) => bloc.add(
        const LegalDocumentRequested(LegalDocumentType.privacyPolicy),
      ),
      expect: () => [
        const LegalState(
          status: LegalStatus.loading,
          documentType: LegalDocumentType.privacyPolicy,
        ),
        const LegalState(
          status: LegalStatus.error,
          documentType: LegalDocumentType.privacyPolicy,
          errorMessage: AppStrings.errorLoadingLegalDocument,
        ),
      ],
    );
  });
}
