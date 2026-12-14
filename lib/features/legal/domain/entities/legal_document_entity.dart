import 'package:equatable/equatable.dart';
import 'package:jobook_web/features/legal/domain/entities/legal_section_entity.dart';

/// Domain entity representing a structured Jobook document
/// (Privacy Policy, Terms & Conditions, or Why Jobook?).
class LegalDocumentEntity extends Equatable {
  const LegalDocumentEntity({
    required this.document,
    required this.sections,
    this.caption,
    this.vision,
    this.mission,
    this.version,
    this.lastUpdated,
    this.supportEmail,
  });

  final String document;
  final String? caption;
  final String? vision;
  final String? mission;
  final String? version;
  final String? lastUpdated;
  final String? supportEmail;
  final List<LegalSectionEntity> sections;

  bool get isEmpty =>
      sections.isEmpty &&
      (vision?.trim().isEmpty ?? true) &&
      (mission?.trim().isEmpty ?? true);

  @override
  List<Object?> get props => [
    document,
    caption,
    vision,
    mission,
    version,
    lastUpdated,
    supportEmail,
    sections,
  ];
}
