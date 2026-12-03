import 'package:json_annotation/json_annotation.dart';
import 'package:jobook_web/features/legal/data/models/legal_section_model.dart';
import 'package:jobook_web/features/legal/domain/entities/legal_document_entity.dart';

part 'legal_document_model.g.dart';

/// Data transfer model representing a legal document parsed from local JSON.
@JsonSerializable(explicitToJson: true)
class LegalDocumentModel {
  const LegalDocumentModel({
    required this.document,
    required this.version,
    required this.lastUpdated,
    required this.supportEmail,
    this.sections = const <LegalSectionModel>[],
  });

  factory LegalDocumentModel.fromJson(Map<String, dynamic> json) =>
      _$LegalDocumentModelFromJson(json);

  final String document;
  final String version;

  @JsonKey(name: 'last_updated')
  final String lastUpdated;

  @JsonKey(name: 'support_email')
  final String supportEmail;

  final List<LegalSectionModel> sections;

  Map<String, dynamic> toJson() => _$LegalDocumentModelToJson(this);

  LegalDocumentEntity toEntity() {
    return LegalDocumentEntity(
      document: document,
      version: version,
      lastUpdated: lastUpdated,
      supportEmail: supportEmail,
      sections: List.unmodifiable(
        sections.map((section) => section.toEntity()),
      ),
    );
  }
}
