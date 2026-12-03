import 'package:jobook_web/features/legal/domain/entities/legal_document_entity.dart';
import 'package:jobook_web/features/legal/domain/entities/legal_document_type.dart';

/// Repository contract for retrieving legal documents.
abstract interface class LegalRepository {
  Future<LegalDocumentEntity> getDocument(LegalDocumentType type);
}
