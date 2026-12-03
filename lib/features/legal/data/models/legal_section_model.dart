import 'package:json_annotation/json_annotation.dart';
import 'package:jobook_web/features/legal/domain/entities/legal_section_entity.dart';

part 'legal_section_model.g.dart';

/// Data transfer model representing a legal document section from JSON.
@JsonSerializable()
class LegalSectionModel {
  const LegalSectionModel({
    required this.id,
    required this.title,
    required this.description,
    this.points = const <String>[],
  });

  factory LegalSectionModel.fromJson(Map<String, dynamic> json) =>
      _$LegalSectionModelFromJson(json);

  final String id;
  final String title;
  final String description;
  final List<String> points;

  Map<String, dynamic> toJson() => _$LegalSectionModelToJson(this);

  LegalSectionEntity toEntity() {
    return LegalSectionEntity(
      id: id,
      title: title,
      description: description,
      points: List<String>.unmodifiable(points),
    );
  }
}
