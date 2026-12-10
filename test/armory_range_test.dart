import 'package:drift/drift.dart' show DatabaseConnection, Value;
import 'package:drift/native.dart';
import 'package:firearms_catalog/src/core/db/app_database.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  late AppDatabase db;

  setUp(() {
    db = AppDatabase(DatabaseConnection(NativeDatabase.memory(), closeStreamsSynchronously: true));
  });

  tearDown(() => db.close());

  test('lifetime rounds and ammunition remaining are derived from sessions', () async {
    await _firearm(db, 'gun', base: 100);
    await _lot(db, 'lot', quantity: 200);
    await _session(db, 'one', rounds: 25);
    await _session(db, 'two', rounds: 15);

    expect(await db.lifetimeRounds('gun'), 140);
    expect(await db.ammunitionRemaining('lot'), 160);

    await db.deleteRangeSession('one');
    expect(await db.lifetimeRounds('gun'), 115);
    expect(await db.ammunitionRemaining('lot'), 185);
  });

  test('firearm deletion cascades records but retains ammunition and recipes', () async {
    await _firearm(db, 'gun');
    await _lot(db, 'lot');
    await _recipe(db, 'recipe');
    await _session(db, 'session', recipeId: 'recipe');
    await db.into(db.rangeGroups).insert(RangeGroupsCompanion.insert(id: 'group', sessionId: 'session', groupIndex: 1, shots: 5));
    await db.into(db.firearmAccessories).insert(FirearmAccessoriesCompanion.insert(id: 'accessory', firearmId: 'gun', name: 'Optic', category: 'Optic'));
    await db.into(db.maintenanceRecords).insert(MaintenanceRecordsCompanion.insert(id: 'maintenance', firearmId: 'gun', performedAt: DateTime.utc(2026), kind: 'Cleaning'));

    await db.deleteFirearm('gun');

    expect(await db.select(db.firearms).get(), isEmpty);
    expect(await db.select(db.firearmAccessories).get(), isEmpty);
    expect(await db.select(db.maintenanceRecords).get(), isEmpty);
    expect(await db.select(db.rangeSessions).get(), isEmpty);
    expect(await db.select(db.rangeGroups).get(), isEmpty);
    expect(await db.select(db.ammunitionLots).get(), hasLength(1));
    expect(await db.select(db.userRecipes).get(), hasLength(1));
  });

  test('range options match exact cartridge text only', () async {
    await _lot(db, 'exact', cartridge: '9x19 mm');
    await _lot(db, 'different', cartridge: '9×19 mm');
    await _recipe(db, 'recipe-exact', cartridge: '9x19 mm');
    await _recipe(db, 'recipe-other', cartridge: '9mm');

    expect((await db.compatibleAmmunition('9x19 mm')).single.id, 'exact');
    expect((await db.compatibleRecipes('9x19 mm')).single.id, 'recipe-exact');
    expect(await db.compatibleAmmunition('9mm'), isEmpty);
  });
}

Future<void> _firearm(AppDatabase db, String id, {int base = 0}) =>
    db.into(db.firearms).insert(FirearmsCompanion.insert(
      id: id,
      manufacturer: 'Maker',
      model: 'Model',
      chambering: '9x19 mm',
      baseRoundCount: Value(base),
      createdAt: DateTime.utc(2026),
      updatedAt: DateTime.utc(2026),
    ));

Future<void> _lot(AppDatabase db, String id, {int quantity = 100, String cartridge = '9x19 mm'}) =>
    db.into(db.ammunitionLots).insert(AmmunitionLotsCompanion.insert(
      id: id,
      cartridge: cartridge,
      manufacturer: 'Ammo Co',
      product: 'Practice',
      quantity: quantity,
    ));

Future<void> _recipe(AppDatabase db, String id, {String cartridge = '9x19 mm'}) =>
    db.into(db.userRecipes).insert(UserRecipesCompanion.insert(
      id: id,
      name: id,
      cartridge: cartridge,
      chargeGr: 4,
      sourceType: 'Personal record',
      sourceNote: 'Verified notebook',
      status: 'active',
      disclaimerAckedAt: DateTime.utc(2026),
      createdAt: DateTime.utc(2026),
      updatedAt: DateTime.utc(2026),
    ));

Future<void> _session(AppDatabase db, String id, {int rounds = 10, String? recipeId}) =>
    db.into(db.rangeSessions).insert(RangeSessionsCompanion.insert(
      id: id,
      occurredAt: DateTime.utc(2026, 1, 1),
      firearmId: 'gun',
      ammunitionLotId: Value(recipeId == null ? 'lot' : null),
      userRecipeId: Value(recipeId),
      rounds: rounds,
      createdAt: DateTime.utc(2026),
      updatedAt: DateTime.utc(2026),
    ));
