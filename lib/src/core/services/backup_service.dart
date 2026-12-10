import 'dart:convert';

import 'package:firearms_catalog/src/core/db/app_database.dart';

class BackupService {
  const BackupService(this._db);

  final AppDatabase _db;

  static const format = 'ordnance-backup';
  static const version = 1;
  static const tableOrder = [
    'source_documents',
    'catalog_guns',
    'cartridges',
    'bullets',
    'powders',
    'primers',
    'cases',
    'test_barrels',
    'load_series',
    'load_points',
    'provenance_links',
    'firearms',
    'firearm_accessories',
    'maintenance_records',
    'ammunition_lots',
    'user_recipes',
    'range_sessions',
    'range_groups',
    'recipe_revisions',
    'validation_flags',
    'app_meta',
  ];

  Future<Map<String, Object?>> createBackup() async {
    final tables = <String, Object?>{};
    for (final table in tableOrder) {
      tables[table] = await _readTable(table);
    }
    return {'format': format, 'version': version, 'tables': tables};
  }

  Future<String> exportJson() async =>
      const JsonEncoder.withIndent('  ').convert(await createBackup());

  Future<void> restoreJson(String raw) async {
    final Object? decoded;
    try {
      decoded = jsonDecode(raw);
    } on Object catch (error) {
      throw FormatException('Invalid backup JSON: $error');
    }
    if (decoded is! Map) throw const FormatException('Backup root must be an object.');
    final root = Map<String, Object?>.from(decoded);
    if (root['format'] != format || root['version'] != version) {
      throw const FormatException('Unsupported backup format or version.');
    }
    if (root['tables'] is! Map) throw const FormatException('Backup tables are missing.');
    final tables = Map<String, Object?>.from(root['tables'] as Map);
    if (tables.keys.toSet().difference(tableOrder.toSet()).isNotEmpty ||
        tableOrder.toSet().difference(tables.keys.toSet()).isNotEmpty) {
      throw const FormatException('Backup must contain exactly all supported tables.');
    }

    final rows = <String, List<dynamic>>{};
    for (final table in tableOrder) {
      final list = tables[table];
      if (list is! List) throw FormatException('$table must be a list.');
      final parsed = <dynamic>[];
      for (var index = 0; index < list.length; index++) {
        final value = list[index];
        if (value is! Map) throw FormatException('$table[$index] must be an object.');
        try {
          parsed.add(_parseRow(table, Map<String, dynamic>.from(value)));
        } on Object catch (error) {
          throw FormatException('Invalid $table[$index]: $error');
        }
      }
      rows[table] = parsed;
    }
    _validate(rows);

    await _db.transaction(() async {
      for (final table in tableOrder.reversed) {
        await _deleteTable(table);
      }
      for (final table in tableOrder) {
        for (final row in rows[table]!) {
          await _insertRow(table, row);
        }
      }
    });
  }

  Future<List<Map<String, Object?>>> _readTable(String table) async {
    switch (table) {
      case 'source_documents': return (await _db.select(_db.sourceDocuments).get()).map((e) => e.toJson()).toList();
      case 'catalog_guns': return (await _db.select(_db.catalogGuns).get()).map((e) => e.toJson()).toList();
      case 'cartridges': return (await _db.select(_db.cartridges).get()).map((e) => e.toJson()).toList();
      case 'bullets': return (await _db.select(_db.bullets).get()).map((e) => e.toJson()).toList();
      case 'powders': return (await _db.select(_db.powders).get()).map((e) => e.toJson()).toList();
      case 'primers': return (await _db.select(_db.primers).get()).map((e) => e.toJson()).toList();
      case 'cases': return (await _db.select(_db.cases).get()).map((e) => e.toJson()).toList();
      case 'test_barrels': return (await _db.select(_db.testBarrels).get()).map((e) => e.toJson()).toList();
      case 'load_series': return (await _db.select(_db.loadSeries).get()).map((e) => e.toJson()).toList();
      case 'load_points': return (await _db.select(_db.loadPoints).get()).map((e) => e.toJson()).toList();
      case 'provenance_links': return (await _db.select(_db.provenanceLinks).get()).map((e) => e.toJson()).toList();
      case 'firearms': return (await _db.select(_db.firearms).get()).map((e) => e.toJson()).toList();
      case 'firearm_accessories': return (await _db.select(_db.firearmAccessories).get()).map((e) => e.toJson()).toList();
      case 'maintenance_records': return (await _db.select(_db.maintenanceRecords).get()).map((e) => e.toJson()).toList();
      case 'ammunition_lots': return (await _db.select(_db.ammunitionLots).get()).map((e) => e.toJson()).toList();
      case 'user_recipes': return (await _db.select(_db.userRecipes).get()).map((e) => e.toJson()).toList();
      case 'range_sessions': return (await _db.select(_db.rangeSessions).get()).map((e) => e.toJson()).toList();
      case 'range_groups': return (await _db.select(_db.rangeGroups).get()).map((e) => e.toJson()).toList();
      case 'recipe_revisions': return (await _db.select(_db.recipeRevisions).get()).map((e) => e.toJson()).toList();
      case 'validation_flags': return (await _db.select(_db.validationFlags).get()).map((e) => e.toJson()).toList();
      case 'app_meta': return (await _db.select(_db.appMeta).get()).map((e) => e.toJson()).toList();
    }
    throw ArgumentError(table);
  }

  dynamic _parseRow(String table, Map<String, dynamic> json) {
    switch (table) {
      case 'source_documents': return SourceDocument.fromJson(json);
      case 'catalog_guns': return CatalogGun.fromJson(json);
      case 'cartridges': return Cartridge.fromJson(json);
      case 'bullets': return Bullet.fromJson(json);
      case 'powders': return Powder.fromJson(json);
      case 'primers': return Primer.fromJson(json);
      case 'cases': return Case.fromJson(json);
      case 'test_barrels': return TestBarrel.fromJson(json);
      case 'load_series': return LoadSery.fromJson(json);
      case 'load_points': return LoadPoint.fromJson(json);
      case 'provenance_links': return ProvenanceLink.fromJson(json);
      case 'firearms': return Firearm.fromJson(json);
      case 'firearm_accessories': return FirearmAccessory.fromJson(json);
      case 'maintenance_records': return MaintenanceRecord.fromJson(json);
      case 'ammunition_lots': return AmmunitionLot.fromJson(json);
      case 'user_recipes': return UserRecipe.fromJson(json);
      case 'range_sessions': return RangeSession.fromJson(json);
      case 'range_groups': return RangeGroup.fromJson(json);
      case 'recipe_revisions': return RecipeRevision.fromJson(json);
      case 'validation_flags': return ValidationFlag.fromJson(json);
      case 'app_meta': return AppMetaData.fromJson(json);
    }
    throw ArgumentError(table);
  }

  Future<void> _deleteTable(String table) async {
    switch (table) {
      case 'source_documents': await _db.delete(_db.sourceDocuments).go(); return;
      case 'catalog_guns': await _db.delete(_db.catalogGuns).go(); return;
      case 'cartridges': await _db.delete(_db.cartridges).go(); return;
      case 'bullets': await _db.delete(_db.bullets).go(); return;
      case 'powders': await _db.delete(_db.powders).go(); return;
      case 'primers': await _db.delete(_db.primers).go(); return;
      case 'cases': await _db.delete(_db.cases).go(); return;
      case 'test_barrels': await _db.delete(_db.testBarrels).go(); return;
      case 'load_series': await _db.delete(_db.loadSeries).go(); return;
      case 'load_points': await _db.delete(_db.loadPoints).go(); return;
      case 'provenance_links': await _db.delete(_db.provenanceLinks).go(); return;
      case 'firearms': await _db.delete(_db.firearms).go(); return;
      case 'firearm_accessories': await _db.delete(_db.firearmAccessories).go(); return;
      case 'maintenance_records': await _db.delete(_db.maintenanceRecords).go(); return;
      case 'ammunition_lots': await _db.delete(_db.ammunitionLots).go(); return;
      case 'user_recipes': await _db.delete(_db.userRecipes).go(); return;
      case 'range_sessions': await _db.delete(_db.rangeSessions).go(); return;
      case 'range_groups': await _db.delete(_db.rangeGroups).go(); return;
      case 'recipe_revisions': await _db.delete(_db.recipeRevisions).go(); return;
      case 'validation_flags': await _db.delete(_db.validationFlags).go(); return;
      case 'app_meta': await _db.delete(_db.appMeta).go(); return;
      default: throw ArgumentError(table);
    }
  }

  Future<void> _insertRow(String table, dynamic row) async {
    switch (table) {
      case 'source_documents': await _db.into(_db.sourceDocuments).insert((row as SourceDocument).toCompanion(false)); return;
      case 'catalog_guns': await _db.into(_db.catalogGuns).insert((row as CatalogGun).toCompanion(false)); return;
      case 'cartridges': await _db.into(_db.cartridges).insert((row as Cartridge).toCompanion(false)); return;
      case 'bullets': await _db.into(_db.bullets).insert((row as Bullet).toCompanion(false)); return;
      case 'powders': await _db.into(_db.powders).insert((row as Powder).toCompanion(false)); return;
      case 'primers': await _db.into(_db.primers).insert((row as Primer).toCompanion(false)); return;
      case 'cases': await _db.into(_db.cases).insert((row as Case).toCompanion(false)); return;
      case 'test_barrels': await _db.into(_db.testBarrels).insert((row as TestBarrel).toCompanion(false)); return;
      case 'load_series': await _db.into(_db.loadSeries).insert((row as LoadSery).toCompanion(false)); return;
      case 'load_points': await _db.into(_db.loadPoints).insert((row as LoadPoint).toCompanion(false)); return;
      case 'provenance_links': await _db.into(_db.provenanceLinks).insert((row as ProvenanceLink).toCompanion(false)); return;
      case 'firearms': await _db.into(_db.firearms).insert((row as Firearm).toCompanion(false)); return;
      case 'firearm_accessories': await _db.into(_db.firearmAccessories).insert((row as FirearmAccessory).toCompanion(false)); return;
      case 'maintenance_records': await _db.into(_db.maintenanceRecords).insert((row as MaintenanceRecord).toCompanion(false)); return;
      case 'ammunition_lots': await _db.into(_db.ammunitionLots).insert((row as AmmunitionLot).toCompanion(false)); return;
      case 'user_recipes': await _db.into(_db.userRecipes).insert((row as UserRecipe).toCompanion(false)); return;
      case 'range_sessions': await _db.into(_db.rangeSessions).insert((row as RangeSession).toCompanion(false)); return;
      case 'range_groups': await _db.into(_db.rangeGroups).insert((row as RangeGroup).toCompanion(false)); return;
      case 'recipe_revisions': await _db.into(_db.recipeRevisions).insert((row as RecipeRevision).toCompanion(false)); return;
      case 'validation_flags': await _db.into(_db.validationFlags).insert((row as ValidationFlag).toCompanion(false)); return;
      case 'app_meta': await _db.into(_db.appMeta).insert((row as AppMetaData).toCompanion(false)); return;
      default: throw ArgumentError(table);
    }
  }

  void _validate(Map<String, List<dynamic>> rows) {
    final ids = <String, Set<String>>{};
    for (final table in tableOrder.where((name) => name != 'provenance_links' && name != 'app_meta')) {
      final seen = <String>{};
      for (final row in rows[table]!) {
        final id = (row as dynamic).id as String;
        if (id.isEmpty || !seen.add(id)) throw FormatException('Missing or duplicate id in $table.');
      }
      ids[table] = seen;
    }
    final provenanceKeys = <String>{};
    for (final link in rows['provenance_links']!.cast<ProvenanceLink>()) {
      _ref(link.sourceId, ids['source_documents']!, 'provenance source');
      final key = '${link.entityType}\u0000${link.entityId}\u0000${link.sourceId}';
      if (!provenanceKeys.add(key)) throw const FormatException('Duplicate provenance link.');
      final targetTable = switch (link.entityType) {
        'catalog_gun' => 'catalog_guns', 'cartridge' => 'cartridges', 'bullet' => 'bullets',
        'powder' => 'powders', 'primer' => 'primers', 'case' => 'cases',
        'test_barrel' => 'test_barrels', 'load_series' => 'load_series', 'user_recipe' => 'user_recipes',
        _ => null,
      };
      if (targetTable == null || !ids[targetTable]!.contains(link.entityId)) {
        throw FormatException('Unresolved provenance entity ${link.entityId}.');
      }
    }
    for (final series in rows['load_series']!.cast<LoadSery>()) {
      _ref(series.sourceId, ids['source_documents']!, 'load series source');
      _optionalRef(series.bulletId, ids['bullets']!, 'bullet');
      _optionalRef(series.powderId, ids['powders']!, 'powder');
      _optionalRef(series.primerId, ids['primers']!, 'primer');
      _optionalRef(series.caseId, ids['cases']!, 'case');
      _optionalRef(series.testBarrelId, ids['test_barrels']!, 'test barrel');
    }
    for (final point in rows['load_points']!.cast<LoadPoint>()) {
      _ref(point.seriesId, ids['load_series']!, 'load point series');
      if (point.chargeGr <= 0 || !point.chargeGr.isFinite) throw const FormatException('Invalid load charge.');
    }
    for (final firearm in rows['firearms']!.cast<Firearm>()) {
      if (firearm.baseRoundCount < 0) throw const FormatException('Negative base round count.');
    }
    for (final row in rows['firearm_accessories']!.cast<FirearmAccessory>()) {
      _ref(row.firearmId, ids['firearms']!, 'accessory firearm');
    }
    for (final row in rows['maintenance_records']!.cast<MaintenanceRecord>()) {
      _ref(row.firearmId, ids['firearms']!, 'maintenance firearm');
    }
    for (final lot in rows['ammunition_lots']!.cast<AmmunitionLot>()) {
      if (lot.quantity < 0) throw const FormatException('Negative ammunition quantity.');
    }
    for (final recipe in rows['user_recipes']!.cast<UserRecipe>()) {
      _optionalRef(recipe.referenceSeriesId, ids['load_series']!, 'recipe reference');
      _optionalRef(recipe.bulletId, ids['bullets']!, 'recipe bullet');
      _optionalRef(recipe.powderId, ids['powders']!, 'recipe powder');
      _optionalRef(recipe.primerId, ids['primers']!, 'recipe primer');
      _optionalRef(recipe.caseId, ids['cases']!, 'recipe case');
      if (recipe.sourceType.trim().isEmpty || recipe.sourceNote.trim().isEmpty || recipe.chargeGr <= 0) {
        throw const FormatException('Invalid user recipe.');
      }
      if (recipe.referenceSeriesId != null) {
        final series = rows['load_series']!.cast<LoadSery>().singleWhere((row) => row.id == recipe.referenceSeriesId);
        if (series.cartridge != recipe.cartridge) throw const FormatException('Recipe reference cartridge mismatch.');
      }
    }
    final firearms = {for (final row in rows['firearms']!.cast<Firearm>()) row.id: row};
    final lots = {for (final row in rows['ammunition_lots']!.cast<AmmunitionLot>()) row.id: row};
    final recipes = {for (final row in rows['user_recipes']!.cast<UserRecipe>()) row.id: row};
    for (final session in rows['range_sessions']!.cast<RangeSession>()) {
      _ref(session.firearmId, ids['firearms']!, 'session firearm');
      _optionalRef(session.ammunitionLotId, ids['ammunition_lots']!, 'session lot');
      _optionalRef(session.userRecipeId, ids['user_recipes']!, 'session recipe');
      if (session.rounds <= 0) throw const FormatException('Invalid session rounds.');
      final chambering = firearms[session.firearmId]!.chambering;
      if (session.ammunitionLotId != null && lots[session.ammunitionLotId]!.cartridge != chambering ||
          session.userRecipeId != null && recipes[session.userRecipeId]!.cartridge != chambering) {
        throw const FormatException('Range session cartridge mismatch.');
      }
    }
    for (final group in rows['range_groups']!.cast<RangeGroup>()) {
      _ref(group.sessionId, ids['range_sessions']!, 'group session');
      if (group.shots <= 0) throw const FormatException('Invalid group shots.');
    }
    for (final revision in rows['recipe_revisions']!.cast<RecipeRevision>()) {
      _ref(revision.recipeId, ids['user_recipes']!, 'revision recipe');
      if (revision.revision <= 0 || jsonDecode(revision.snapshotJson) is! Map) {
        throw const FormatException('Invalid recipe revision.');
      }
    }
  }

  static void _ref(String value, Set<String> ids, String label) {
    if (!ids.contains(value)) throw FormatException('Unresolved $label: $value.');
  }

  static void _optionalRef(String? value, Set<String> ids, String label) {
    if (value != null) _ref(value, ids, label);
  }
}
