import 'package:flutter/material.dart';

import '../../core/theme/ord_tokens.dart';
import '../../core/widgets/ord_card.dart';
import '../../core/widgets/ord_empty_state.dart';
import '../../core/widgets/ord_stat.dart';
import '../../core/widgets/ord_status_chip.dart';

class RangePage extends StatelessWidget {
  const RangePage({super.key});

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      top: false,
      child: Column(
        children: [
          Padding(
            padding: const EdgeInsets.fromLTRB(
              OrdSpace.lg,
              OrdSpace.md,
              OrdSpace.lg,
              OrdSpace.sm,
            ),
            child: OrdCard(
              padding: const EdgeInsets.symmetric(
                horizontal: OrdSpace.lg,
                vertical: OrdSpace.md,
              ),
              child: Row(
                children: [
                  const Expanded(
                    child: OrdStat(label: 'Sessions', value: '0'),
                  ),
                  Container(width: 1, height: 36, color: OrdColors.border),
                  const Expanded(
                    child: Padding(
                      padding: EdgeInsets.only(left: OrdSpace.lg),
                      child: OrdStat(label: 'Shots recorded', value: '0'),
                    ),
                  ),
                  const OrdStatusChip(
                    label: 'OFFLINE',
                    tone: OrdStatusTone.neutral,
                  ),
                ],
              ),
            ),
          ),
          const Expanded(
            child: OrdEmptyState(
              icon: Icons.gps_fixed,
              title: 'Range log is next',
              body:
                  'Sessions, distances, groups and cold-bore notes will live '
                  'here, tied to the firearm and ammunition used. No account '
                  'is required and nothing leaves the device.',
            ),
          ),
        ],
      ),
    );
  }
}
