import 'dart:convert';

import 'package:drift/drift.dart';

import 'app_database.dart';

const Set<String> kAllowedLicenceStatuses = {
  'public_domain',
  'official_public',
  'link_only',
  'licensed',
};

class SeedRejection {
  const SeedRejection({
    required this.entityType,
    required this.entityId,
    required this.reasons,
  });

  final String entityType;
  final String entityId;
  final List<String> reasons;

  Map<String, Object?> toJson() => {
        'entity_type': entityType,
        'entity_id': entityId,
        'reasons': reasons,
      };
}

class SeedImportReport {
  SeedImportReport({
    required this.sourcesAccepted,
    required this.entitiesAccepted,
    required this.rejections,
  });

  final int sourcesAccepted;
  final int entitiesAccepted;
  final List<SeedRejection> rejections;

  int get rejected => rejections.length;

  Map<String, Object?> toJson() => {
        'sources_accepted': sourcesAccepted,
        'entities_accepted': entitiesAccepted,
        'rejections': rejections.map((r) => r.toJson()).toList(),
      };
}

/// Imports the bundled seed. A record is inserted only when every source id it
/// references resolves to a valid source document with an allowed licence.
/// Invalid records are skipped and reported; they never partially insert.
class SeedImporter {
  SeedImporter(this._db);

  final AppDatabase _db;

  Future<SeedImportReport> importJson(String raw) async {
    final root = jsonDecode(raw) as Map<String, Object?>;
    final rejections = <SeedRejection>[];
    final acceptedSources = <String, Map<String, Object?>>{};

    for (final raw in _objects(root, 'sources')) {
      final id = _text(raw['id']);
      final reasons = _validateSource(raw);
      if (id.isEmpty) {
        reasons.add('missing_id');
      } else if (acceptedSources.containsKey(id)) {
        reasons.add('duplicate_source_id');
      }
      if (reasons.isNotEmpty) {
        rejections.add(SeedRejection(
          entityType: 'source',
          entityId: id.isEmpty ? '(missing id)' : id,
          reasons: reasons,
        ));
        continue;
      }
      acceptedSources[id] = raw;
    }

    var entitiesAccepted = 0;
    await _db.transaction(() async {
      for (final source in acceptedSources.values) {
        await _db.into(_db.sourceDocuments).insertOnConflictUpdate(
              SourceDocumentsCompanion.insert(
                id: _text(source['id']),
                publisher: _text(source['publisher']),
                title: _text(source['title']),
                edition: _optionalText(source['edition']),
                page: _optionalInt(source['page']),
                url: _text(source['url']),
                accessedAt: DateTime.parse(_text(source['accessed_at'])),
                licenseStatus: _text(source['license_status']),
                checksum: _optionalText(source['checksum']),
              ),
            );
      }

      entitiesAccepted += await _importEach(
        root: root,
        section: 'catalog_guns',
        entityType: 'catalog_gun',
        acceptedSources: acceptedSources,
        rejections: rejections,
        insert: (entry) => _db.into(_db.catalogGuns).insertOnConflictUpdate(
          CatalogGunsCompanion.insert(
            id: _text(entry['id']),
            manufacturer: _text(entry['manufacturer']),
            model: _text(entry['model']),
            category: _text(entry['category']),
            cartridge: _text(entry['cartridge']),
            action: _text(entry['action']),
            barrelLengthMm: _optionalDouble(entry['barrel_length_mm']),
            overallLengthMm: _optionalDouble(entry['overall_length_mm']),
            weightG: _optionalDouble(entry['weight_g']),
            capacity: _optionalInt(entry['capacity']),
            countryOfOrigin: _optionalText(entry['country_of_origin']),
            yearIntroduced: _optionalInt(entry['year_introduced']),
            notes: _optionalText(entry['notes']),
          ),
        ),
        validate: (entry) => _validateCore(entry, const [
          'manufacturer',
          'model',
          'category',
          'cartridge',
          'action',
        ]),
      );

      entitiesAccepted += await _importEach(
        root: root,
        section: 'cartridges',
        entityType: 'cartridge',
        acceptedSources: acceptedSources,
        rejections: rejections,
        insert: (entry) => _db.into(_db.cartridges).insertOnConflictUpdate(
          CartridgesCompanion.insert(
            id: _text(entry['id']),
            designation: _text(entry['designation']),
            bulletDiameterMm: _optionalDouble(entry['bullet_diameter_mm']),
            caseLengthMm: _optionalDouble(entry['case_length_mm']),
            maxOalMm: _optionalDouble(entry['max_oal_mm']),
            maxPressurePsi: _optionalInt(entry['max_pressure_psi']),
            standardBody: _optionalText(entry['standard_body']),
            notes: _optionalText(entry['notes']),
          ),
        ),
        validate: (entry) =>
            _validateCore(entry, const ['designation']),
      );

      entitiesAccepted += await _importEach(
        root: root,
        section: 'bullets',
        entityType: 'bullet',
        acceptedSources: acceptedSources,
        rejections: rejections,
        insert: (entry) => _db.into(_db.bullets).insertOnConflictUpdate(
          BulletsCompanion.insert(
            id: _text(entry['id']),
            manufacturer: _text(entry['manufacturer']),
            name: _text(entry['name']),
            diameterIn: _optionalDouble(entry['diameter_in']),
            weightGr: _optionalDouble(entry['weight_gr']),
            bulletType: _optionalText(entry['bullet_type']),
            bcG1: _optionalDouble(entry['bc_g1']),
            bcG7: _optionalDouble(entry['bc_g7']),
            notes: _optionalText(entry['notes']),
          ),
        ),
        validate: (entry) =>
            _validateCore(entry, const ['manufacturer', 'name']),
      );

      entitiesAccepted += await _importEach(
        root: root,
        section: 'powders',
        entityType: 'powder',
        acceptedSources: acceptedSources,
        rejections: rejections,
        insert: (entry) => _db.into(_db.powders).insertOnConflictUpdate(
          PowdersCompanion.insert(
            id: _text(entry['id']),
            manufacturer: _text(entry['manufacturer']),
            name: _text(entry['name']),
            powderType: _optionalText(entry['powder_type']),
            notes: _optionalText(entry['notes']),
          ),
        ),
        validate: (entry) =>
            _validateCore(entry, const ['manufacturer', 'name']),
      );

      entitiesAccepted += await _importEach(
        root: root,
        section: 'primers',
        entityType: 'primer',
        acceptedSources: acceptedSources,
        rejections: rejections,
        insert: (entry) => _db.into(_db.primers).insertOnConflictUpdate(
          PrimersCompanion.insert(
            id: _text(entry['id']),
            manufacturer: _text(entry['manufacturer']),
            name: _text(entry['name']),
            primerType: _optionalText(entry['primer_type']),
            notes: _optionalText(entry['notes']),
          ),
        ),
        validate: (entry) =>
            _validateCore(entry, const ['manufacturer', 'name']),
      );

      entitiesAccepted += await _importEach(
        root: root,
        section: 'cases',
        entityType: 'case',
        acceptedSources: acceptedSources,
        rejections: rejections,
        insert: (entry) => _db.into(_db.cases).insertOnConflictUpdate(
          CasesCompanion.insert(
            id: _text(entry['id']),
            manufacturer: _text(entry['manufacturer']),
            name: _text(entry['name']),
            cartridge: _text(entry['cartridge']),
            material: _optionalText(entry['material']),
            notes: _optionalText(entry['notes']),
          ),
        ),
        validate: (entry) => _validateCore(
          entry,
          const ['manufacturer', 'name', 'cartridge'],
        ),
      );

      entitiesAccepted += await _importEach(
        root: root,
        section: 'test_barrels',
        entityType: 'test_barrel',
        acceptedSources: acceptedSources,
        rejections: rejections,
        insert: (entry) => _db.into(_db.testBarrels).insertOnConflictUpdate(
          TestBarrelsCompanion.insert(
            id: _text(entry['id']),
            cartridge: _text(entry['cartridge']),
            barrelLengthIn: _requiredDouble(entry['barrel_length_in']),
            twistIn: _optionalDouble(entry['twist_in']),
            twistDirection: _optionalText(entry['twist_direction']),
            grooveCount: _optionalInt(entry['groove_count']),
            notes: _optionalText(entry['notes']),
          ),
        ),
        validate: (entry) {
          final reasons = _validateCore(entry, const ['cartridge']);
          if (_asDouble(entry['barrel_length_in']) == null) {
            reasons.add('missing_barrel_length_in');
          }
          return reasons;
        },
      );

      entitiesAccepted += await _importEach(
        root: root,
        section: 'load_series',
        entityType: 'load_series',
        acceptedSources: acceptedSources,
        rejections: rejections,
        insert: (entry) => _db.into(_db.loadSeries).insertOnConflictUpdate(
          LoadSeriesCompanion.insert(
            id: _text(entry['id']),
            cartridge: _text(entry['cartridge']),
            bulletId: _optionalText(entry['bullet_id']),
            powderId: _optionalText(entry['powder_id']),
            primerId: _optionalText(entry['primer_id']),
            caseId: _optionalText(entry['case_id']),
            testBarrelId: _optionalText(entry['test_barrel_id']),
            overallLengthIn: _optionalDouble(entry['overall_length_in']),
            sourceId: _text(entry['source_id']),
            notes: _optionalText(entry['notes']),
          ),
        ),
        validate: (entry) =>
            _validateCore(entry, const ['cartridge', 'source_id']),
        requireSources: false,
      );

      entitiesAccepted += await _importEach(
        root: root,
        section: 'load_points',
        entityType: 'load_point',
        acceptedSources: acceptedSources,
        rejections: rejections,
        insert: (entry) => _db.into(_db.loadPoints).insertOnConflictUpdate(
          LoadPointsCompanion.insert(
            id: _text(entry['id']),
            seriesId: _text(entry['series_id']),
            pointKind: _text(entry['point_kind']),
            chargeGr: _requiredDouble(entry['charge_gr']),
            velocityFps: _optionalInt(entry['velocity_fps']),
            pressurePsi: _optionalInt(entry['pressure_psi']),
          ),
        ),
        requireSources: false,
        validate: (entry) {
          final reasons = _validateCore(
            entry,
            const ['series_id', 'point_kind'],
          );
          final kind = _text(entry['point_kind']);
          if (!{'start', 'max', 'ladder'}.contains(kind)) {
            reasons.add('invalid_point_kind');
          }
          final charge = _asDouble(entry['charge_gr']);
          if (charge == null || charge <= 0) {
            reasons.add('invalid_charge');
          }
          return reasons;
        },
      );
    });

    return SeedImportReport(
      sourcesAccepted: acceptedSources.length,
      entitiesAccepted: entitiesAccepted,
      rejections: rejections,
    );
  }

  Future<int> _importEach({
    required Map<String, Object?> root,
    required String section,
    required String entityType,
    required Map<String, Map<String, Object?>> acceptedSources,
    required List<SeedRejection> rejections,
    required Future<void> Function(Map<String, Object?> entry) insert,
    required List<String> Function(Map<String, Object?> entry) validate,
    bool requireSources = true,
  }) async {
    var accepted = 0;
    for (final entry in _objects(root, section)) {
      final id = _text(entry['id']);
      final reasons = validate(entry);
      if (id.isEmpty) {
        reasons.add('missing_id');
      }

      if (entityType == 'load_series') {
        final sourceId = _text(entry['source_id']);
        if (sourceId.isEmpty) {
          reasons.add('missing_source_id');
        } else if (!acceptedSources.containsKey(sourceId)) {
          reasons.add('unresolved_source:$sourceId');
        }
      } else if (requireSources) {
        final sourceIds = _textList(entry['source_ids']);
        if (sourceIds.isEmpty) {
          reasons.add('missing_source');
        }
        for (final sourceId in sourceIds) {
          if (!acceptedSources.containsKey(sourceId)) {
            reasons.add('unresolved_source:$sourceId');
          }
        }
      } else if (entityType == 'load_point') {
        // Points inherit the series source, so only the series ref is checked.
        final seriesId = _text(entry['series_id']);
        final exists = await (_db.select(_db.loadSeries)
              ..where((t) => t.id.equals(seriesId)))
            .getSingleOrNull();
        if (exists == null) {
          reasons.add('unresolved_series:$seriesId');
        }
      }

      if (reasons.isNotEmpty) {
        rejections.add(SeedRejection(
          entityType: entityType,
          entityId: id.isEmpty ? '(missing id)' : id,
          reasons: reasons,
        ));
        continue;
      }

      await insert(entry);
      if (requireSources) {
        await (_db.delete(_db.provenanceLinks)
              ..where((t) =>
                  t.entityType.equals(entityType) & t.entityId.equals(id)))
            .go();
        for (final sourceId in _textList(entry['source_ids'])) {
          await _db.into(_db.provenanceLinks).insertOnConflictUpdate(
                ProvenanceLinksCompanion.insert(
                  entityType: entityType,
                  entityId: id,
                  sourceId: sourceId,
                ),
              );
        }
      }
      accepted++;
    }
    return accepted;
  }

  List<String> _validateSource(Map<String, Object?> raw) {
    final reasons = <String>[];
    if (_text(raw['publisher']).isEmpty) reasons.add('missing_publisher');
    if (_text(raw['title']).isEmpty) reasons.add('missing_title');
    final url = _text(raw['url']);
    if (url.isEmpty) {
      reasons.add('missing_url');
    } else if (!url.startsWith('https://') && !url.startsWith('http://')) {
      reasons.add('invalid_url');
    }
    final accessed = _text(raw['accessed_at']);
    if (accessed.isEmpty) {
      reasons.add('missing_accessed_at');
    } else if (DateTime.tryParse(accessed) == null) {
      reasons.add('invalid_accessed_at');
    }
    final licence = _text(raw['license_status']);
    if (licence.isEmpty) {
      reasons.add('missing_license');
    } else if (!kAllowedLicenceStatuses.contains(licence)) {
      reasons.add(licence == 'prohibited'
          ? 'prohibited_license'
          : 'unallowed_license:$licence');
    }
    return reasons;
  }

  List<String> _validateCore(
    Map<String, Object?> entry,
    List<String> requiredTextFields,
  ) {
    final reasons = <String>[];
    for (final field in requiredTextFields) {
      if (_text(entry[field]).isEmpty) reasons.add('missing_$field');
    }
    return reasons;
  }
}

Iterable<Map<String, Object?>> _objects(Map<String, Object?> root, String key) {
  final value = root[key];
  if (value is! List) return const [];
  return value.whereType<Map<String, Object?>>();
}

String _text(Object? value) => value is String ? value.trim() : '';

List<String> _textList(Object? value) {
  if (value is! List) return <String>[];
  return value
      .whereType<String>()
      .map((e) => e.trim())
      .where((e) => e.isNotEmpty)
      .toList();
}

Value<String?> _optionalText(Object? value) {
  final text = _text(value);
  return text.isEmpty ? const Value.absent() : Value(text);
}

Value<int?> _optionalInt(Object? value) {
  final number = value is num ? value.toInt() : int.tryParse('${value ?? ''}');
  return number == null ? const Value.absent() : Value(number);
}

Value<double?> _optionalDouble(Object? value) {
  final number = _asDouble(value);
  return number == null ? const Value.absent() : Value(number);
}

double _requiredDouble(Object? value) => _asDouble(value) ?? 0;

double? _asDouble(Object? value) {
  if (value is num) return value.toDouble();
  return double.tryParse('${value ?? ''}');
}
