import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../core/app_info.dart';
import '../../core/db/app_database.dart';
import '../../core/db/database_provider.dart';
import '../../core/theme/ord_tokens.dart';
import '../../core/units/unit_provider.dart';
import '../../core/units/units.dart';
import '../../core/widgets/ord_card.dart';
import '../../core/widgets/ord_section_header.dart';
import '../../core/widgets/ord_stat.dart';

class SettingsPage extends ConsumerWidget {
  const SettingsPage({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final db = ref.watch(databaseProvider);
    final units = ref.watch(unitSystemProvider);

    return Scaffold(
      appBar: AppBar(title: const Text('Settings')),
      body: ListView(
        padding: const EdgeInsets.fromLTRB(
          OrdSpace.lg,
          OrdSpace.lg,
          OrdSpace.lg,
          OrdSpace.xxl,
        ),
        children: [
          const OrdSectionHeader(
            title: 'Units',
            caption: 'Storage stays metric; this only changes display',
          ),
          OrdCard(
            child: SegmentedButton<UnitSystem>(
              segments: const [
                ButtonSegment(
                  value: UnitSystem.imperial,
                  label: Text('Imperial'),
                ),
                ButtonSegment(
                  value: UnitSystem.metric,
                  label: Text('Metric'),
                ),
              ],
              selected: {units},
              showSelectedIcon: false,
              onSelectionChanged: (selection) async {
                final next = selection.first;
                ref.read(unitSystemProvider.notifier).state = next;
                await ref.read(databaseProvider).setMetaValue(
                      'unit_system',
                      next.name,
                    );
              },
            ),
          ),
          const SizedBox(height: OrdSpace.xl),
          const OrdSectionHeader(
            title: 'Data',
            caption: 'Stored in a local SQLite database on this device',
          ),
          OrdCard(
            child: Column(
              children: [
                _DatabaseStats(db: db),
                const Padding(
                  padding: EdgeInsets.symmetric(vertical: OrdSpace.md),
                  child: Divider(),
                ),
                _SeedReport(db: db),
                const SizedBox(height: OrdSpace.md),
                const _OfflineNote(),
                const Divider(height: OrdSpace.xl),
                Material(
                  color: Colors.transparent,
                  child: ListTile(
                    contentPadding: EdgeInsets.zero,
                    leading: const Icon(Icons.backup_outlined, color: OrdColors.copper),
                    title: const Text('Backup & export'),
                    subtitle: const Text('Full JSON restore, five CSV files and PDF summary'),
                    trailing: const Icon(Icons.chevron_right),
                    onTap: () => context.push('/settings/backup'),
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: OrdSpace.xl),
          const OrdSectionHeader(title: 'Safety'),
          OrdCard(
            padding: EdgeInsets.zero,
            child: Material(
              color: Colors.transparent,
              child: ListTile(
                leading: const Icon(
                  Icons.gpp_maybe_outlined,
                  color: OrdColors.warning,
                ),
                title: const Text('Safety notice'),
                subtitle: const Text(
                  'Reloading limits, chambering warnings and data policy',
                ),
                trailing: const Icon(Icons.chevron_right, size: 20),
                onTap: () => context.push('/settings/disclaimer'),
              ),
            ),
          ),
          const SizedBox(height: OrdSpace.xl),
          const OrdSectionHeader(title: 'About'),
          OrdCard(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Ordnance',
                  style: Theme.of(context).textTheme.titleMedium?.copyWith(
                        fontWeight: FontWeight.w600,
                      ),
                ),
                const SizedBox(height: 2),
                Text(
                  'Version $kAppVersion ($kAppBuild)',
                  style: Theme.of(context).textTheme.bodySmall?.copyWith(
                        color: OrdColors.textSecondary,
                      ),
                ),
                const SizedBox(height: OrdSpace.sm),
                Text(
                  'Offline reference and record keeping for lawful firearm '
                  'owners. No account, no ads, no cloud sync.',
                  style: Theme.of(context).textTheme.bodySmall?.copyWith(
                        color: OrdColors.textMuted,
                        height: 1.5,
                      ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _DatabaseStats extends StatelessWidget {
  const _DatabaseStats({required this.db});

  final AppDatabase db;

  @override
  Widget build(BuildContext context) {
    return StreamBuilder<int>(
      stream: db.watchCatalogGunCount(),
      builder: (context, gunSnapshot) {
        return StreamBuilder<int>(
          stream: db.watchSourceCount(),
          builder: (context, sourceSnapshot) {
            return Row(
              children: [
                Expanded(child: OrdStat(label: 'Verified entries', value: '${gunSnapshot.data ?? 0}')),
                Expanded(child: OrdStat(label: 'Source documents', value: '${sourceSnapshot.data ?? 0}')),
                Expanded(child: _LocalCounts(db: db)),
              ],
            );
          },
        );
      },
    );
  }
}

class _LocalCounts extends StatelessWidget {
  const _LocalCounts({required this.db});

  final AppDatabase db;

  @override
  Widget build(BuildContext context) {
    return FutureBuilder<List<int>>(
      future: Future.wait([
        db.select(db.firearms).get().then((rows) => rows.length),
        db.select(db.ammunitionLots).get().then((rows) => rows.length),
        db.select(db.rangeSessions).get().then((rows) => rows.length),
        db.select(db.userRecipes).get().then((rows) => rows.length),
      ]),
      builder: (context, snapshot) {
        final counts = snapshot.data;
        return OrdStat(
          label: 'Local records',
          value: counts == null ? '—' : '${counts.fold<int>(0, (sum, count) => sum + count)}',
        );
      },
    );
  }
}

class _SeedReport extends StatelessWidget {
  const _SeedReport({required this.db});

  final AppDatabase db;

  @override
  Widget build(BuildContext context) {
    return FutureBuilder<String?>(
      future: db.metaValue('last_seed_report'),
      builder: (context, snapshot) {
        final raw = snapshot.data;
        if (raw == null || raw.isEmpty) {
          return const Text(
            'No seed report yet.',
            style: TextStyle(fontSize: 12, color: OrdColors.textMuted),
          );
        }
        Map<String, Object?>? report;
        try {
          report = jsonDecode(raw) as Map<String, Object?>;
        } catch (_) {
          report = null;
        }
        if (report == null) {
          return const Text(
            'Seed report unreadable.',
            style: TextStyle(fontSize: 12, color: OrdColors.warning),
          );
        }
        if (report['error'] != null) {
          return Text(
            'Seed import failed: ${report['error']}',
            style: const TextStyle(fontSize: 12, color: OrdColors.danger),
          );
        }
        final sources = report['sources_accepted'] ?? 0;
        final entities = report['entities_accepted'] ?? 0;
        final rejected = (report['rejections'] as List?)?.length ?? 0;
        return Text(
          'Last import: $sources sources, $entities records accepted, '
          '$rejected rejected for missing or invalid provenance.',
          style: Theme.of(context).textTheme.bodySmall?.copyWith(
                color: OrdColors.textMuted,
                height: 1.45,
              ),
        );
      },
    );
  }
}

class _OfflineNote extends StatelessWidget {
  const _OfflineNote();

  @override
  Widget build(BuildContext context) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Icon(Icons.lock_outline, size: 14, color: OrdColors.success),
        const SizedBox(width: 6),
        Expanded(
          child: Text(
            'Local-only storage. Nothing is uploaded and there is no account.',
            style: Theme.of(context).textTheme.bodySmall?.copyWith(
                  color: OrdColors.textMuted,
                  height: 1.4,
                ),
          ),
        ),
      ],
    );
  }
}
