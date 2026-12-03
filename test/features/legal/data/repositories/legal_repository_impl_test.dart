import 'package:flutter_test/flutter_test.dart';
import 'package:jobook_web/features/legal/data/datasources/legal_local_data_source.dart';
import 'package:jobook_web/features/legal/data/models/legal_document_model.dart';
import 'package:jobook_web/features/legal/data/models/legal_section_model.dart';
import 'package:jobook_web/features/legal/data/repositories/legal_repository_impl.dart';
import 'package:jobook_web/features/legal/domain/entities/legal_document_entity.dart';
import 'package:jobook_web/features/legal/domain/entities/legal_document_type.dart';
import 'package:jobook_web/features/legal/domain/entities/legal_section_entity.dart';
import 'package:mocktail/mocktail.dart';

class _MockLegalLocalDataSource extends Mock implements LegalLocalDataSource {}

void main() {
  late _MockLegalLocalDataSource mockDataSource;
  late LegalRepositoryImpl repository;

  setUp(() {
    mockDataSource = _MockLegalLocalDataSource();
    repository = LegalRepositoryImpl(mockDataSource);
  });

  test('maps LegalDocumentModel to LegalDocumentEntity', () async {
    const model = LegalDocumentModel(
      document: 'Privacy Policy',
      version: '1.0',
      lastUpdated: '2026-12-02',
      supportEmail: 'jobook.support@gmail.com',
      sections: [
        LegalSectionModel(
          id: 'intro',
          title: '1. Introduction',
          description: 'Welcome',
          points: ['Point A'],
        ),
      ],
    );

    when(() => mockDataSource.getDocument(LegalDocumentType.privacyPolicy))
        .thenAnswer((_) async => model);

    final entity = await repository.getDocument(
      LegalDocumentType.privacyPolicy,
    );

    expect(
      entity,
      const LegalDocumentEntity(
        document: 'Privacy Policy',
        version: '1.0',
        lastUpdated: '2026-12-02',
        supportEmail: 'jobook.support@gmail.com',
        sections: [
          LegalSectionEntity(
            id: 'intro',
            title: '1. Introduction',
            description: 'Welcome',
            points: ['Point A'],
          ),
        ],
      ),
    );
    verify(() => mockDataSource.getDocument(LegalDocumentType.privacyPolicy))
        .called(1);
  });
}
