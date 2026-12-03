import 'package:jobook_web/features/legal/data/datasources/legal_local_data_source.dart';
import 'package:jobook_web/features/legal/domain/entities/legal_document_entity.dart';
import 'package:jobook_web/features/legal/domain/entities/legal_document_type.dart';
import 'package:jobook_web/features/legal/domain/repositories/legal_repository.dart';

/// Data-layer repository implementation converting models to domain entities.
class LegalRepositoryImpl implements LegalRepository {
  const LegalRepositoryImpl(this._localDataSource);

  final LegalLocalDataSource _localDataSource;

  @override
  Future<LegalDocumentEntity> getDocument(LegalDocumentType type) async {
    final model = await _localDataSource.getDocument(type);
    return model.toEntity();
  }
}
