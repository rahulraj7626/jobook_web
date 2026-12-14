import 'dart:convert';

import 'package:flutter/services.dart';
import 'package:jobook_web/core/constants/app_assets.dart';
import 'package:jobook_web/core/constants/app_strings.dart';
import 'package:jobook_web/core/error/app_exception.dart';
import 'package:jobook_web/features/legal/data/models/legal_document_model.dart';
import 'package:jobook_web/features/legal/domain/entities/legal_document_type.dart';

/// Data source contract for loading legal documents from local bundle assets.
abstract interface class LegalLocalDataSource {
  Future<LegalDocumentModel> getDocument(LegalDocumentType type);
}

/// Asset-backed implementation of [LegalLocalDataSource].
class LegalLocalDataSourceImpl implements LegalLocalDataSource {
  const LegalLocalDataSourceImpl(this._assetBundle);

  final AssetBundle _assetBundle;

  static const Map<LegalDocumentType, String> _assetPaths = {
    LegalDocumentType.privacyPolicy: AppAssets.privacyPolicyJson,
    LegalDocumentType.termsAndConditions: AppAssets.termsAndConditionsJson,
    LegalDocumentType.whyJobook: AppAssets.whyJobookJson,
  };

  @override
  Future<LegalDocumentModel> getDocument(LegalDocumentType type) async {
    final assetPath = _assetPaths[type];
    if (assetPath == null) {
      throw const AppException(AppStrings.errorLoadingLegalDocument);
    }

    try {
      final rawJson = await _assetBundle.loadString(assetPath);
      final decoded = jsonDecode(rawJson);
      if (decoded is! Map<String, dynamic>) {
        throw const AppException(AppStrings.errorLoadingLegalDocument);
      }
      return LegalDocumentModel.fromJson(decoded);
    } on AppException {
      rethrow;
    } catch (error) {
      throw AppException(AppStrings.errorLoadingLegalDocument, error);
    }
  }
}
