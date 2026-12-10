import 'package:firearms_catalog/src/core/db/app_database.dart';
import 'package:firearms_catalog/src/core/db/database_provider.dart';
import 'package:firearms_catalog/src/core/theme/ord_tokens.dart';
import 'package:firearms_catalog/src/core/units/unit_provider.dart';
import 'package:firearms_catalog/src/core/units/units.dart';
import 'package:firearms_catalog/src/core/widgets/ord_card.dart';
import 'package:firearms_catalog/src/core/widgets/ord_empty_state.dart';
import 'package:firearms_catalog/src/core/widgets/ord_form.dart';
import 'package:firearms_catalog/src/core/widgets/ord_stat.dart';
import 'package:firearms_catalog/src/core/widgets/ord_status_chip.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

class RangePage extends ConsumerWidget {
  const RangePage({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final db = ref.watch(databaseProvider);
    final units = ref.watch(unitSystemProvider);
    return Scaffold(
      backgroundColor: Colors.transparent,
      floatingActionButton: FloatingActionButton(
        tooltip: 'Add range session',
        onPressed: () => context.push('/range/session/edit'),
        child: const Icon(Icons.add),
      ),
      body: SafeArea(
        top: false,
        child: StreamBuilder<List<RangeSession>>(
          stream: db.watchRangeSessions(),
          builder: (context, snapshot) {
            final sessions = snapshot.data ?? const <RangeSession>[];
            return ListView(
              padding: const EdgeInsets.fromLTRB(16, 12, 16, 96),
              children: [
                OrdCard(
                  child: Row(children: [
                    Expanded(child: OrdStat(label: 'Sessions', value: '${sessions.length}')),
                    Container(width: 1, height: 36, color: OrdColors.border),
                    Expanded(child: Padding(padding: const EdgeInsets.only(left: 16), child: OrdStat(label: 'Shots recorded', value: '${sessions.fold<int>(0, (sum, row) => sum + row.rounds)}'))),
                    const OrdStatusChip(label: 'OFFLINE', tone: OrdStatusTone.neutral),
                  ]),
                ),
                const SizedBox(height: 12),
                OutlinedButton.icon(onPressed: () => context.go('/reloading'), icon: const Icon(Icons.science_outlined), label: const Text('Reloading reference & user recipes')),
                const SizedBox(height: 16),
                if (sessions.isEmpty)
                  const SizedBox(
                    height: 340,
                    child: OrdEmptyState(
                      icon: Icons.gps_fixed,
                      title: 'Range log is next',
                      body: 'Add a session to record rounds, distance, conditions, observed corrections and groups. Nothing leaves the device.',
                    ),
                  )
                else
                  ...sessions.map((session) => Padding(
                        padding: const EdgeInsets.only(bottom: 12),
                        child: OrdCard(
                          onTap: () => context.push('/range/session/${session.id}'),
                          child: Row(children: [
                            Expanded(
                              child: FutureBuilder<Firearm?>(
                                future: db.firearmById(session.firearmId),
                                builder: (context, firearm) => Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                                  Text(firearm.data == null ? 'Firearm' : '${firearm.data!.manufacturer} ${firearm.data!.model}', style: Theme.of(context).textTheme.titleMedium),
                                  Text(ordDate(session.occurredAt), style: const TextStyle(color: OrdColors.textSecondary)),
                                  Text('${session.rounds} rounds${session.distanceM == null ? '' : ' · ${Units.distanceFromM(session.distanceM!, units)}'}'),
                                ]),
                              ),
                            ),
                            const Icon(Icons.chevron_right, color: OrdColors.textMuted),
                          ]),
                        ),
                      )),
              ],
            );
          },
        ),
      ),
    );
  }
}
