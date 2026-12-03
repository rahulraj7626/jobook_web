import 'package:equatable/equatable.dart';
import 'package:jobook_web/features/legal/domain/entities/legal_section_entity.dart';

/// Domain entity representing a complete legal document.
class LegalDocumentEntity extends Equatable {
  const LegalDocumentEntity({
    required this.document,
    required this.version,
    required this.lastUpdated,
    required this.supportEmail,
    required this.sections,
  });

  final String document;
  final String version;
  final String lastUpdated;
  final String supportEmail;
  final List<LegalSectionEntity> sections;

  bool get isEmpty => sections.isEmpty;

  @override
  List<Object?> get props => [
    document,
    version,
    lastUpdated,
    supportEmail,
    sections,
  ];
}
