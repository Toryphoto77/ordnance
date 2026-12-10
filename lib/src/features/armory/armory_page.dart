import 'package:firearms_catalog/src/core/db/app_database.dart';
import 'package:firearms_catalog/src/core/db/database_provider.dart';
import 'package:firearms_catalog/src/core/theme/ord_tokens.dart';
import 'package:firearms_catalog/src/core/widgets/ord_card.dart';
import 'package:firearms_catalog/src/core/widgets/ord_empty_state.dart';
import 'package:firearms_catalog/src/core/widgets/ord_stat.dart';
import 'package:firearms_catalog/src/core/widgets/ord_status_chip.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

class ArmoryPage extends ConsumerWidget {
  const ArmoryPage({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final db = ref.watch(databaseProvider);
    return Scaffold(
      backgroundColor: Colors.transparent,
      floatingActionButton: FloatingActionButton(
        tooltip: 'Add firearm',
        onPressed: () => context.push('/armory/firearm/edit'),
        child: const Icon(Icons.add),
      ),
      body: SafeArea(
        top: false,
        child: StreamBuilder<List<Firearm>>(
          stream: db.watchFirearms(),
          builder: (context, snapshot) {
            final firearms = snapshot.data ?? const <Firearm>[];
            return ListView(
              padding: const EdgeInsets.fromLTRB(16, 12, 16, 96),
              children: [
                OrdCard(
                  child: Row(
                    children: [
                      Expanded(child: OrdStat(label: 'Firearms', value: '${firearms.length}')),
                      Container(width: 1, height: 36, color: OrdColors.border),
                      Expanded(
                        child: StreamBuilder<List<RangeSession>>(
                          stream: db.watchRangeSessions(),
                          builder: (context, sessions) => Padding(
                            padding: const EdgeInsets.only(left: 16),
                            child: OrdStat(
                              label: 'Rounds logged',
                              value: '${(sessions.data ?? const <RangeSession>[]).fold<int>(0, (sum, row) => sum + row.rounds)}',
                            ),
                          ),
                        ),
                      ),
                      const OrdStatusChip(label: 'LOCAL ONLY', tone: OrdStatusTone.verified),
                    ],
                  ),
                ),
                const SizedBox(height: 12),
                OutlinedButton.icon(
                  onPressed: () => context.push('/armory/ammunition'),
                  icon: const Icon(Icons.inventory_2_outlined),
                  label: const Text('Ammunition inventory'),
                ),
                const SizedBox(height: 16),
                if (firearms.isEmpty)
                  const SizedBox(
                    height: 360,
                    child: OrdEmptyState(
                      icon: Icons.shield_outlined,
                      title: 'Your armory is empty',
                      body: 'Register each firearm once, then keep its optic setup, maintenance, ammunition and round count in one place. Everything stays on this device — no account, no cloud.',
                    ),
                  )
                else
                  ...firearms.map((firearm) => Padding(
                        padding: const EdgeInsets.only(bottom: 12),
                        child: OrdCard(
                          onTap: () => context.push('/armory/firearm/${firearm.id}'),
                          child: Row(
                            children: [
                              Expanded(
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Text('${firearm.manufacturer} ${firearm.model}', style: Theme.of(context).textTheme.titleMedium),
                                    const SizedBox(height: 4),
                                    Text(firearm.chambering, style: const TextStyle(color: OrdColors.textSecondary)),
                                  ],
                                ),
                              ),
                              FutureBuilder<int>(
                                future: db.lifetimeRounds(firearm.id),
                                builder: (context, rounds) => Column(
                                  crossAxisAlignment: CrossAxisAlignment.end,
                                  children: [
                                    Text('${rounds.data ?? firearm.baseRoundCount}', style: Theme.of(context).textTheme.titleLarge),
                                    const Text('LIFETIME ROUNDS', style: TextStyle(fontSize: 9, color: OrdColors.textMuted)),
                                  ],
                                ),
                              ),
                              const Icon(Icons.chevron_right, color: OrdColors.textMuted),
                            ],
                          ),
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
