import 'dart:convert';

import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:jobook_web/core/constants/app_assets.dart';
import 'package:jobook_web/core/error/app_exception.dart';
import 'package:jobook_web/features/legal/data/datasources/legal_local_data_source.dart';
import 'package:jobook_web/features/legal/domain/entities/legal_document_type.dart';

class _FakeAssetBundle extends CachingAssetBundle {
  _FakeAssetBundle(this._entries);

  final Map<String, String> _entries;

  @override
  Future<ByteData> load(String key) async {
    final value = _entries[key];
    if (value == null) {
      throw StateError('Missing asset: $key');
    }
    final bytes = Uint8List.fromList(utf8.encode(value));
    return ByteData.sublistView(bytes);
  }
}

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  group('LegalLocalDataSourceImpl', () {
    test('parses real privacy policy JSON asset cleanly', () async {
      final dataSource = LegalLocalDataSourceImpl(rootBundle);

      final model = await dataSource.getDocument(
        LegalDocumentType.privacyPolicy,
      );

      expect(model.document, 'Privacy Policy');
      expect(model.version, '1.0');
      expect(model.lastUpdated, '2026-12-02');
      expect(model.supportEmail, 'jobook.support@gmail.com');
      expect(model.sections.length, 9);
      final infoSection = model.sections[1];
      expect(
        infoSection.points.any(
          (point) => point.contains('Razorpay and Google Play Billing'),
        ),
        isTrue,
      );
      expect(
        infoSection.points.any((point) => point.contains('[Insert')),
        isFalse,
      );
    });

    test('parses real terms and conditions JSON asset cleanly', () async {
      final dataSource = LegalLocalDataSourceImpl(rootBundle);

      final model = await dataSource.getDocument(
        LegalDocumentType.termsAndConditions,
      );

      expect(model.document, 'Terms and Conditions');
      expect(model.version, '1.0');
      expect(model.sections.length, 16);
      expect(model.sections.first.id, 'acceptance_of_terms');
      expect(model.sections.last.id, 'contact_us_and_support');
    });

    test('parses real why jobook JSON asset cleanly', () async {
      final dataSource = LegalLocalDataSourceImpl(rootBundle);

      final model = await dataSource.getDocument(LegalDocumentType.whyJobook);

      expect(model.document, 'Why Jobook?');
      expect(model.caption, 'Where Skills Meet Opportunity');
      expect(model.vision, isNotEmpty);
      expect(model.mission, isNotEmpty);
      expect(model.version, isNull);
      expect(model.lastUpdated, isNull);
      expect(model.supportEmail, isNull);
      expect(model.sections.length, 10);
      expect(model.sections.first.id, 'quick_and_simple_service');
      expect(model.sections.last.id, 'proudly_made_in_india');
    });

    test('throws AppException when asset JSON is invalid', () async {
      final bundle = _FakeAssetBundle({AppAssets.privacyPolicyJson: '[]'});
      final dataSource = LegalLocalDataSourceImpl(bundle);

      expect(
        () => dataSource.getDocument(LegalDocumentType.privacyPolicy),
        throwsA(isA<AppException>()),
      );
    });

    test('throws AppException when asset is missing', () async {
      final bundle = _FakeAssetBundle({});
      final dataSource = LegalLocalDataSourceImpl(bundle);

      expect(
        () => dataSource.getDocument(LegalDocumentType.termsAndConditions),
        throwsA(isA<AppException>()),
      );
    });
  });
}
