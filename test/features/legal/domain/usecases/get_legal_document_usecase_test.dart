import 'package:flutter_test/flutter_test.dart';
import 'package:jobook_web/features/legal/domain/entities/legal_document_entity.dart';
import 'package:jobook_web/features/legal/domain/entities/legal_document_type.dart';
import 'package:jobook_web/features/legal/domain/entities/legal_section_entity.dart';
import 'package:jobook_web/features/legal/domain/repositories/legal_repository.dart';
import 'package:jobook_web/features/legal/domain/usecases/get_legal_document_usecase.dart';
import 'package:mocktail/mocktail.dart';

class _MockLegalRepository extends Mock implements LegalRepository {}

void main() {
  late _MockLegalRepository mockRepository;
  late GetLegalDocumentUseCase useCase;

  setUp(() {
    mockRepository = _MockLegalRepository();
    useCase = GetLegalDocumentUseCase(mockRepository);
  });

  test('delegates retrieval to LegalRepository', () async {
    const expected = LegalDocumentEntity(
      document: 'Terms and Conditions',
      version: '1.0',
      lastUpdated: '2026-12-02',
      supportEmail: 'jobook.support@gmail.com',
      sections: [
        LegalSectionEntity(
          id: 'terms',
          title: '1. Acceptance',
          description: 'Description',
          points: [],
        ),
      ],
    );

    when(() => mockRepository.getDocument(LegalDocumentType.termsAndConditions))
        .thenAnswer((_) async => expected);

    final actual = await useCase(LegalDocumentType.termsAndConditions);

    expect(actual, expected);
    verify(
      () => mockRepository.getDocument(LegalDocumentType.termsAndConditions),
    ).called(1);
  });
}
