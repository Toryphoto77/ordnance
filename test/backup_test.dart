import 'dart:convert';

import 'package:drift/drift.dart' show DatabaseConnection, Value;
import 'package:drift/native.dart';
import 'package:firearms_catalog/src/core/db/app_database.dart';
import 'package:firearms_catalog/src/core/services/backup_service.dart';
import 'package:firearms_catalog/src/core/services/export_service.dart';
import 'package:firearms_catalog/src/features/reloading/recipe_service.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  late AppDatabase db;

  setUp(() async {
    db = AppDatabase(DatabaseConnection(NativeDatabase.memory(), closeStreamsSynchronously: true));
    await _seedGraph(db);
  });

  tearDown(() => db.close());

  test('backup identifies its format and includes every user/reference table', () async {
    final raw = await BackupService(db).exportJson();
    final root = jsonDecode(raw) as Map<String, dynamic>;
    expect(root['format'], 'ordnance-backup');
    expect(root['version'], 1);
    expect(root['tables'], hasLength(BackupService.tableOrder.length));
    expect(root['tables']['range_groups'], hasLength(1));
    expect(root['tables']['source_documents'], hasLength(1));
  });

  test('full restore replaces stale rows and recovers exact references', () async {
    final raw = await BackupService(db).exportJson();
    final target = AppDatabase(DatabaseConnection(NativeDatabase.memory(), closeStreamsSynchronously: true));
    addTearDown(target.close);
    await target.into(target.firearms).insert(_firearm('stale'));

    await BackupService(target).restoreJson(raw);

    expect((await target.select(target.firearms).get()).single.id, 'gun');
    expect((await target.select(target.userRecipes).get()).single.referenceSeriesId, 'series');
    expect((await target.select(target.rangeSessions).get()).single.ammunitionLotId, 'lot');
    expect((await target.select(target.rangeGroups).get()).single.sessionId, 'session');
    expect((await target.select(target.recipeRevisions).get()).single.revision, 1);
    expect(await target.metaValue('unit_system'), 'imperial');
  });

  test('invalid JSON leaves every existing row untouched', () async {
    await expectLater(BackupService(db).restoreJson('{bad json'), throwsA(isA<FormatException>()));
    expect(await db.select(db.firearms).get(), hasLength(1));
    expect(await db.select(db.rangeSessions).get(), hasLength(1));
  });

  test('an unresolved foreign key is rejected before replacement begins', () async {
    final root = jsonDecode(await BackupService(db).exportJson()) as Map<String, dynamic>;
    root['tables']['range_sessions'][0]['firearmId'] = 'missing';

    await expectLater(BackupService(db).restoreJson(jsonEncode(root)), throwsA(isA<FormatException>()));
    expect((await db.select(db.firearms).get()).single.id, 'gun');
    expect(await db.select(db.rangeGroups).get(), hasLength(1));
    expect(await db.select(db.userRecipes).get(), hasLength(1));
  });

  test('five CSV exports and a readable PDF summary are generated', () async {
    final service = ExportService(db);
    final csv = await service.allCsv();
    expect(csv.keys, containsAll(['firearms', 'ammunition', 'range_sessions', 'range_groups', 'recipes']));
    expect(csv['firearms'], contains('lifetime_rounds'));
    expect(csv['ammunition'], contains('remaining_rounds'));
    expect(csv['range_sessions'], contains('observed_moa_correction'));
    expect(csv['range_groups'], contains('size_mm'));
    expect(csv['recipes'], contains('reference_series_id'));

    final pdf = await service.buildPdfSummary();
    expect(pdf.length, greaterThan(1000));
    expect(String.fromCharCodes(pdf.take(4)), '%PDF');
  });
}

Future<void> _seedGraph(AppDatabase db) async {
  await db.into(db.sourceDocuments).insert(SourceDocumentsCompanion.insert(
    id: 'source', publisher: 'Publisher', title: 'Manual', url: 'https://example.com',
    accessedAt: DateTime.utc(2026), licenseStatus: 'official_public',
  ));
  await db.into(db.loadSeries).insert(LoadSeriesCompanion.insert(id: 'series', cartridge: '9x19 mm', sourceId: 'source'));
  await db.into(db.firearms).insert(_firearm('gun'));
  await db.into(db.firearmAccessories).insert(FirearmAccessoriesCompanion.insert(id: 'accessory', firearmId: 'gun', name: 'Optic', category: 'Optic'));
  await db.into(db.maintenanceRecords).insert(MaintenanceRecordsCompanion.insert(id: 'maintenance', firearmId: 'gun', performedAt: DateTime.utc(2026), kind: 'Cleaning'));
  await db.into(db.ammunitionLots).insert(AmmunitionLotsCompanion.insert(id: 'lot', cartridge: '9x19 mm', manufacturer: 'Ammo, Inc.', product: 'Practice', quantity: 100));
  final now = DateTime.utc(2026);
  await RecipeService(db).saveRecipe(UserRecipe(
    id: 'recipe', name: 'Personal record', cartridge: '9x19 mm', referenceSeriesId: 'series',
    chargeGr: 4, sourceType: 'Manual', sourceNote: 'Page 10', status: 'active',
    disclaimerAckedAt: now, createdAt: now, updatedAt: now,
  ));
  await db.into(db.rangeSessions).insert(RangeSessionsCompanion.insert(
    id: 'session', occurredAt: now, firearmId: 'gun', ammunitionLotId: const Value('lot'),
    rounds: 20, distanceM: const Value(25), createdAt: now, updatedAt: now,
  ));
  await db.into(db.rangeGroups).insert(RangeGroupsCompanion.insert(id: 'group', sessionId: 'session', groupIndex: 1, shots: 5, sizeMm: const Value(50.8)));
  await db.setMetaValue('unit_system', 'imperial');
}

FirearmsCompanion _firearm(String id) => FirearmsCompanion.insert(
  id: id, manufacturer: 'Maker', model: 'Model', chambering: '9x19 mm',
  createdAt: DateTime.utc(2026), updatedAt: DateTime.utc(2026),
);
