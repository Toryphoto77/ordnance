import 'dart:convert';
import 'dart:io';

import 'package:drift/drift.dart' show DatabaseConnection;
import 'package:drift/native.dart';
import 'package:firearms_catalog/src/core/db/app_database.dart';
import 'package:firearms_catalog/src/core/db/seed_importer.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  late AppDatabase db;
  late SeedImporter importer;

  setUp(() {
    db = AppDatabase(
      DatabaseConnection(
        NativeDatabase.memory(),
        closeStreamsSynchronously: true,
      ),
    );
    importer = SeedImporter(db);
  });

  tearDown(() async {
    await db.close();
  });

  test('imports a sourced record and links its provenance', () async {
    final report = await importer.importJson(jsonEncode({
      'sources': [_source()],
      'catalog_guns': [_gun()],
    }));

    expect(report.sourcesAccepted, 1);
    expect(report.entitiesAccepted, 1);
    expect(report.rejections, isEmpty);
    expect(await db.select(db.catalogGuns).get(), hasLength(1));
    expect(await db.select(db.provenanceLinks).get(), hasLength(1));
  });

  test('rejects a record with no source', () async {
    final report = await importer.importJson(jsonEncode({
      'sources': [_source()],
      'catalog_guns': [
        {..._gun(), 'source_ids': <String>[]},
      ],
    }));

    expect(report.entitiesAccepted, 0);
    expect(report.rejections.single.reasons, contains('missing_source'));
    expect(await db.select(db.catalogGuns).get(), isEmpty);
  });

  test('rejects a record whose source does not resolve', () async {
    final report = await importer.importJson(jsonEncode({
      'sources': <Object>[],
      'catalog_guns': [
        {..._gun(), 'source_ids': ['missing-doc']},
      ],
    }));

    expect(report.entitiesAccepted, 0);
    expect(
      report.rejections.single.reasons,
      contains('unresolved_source:missing-doc'),
    );
  });

  test('rejects a prohibited licence and everything that depends on it',
      () async {
    final report = await importer.importJson(jsonEncode({
      'sources': [
        {..._source(), 'license_status': 'prohibited'},
      ],
      'catalog_guns': [_gun()],
    }));

    expect(report.sourcesAccepted, 0);
    expect(
      report.rejections.firstWhere((r) => r.entityType == 'source').reasons,
      contains('prohibited_license'),
    );
    expect(
      report.rejections.firstWhere((r) => r.entityType == 'catalog_gun').reasons,
      contains('unresolved_source:src-test'),
    );
  });

  test('rejects an invalid source URL and a blank accessed date', () async {
    final report = await importer.importJson(jsonEncode({
      'sources': [
        {
          ..._source(),
          'url': 'not-a-url',
          'accessed_at': '',
        },
      ],
    }));

    final reasons = report.rejections.single.reasons;
    expect(reasons, contains('invalid_url'));
    expect(reasons, contains('missing_accessed_at'));
  });

  test('load points inherit their series source and are stored verbatim',
      () async {
    final report = await importer.importJson(jsonEncode({
      'sources': [_source()],
      'load_series': [
        {
          'id': 'series-1',
          'cartridge': '9x19 mm',
          'source_id': 'src-test',
          'overall_length_in': 1.1,
        },
      ],
      'load_points': [
        {
          'id': 'point-start',
          'series_id': 'series-1',
          'point_kind': 'start',
          'charge_gr': 4.0,
        },
        {
          'id': 'point-max',
          'series_id': 'series-1',
          'point_kind': 'max',
          'charge_gr': 4.9,
          'velocity_fps': 1100,
          'pressure_psi': 33000,
        },
      ],
    }));

    expect(report.entitiesAccepted, 3);
    expect(report.rejections, isEmpty);
    expect(await db.select(db.loadPoints).get(), hasLength(2));
  });

  test('a load point without a real series is rejected', () async {
    final report = await importer.importJson(jsonEncode({
      'load_points': [
        {
          'id': 'point-start',
          'series_id': 'missing-series',
          'point_kind': 'start',
          'charge_gr': 4.0,
        },
      ],
    }));

    expect(report.entitiesAccepted, 0);
    expect(
      report.rejections.single.reasons,
      contains('unresolved_series:missing-series'),
    );
  });

  test('the bundled seed imports cleanly', () async {
    final raw = File('assets/data/catalog_seed.json').readAsStringSync();
    final report = await importer.importJson(raw);

    expect(report.rejections, isEmpty);
    expect(report.sourcesAccepted, 1);
    expect(report.entitiesAccepted, 1);
    final guns = await db.select(db.catalogGuns).get();
    expect(guns.single.model, '17 Gen5');
  });
}

Map<String, Object?> _source() => {
      'id': 'src-test',
      'publisher': 'Test Publisher',
      'title': 'Test technical data',
      'url': 'https://example.com/spec',
      'accessed_at': '2026-12-10',
      'license_status': 'link_only',
    };

Map<String, Object?> _gun() => {
      'id': 'gun-test',
      'manufacturer': 'Test Arms',
      'model': 'Model 1',
      'category': 'Pistol',
      'cartridge': '9x19 mm',
      'action': 'Semi-auto',
      'source_ids': ['src-test'],
    };
