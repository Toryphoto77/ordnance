import 'dart:convert';

import 'package:drift/drift.dart' show DatabaseConnection;
import 'package:drift/native.dart';
import 'package:firearms_catalog/src/core/db/app_database.dart';
import 'package:firearms_catalog/src/features/reloading/recipe_safety.dart';
import 'package:firearms_catalog/src/features/reloading/recipe_service.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  late AppDatabase db;
  late RecipeService service;

  setUp(() async {
    db = AppDatabase(DatabaseConnection(NativeDatabase.memory(), closeStreamsSynchronously: true));
    service = RecipeService(db);
    await db.into(db.sourceDocuments).insert(SourceDocumentsCompanion.insert(
      id: 'source', publisher: 'Publisher', title: 'Manual', url: 'https://example.com',
      accessedAt: DateTime.utc(2026), licenseStatus: 'official_public',
    ));
    await db.into(db.loadSeries).insert(LoadSeriesCompanion.insert(id: 'series', cartridge: '9x19 mm', sourceId: 'source'));
    await db.into(db.loadPoints).insert(LoadPointsCompanion.insert(id: 'start', seriesId: 'series', pointKind: 'start', chargeGr: 4));
    await db.into(db.loadPoints).insert(LoadPointsCompanion.insert(id: 'max', seriesId: 'series', pointKind: 'max', chargeGr: 5));
  });

  tearDown(() => db.close());

  test('below exact START saves a warning validation flag', () async {
    final result = await service.saveRecipe(_recipe(3.9));
    expect(result.warning, contains('START'));
    final flags = await db.select(db.validationFlags).get();
    expect(flags.single.severity, 'warning');
    expect(flags.single.code, 'below_start');
    expect(flags.single.resolvedAt, isNull);
  });

  test('above exact MAX throws before any recipe or revision is persisted', () async {
    await expectLater(service.saveRecipe(_recipe(5.1)), throwsA(isA<RecipeValidationException>()));
    expect(await db.select(db.userRecipes).get(), isEmpty);
    expect(await db.select(db.recipeRevisions).get(), isEmpty);
    expect(await db.select(db.validationFlags).get(), isEmpty);
  });

  test('MAX remains authoritative even if another point has a larger charge', () async {
    await db.into(db.loadPoints).insert(LoadPointsCompanion.insert(id: 'other', seriesId: 'series', pointKind: 'ladder', chargeGr: 6));
    await expectLater(service.saveRecipe(_recipe(5.01)), throwsA(isA<RecipeValidationException>()));
  });

  test('every save appends an incremented immutable revision snapshot', () async {
    final recipe = _recipe(4.2);
    await service.saveRecipe(recipe, note: 'Initial');
    await service.saveRecipe(recipe.copyWith(name: 'Updated', chargeGr: 4.3), note: 'Adjusted record');

    final revisions = await db.select(db.recipeRevisions).get();
    expect(revisions.map((row) => row.revision), containsAll([1, 2]));
    final latest = revisions.singleWhere((row) => row.revision == 2);
    expect(jsonDecode(latest.snapshotJson)['name'], 'Updated');
    expect(latest.note, 'Adjusted record');
  });

  test('reference cartridge must match exactly and source is mandatory', () async {
    await expectLater(
      service.saveRecipe(_recipe(4.2, cartridge: '9mm')),
      throwsA(isA<RecipeValidationException>()),
    );
    await expectLater(
      service.saveRecipe(_recipe(4.2, sourceNote: '')),
      throwsA(isA<RecipeValidationException>()),
    );
  });
}

UserRecipe _recipe(double charge, {String cartridge = '9x19 mm', String sourceNote = 'Manual page 10'}) {
  final now = DateTime.utc(2026);
  return UserRecipe(
    id: 'recipe', name: 'Record', cartridge: cartridge, referenceSeriesId: 'series',
    chargeGr: charge, sourceType: 'Published manual', sourceNote: sourceNote,
    status: 'active', disclaimerAckedAt: now, createdAt: now, updatedAt: now,
  );
}
