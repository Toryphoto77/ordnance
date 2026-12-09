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
  ],
)
class AppDatabase extends _$AppDatabase {
  AppDatabase(super.e);

  @override
  int get schemaVersion => 1;

  @override
  MigrationStrategy get migration => MigrationStrategy(
        onCreate: (m) async {
          await m.createAll();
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
}

AppDatabase openAppDatabase(File file) {
  return AppDatabase(
    LazyDatabase(() async {
      await applyWorkaroundToOpenSqlite3OnOldAndroidVersions();
      return NativeDatabase.createInBackground(file);
    }),
  );
}
