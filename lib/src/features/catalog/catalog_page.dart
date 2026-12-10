import 'package:drift/drift.dart' show OrderingTerm;
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../core/db/app_database.dart';
import '../../core/db/database_provider.dart';
import '../../core/theme/ord_tokens.dart';
import '../../core/units/unit_provider.dart';
import '../../core/units/units.dart';
import '../../core/widgets/ord_card.dart';
import '../../core/widgets/ord_empty_state.dart';
import '../../core/widgets/ord_section_header.dart';
import '../../core/widgets/ord_stat.dart';
import '../../core/widgets/ord_status_chip.dart';

final catalogSearchProvider = StateProvider<String>((ref) => '');

class CatalogPage extends ConsumerWidget {
  const CatalogPage({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final db = ref.watch(databaseProvider);
    final units = ref.watch(unitSystemProvider);

    return SafeArea(
      top: false,
      child: StreamBuilder<List<CatalogGun>>(
        stream: (db.select(db.catalogGuns)
              ..orderBy([
                (t) => OrderingTerm(expression: t.manufacturer),
                (t) => OrderingTerm(expression: t.model),
              ]))
            .watch(),
        builder: (context, gunSnapshot) {
          final guns = gunSnapshot.data ?? const <CatalogGun>[];
          final query = ref.watch(catalogSearchProvider).trim().toLowerCase();
          final displayedGuns = guns.where((gun) {
            if (query.isEmpty) return true;
            return '${gun.manufacturer} ${gun.model} ${gun.cartridge} ${gun.category} ${gun.action}'
                .toLowerCase()
                .contains(query);
          }).toList();
          return StreamBuilder<List<SourceDocument>>(
            stream: (db.select(db.sourceDocuments)
                  ..orderBy([(t) => OrderingTerm(expression: t.publisher)]))
                .watch(),
            builder: (context, sourceSnapshot) {
              final sources = sourceSnapshot.data ?? const <SourceDocument>[];
              return ListView(
                padding: const EdgeInsets.fromLTRB(
                  OrdSpace.lg,
                  OrdSpace.md,
                  OrdSpace.lg,
                  OrdSpace.xxl,
                ),
                children: [
                  OrdCard(
                    padding: const EdgeInsets.symmetric(
                      horizontal: OrdSpace.lg,
                      vertical: OrdSpace.md,
                    ),
                    child: Row(
                      children: [
                        Expanded(
                          child: OrdStat(
                            label: 'Verified entries',
                            value: '${guns.length}',
                          ),
                        ),
                        Container(
                          width: 1,
                          height: 36,
                          color: OrdColors.border,
                        ),
                        Expanded(
                          child: Padding(
                            padding: const EdgeInsets.only(left: OrdSpace.lg),
                            child: OrdStat(
                              label: 'Sources',
                              value: '${sources.length}',
                            ),
                          ),
                        ),
                        const OrdStatusChip(
                          label: 'PROVENANCE ONLY',
                          tone: OrdStatusTone.verified,
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: OrdSpace.lg),
                  TextField(
                    decoration: const InputDecoration(
                      labelText: 'Search catalog',
                      hintText: 'Manufacturer, model or cartridge',
                      prefixIcon: Icon(Icons.search),
                      filled: true,
                    ),
                    onChanged: (value) => ref.read(catalogSearchProvider.notifier).state = value,
                  ),
                  const SizedBox(height: OrdSpace.xl),
                  const OrdSectionHeader(
                    title: 'Verified catalog',
                    caption: 'Manufacturer and standards documents only',
                  ),
                  if (displayedGuns.isEmpty)
                    Padding(
                      padding: EdgeInsets.only(top: OrdSpace.xl),
                      child: OrdEmptyState(
                        icon: Icons.menu_book_outlined,
                        title: query.isEmpty ? 'No verified entries yet' : 'No matching verified entries',
                        body:
                            'An entry appears here only when its facts resolve '
                            'to a manufacturer, SAAMI or CIP document. '
                            'Unsourced entries are excluded rather than '
                            'filled in or guessed.',
                      ),
                    )
                  else
                    ...displayedGuns.map((gun) => _GunCard(gun: gun, units: units)),
                  if (sources.isNotEmpty) ...[
                    const SizedBox(height: OrdSpace.xl),
                    const OrdSectionHeader(
                      title: 'Provenance ledger',
                      caption: 'Every document behind the entries above',
                    ),
                    ...sources.map((source) => _SourceCard(source: source)),
                  ],
                  const SizedBox(height: OrdSpace.lg),
                  Text(
                    'No values are interpolated or filled from a “closest '
                    'match”. Where a figure is unknown, it is left blank.',
                    style: Theme.of(context).textTheme.bodySmall?.copyWith(
                          color: OrdColors.textMuted,
                          height: 1.5,
                        ),
                  ),
                ],
              );
            },
          );
        },
      ),
    );
  }
}

class _GunCard extends StatelessWidget {
  const _GunCard({required this.gun, required this.units});

  final CatalogGun gun;
  final UnitSystem units;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: OrdSpace.md),
      child: OrdCard(
        onTap: () => context.push('/catalog/detail', extra: gun),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Expanded(
                  child: Text(
                    '${gun.manufacturer} ${gun.model}',
                    style: Theme.of(context).textTheme.titleMedium?.copyWith(
                          fontWeight: FontWeight.w600,
                        ),
                  ),
                ),
                const OrdStatusChip(
                  label: 'VERIFIED',
                  tone: OrdStatusTone.verified,
                ),
              ],
            ),
            const SizedBox(height: 2),
            Text(
              '${gun.category}  ·  ${gun.cartridge}  ·  ${gun.action}',
              style: Theme.of(context).textTheme.bodySmall?.copyWith(
                    color: OrdColors.textSecondary,
                  ),
            ),
            const Padding(
              padding: EdgeInsets.symmetric(vertical: OrdSpace.md),
              child: Divider(),
            ),
            Row(
              children: [
                Expanded(
                  child: OrdStat(
                    label: 'Barrel',
                    value: gun.barrelLengthMm == null
                        ? ''
                        : Units.lengthFromMm(gun.barrelLengthMm!, units),
                  ),
                ),
                Expanded(
                  child: OrdStat(
                    label: 'Overall',
                    value: gun.overallLengthMm == null
                        ? ''
                        : Units.lengthFromMm(gun.overallLengthMm!, units),
                  ),
                ),
                Expanded(
                  child: OrdStat(
                    label: 'Weight',
                    value: gun.weightG == null
                        ? ''
                        : Units.weightFromG(gun.weightG!, units),
                  ),
                ),
                Expanded(
                  child: OrdStat(
                    label: 'Capacity',
                    value: gun.capacity == null ? '' : '${gun.capacity}',
                  ),
                ),
              ],
            ),
            if (gun.notes != null && gun.notes!.isNotEmpty) ...[
              const SizedBox(height: OrdSpace.md),
              Text(
                gun.notes!,
                style: Theme.of(context).textTheme.bodySmall?.copyWith(
                      color: OrdColors.textMuted,
                      height: 1.45,
                    ),
              ),
            ],
          ],
        ),
      ),
    );
  }
}

class _SourceCard extends StatelessWidget {
  const _SourceCard({required this.source});

  final SourceDocument source;

  @override
  Widget build(BuildContext context) {
    final detail = [
      if (source.edition != null && source.edition!.isNotEmpty)
        'Edition ${source.edition}',
      if (source.page != null) 'p. ${source.page}',
      'Accessed ${_date(source.accessedAt)}',
    ].join('  ·  ');

    return Padding(
      padding: const EdgeInsets.only(bottom: OrdSpace.sm),
      child: OrdCard(
        padding: const EdgeInsets.all(OrdSpace.md),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              source.publisher,
              style: Theme.of(context).textTheme.labelSmall?.copyWith(
                    color: OrdColors.textMuted,
                    letterSpacing: 0.8,
                  ),
            ),
            const SizedBox(height: 2),
            Text(
              source.title,
              style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                    fontWeight: FontWeight.w500,
                  ),
            ),
            const SizedBox(height: OrdSpace.xs),
            Text(
              source.url,
              style: Theme.of(context).textTheme.bodySmall?.copyWith(
                    color: OrdColors.copper,
                    height: 1.35,
                  ),
            ),
            const SizedBox(height: 2),
            Text(
              detail,
              style: Theme.of(context).textTheme.labelSmall?.copyWith(
                    color: OrdColors.textMuted,
                  ),
            ),
          ],
        ),
      ),
    );
  }

  String _date(DateTime value) {
    final local = value.toLocal();
    final month = local.month.toString().padLeft(2, '0');
    final day = local.day.toString().padLeft(2, '0');
    return '${local.year}-$month-$day';
  }
}
