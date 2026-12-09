import 'package:flutter/material.dart';

import '../../core/theme/ord_tokens.dart';
import '../../core/widgets/ord_card.dart';
import '../../core/widgets/ord_empty_state.dart';
import '../../core/widgets/ord_stat.dart';
import '../../core/widgets/ord_status_chip.dart';

class ArmoryPage extends StatelessWidget {
  const ArmoryPage({super.key});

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
                    child: OrdStat(label: 'Firearms', value: '0'),
                  ),
                  Container(width: 1, height: 36, color: OrdColors.border),
                  const Expanded(
                    child: Padding(
                      padding: EdgeInsets.only(left: OrdSpace.lg),
                      child: OrdStat(label: 'Rounds logged', value: '0'),
                    ),
                  ),
                  const OrdStatusChip(
                    label: 'LOCAL ONLY',
                    tone: OrdStatusTone.verified,
                  ),
                ],
              ),
            ),
          ),
          const Expanded(
            child: OrdEmptyState(
              icon: Icons.shield_outlined,
              title: 'Your armory is empty',
              body:
                  'Register each firearm once, then keep its optic setup, '
                  'maintenance, ammunition and round count in one place. '
                  'Everything stays on this device — no account, no cloud.',
            ),
          ),
        ],
      ),
    );
  }
}
