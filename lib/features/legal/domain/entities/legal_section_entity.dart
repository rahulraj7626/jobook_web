import 'package:equatable/equatable.dart';

/// Domain entity representing a single section of a legal document.
class LegalSectionEntity extends Equatable {
  const LegalSectionEntity({
    required this.id,
    required this.title,
    required this.description,
    required this.points,
  });

  final String id;
  final String title;
  final String description;
  final List<String> points;

  @override
  List<Object?> get props => [id, title, description, points];
}
