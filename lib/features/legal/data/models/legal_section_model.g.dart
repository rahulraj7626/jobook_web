// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'legal_section_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

LegalSectionModel _$LegalSectionModelFromJson(Map<String, dynamic> json) =>
    LegalSectionModel(
      id: json['id'] as String,
      title: json['title'] as String,
      description: json['description'] as String,
      points:
          (json['points'] as List<dynamic>?)
              ?.map((e) => e as String)
              .toList() ??
          const <String>[],
    );

Map<String, dynamic> _$LegalSectionModelToJson(LegalSectionModel instance) =>
    <String, dynamic>{
      'id': instance.id,
      'title': instance.title,
      'description': instance.description,
      'points': instance.points,
    };
