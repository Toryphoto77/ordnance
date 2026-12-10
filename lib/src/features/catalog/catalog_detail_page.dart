import 'package:drift/drift.dart' hide Column;
import 'package:firearms_catalog/src/core/db/app_database.dart';
import 'package:firearms_catalog/src/core/db/database_provider.dart';
import 'package:firearms_catalog/src/core/theme/ord_tokens.dart';
import 'package:firearms_catalog/src/core/units/unit_provider.dart';
import 'package:firearms_catalog/src/core/units/units.dart';
import 'package:firearms_catalog/src/core/widgets/ord_button.dart';
import 'package:firearms_catalog/src/core/widgets/ord_card.dart';
import 'package:firearms_catalog/src/core/widgets/ord_form.dart';
import 'package:firearms_catalog/src/core/widgets/ord_section_header.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:url_launcher/url_launcher.dart';

class CatalogDetailPage extends ConsumerWidget {
  const CatalogDetailPage({super.key, required this.gun});

  final CatalogGun gun;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final db = ref.watch(databaseProvider);
    final units = ref.watch(unitSystemProvider);
    final query = db.select(db.sourceDocuments).join([
      innerJoin(db.provenanceLinks, db.provenanceLinks.sourceId.equalsExp(db.sourceDocuments.id)),
    ])..where(db.provenanceLinks.entityType.equals('catalog_gun') & db.provenanceLinks.entityId.equals(gun.id));
    return Scaffold(
      appBar: AppBar(title: Text('${gun.manufacturer} ${gun.model}')),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          OrdCard(
            child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
              Text('${gun.category} · ${gun.cartridge} · ${gun.action}', style: Theme.of(context).textTheme.titleSmall),
              const Divider(height: 24),
              _row('Barrel', gun.barrelLengthMm == null ? '' : Units.lengthFromMm(gun.barrelLengthMm!, units)),
              _row('Overall', gun.overallLengthMm == null ? '' : Units.lengthFromMm(gun.overallLengthMm!, units)),
              _row('Weight', gun.weightG == null ? '' : Units.weightFromG(gun.weightG!, units)),
              _row('Capacity', gun.capacity == null ? '' : '${gun.capacity}'),
              _row('Origin', gun.countryOfOrigin ?? ''),
              _row('Introduced', gun.yearIntroduced?.toString() ?? ''),
              if (gun.notes != null) ...[const SizedBox(height: 12), Text(gun.notes!, style: const TextStyle(height: 1.5))],
            ]),
          ),
          const SizedBox(height: 16),
          OrdButton(label: 'Add to my armory', icon: Icons.add, onPressed: () => context.push('/armory/firearm/edit', extra: gun)),
          const SizedBox(height: 24),
          const OrdSectionHeader(title: 'Source documents', caption: 'Facts link to their original provenance'),
          FutureBuilder<List<SourceDocument>>(
            future: query.map((row) => row.readTable(db.sourceDocuments)).get(),
            builder: (context, snapshot) {
              final sources = snapshot.data ?? const <SourceDocument>[];
              return Column(children: sources.map((source) => Padding(
                padding: const EdgeInsets.only(bottom: 12),
                child: OrdCard(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                  Text(source.publisher, style: const TextStyle(fontSize: 11, color: OrdColors.textSecondary)),
                  Text(source.title, style: Theme.of(context).textTheme.titleSmall),
                  if (source.edition != null) Text('Edition ${source.edition}'),
                  if (source.page != null) Text('Page ${source.page}'),
                  Text('Accessed ${ordDate(source.accessedAt)}', style: const TextStyle(fontSize: 11, color: OrdColors.textSecondary)),
                  const SizedBox(height: 8),
                  InkWell(
                    onTap: () => launchUrl(Uri.parse(source.url), mode: LaunchMode.externalApplication),
                    child: Text(source.url, style: const TextStyle(color: OrdColors.copper)),
                  ),
                ])),
              )).toList());
            },
          ),
        ],
      ),
    );
  }

  Widget _row(String label, String value) => Padding(
        padding: const EdgeInsets.symmetric(vertical: 4),
        child: Row(children: [Expanded(child: Text(label, style: const TextStyle(color: OrdColors.textSecondary))), Text(value)]),
      );
}
