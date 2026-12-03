import 'package:equatable/equatable.dart';
import 'package:jobook_web/features/legal/domain/entities/legal_document_entity.dart';
import 'package:jobook_web/features/legal/domain/entities/legal_document_type.dart';

/// Lifecycle states for loading a legal document.
enum LegalStatus { initial, loading, loaded, empty, error }

/// Immutable presentation state managed by [LegalBloc].
class LegalState extends Equatable {
  const LegalState({
    this.status = LegalStatus.initial,
    this.documentType,
    this.document,
    this.errorMessage,
  });

  final LegalStatus status;
  final LegalDocumentType? documentType;
  final LegalDocumentEntity? document;
  final String? errorMessage;

  LegalState copyWith({
    LegalStatus? status,
    LegalDocumentType? documentType,
    LegalDocumentEntity? document,
    String? errorMessage,
    bool clearDocument = false,
    bool clearError = false,
  }) {
    return LegalState(
      status: status ?? this.status,
      documentType: documentType ?? this.documentType,
      document: clearDocument ? null : (document ?? this.document),
      errorMessage: clearError ? null : (errorMessage ?? this.errorMessage),
    );
  }

  @override
  List<Object?> get props => [status, documentType, document, errorMessage];
}
