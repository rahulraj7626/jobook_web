import 'package:jobook_web/features/legal/domain/entities/legal_document_entity.dart';
import 'package:jobook_web/features/legal/domain/entities/legal_document_type.dart';
import 'package:jobook_web/features/legal/domain/repositories/legal_repository.dart';

/// Use case that retrieves a legal document by [LegalDocumentType].
class GetLegalDocumentUseCase {
  const GetLegalDocumentUseCase(this._repository);

  final LegalRepository _repository;

  Future<LegalDocumentEntity> call(LegalDocumentType type) {
    return _repository.getDocument(type);
  }
}
