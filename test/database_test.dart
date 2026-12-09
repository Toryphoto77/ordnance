import 'package:drift/drift.dart' show DatabaseConnection;
import 'package:drift/native.dart';
import 'package:firearms_catalog/src/core/db/app_database.dart';
import 'package:firearms_catalog/src/core/db/seed_importer.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  late AppDatabase db;

  setUp(() {
    db = AppDatabase(
      DatabaseConnection(
        NativeDatabase.memory(),
        closeStreamsSynchronously: true,
      ),
    );
  });

  tearDown(() async {
    await db.close();
  });

  test('app meta values round-trip and overwrite', () async {
    await db.setMetaValue('unit_system', 'imperial');
    expect(await db.metaValue('unit_system'), 'imperial');

    await db.setMetaValue('unit_system', 'metric');
    expect(await db.metaValue('unit_system'), 'metric');
    expect(await db.metaValue('missing'), isNull);
  });

  test('catalog and source counts reflect imported rows', () async {
    expect(await db.watchCatalogGunCount().first, 0);
    expect(await db.watchSourceCount().first, 0);

    await db.into(db.sourceDocuments).insert(
          SourceDocumentsCompanion.insert(
            id: 'src-1',
            publisher: 'Publisher',
            title: 'Title',
            url: 'https://example.com',
            accessedAt: DateTime.utc(2026, 12, 10),
            licenseStatus: 'link_only',
          ),
        );
    await db.into(db.catalogGuns).insert(
          CatalogGunsCompanion.insert(
            id: 'gun-1',
            manufacturer: 'Maker',
            model: 'Model',
            category: 'Pistol',
            cartridge: '9x19 mm',
            action: 'Semi-auto',
          ),
        );
    await db.into(db.provenanceLinks).insert(
          ProvenanceLinksCompanion.insert(
            entityType: 'catalog_gun',
            entityId: 'gun-1',
            sourceId: 'src-1',
          ),
        );

    expect(await db.watchCatalogGunCount().first, 1);
    expect(await db.watchSourceCount().first, 1);
  });

  test('re-importing the seed is idempotent', () async {
    final raw = _seed();
    final importer = SeedImporter(db);

    await importer.importJson(raw);
    await importer.importJson(raw);

    expect(await db.select(db.sourceDocuments).get(), hasLength(1));
    expect(await db.select(db.catalogGuns).get(), hasLength(1));
    expect(await db.select(db.provenanceLinks).get(), hasLength(1));
  });
}

String _seed() => '''
{
  "sources": [
    {
      "id": "src-1",
      "publisher": "Publisher",
      "title": "Title",
      "url": "https://example.com",
      "accessed_at": "2026-12-10",
      "license_status": "link_only"
    }
  ],
  "catalog_guns": [
    {
      "id": "gun-1",
      "manufacturer": "Maker",
      "model": "Model",
      "category": "Pistol",
      "cartridge": "9x19 mm",
      "action": "Semi-auto",
      "source_ids": ["src-1"]
    }
  ]
}
''';
