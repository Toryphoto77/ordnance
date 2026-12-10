import 'dart:io';

import 'package:drift/drift.dart';
import 'package:drift/native.dart';
import 'package:sqlite3_flutter_libs/sqlite3_flutter_libs.dart';

import 'tables.dart';

part 'app_database.g.dart';

@DriftDatabase(
  tables: [
    SourceDocuments,
    ProvenanceLinks,
    CatalogGuns,
    Cartridges,
    Bullets,
    Powders,
    Primers,
    Cases,
    TestBarrels,
    LoadSeries,
    LoadPoints,
    UserRecipes,
    RecipeRevisions,
    ValidationFlags,
    AppMeta,
    Firearms,
    FirearmAccessories,
    MaintenanceRecords,
    AmmunitionLots,
    RangeSessions,
    RangeGroups,
  ],
)
class AppDatabase extends _$AppDatabase {
  AppDatabase(super.e);

  @override
  int get schemaVersion => 2;

  @override
  MigrationStrategy get migration => MigrationStrategy(
        onCreate: (m) async {
          await m.createAll();
        },
        onUpgrade: (m, from, to) async {
          if (from < 2) {
            await m.addColumn(userRecipes, userRecipes.referenceSeriesId);
            await m.createTable(firearms);
            await m.createTable(firearmAccessories);
            await m.createTable(maintenanceRecords);
            await m.createTable(ammunitionLots);
            await m.createTable(rangeSessions);
            await m.createTable(rangeGroups);
          }
        },
        beforeOpen: (details) async {
          await customStatement('PRAGMA foreign_keys = ON');
        },
      );

  Stream<int> watchCatalogGunCount() => catalogGuns.count().watchSingle();

  Stream<int> watchSourceCount() => sourceDocuments.count().watchSingle();

  Future<String?> metaValue(String key) async {
    final row = await (select(appMeta)..where((t) => t.key.equals(key)))
        .getSingleOrNull();
    return row?.value;
  }

  Future<void> setMetaValue(String key, String value) {
    return into(appMeta).insertOnConflictUpdate(
      AppMetaCompanion.insert(key: key, value: value),
    );
  }

  Stream<List<Firearm>> watchFirearms() => customSelect(
        'SELECT * FROM firearms ORDER BY manufacturer, model',
        readsFrom: {firearms, rangeSessions},
      ).watch().asyncMap(
            (rows) => Future.wait(rows.map((row) => firearms.mapFromRow(row))),
          );

  Stream<List<AmmunitionLot>> watchAmmunitionLots() => customSelect(
        'SELECT * FROM ammunition_lots ORDER BY cartridge, manufacturer',
        readsFrom: {ammunitionLots, rangeSessions},
      ).watch().asyncMap(
            (rows) => Future.wait(rows.map((row) => ammunitionLots.mapFromRow(row))),
          );

  Stream<List<RangeSession>> watchRangeSessions() => (select(rangeSessions)
        ..orderBy([(t) => OrderingTerm(expression: t.occurredAt, mode: OrderingMode.desc)]))
      .watch();

  Stream<List<UserRecipe>> watchUserRecipes() => (select(userRecipes)
        ..orderBy([(t) => OrderingTerm(expression: t.name)]))
      .watch();

  Future<Firearm?> firearmById(String id) =>
      (select(firearms)..where((t) => t.id.equals(id))).getSingleOrNull();

  Future<RangeSession?> rangeSessionById(String id) =>
      (select(rangeSessions)..where((t) => t.id.equals(id))).getSingleOrNull();

  Future<UserRecipe?> recipeById(String id) =>
      (select(userRecipes)..where((t) => t.id.equals(id))).getSingleOrNull();

  Future<int> lifetimeRounds(String firearmId) async {
    final firearm = await firearmById(firearmId);
    if (firearm == null) return 0;
    final sessions = await (select(rangeSessions)
          ..where((t) => t.firearmId.equals(firearmId)))
        .get();
    return firearm.baseRoundCount +
        sessions.fold<int>(0, (total, session) => total + session.rounds);
  }

  Future<int> ammunitionRemaining(String lotId) async {
    final lot = await (select(ammunitionLots)..where((t) => t.id.equals(lotId)))
        .getSingleOrNull();
    if (lot == null) return 0;
    final sessions = await (select(rangeSessions)
          ..where((t) => t.ammunitionLotId.equals(lotId)))
        .get();
    return lot.quantity -
        sessions.fold<int>(0, (total, session) => total + session.rounds);
  }

  Future<List<AmmunitionLot>> compatibleAmmunition(String chambering) =>
      (select(ammunitionLots)
            ..where((t) => t.cartridge.equals(chambering))
            ..orderBy([(t) => OrderingTerm(expression: t.manufacturer)]))
          .get();

  Future<List<UserRecipe>> compatibleRecipes(String chambering) =>
      (select(userRecipes)
            ..where((t) => t.cartridge.equals(chambering))
            ..orderBy([(t) => OrderingTerm(expression: t.name)]))
          .get();

  Future<void> deleteFirearm(String id) => transaction(() async {
        await (delete(firearms)..where((t) => t.id.equals(id))).go();
      });

  Future<void> deleteRangeSession(String id) => transaction(() async {
        await (delete(rangeSessions)..where((t) => t.id.equals(id))).go();
      });
}

AppDatabase openAppDatabase(File file) {
  return AppDatabase(
    LazyDatabase(() async {
      await applyWorkaroundToOpenSqlite3OnOldAndroidVersions();
      return NativeDatabase.createInBackground(file);
    }),
  );
}
