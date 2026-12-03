import 'package:equatable/equatable.dart';
import 'package:jobook_web/features/legal/domain/entities/legal_document_type.dart';

/// Base class for events dispatched to [LegalBloc].
sealed class LegalEvent extends Equatable {
  const LegalEvent();

  @override
  List<Object?> get props => [];
}

/// Event requesting a specific legal document to be loaded.
final class LegalDocumentRequested extends LegalEvent {
  const LegalDocumentRequested(this.type);

  final LegalDocumentType type;

  @override
  List<Object?> get props => [type];
}
