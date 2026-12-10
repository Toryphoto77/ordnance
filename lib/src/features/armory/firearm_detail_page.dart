import 'package:drift/drift.dart' show OrderingMode, OrderingTerm;
import 'package:firearms_catalog/src/core/db/app_database.dart';
import 'package:firearms_catalog/src/core/db/database_provider.dart';
import 'package:firearms_catalog/src/core/theme/ord_tokens.dart';
import 'package:firearms_catalog/src/core/units/unit_provider.dart';
import 'package:firearms_catalog/src/core/units/units.dart';
import 'package:firearms_catalog/src/core/widgets/ord_card.dart';
import 'package:firearms_catalog/src/core/widgets/ord_form.dart';
import 'package:firearms_catalog/src/core/widgets/ord_section_header.dart';
import 'package:firearms_catalog/src/core/widgets/ord_stat.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import 'armory_record_forms.dart';

class FirearmDetailPage extends ConsumerWidget {
  const FirearmDetailPage({super.key, required this.firearmId});

  final String firearmId;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final db = ref.watch(databaseProvider);
    final units = ref.watch(unitSystemProvider);
    return StreamBuilder<Firearm?>(
      stream: (db.select(db.firearms)..where((t) => t.id.equals(firearmId))).watchSingleOrNull(),
      builder: (context, snapshot) {
        final firearm = snapshot.data;
        if (firearm == null) {
          return const Scaffold(body: Center(child: Text('Firearm not found')));
        }
        return Scaffold(
          appBar: AppBar(
            title: Text('${firearm.manufacturer} ${firearm.model}'),
            actions: [
              IconButton(
                tooltip: 'Edit firearm',
                icon: const Icon(Icons.edit_outlined),
                onPressed: () => context.push('/armory/firearm/edit', extra: firearm),
              ),
              IconButton(
                tooltip: 'Delete firearm',
                icon: const Icon(Icons.delete_outline),
                onPressed: () => _delete(context, db, firearm),
              ),
            ],
          ),
          body: ListView(
            padding: const EdgeInsets.all(16),
            children: [
              OrdCard(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(firearm.chambering, style: Theme.of(context).textTheme.titleMedium),
                    const SizedBox(height: 12),
                    StreamBuilder<List<RangeSession>>(
                      stream: (db.select(db.rangeSessions)..where((t) => t.firearmId.equals(firearm.id))).watch(),
                      builder: (context, sessions) {
                        final rows = sessions.data ?? const <RangeSession>[];
                        final rounds = firearm.baseRoundCount + rows.fold<int>(0, (sum, row) => sum + row.rounds);
                        return Row(
                          children: [
                            Expanded(child: OrdStat(label: 'Lifetime rounds', value: '$rounds')),
                            Expanded(child: OrdStat(label: 'Logged sessions', value: '${rows.length}')),
                          ],
                        );
                      },
                    ),
                    if (firearm.barrelLengthMm != null) Text('Barrel: ${Units.lengthFromMm(firearm.barrelLengthMm!, units)}'),
                    if (firearm.overallLengthMm != null) Text('Overall: ${Units.lengthFromMm(firearm.overallLengthMm!, units)}'),
                    if (firearm.weightG != null) Text('Weight: ${Units.weightFromG(firearm.weightG!, units)}'),
                    if (firearm.serialNumber != null) Text('Serial: ${firearm.serialNumber}'),
                    if (firearm.acquiredAt != null) Text('Acquired: ${ordDate(firearm.acquiredAt!)}'),
                    if (firearm.notes != null) ...[
                      const SizedBox(height: 8),
                      Text(firearm.notes!, style: const TextStyle(color: OrdColors.textSecondary)),
                    ],
                  ],
                ),
              ),
              const SizedBox(height: 16),
              FilledButton.icon(
                onPressed: () => context.push('/range/session/edit?firearm=${Uri.encodeComponent(firearm.id)}'),
                icon: const Icon(Icons.add),
                label: const Text('Log range session'),
              ),
              const SizedBox(height: 24),
              _RecordsSection(firearm: firearm, db: db),
            ],
          ),
        );
      },
    );
  }

  Future<void> _delete(BuildContext context, AppDatabase db, Firearm firearm) async {
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (dialogContext) => AlertDialog(
        title: const Text('Delete firearm?'),
        content: const Text('Accessories, maintenance, range sessions and groups will also be deleted. Ammunition lots and user recipes are retained.'),
        actions: [
          TextButton(onPressed: () => Navigator.pop(dialogContext, false), child: const Text('Cancel')),
          FilledButton(onPressed: () => Navigator.pop(dialogContext, true), child: const Text('Delete')),
        ],
      ),
    );
    if (confirmed == true) {
      await db.deleteFirearm(firearm.id);
      if (context.mounted) context.pop();
    }
  }
}

class _RecordsSection extends StatelessWidget {
  const _RecordsSection({required this.firearm, required this.db});

  final Firearm firearm;
  final AppDatabase db;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            const Expanded(child: OrdSectionHeader(title: 'Accessories')),
            IconButton(tooltip: 'Add accessory', onPressed: () => showAccessoryForm(context, db, firearm.id), icon: const Icon(Icons.add)),
          ],
        ),
        StreamBuilder<List<FirearmAccessory>>(
          stream: (db.select(db.firearmAccessories)..where((t) => t.firearmId.equals(firearm.id))).watch(),
          builder: (context, snapshot) {
            final rows = snapshot.data ?? const <FirearmAccessory>[];
            if (rows.isEmpty) return const Text('No accessories recorded.', style: TextStyle(color: OrdColors.textMuted));
            return OrdCard(
              padding: EdgeInsets.zero,
              child: Column(
                children: rows.map((row) => ListTile(
                  dense: true,
                  title: Text(row.name),
                  subtitle: Text([row.category, if (row.installedAt != null) ordDate(row.installedAt!), if (row.notes != null) row.notes!].join(' · ')),
                  onTap: () => showAccessoryForm(context, db, firearm.id, row),
                )).toList(),
              ),
            );
          },
        ),
        const SizedBox(height: 24),
        Row(
          children: [
            const Expanded(child: OrdSectionHeader(title: 'Maintenance')),
            IconButton(tooltip: 'Add maintenance', onPressed: () => showMaintenanceForm(context, db, firearm.id), icon: const Icon(Icons.add)),
          ],
        ),
        StreamBuilder<List<MaintenanceRecord>>(
          stream: (db.select(db.maintenanceRecords)
                ..where((t) => t.firearmId.equals(firearm.id))
                ..orderBy([(t) => OrderingTerm(expression: t.performedAt, mode: OrderingMode.desc)]))
              .watch(),
          builder: (context, snapshot) {
            final rows = snapshot.data ?? const <MaintenanceRecord>[];
            if (rows.isEmpty) return const Text('No maintenance recorded.', style: TextStyle(color: OrdColors.textMuted));
            return OrdCard(
              padding: EdgeInsets.zero,
              child: Column(
                children: rows.map((row) => ListTile(
                  dense: true,
                  title: Text(row.kind),
                  subtitle: Text([ordDate(row.performedAt), if (row.notes != null) row.notes!].join(' · ')),
                  onTap: () => showMaintenanceForm(context, db, firearm.id, row),
                )).toList(),
              ),
            );
          },
        ),
      ],
    );
  }
}
