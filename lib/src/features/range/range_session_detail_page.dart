import 'package:drift/drift.dart' show OrderingTerm;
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

class RangeSessionDetailPage extends ConsumerWidget {
  const RangeSessionDetailPage({super.key, required this.sessionId});

  final String sessionId;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final db = ref.watch(databaseProvider);
    final units = ref.watch(unitSystemProvider);
    return StreamBuilder<RangeSession?>(
      stream: (db.select(db.rangeSessions)..where((t) => t.id.equals(sessionId))).watchSingleOrNull(),
      builder: (context, snapshot) {
        final session = snapshot.data;
        if (session == null) return const Scaffold(body: Center(child: Text('Range session not found')));
        return Scaffold(
          appBar: AppBar(
            title: Text('Range · ${ordDate(session.occurredAt)}'),
            actions: [
              IconButton(tooltip: 'Edit session', icon: const Icon(Icons.edit_outlined), onPressed: () => context.push('/range/session/edit', extra: session)),
              IconButton(tooltip: 'Delete session', icon: const Icon(Icons.delete_outline), onPressed: () => _delete(context, db, session)),
            ],
          ),
          body: ListView(
            padding: const EdgeInsets.all(16),
            children: [
              FutureBuilder<List<Object?>>(
                future: Future.wait([
                  db.firearmById(session.firearmId),
                  session.ammunitionLotId == null
                      ? Future<AmmunitionLot?>.value()
                      : (db.select(db.ammunitionLots)..where((t) => t.id.equals(session.ammunitionLotId!))).getSingleOrNull(),
                  session.userRecipeId == null
                      ? Future<UserRecipe?>.value()
                      : (db.select(db.userRecipes)..where((t) => t.id.equals(session.userRecipeId!))).getSingleOrNull(),
                ]),
                builder: (context, names) {
                  final firearm = names.data?[0] as Firearm?;
                  final lot = names.data?[1] as AmmunitionLot?;
                  final recipe = names.data?[2] as UserRecipe?;
                  return OrdCard(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(firearm == null ? 'Unknown firearm' : '${firearm.manufacturer} ${firearm.model}', style: Theme.of(context).textTheme.titleMedium),
                        if (firearm != null) Text(firearm.chambering, style: const TextStyle(color: OrdColors.textSecondary)),
                        if (lot != null) Text('${lot.manufacturer} ${lot.product}${lot.lotNumber == null ? '' : ' · Lot ${lot.lotNumber}'}'),
                        if (recipe != null) Text('User recipe: ${recipe.name}'),
                        const Divider(height: 24),
                        Row(children: [
                          Expanded(child: OrdStat(label: 'Rounds', value: '${session.rounds}')),
                          Expanded(child: OrdStat(label: 'Distance', value: session.distanceM == null ? '—' : Units.distanceFromM(session.distanceM!, units))),
                          Expanded(child: OrdStat(label: 'Observed correction', value: session.observedMoaCorrection == null ? '—' : '${session.observedMoaCorrection} MOA')),
                        ]),
                        if (session.conditions != null) ...[const SizedBox(height: 12), Text('Conditions: ${session.conditions}')],
                        if (session.notes != null) ...[const SizedBox(height: 8), Text(session.notes!)],
                      ],
                    ),
                  );
                },
              ),
              const SizedBox(height: 24),
              const OrdSectionHeader(title: 'Recorded groups', caption: 'Observed size and point of impact only'),
              StreamBuilder<List<RangeGroup>>(
                stream: (db.select(db.rangeGroups)
                      ..where((t) => t.sessionId.equals(session.id))
                      ..orderBy([(t) => OrderingTerm(expression: t.groupIndex)]))
                    .watch(),
                builder: (context, groups) {
                  final rows = groups.data ?? const <RangeGroup>[];
                  if (rows.isEmpty) return const Text('No groups recorded.');
                  return Column(children: rows.map((group) {
                    String measure(double? mm) => mm == null
                        ? '—'
                        : units == UnitSystem.imperial
                            ? '${Units.formatNumber(Units.mmToIn(mm), maxDecimals: 3)} in'
                            : '${Units.formatNumber(mm, maxDecimals: 1)} mm';
                    return Padding(
                      padding: const EdgeInsets.only(bottom: 12),
                      child: OrdCard(
                        child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                          Text('Group ${group.groupIndex} · ${group.shots} shots', style: Theme.of(context).textTheme.titleSmall),
                          const SizedBox(height: 8),
                          Text('Size ${measure(group.sizeMm)}  ·  POI X ${measure(group.poiXMm)}  ·  POI Y ${measure(group.poiYMm)}'),
                          if (group.notes != null) Text(group.notes!),
                        ]),
                      ),
                    );
                  }).toList());
                },
              ),
            ],
          ),
        );
      },
    );
  }

  Future<void> _delete(BuildContext context, AppDatabase db, RangeSession session) async {
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (dialogContext) => AlertDialog(
        title: const Text('Delete range session?'),
        content: const Text('Recorded groups will be deleted and its rounds will immediately return to the ammunition lot balance.'),
        actions: [
          TextButton(onPressed: () => Navigator.pop(dialogContext, false), child: const Text('Cancel')),
          FilledButton(onPressed: () => Navigator.pop(dialogContext, true), child: const Text('Delete')),
        ],
      ),
    );
    if (confirmed == true) {
      await db.deleteRangeSession(session.id);
      if (context.mounted) context.pop();
    }
  }
}
