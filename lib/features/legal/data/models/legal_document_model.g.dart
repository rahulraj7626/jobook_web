// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'legal_document_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

LegalDocumentModel _$LegalDocumentModelFromJson(Map<String, dynamic> json) =>
    LegalDocumentModel(
      document: json['document'] as String,
      caption: json['caption'] as String?,
      vision: json['vision'] as String?,
      mission: json['mission'] as String?,
      version: json['version'] as String?,
      lastUpdated: json['last_updated'] as String?,
      supportEmail: json['support_email'] as String?,
      sections:
          (json['sections'] as List<dynamic>?)
              ?.map(
                (e) => LegalSectionModel.fromJson(e as Map<String, dynamic>),
              )
              .toList() ??
          const <LegalSectionModel>[],
    );

Map<String, dynamic> _$LegalDocumentModelToJson(LegalDocumentModel instance) =>
    <String, dynamic>{
      'document': instance.document,
      'caption': instance.caption,
      'vision': instance.vision,
      'mission': instance.mission,
      'version': instance.version,
      'last_updated': instance.lastUpdated,
      'support_email': instance.supportEmail,
      'sections': instance.sections.map((e) => e.toJson()).toList(),
    };
